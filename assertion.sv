// Code your design here
module dff(
    input clk,
    input rst,
    input d,
    output reg q
);

    always @(posedge clk) begin

        if(rst)
            q <= 0;
        else
            q <= d;

    end

endmodule


// Code your testbench here
// or browse Examples
module tb;

    bit clk = 0;
    bit rst;
    bit d;
    wire q;

    dff dut(clk, rst, d, q);

    always #5 clk = ~clk;

    property check_dff;

        @(posedge clk)
        disable iff(rst)
        1'b1 |=> (q == $past(d));

    endproperty

    assert property(check_dff)
        $display("Assertion passed at %0t", $time);
    else
        $error("Assertion failed at %0t", $time);

    initial begin

        rst = 1;
        d = 0;

        #10 rst = 0;
            d = 1;

        #10 d = 0;
        #10 d = 1;
        #10 d = 0;

        #20 $finish;

    end

endmodule
