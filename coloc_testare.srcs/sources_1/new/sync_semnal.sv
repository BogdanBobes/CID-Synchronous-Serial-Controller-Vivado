`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/16/2025 06:50:18 PM
// Design Name: 
// Module Name: sync_semnal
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


module sync_semnal(
    input wire count_i,
    input wire send_i,
    input wire clk_i,
    input wire rst_n_i,
    
    output logic count_re_o,
    output logic send_re_o
    );
    
    logic count_del1_s, count_sync_s, count_n_s;
    logic send_del1_s, send_sync_s, send_n_s;
    
    always@(posedge clk_i, negedge rst_n_i)begin
        if(~rst_n_i)begin
            count_del1_s <= 1'b0;
            count_sync_s <= 1'b0;
        end
        else begin
            count_del1_s <= count_i;
            count_sync_s <= count_del1_s;
        end
    end
    
    always@(posedge clk_i, negedge rst_n_i)begin
        if(~rst_n_i)begin
            send_del1_s <= 1'b0;
            send_sync_s <= 1'b0;
        end
        else begin
            send_del1_s <= send_i;
            send_sync_s <= send_del1_s;
        end
    end
    
    always@(posedge clk_i, negedge rst_n_i)begin
        if(~rst_n_i)begin
            count_n_s <= 1'b0;
            count_re_o <= 1'b0;
        end
        else begin
            count_n_s <= ~count_sync_s;
            count_re_o <= count_n_s && count_sync_s;
        end
    end
    
    always@(posedge clk_i, negedge rst_n_i)begin
        if(~rst_n_i)begin
            send_n_s <= 1'b0;
            send_re_o <= 1'b0;
        end
        else begin
            send_n_s <= ~send_sync_s;
            send_re_o <= send_n_s && send_sync_s;
        end
    end
endmodule
