`timescale 1ns/1ps

module spi_readme_tb;

    parameter DATA_WIDTH = 8;
    parameter FIFO_DEPTH = 16;
    parameter CLK_DIV    = 4;

    reg clk;
    reg rst_n;

    reg start;

    reg [DATA_WIDTH-1:0] tx_data;
    reg                  tx_valid;

    reg miso;

    wire mosi;
    wire sclk;
    wire cs_n;

    wire busy;
    wire done;

    wire [DATA_WIDTH-1:0] rx_data;

    //====================================================
    // DUT
    //====================================================

    spi_master_top #(
        .DATA_WIDTH(DATA_WIDTH),
        .FIFO_DEPTH(FIFO_DEPTH),
        .CLK_DIV(CLK_DIV),
        .CPOL(0),
        .CPHA(0)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),

        .start(start),

        .tx_data(tx_data),
        .tx_valid(tx_valid),

        .miso(miso),

        .mosi(mosi),
        .sclk(sclk),
        .cs_n(cs_n),

        .busy(busy),
        .done(done),

        .rx_data(rx_data)
    );

    //====================================================
    // SYSTEM CLOCK
    //====================================================

    always #5 clk = ~clk;

    //====================================================
    // CLEAN MISO PATTERN
    //====================================================

    reg [7:0] miso_pattern;
    integer bit_index;

    initial begin
        miso_pattern = 8'h3C;
        bit_index    = 7;
    end

    always @(negedge sclk) begin

        miso <= miso_pattern[bit_index];

        if (bit_index == 0)
            bit_index <= 7;
        else
            bit_index <= bit_index - 1;

    end

    //====================================================
    // VCD DUMP
    //====================================================

    initial begin

        $dumpfile("spi_readme.vcd");
        $dumpvars(0, spi_readme_tb);

    end

    //====================================================
    // MAIN TEST
    //====================================================

    initial begin

        clk      = 0;
        rst_n    = 0;

        start    = 0;

        tx_data  = 0;
        tx_valid = 0;

        miso     = 0;

        //--------------------------------------------
        // START DELAY
        //--------------------------------------------

        #200;

        //--------------------------------------------
        // RESET RELEASE
        //--------------------------------------------

        rst_n = 1;

        //--------------------------------------------
        // IDLE GAP
        //--------------------------------------------

        #200;

        //--------------------------------------------
        // LOAD TX DATA
        //--------------------------------------------

        @(posedge clk);

        tx_data  <= 8'hA5;
        tx_valid <= 1;

        @(posedge clk);

        tx_valid <= 0;

        //--------------------------------------------
        // START SPI
        //--------------------------------------------

        #100;

        start <= 1;

        #200;

        start <= 0;

        //--------------------------------------------
        // RUN LONG ENOUGH FOR TRANSFER
        //--------------------------------------------

        #3000;

        //--------------------------------------------
        // END DELAY
        //--------------------------------------------

        #500;

        $finish;

    end

endmodule