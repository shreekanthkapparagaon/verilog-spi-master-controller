`timescale 1ns/1ps

module spi_shift_reg #(
    parameter DATA_WIDTH = 8,
    parameter CPHA       = 0
)(
    input  wire                     clk,
    input  wire                     rst_n,

    input  wire                     load,
    input  wire                     shift_en,

    input  wire [DATA_WIDTH-1:0]    tx_data,
    input  wire                     miso,

    output wire                     mosi,
    output reg  [DATA_WIDTH-1:0]    rx_data,
    output reg                      done
);

    reg [DATA_WIDTH-1:0] tx_shift;
    reg [DATA_WIDTH-1:0] rx_shift;

    reg [$clog2(DATA_WIDTH):0] bit_cnt;

    assign mosi = tx_shift[DATA_WIDTH-1];

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            tx_shift <= 0;
            rx_shift <= 0;
            rx_data  <= 0;
            bit_cnt  <= 0;
            done     <= 0;
        end
        else begin

            done <= 0;

            // LOAD DATA
            if (load) begin
                tx_shift <= tx_data;
                rx_shift <= 0;
                bit_cnt  <= 0;

                $display("[%0t] SHIFT REGISTER LOAD : %h",
                         $time, tx_data);
            end

            // SHIFT OPERATION
            else if (shift_en) begin

                tx_shift <= {tx_shift[DATA_WIDTH-2:0], 1'b0};
                rx_shift <= {rx_shift[DATA_WIDTH-2:0], miso};

                bit_cnt <= bit_cnt + 1;

                $display("[%0t] SPI SHIFT BIT = %0d MOSI=%b MISO=%b",
                         $time,
                         bit_cnt,
                         tx_shift[DATA_WIDTH-1],
                         miso);

                if (bit_cnt == DATA_WIDTH-1) begin
                    rx_data <= {rx_shift[DATA_WIDTH-2:0], miso};
                    done    <= 1;

                    $display("[%0t] BYTE TRANSFER DONE RX=%h",
                             $time,
                             {rx_shift[DATA_WIDTH-2:0], miso});
                end
            end

        end
    end

endmodule