`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/02/2026 10:32:20 PM
// Design Name: 
// Module Name: UART_RX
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


module uart_rx #(
    parameter CLK_FREQ  = 100_000_000,
    parameter BAUD_RATE = 9600
)(
    input wire clk,
    input wire rst,
    input wire rx,
    output reg [7:0] data_rx,
    output reg data_valid
);
    
    localparam BIT_CYCLES = CLK_FREQ / BAUD_RATE; 
    
    // States
    localparam IDLE  = 2'b00;
    localparam START = 2'b01;
    localparam DATA  = 2'b10;
    localparam STOP  = 2'b11;
    
    reg [1:0] state;
    reg [13:0] counter;     
    reg [2:0] bit_count;     
    reg [7:0] shift_reg;
    
    always @(posedge clk) begin
        if (rst) begin
            state <= IDLE;
            counter <= 14'b0;
            bit_count <= 3'b0;
            shift_reg <= 8'b0;
            data_rx <= 8'b0;
            data_valid <= 1'b0;
        end
        else begin
            data_valid <= 1'b0;  
            
            case(state)
           
                IDLE: begin
                    counter <= 14'b0;
                    bit_count <= 3'b0;
                    
                    if (rx == 1'b0) begin  
                        state <= START;
                    end
                end
                
            
                START: begin
                    counter <= counter + 1'b1;
                    
                    if (counter == BIT_CYCLES - 1) begin
                   
                        if (rx == 1'b0) begin
                            state <= DATA; 
                            shift_reg <= 8'b0;  
                        end
                        else begin
                            state <= IDLE; 
                        end
                        counter <= 14'b0;
                    end
                end
                
                DATA: begin
                    counter <= counter + 1'b1;
                    
                    if (counter == BIT_CYCLES - 1) begin
                        shift_reg <= {rx, shift_reg[7:1]}; 
                        bit_count <= bit_count + 1'b1;
                        counter <= 14'b0;
                        
                        if (bit_count == 3'b111) begin  
                            state <= STOP;
                        end
                    end
                end
                
        
                STOP: begin
                    counter <= counter + 1'b1;
                    
                    if (counter == BIT_CYCLES - 1) begin
                      
                        if (rx == 1'b1) begin
                            data_rx <= shift_reg;  
                            data_valid <= 1'b1;    
                        end
                        state <= IDLE; 
                    end
                end
                
                default: begin
                    state <= IDLE;
                end
            endcase
        end
    end
    
endmodule

