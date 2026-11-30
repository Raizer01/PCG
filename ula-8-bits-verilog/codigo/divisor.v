module divisor(
    input [7:0] A, B,
    output reg [7:0] Y, REM,
    output reg div0
);

    reg [8:0] rp;
    integer i;

    always @(*) begin
        Y = 8'b0;
        REM = 8'b0;
        div0 = 1'b0;
        rp = 9'b0;

        if(B == 1'b0) begin
            div0 = 1'b1;
        end

        else begin
            for(i=7; i>=0; i=i-1) begin
                rp = {rp[7:0], A[i]};
                if(rp >= {1'b0, B}) begin
                    rp = rp - {1'b0, B};
                    Y[i] = 1'b1;
                end
            end
            REM = rp[7:0];
        end
    end

endmodule