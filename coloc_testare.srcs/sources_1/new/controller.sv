`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/16/2025 07:01:32 PM
// Design Name: 
// Module Name: controller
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


module controller(
    input wire clk_i,
    input wire rst_n_i,
    input wire store_i,
    input wire [3:0] value_i,
    
    output logic [3:0] data_o,
    output logic [1:0] addr_o,
    output logic sig_ff
    );
    
    logic [2:0] state_s, next_state_s; // state-urile ptr fiecare caz | store

    // 000 - idle
    // 001 - store0
    // 010 - store1
    // 011 - store2
    // 100 - final
    logic [2:0] cnt;
    
        
    always@(posedge clk_i, negedge rst_n_i)begin
        if(~rst_n_i)begin
            state_s <= 3'b000;
            next_state_s <= 3'b000;
        end
        else begin
            state_s <= next_state_s;
        end
    end
    
    always_comb begin
        case(state_s)
            3'b000: begin
                if(store_i) begin
                    next_state_s <= 3'b001;
                end
                else begin
                    next_state_s <= 3'b000;
                end
            end
            3'b001: begin
                if(store_i) begin
                    next_state_s <= 3'b010;
                end
                else begin
                    next_state_s <= 3'b001;
                end
            end
            3'b010: begin
                if(store_i) begin
                    next_state_s <= 3'b011;
                end
                else begin
                    next_state_s <= 3'b010;
                end
            end
            3'b011: begin
                if(store_i) begin
                    next_state_s <= 3'b100;
                end
                else begin
                    next_state_s <= 3'b011;
                end
            end
            3'b100: begin
                    next_state_s <= 3'b100;
                end
    endcase
    end
    
always@ (posedge clk_i, negedge rst_n_i)begin
    if(~rst_n_i)begin
        state_s <= 3'b000;
        data_o <= 4'b0000;
        addr_o <= 2'b00;
    end
    else begin
        case(state_s)
            3'b001: begin//store0 
                addr_o <= 2'b00;
                data_o <= value_i;
            end
            3'b010: begin//store0 
                addr_o <= 2'b01;
                data_o <= value_i << 1;
            end
            3'b011: begin//store0 
                addr_o <= 2'b10;
                data_o <= value_i << 2;
            end
        endcase
    end
end

always@(posedge clk_i, negedge rst_n_i)begin
    if(~rst_n_i)begin
        sig_ff <= 1'b0;
        cnt <= 3'b000;
    end
    else begin
        if(sig_ff) sig_ff <= 0;
        else if(&cnt) begin
            sig_ff <= 1;
        end
        else begin
            cnt <= cnt + 1;
        end
    end
end
endmodule
