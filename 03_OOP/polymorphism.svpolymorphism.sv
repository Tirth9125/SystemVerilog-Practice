// Code your design here
class parent;

    virtual function void display();
        $display("Parent class");
    endfunction

endclass


class child extends parent;

    function void display();
        $display("Child class");
    endfunction

endclass


module tb;

    parent p;
    child c;

    initial begin

        c = new();

        p = c;

        p.display();

    end

endmodule
