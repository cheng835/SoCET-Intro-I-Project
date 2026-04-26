module test(o, x, y); //module name + the ports
    input x, y; //specify whether ports are inputs or outputs
    output o;
    wire or_wire, not_wire;

    or or1(or_wire, x, y);
    not not1(not_wire, x, y);
    and and1(o, or_wire, not_wire);
    
endmodule


    