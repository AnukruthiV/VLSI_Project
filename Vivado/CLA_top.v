
module CLA_FPGA_TOP(
    input clk,
    input [8:0] sw,
    output [4:0] led
);

    wire [3:0] Sum;
    wire Cout;

    CLA uut (
        .clk(clk),
        .A(sw[3:0]),
        .B(sw[7:4]),
        .Cin(sw[8]),
        .Sum(Sum),
        .Cout(Cout)
    );

    assign led[3:0] = Sum;
    assign led[4] = Cout;

endmodule
