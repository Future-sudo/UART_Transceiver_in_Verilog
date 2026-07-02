`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/02/2026 10:33:30 PM
// Design Name: 
// Module Name: UART_TX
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


module uart_tx #(
    parameter CLK_FREQ  = 100_000_000,  // 100 MHz
    parameter BAUD_RATE = 9600
)(
    input        clk,
    input        rst,
    input        start,          
    input  [7:0] data,
    
    output reg   tx,
    output       busy            
);


    localparam CLKS_PER_BIT = CLK_FREQ / BAUD_RATE;

    reg [13:0] clk_count = 0;


    localparam IDLE  = 2'b00;
    localparam START = 2'b01;
    localparam DATA  = 2'b10;
    localparam STOP  = 2'b11;

    reg [1:0] state = IDLE;

    reg [7:0] data_reg = 0;
    reg [2:0] bit_index = 0;

    reg start_d = 0;
    wire start_edge;

    always @(posedge clk) begin
        start_d <= start;
    end

    assign start_edge = start & ~start_d;

  
    assign busy = (state != IDLE);


    always @(posedge clk) begin
        if (rst) begin
            state      <= IDLE;
            tx         <= 1'b1;
            clk_count  <= 0;
            bit_index  <= 0;
            data_reg   <= 0;
        end
        else begin
            case (state)

     
                IDLE: begin
                    tx <= 1'b1;
                    clk_count <= 0;
                    bit_index <= 0;

                    if (start_edge) begin
                        data_reg <= data;
                        state <= START;
                    end
                end

           
                START: begin
                    tx <= 1'b0;

                    if (clk_count < CLKS_PER_BIT - 1)
                        clk_count <= clk_count + 1;
                    else begin
                        clk_count <= 0;
                        state <= DATA;
                    end
                end

               
                DATA: begin
                    tx <= data_reg[0];  

                    if (clk_count < CLKS_PER_BIT - 1)
                        clk_count <= clk_count + 1;
                    else begin
                        clk_count <= 0;
                        data_reg <= data_reg >> 1;

                        if (bit_index < 7)
                            bit_index <= bit_index + 1;
                        else begin
                            bit_index <= 0;
                            state <= STOP;
                        end
                    end
                end

            
                STOP: begin
                    tx <= 1'b1;

                    if (clk_count < CLKS_PER_BIT - 1)
                        clk_count <= clk_count + 1;
                    else begin
                        clk_count <= 0;
                        state <= IDLE;
                    end
                end

            endcase
        end
    end

endmodule

