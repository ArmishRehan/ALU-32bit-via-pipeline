`timescale 1ns / 1ps

module alu_32_tb;

    reg clk;
    reg reset;
    reg [31:0] a;
    reg [31:0] b;
    reg [2:0] sel;

    wire [31:0] result;

    alu_32 dut (
        .clk(clk),
        .reset(reset), 
        .a(a),
        .b(b),
        .sel(sel), 
        .result(result)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        a = 0; b = 0; sel = 0;
        
        #10 reset = 0;

        #10 a = 10; b = 5;  sel = 3'b000; // ADD
        #10 a = 10; b = 5;  sel = 3'b001; // SUB
        #10 a = 8;  b = 2;  sel = 3'b010; // AND
        #10 a = 8;  b = 1;  sel = 3'b011; // OR
        #10 a = 8;  b = 3;  sel = 3'b100; // XOR
        #10 a = 10;         sel = 3'b101; // NOT
        #10 a = 1;          sel = 3'b110; // Shift Left
        #10 a = 2;          sel = 3'b111; // Shift Right

        #20 $finish; 
    end

endmodule