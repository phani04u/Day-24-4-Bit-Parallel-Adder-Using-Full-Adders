`timescale 1ns / 1ps
module paralle_adder(
    input [3:0] A,
    input [3:0] B,
    input C_IN,
    output [3:0] SUM,
    output  C_OUT
    );
wire C1,C2,C3;
 // FOE THE FIRST_ADDER
full_adder_ FA0 (
 .A(A[0]),
 .B(B[0]),
 .C_IN(C_IN),
 .SUM(SUM[0]),
 .C_OUT(C1)
 );  
 // FOR SECOND_ADDER
full_adder_ FA1 (
 .A(A[1]),
 .B(B[1]),
 .C_IN(C1),
 .SUM(SUM[1]),
 .C_OUT(C2)
 );   
//  FOR THIRD ADDER
full_adder_ FA2 (
 .A(A[2]),
 .B(B[2]),
 .C_IN(C2),
 .SUM(SUM[2]),
 .C_OUT(C3)
 );   
 // FOURTH_ADDER
full_adder_ FA3 (
 .A(A[3]),
 .B(B[3]),
 .C_IN(C3),
 .SUM(SUM[3]),
 .C_OUT(C_OUT)
 );       
endmodule
