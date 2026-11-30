module comparador(
    input [7:0] A, B,
    output reg eq, gt, lt, ge, le
);
    always @(*) begin
        eq = ~|(A ^ B);
        gt = (A > B);
        lt = (A < B);
        ge = gt | eq;
        le = lt | eq;
    end
endmodule