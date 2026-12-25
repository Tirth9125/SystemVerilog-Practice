// Code your design here
module advanced_arrays;

    int a[];
    int q[$];
    int b[int];

    initial begin

        // Dynamic array
        a = new[3];

        a[0] = 10;
        a[1] = 20;
        a[2] = 30;

        $display("Dynamic array = %p", a);

        // Queue
        q.push_back(10);
        q.push_back(20);
        q.push_front(5);

        $display("Queue = %p", q);

        // Associative array
        b[1] = 100;
        b[5] = 200;
        b[10] = 300;

        $display("Associative array = %p", b);

    end

endmodule
