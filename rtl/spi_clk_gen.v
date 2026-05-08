`timescale 1ns/1ps

module spi_clk_gen #(
    parameter CLK_DIV = 4,
    parameter CPOL    = 0
)(
    input  wire clk,
    input  wire rst_n,
    input  wire enable,

    output reg  sclk,
    output reg  tick
);

    reg [15:0] clk_cnt;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            clk_cnt <= 0;
            sclk    <= CPOL;
            tick    <= 0;
        end
        else begin
            tick <= 0;

            if (enable) begin
                if (clk_cnt == (CLK_DIV - 1)) begin
                    clk_cnt <= 0;
                    sclk    <= ~sclk;
                    tick    <= 1;
                end
                else begin
                    clk_cnt <= clk_cnt + 1;
                end
            end
            else begin
                clk_cnt <= 0;
                sclk    <= CPOL;
            end
        end
    end

endmodule