// Code your design here
module arrays;

    bit [3:0] a;
    int b[4];

    initial begin
        a = 4'b1010;

        b[0] = 10;
        b[1] = 20;
        b[2] = 30;
        b[3] = 40;

        $display("Packed array = %b", a);

        foreach(b[i])
            $display("b[%0d] = %0d", i, b[i]);
    end

endmodule
