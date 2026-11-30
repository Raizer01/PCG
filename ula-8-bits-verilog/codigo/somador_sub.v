module somador_sub(
    input [7:0] A, B,
    input sub,
    output reg [7:0] Y,
    output reg carry, borrow
);

    reg [7:0] Bx;
    reg [8:0] c;
    integer i;

    always @(*) begin

        if(sub)begin
            Bx = ~B;
        end

        else begin
            Bx = B;
        end

        c[0] = sub;

        for(i=0; i<8; i=i+1)begin
            Y[i] = A[i] ^ Bx[i] ^ c[i];
            c[i+1] = (A[i] & Bx[i]) | (c[i] & (A[i] ^ Bx[i]));
        end

        carry = ~sub & c[8];
        borrow = sub & ~c[8];
    end

endmodule