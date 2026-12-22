// Code your design here
module task_function;

    int result;

    function int add(input int a, b);
        return a + b;
    endfunction

    task addition(input int a, b,
                  output int sum);
        sum = a + b;
    endtask

    initial begin

        result = add(10, 20);
        $display("Function result = %0d", result);

        addition(30, 40, result);
        $display("Task result = %0d", result);

    end

endmodule
