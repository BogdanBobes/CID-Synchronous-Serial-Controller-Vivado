`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/16/2025 06:55:53 PM
// Design Name: 
// Module Name: counter_bit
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


module counter_bit(
    input wire count_i,
    input wire send_i,
    input wire clk_i,
    input wire rst_n_i,
    
    output logic store_o,
    output logic [3:0] value_o
    );
    
    logic [3:0] counter_s;
    assign store_o = send_i;
    
    always@(posedge clk_i, negedge rst_n_i)begin
        if(~rst_n_i)begin
            counter_s <= 4'b0000;
            value_o <= 4'b0000;
        end
        else begin
            if(send_i)begin
                value_o <= counter_s;
                counter_s <= 4'b0000;
            end
            else if(count_i)begin
                counter_s <= counter_s + 1'd1;
            end
        end
    end
endmodule
