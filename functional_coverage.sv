// Code your design here
module mux_4x1(
    input a, b, c, d,
    input [1:0] sel,
    output reg y
);

    always @(*) begin

        case(sel)

            2'b00: y = a;
            2'b01: y = b;
            2'b10: y = c;
            2'b11: y = d;

            default: y = 0;

        endcase

    end

endmodule

// Code your testbench here
// or browse Examples
module tb;

    bit a, b, c, d;
    bit [1:0] sel;
    wire y;

    mux_4x1 dut(a, b, c, d, sel, y);

    covergroup cg;

        coverpoint sel {

            bins s0 = {2'b00};
            bins s1 = {2'b01};
            bins s2 = {2'b10};
            bins s3 = {2'b11};

        }

    endgroup

    cg cov;

    initial begin

        cov = new();

        a = 0;
        b = 1;
        c = 0;
        d = 1;

        for(int i = 0; i < 4; i++) begin

            sel = i;

            #10;

            cov.sample();

            $display("sel = %b, y = %b", sel, y);

        end

        $display("Coverage = %0.2f%%",
                 cov.get_inst_coverage());

        $finish;

    end

endmodule
