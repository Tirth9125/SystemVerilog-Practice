// Code your design here
module and_gate(
    input a,
    input b,
    output y
);

    assign y = a & b;

endmodule



// Code your testbench here
// or browse Examples
interface gate_if(input logic clk);

    logic a, b, y;

    clocking cb @(posedge clk);
        default input #1step output #0;
        output a, b;
        input y;
    endclocking

    modport TB(clocking cb);

endinterface


module tb;

    bit clk = 0;

    always #5 clk = ~clk;

    gate_if intf(clk);

    and_gate dut(
        .a(intf.a),
        .b(intf.b),
        .y(intf.y)
    );

    task stimulus(virtual gate_if.TB vif);

        @(vif.cb);
        vif.cb.a <= 0;
        vif.cb.b <= 1;

        @(vif.cb);
        $display("Output = %b", vif.cb.y);

        vif.cb.a <= 1;
        vif.cb.b <= 1;

        @(vif.cb);
        $display("Output = %b", vif.cb.y);

    endtask

    initial begin

        stimulus(intf);

        $finish;

    end

endmodule
