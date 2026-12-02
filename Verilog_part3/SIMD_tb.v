
`timescale 1ns/1ps

module SIMD_tb;

reg [7:0] A,B;
reg Cin,SIMD_MODE;

wire [7:0] S;
wire Cout0,Cout1;

integer errors;
integer i;

reg [8:0] expected;
reg [4:0] low_expected,high_expected;

SIMD uut(A,B,Cin,SIMD_MODE,S,Cout0,Cout1);


task check_case;

input [7:0] a_in,b_in;
input cin_in,mode_in;

begin

    A = a_in;
    B = b_in;
    Cin = cin_in;
    SIMD_MODE = mode_in;

    #10;

    if(mode_in == 0) begin

        expected = {1'b0,a_in} + {1'b0,b_in} + cin_in;

        low_expected = {1'b0,a_in[3:0]} +
                       {1'b0,b_in[3:0]} + cin_in;

        if({Cout1,S} !== expected ||
           Cout0 !== low_expected[4]) begin

            $display("ERROR in 8-bit mode: A=%h B=%h Cin=%b Expected=%h Actual=%h",
                     A,B,Cin,expected,{Cout1,S});

            errors = errors + 1;

        end

    end

    else begin

        low_expected = {1'b0,a_in[3:0]} +
                       {1'b0,b_in[3:0]} + cin_in;

        high_expected = {1'b0,a_in[7:4]} +
                        {1'b0,b_in[7:4]};

        if(S[3:0] !== low_expected[3:0] ||
           Cout0 !== low_expected[4] ||
           S[7:4] !== high_expected[3:0] ||
           Cout1 !== high_expected[4]) begin

            $display("ERROR in Dual 4-bit mode: A=%h B=%h Cin=%b",
                     A,B,Cin);

            errors = errors + 1;

        end

    end

end

endtask


initial begin

    $dumpfile("SIMD.vcd");
    $dumpvars(0,SIMD_tb);

    errors = 0;

    $display("Starting SIMD testing");

    // Test 1: All zeros
    check_case(8'h00,8'h00,0,0);
    check_case(8'h00,8'h00,0,1);

    // Test 2: All ones
    check_case(8'hFF,8'hFF,0,0);
    check_case(8'hFF,8'hFF,0,1);

    // Test 3: Lower nibble carry generation
    check_case(8'h0F,8'h01,0,0);
    check_case(8'h0F,8'h01,0,1);

    // Test 4: Carry input = 1
    check_case(8'h0F,8'h00,1,0);
    check_case(8'h0F,8'h00,1,1);

    // Test 5: Upper nibble carry generation
    check_case(8'hF0,8'h10,0,0);
    check_case(8'hF0,8'h10,0,1);

    // Test 6: Both nibbles generate carries
    check_case(8'hFF,8'h01,0,0);
    check_case(8'hFF,8'h01,0,1);

    // Test 7: Different values in both nibbles
    check_case(8'h35,8'h22,0,0);
    check_case(8'h35,8'h22,0,1);

    // Test 8: Maximum carry propagation
    check_case(8'hFF,8'h00,1,0);
    check_case(8'hFF,8'h00,1,1);

    // Test 9: Alternating bit patterns
    check_case(8'hAA,8'h55,0,0);
    check_case(8'hAA,8'h55,0,1);

    // Test 10: Random test cases
    for(i=0;i<20;i=i+1) begin

        check_case($random,$random,0,0);
        check_case($random,$random,1,0);
        check_case($random,$random,0,1);
        check_case($random,$random,1,1);

    end

    $display("--------------------------------");
    $display("Total test cases = 98");
    $display("Errors = %d",errors);

    if(errors == 0)
        $display("SUCCESS: All test cases passed!");

    else
        $display("FAILED: Some test cases failed!");

    $finish;

end

endmodule
