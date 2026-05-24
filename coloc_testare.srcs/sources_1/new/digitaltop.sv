`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/16/2025 06:49:48 PM
// Design Name: 
// Module Name: digitaltop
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


module TOP(
    input wire count_i,
    input wire send_i,
    input wire clk_i,
    input wire rst_n_i,
    
    output logic flag0_o,
    output logic flag1_o,
    output logic flag2_o,
    output logic sig_ff
    );
    
    logic count_re, send_re, store_s;
    logic [3:0] value_s, data_s;
    logic [1:0] addr_s;
    
sync_semnal SYNC(
    .clk_i(clk_i),
    .rst_n_i(rst_n_i),
    .count_i(count_i),
    .send_i(send_i),
    .count_re_o(count_re),
    .send_re_o(send_re)
);

counter_bit CBIT(
    .clk_i(clk_i),
    .rst_n_i(rst_n_i),
    .count_i(count_re),
    .send_i(send_re),
    .value_o(value_s),
    .store_o(store_s)
);

controller CTRL(
    .clk_i(clk_i),
    .rst_n_i(rst_n_i),
    .store_i(store_s),
    .value_i(value_s),
    .data_o(data_s),
    .addr_o(addr_s),
    .sig_ff(sig_ff)
);

memory MEM(
    .clk_i(clk_i),
    .rst_n_i(rst_n_i),
    .addr_i(addr_s),
    .data_i(data_s),
    .flag0_o(flag0_o),
    .flag1_o(flag1_o),
    .flag2_o(flag2_o)
);    
endmodule
