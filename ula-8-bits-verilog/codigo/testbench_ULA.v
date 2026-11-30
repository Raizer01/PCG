`timescale 1ns/1ns
`include "ula.v"

module tb_ULA;

    reg [7:0] A, B;
    reg [3:0] op;
    wire [7:0] Y, prod_hi, REM;
    wire carry, borrow, mul_ovf, div0, zero, invalido;

    localparam OP_AND  = 4'b0000,
               OP_NAND = 4'b0001,
               OP_OR   = 4'b0010,
               OP_NOR  = 4'b0011,
               OP_XOR  = 4'b0100,
               OP_SUM  = 4'b0101,
               OP_SUB  = 4'b0110,
               OP_MUL  = 4'b0111,
               OP_DIV  = 4'b1000,
               OP_GE   = 4'b1001,
               OP_LE   = 4'b1010,
               OP_EQ   = 4'b1011;

    ULA uud_ula(A, B, op, Y, prod_hi, REM, carry, borrow, mul_ovf, div0, zero, invalido);

    initial begin

        $dumpfile("tb_ULA.vcd");
        $dumpvars(0, tb_ULA);


        // AND
        op = OP_AND; A = 240; B = 170; #10;
        
        // NOR (resultado zero)
        op = OP_NOR; A = 240; B = 15; #10;
        
        // ADD: 250 + 10 -> Y=4, carry=1
        op = OP_SUM; A = 250; B = 10; #10;
        
        // SUB: 5 - 9 -> Y=252, borrow=1
        op = OP_SUB; A = 5; B = 9; #10;
        
        // SUB: 155 - 110 -> Y=45
        op = OP_SUB; A = 155; B = 110; #10;
        
        // MUL: 16 x 16 -> Y=0, prod_hi=1, mul_ovf=1, zero=1
        op = OP_MUL; A = 16; B = 16; #10;
        
        // MUL: 255 x 255 -> Y=1, prod_hi=254
        op = OP_MUL; A = 255; B = 255; #10;
        
        // DIV: 200 / 13 -> Y=15, REM=5
        op = OP_DIV; A = 200; B = 13; #10;
        
        // DIV: 200 / 0 -> div0=1, zero=0
        op = OP_DIV; A = 200; B = 0; #10;
        
        // GE: 0 >= 255 -> Y=0
        op = OP_GE; A = 0; B = 255; #10;
        
        // LE: 3 <= 10 -> Y=1
        op = OP_LE; A = 3; B = 10; #10;
        
        // EQ: 7 == 7 -> Y=1
        op = OP_EQ; A = 7; B = 7; #10;
        
        // Reservado: invalido=1, zero=0
        op = 4'b1100; A = 10; B = 20; #10;

        $finish;

    end
endmodule