`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Engineer: didlox1
// Create Date: 27.08.2025 17:30:29
// Design Name: tb template
// Module Name: tb
// Description: Testbench template for combinational logic and etc.
//////////////////////////////////////////////////////////////////////////////////


module tb();
reg clk, rst;
reg [3:0] a;
reg yexpected;
wire y;

reg [31:0] vectornum, errors;
reg [4:0] testvectors [1000:0];

XOR dut(.a(a), .y(y));

always #5 clk = ~clk;
initial begin
    $readmemb("xor4.tv", testvectors);
    clk = 1; rst = 0;
    vectornum = 0; errors = 0;
end

always @(posedge clk) begin
    #1 {a, yexpected} = testvectors[vectornum];
end

always @(negedge clk) begin
    if(~rst) begin
        if(y !== yexpected) begin
        $display("Error: inputs = %b", a);
        $display("Output: y = %b (expected y = %b)", y, yexpected);
        errors = errors + 1;
        end
        vectornum = vectornum + 1;
        if(testvectors[vectornum] === 5'bx) begin
            $display("%d tests completed with %d errors", vectornum, errors);
            $finish;
        end
    end
end
endmodule
