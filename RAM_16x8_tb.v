`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.12.2026 16:11:00
// Design Name: 
// Module Name: RAM_16x8_tb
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



`timescale 1ns / 1ps

module RAM_16x8_tb();

    reg CLK, rst, wr_enable;
    reg [3:0] wr_address;
    reg [3:0] re_address;
    reg [7:0] data_in;

    wire [7:0] data_out;

    RAM_16x8 uut (
        .CLK(CLK),
        .rst(rst),
        .wr_enable(wr_enable),
        .wr_address(wr_address),
        .re_address(re_address),
        .data_in(data_in),
        .data_out(data_out)
    );

    
    initial begin
        CLK = 0;
        forever #5 CLK = ~CLK;
    end

    
    initial begin

        rst = 1;
        wr_enable = 0;
        wr_address = 0;
        re_address = 0;
        data_in = 0;

        #10;
        rst = 0;

        
        @(negedge CLK);
        wr_enable = 1;
        wr_address = 4;
        data_in = 5;

        
        @(negedge CLK);
        wr_address = 5;
        data_in = 10;

        
        @(negedge CLK);
        wr_enable = 0;
        re_address = 4;

        @(posedge CLK);
        #1;
        $display("Data at address 4 = %d", data_out);

        
        @(negedge CLK);
        re_address = 5;

        @(posedge CLK);
        #1;
        $display("Data at address 5 = %d", data_out);

        #10;
        $finish;

    end

endmodule
