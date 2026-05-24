`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/16/2025 07:46:01 PM
// Design Name: 
// Module Name: memory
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


module memory(
    input wire clk_i,
    input wire rst_n_i,
    input wire [1:0] addr_i,
    input wire [3:0] data_i,
    
    output logic flag0_o,
    output logic flag1_o,
    output logic flag2_o
    );
    
    logic [3:0] register0, register1, register2;
    
    always@(posedge clk_i, negedge rst_n_i)begin
        if(~rst_n_i) begin
            flag0_o <= 1'b0;
            flag1_o <= 1'b0;
            flag2_o <= 1'b0;
            register0 <= 4'b0000;
            register1 <= 4'b0000;
            register2 <= 4'b0000;
        end
        else begin
            case(addr_i)
                2'b00: begin
                    register0 <= data_i;
                    flag0_o <= 1'b1;
                end
                2'b01: begin
                    register1 <= data_i;
                    flag1_o <= 1'b1;
                end
                2'b10: begin
                    register2 <= data_i;
                    flag2_o <= 1'b1;
                end
            endcase
        end
    end
endmodule
