module SIMD(
    input [7:0]A,B,
    input Cin,SIMD,
    output [7:0]S,
    output Cout0,Cout1
);

wire Cin1;

CLA g1(A[3:0],B[3:0],Cin,S[3:0],Cout0);

assign Cin1 = Cout0 & (~SIMD);

CLA g2(A[7:4],B[7:4],Cin1,S[7:4],Cout1);

endmodule
