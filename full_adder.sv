module full_adder(
    input logic [1:0] a,
    input logic [1:0] b,
    input logic [1:0] cin,
    output logic [1:0] s,
    output logic [1:0] cout
);

    assign s = (a ^ b) ^ cin;
    assign cout = (a & b) | (cin & (a ^ b));

endmodule
//dataflow modeling

/*
Logical Operators
&& and
|| or
!  not 

Bitwise Operators
& AND
| OR
~ NOT
^ XOR
*/