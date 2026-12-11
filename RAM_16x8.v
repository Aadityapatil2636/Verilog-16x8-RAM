`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.12.2026 15:50:55
// Design Name: 
// Module Name: RAM_16x8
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


module RAM_16x8(
    input CLK, rst, wr_enable,
    input [3:0] wr_address,
    input [3:0] re_address,
    input [7:0] data_in,
    output reg [7:0] data_out
);

    reg [7:0] mem [15:0];

    integer i;

    always @(posedge CLK or posedge rst) begin
        if(rst) begin
            for(i = 0; i < 16; i = i + 1) begin
                mem[i] <= 8'b00000000;
            end
        end
        else begin
            if(wr_enable) begin
                mem[wr_address] <= data_in;
            end
            
            else begin
                data_out <= mem[re_address];
            end
        end    
    end

endmodule
