// Code your design here
class transaction;

    int data;

    function new(int d);
        data = d;
    endfunction

    function void display();
        $display("Data = %0d", data);
    endfunction

endclass


module tb;

    transaction tr;

    initial begin

        tr = new(10);
        tr.display();

    end

endmodule
