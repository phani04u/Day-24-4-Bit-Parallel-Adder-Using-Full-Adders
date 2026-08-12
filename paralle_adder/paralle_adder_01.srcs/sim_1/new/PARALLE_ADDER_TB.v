`timescale 1ns / 1ps
module PARALLE_ADDER_TB;
reg [3:0] A;
reg [3:0] B;
reg C_IN;
wire [3:0] SUM;
wire C_OUT;
paralle_adder DUT(
.A(A),
.B(B),
.C_IN(C_IN),
.SUM(SUM),
.C_OUT(C_OUT)
);
initial begin 
 A = 4'b0000; B = 4'b0001; C_IN = 0; #10;
 A = 4'b0001; B = 4'b0101; C_IN = 0; #10;
 A = 4'b0110; B = 4'b0111; C_IN = 0; #10;
 A = 4'b0100; B = 4'b1011; C_IN = 0; #10;
 $finish;
 end    
endmodule





