`timescale 1ns / 1ps
module full_adder_(
    input A,
    input B,
    input C_IN,
    output SUM,
    output C_OUT
    );
    xor(SUM,A,B,C_IN);
    and(C_OUT,A,B,C_IN);
endmodule
