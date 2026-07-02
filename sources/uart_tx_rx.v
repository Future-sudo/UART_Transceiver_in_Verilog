`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/19/2026 07:50:11 PM
// Design Name: 
// Module Name: uart_tx_rx
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module uart_tx_rx #(
    parameter CLK_FREQ  = 100_000_000,  // 100 MHz
    parameter BAUD_RATE = 9600
)(
    input  clk, 
    input  rst, 
    input  start, 
    input  rx,
    input  [7:0] data,
    output [7:0] data_rx, 
    output tx, 
    output busy,
    output data_valid
);

    uart_rx #(
        .CLK_FREQ(CLK_FREQ),
        .BAUD_RATE(BAUD_RATE)
    ) u_rx (
        .clk(clk), 
        .rst(rst), 
        .rx(rx), 
        .data_rx(data_rx), 
        .data_valid(data_valid)
    );
    
    uart_tx #(
        .CLK_FREQ(CLK_FREQ),
        .BAUD_RATE(BAUD_RATE)
    ) u_tx (
        .clk(clk), 
        .rst(rst), 
        .start(start), 
        .data(data), 
        .tx(tx), 
        .busy(busy)
    );
    
endmodule






