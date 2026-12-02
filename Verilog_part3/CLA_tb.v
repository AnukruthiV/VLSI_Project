`timescale 1ns/1ps

module CLA_tb;

reg [3:0] A,B;
reg Cin;

wire [3:0] S;
wire Cout;

reg [4:0] expected;

integer i,j,k;
integer errors;

CLA uut(A,B,Cin,S,Cout);

initial begin

    $dumpfile("CLA.vcd");
    $dumpvars(0,CLA_tb);

    errors = 0;

    for(i=0;i<16;i=i+1) begin
        for(j=0;j<16;j=j+1) begin
            for(k=0;k<2;k=k+1) begin

                A = i;
                B = j;
                Cin = k;

                expected = {1'b0,A} + {1'b0,B} + Cin;

                #10;

                if({Cout,S} !== expected) begin

                    $display("ERROR: A=%b B=%b Cin=%b Expected=%b Actual=%b",
                    A,B,Cin,expected,{Cout,S});

                    errors = errors + 1;

                end

            end
        end
    end

    $display("--------------------------------");

    $display("Total test cases = 512");
    $display("Errors = %d",errors);

    if(errors == 0)
        $display("SUCCESS: All test cases passed!");

    else
        $display("FAILED: Some test cases failed!");

    $finish;

end

endmodule
