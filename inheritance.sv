// Code your design here
class parent;

    int a = 10;

    function void show_a();
        $display("a = %0d", a);
    endfunction

endclass


class child extends parent;

    int b = 20;

    function void show_b();
        $display("b = %0d", b);
    endfunction

endclass


module tb;

    child c;

    initial begin

        c = new();

        c.show_a();
        c.show_b();

    end

endmodule
