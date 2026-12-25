// Code your design here
module data_types;

    bit a;
    logic b;
    reg c;
    int d;

    initial begin
        a = 1'b1;
        b = 1'bx;
        c = 1'bz;
        d = 25;

        $display("bit = %b", a);
        $display("logic = %b", b);
        $display("reg = %b", c);
        $display("int = %0d", d);
    end

endmodule
