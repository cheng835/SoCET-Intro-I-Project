module eight_bit_adder(
    input logic [7:0] a,
    input logic [7:0] b,
    output logic [8:0] c
);
    logic [6:0] carries;
    genvar i;
    generate
        for (i = 0; i < 8; i++) begin : adder_stage
            if (i == 0) begin
                full_adder fa (
                    .a(a[0]),
                    .b(b[0]),
                    .cin(1'b0),
                    .s(c[0]),
                    .cout(carries[0])
                );
            end else if (i == 7) begin
                full_adder fa (
                    .a(a[7]),
                    .b(b[7]),
                    .cin(carries[6]),
                    .s(c[7]),
                    .cout(c[8])
                );
            end else begin
                full_adder fa (
                    .a(a[i]),
                    .b(b[i]),
                    .cin(carries[i-1]),
                    .s(c[i]),
                    .cout(carries[i])
                );
            end
        end
    endgenerate

endmodule