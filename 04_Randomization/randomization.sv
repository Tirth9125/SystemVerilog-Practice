// Code your design here
class transaction;

    rand int a;
    rand int b;

    constraint c1 {
        a inside {[1:20]};
        b inside {[1:20]};

        a % 2 == 0;
        b % 2 == 1;
    }

endclass


module tb;

    transaction tr;

    initial begin

        tr = new();

        repeat(5) begin

            if(tr.randomize())
                $display("Even = %0d, Odd = %0d",
                         tr.a, tr.b);
            else
                $display("Randomization failed");

        end

    end

endmodule
