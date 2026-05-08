`timescale 1ns/1ps

module spi_master_top #(
    parameter DATA_WIDTH = 8,
    parameter FIFO_DEPTH = 16,
    parameter CLK_DIV    = 4,
    parameter CPOL       = 0,
    parameter CPHA       = 0
)(
    input  wire clk,
    input  wire rst_n,

    input  wire start,

    input  wire [DATA_WIDTH-1:0] tx_data,
    input  wire                  tx_valid,

    input  wire miso,

    output wire mosi,
    output wire sclk,
    output wire cs_n,

    output wire busy,
    output wire done,

    output wire [DATA_WIDTH-1:0] rx_data
);

    wire tx_full;
    wire tx_empty;

    wire rx_full;
    wire rx_empty;

    wire tx_rd_en;
    wire rx_wr_en;

    wire load;
    wire shift_en;
    wire clk_enable;

    wire [DATA_WIDTH-1:0] fifo_tx_data;

    wire shift_done;

    // TX FIFO
    spi_fifo_tx #(
        .DATA_WIDTH(DATA_WIDTH),
        .DEPTH(FIFO_DEPTH)
    ) u_tx_fifo (
        .clk(clk),
        .rst_n(rst_n),

        .wr_en(tx_valid),
        .rd_en(tx_rd_en),

        .din(tx_data),

        .dout(fifo_tx_data),

        .full(tx_full),
        .empty(tx_empty)
    );

    // RX FIFO
    spi_fifo_rx #(
        .DATA_WIDTH(DATA_WIDTH),
        .DEPTH(FIFO_DEPTH)
    ) u_rx_fifo (
        .clk(clk),
        .rst_n(rst_n),

        .wr_en(rx_wr_en),
        .rd_en(1'b0),

        .din(rx_data),

        .dout(),

        .full(rx_full),
        .empty(rx_empty)
    );

    // CLOCK GENERATOR
    spi_clk_gen #(
        .CLK_DIV(CLK_DIV),
        .CPOL(CPOL)
    ) u_clk_gen (
        .clk(clk),
        .rst_n(rst_n),
        .enable(clk_enable),

        .sclk(sclk),
        .tick()
    );

    // SHIFT REGISTER
    spi_shift_reg #(
        .DATA_WIDTH(DATA_WIDTH),
        .CPHA(CPHA)
    ) u_shift_reg (
        .clk(sclk),
        .rst_n(rst_n),

        .load(load),
        .shift_en(shift_en),

        .tx_data(fifo_tx_data),
        .miso(miso),

        .mosi(mosi),
        .rx_data(rx_data),
        .done(shift_done)
    );

    // CONTROLLER
    spi_controller u_controller (

        .clk(clk),
        .rst_n(rst_n),

        .start(start),
        .shift_done(shift_done),

        .tx_empty(tx_empty),
        .rx_full(rx_full),

        .tx_rd_en(tx_rd_en),
        .rx_wr_en(rx_wr_en),

        .load(load),
        .shift_en(shift_en),
        .clk_enable(clk_enable),

        .busy(busy),
        .done(done),

        .cs_n(cs_n)
    );

endmodule