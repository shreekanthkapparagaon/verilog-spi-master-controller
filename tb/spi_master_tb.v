`timescale 1ns/1ps

module spi_master_tb;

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

    integer i;
    integer pass_count;
    integer fail_count;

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
    // CLOCK GENERATION
    //====================================================

    always #5 clk = ~clk;

    //====================================================
    // RANDOM MISO DATA
    //====================================================

    always @(negedge sclk) begin
        miso <= $random;
    end

    //====================================================
    // VCD DUMP
    //====================================================

    initial begin

        $dumpfile("spi_master.vcd");
        $dumpvars(0, spi_master_tb);

    end

    //====================================================
    // MAIN TEST
    //====================================================

    initial begin

        clk         = 0;
        rst_n       = 0;

        start       = 0;

        tx_data     = 0;
        tx_valid    = 0;

        miso        = 0;

        pass_count  = 0;
        fail_count  = 0;

        //--------------------------------------------
        // RESET
        //--------------------------------------------

        #20;
        rst_n = 1;

        $display("\n======================================");
        $display(" SPI MASTER VERIFICATION START ");
        $display("======================================\n");

        //--------------------------------------------
        // DIRECTED TESTS
        //--------------------------------------------

        send_byte(8'hA5);
        send_byte(8'h3C);
        send_byte(8'hF0);
        send_byte(8'h55);

        //--------------------------------------------
        // RANDOM TESTS
        //--------------------------------------------

        for (i = 0; i < 10; i = i + 1) begin
            send_byte($random);
        end

        //--------------------------------------------
        // SUMMARY
        //--------------------------------------------

        #100;

        $display("\n======================================");
        $display(" TEST SUMMARY ");
        $display("======================================");
        $display(" PASSED = %0d", pass_count);
        $display(" FAILED = %0d", fail_count);
        $display("======================================\n");

        if (fail_count == 0)
            $display("[%0t] ALL TESTS PASSED", $time);
        else
            $display("[%0t] SOME TESTS FAILED", $time);

        #50;
        $finish;

    end

    //====================================================
    // TASK : SEND BYTE
    //====================================================

    task send_byte;

        input [7:0] data;

        begin

            //----------------------------------------
            // WRITE TX FIFO
            //----------------------------------------

            @(posedge clk);

            tx_data  <= data;
            tx_valid <= 1;

            $display("[%0t] TX WRITE DATA = %h",
                     $time,
                     data);

            @(posedge clk);

            tx_valid <= 0;

            //----------------------------------------
            // START SPI TRANSFER
            //----------------------------------------

            @(posedge clk);

            start <= 1;

            @(posedge clk);

            start <= 0;

            //----------------------------------------
            // WAIT FOR DONE
            //----------------------------------------

            wait(done == 1);

            $display("[%0t] SPI TRANSFER COMPLETE",
                     $time);

            $display("[%0t] RX DATA = %h",
                     $time,
                     rx_data);

            //----------------------------------------
            // SELF CHECK
            //----------------------------------------

            if (busy == 0) begin

                $display("[%0t] TEST PASSED",
                         $time);

                pass_count = pass_count + 1;

            end
            else begin

                $display("[%0t] TEST FAILED",
                         $time);

                fail_count = fail_count + 1;

            end

            //----------------------------------------
            // GAP BETWEEN TRANSACTIONS
            //----------------------------------------

            #50;

        end

    endtask

endmodule