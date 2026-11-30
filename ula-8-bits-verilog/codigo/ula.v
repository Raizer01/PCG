`include "comparador.v"
`include "somador_sub.v"
`include "multiplicador.v"
`include "divisor.v"

module ULA(
    input [7:0] A, B,
    input [3:0] op,
    output reg [7:0] Y, prod_hi, REM,
    output reg carry, borrow, mul_ovf, div0,
    output reg zero, invalido
);

    localparam OP_AND = 4'b0000,
               OP_NAND = 4'b0001,
               OP_OR = 4'b0010,
               OP_NOR = 4'b0011,
               OP_XOR = 4'b0100,
               OP_SUM = 4'b0101,
               OP_SUB = 4'b0110,
               OP_MUL = 4'b0111,
               OP_DIV = 4'b1000,
               OP_GE = 4'b1001,
               OP_LE = 4'b1010,
               OP_EQ = 4'b1011;

    wire [7:0] y_sum_sub, y_mul, hi_mul, y_div, r_div;
    wire c_sum, b_sub, ovf_mul, d0_div;
    wire eq, gt, lt, le, ge;

    wire sub_sel = (op == OP_SUB);

    somador_sub u_sum_sub(A, B, sub_sel, y_sum_sub, c_sum, b_sub);
    multiplicador u_mul(A, B, y_mul, hi_mul, ovf_mul);
    divisor u_div(A, B, y_div, r_div, d0_div);
    comparador u_comp(A, B, eq, gt, lt, ge, le);

    always @(*) begin

       Y = 8'd0;
       prod_hi = 8'd0;
       REM = 8'd0;
       carry = 1'b0;
       borrow = 1'b0;
       mul_ovf = 1'b0;
       div0 = 1'b0;
       invalido = 1'b0;
       zero = 1'b0;

       case(op)
            OP_AND: Y = A & B;
            OP_NAND: Y = ~(A & B);
            OP_OR: Y = A | B;
            OP_NOR: Y = ~(A | B);
            OP_XOR: Y = A ^ B;

            OP_SUM: begin
                Y = y_sum_sub;
                carry = c_sum;
            end

            OP_SUB: begin
                Y = y_sum_sub;
                borrow = b_sub;
            end

            OP_MUL: begin
                Y = y_mul;
                prod_hi = hi_mul;
                mul_ovf = ovf_mul;
            end

            OP_DIV: begin
                Y = y_div;
                REM = r_div;
                div0 = d0_div;
            end

            OP_GE: Y = {7'b0, ge};
            OP_LE: Y = {7'b0, le};
            OP_EQ: Y = {7'b0, eq};

            default: invalido = 1'b1;

       endcase

        if(Y == 8'd0 && !invalido && !div0) begin
            zero = 1'b1;
        end
    end



endmodule