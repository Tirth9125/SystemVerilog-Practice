// Code your design here
module tb;

    initial begin

        $display("fork join");

        fork
            #10 $display("Task 1 at %0t", $time);
            #20 $display("Task 2 at %0t", $time);
        join

        $display("Both tasks completed");


        $display("fork join_any");

        fork
            #10 $display("Task 3 at %0t", $time);
            #20 $display("Task 4 at %0t", $time);
        join_any

        $display("One task completed");

        wait fork;


        $display("fork join_none");

        fork
            #10 $display("Task 5 at %0t", $time);
            #20 $display("Task 6 at %0t", $time);
        join_none

        $display("Main process continues");

        wait fork;

        $finish;

    end

endmodule
