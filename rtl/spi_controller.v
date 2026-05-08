`timescale 1ns/1ps

module spi_controller (

    input  wire clk,
    input  wire rst_n,

    input  wire start,
    input  wire shift_done,

    input  wire tx_empty,
    input  wire rx_full,

    output reg  tx_rd_en,
    output reg  rx_wr_en,

    output reg  load,
    output reg  shift_en,
    output reg  clk_enable,

    output reg  busy,
    output reg  done,

    output reg  cs_n
);

    localparam IDLE     = 3'd0;
    localparam LOAD     = 3'd1;
    localparam START    = 3'd2;
    localparam TRANSFER = 3'd3;
    localparam STOP     = 3'd4;
    localparam DONE     = 3'd5;

    reg [2:0] state;
    reg [2:0] next_state;

    // STATE REGISTER
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            state <= IDLE;
        else
            state <= next_state;
    end

    // NEXT STATE LOGIC
    always @(*) begin

        next_state = state;

        case (state)

            IDLE:
                if (start && !tx_empty)
                    next_state = LOAD;

            LOAD:
                next_state = START;

            START:
                next_state = TRANSFER;

            TRANSFER:
                if (shift_done)
                    next_state = STOP;

            STOP:
                next_state = DONE;

            DONE:
                next_state = IDLE;

        endcase
    end

    // OUTPUT LOGIC
    always @(*) begin

        tx_rd_en   = 0;
        rx_wr_en   = 0;

        load       = 0;
        shift_en   = 0;
        clk_enable = 0;

        busy       = 0;
        done       = 0;

        cs_n       = 1;

        case (state)

            IDLE: begin
                busy = 0;
            end

            LOAD: begin
                tx_rd_en = 1;
                load     = 1;
                busy     = 1;

                $display("[%0t] SPI LOAD STATE", $time);
            end

            START: begin
                busy       = 1;
                clk_enable = 1;
                cs_n       = 0;

                $display("[%0t] SPI START", $time);
            end

            TRANSFER: begin
                busy       = 1;
                shift_en   = 1;
                clk_enable = 1;
                cs_n       = 0;
            end

            STOP: begin
                busy     = 1;
                rx_wr_en = 1;

                $display("[%0t] SPI STOP", $time);
            end

            DONE: begin
                done = 1;

                $display("[%0t] SPI DONE", $time);
            end

        endcase
    end

endmodule