// Code your design here
module tb;

    mailbox #(int) mbx = new();

    int data;

    task generator();

        mbx.put(10);
        $display("Generator sent 10");

    endtask

    task driver();

        mbx.get(data);
        $display("Driver received %0d", data);

    endtask

    initial begin

        fork
            generator();
            driver();
        join

    end

endmodule
