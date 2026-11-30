module multiplicador(
    input [7:0] A, B,
    output reg [7:0] prod_lo, prod_hi,
    output reg mul_ovf
);

    reg [15:0] P;
    reg [15:0] parcial;
    integer i;

    always @(*) begin
        P = 16'd0;

        for(i=0; i<8; i=i+1) begin
            parcial = {8'b0, (A & {8{B[i]}})};
            P = P + (parcial << i);
        end

        prod_hi = P[15:8];
        prod_lo = P[7:0];
        mul_ovf = |prod_hi;

    end

endmodule