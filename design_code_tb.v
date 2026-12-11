`timescale 1ns/1ps
module tb_half_circuits;
    reg a, b;
    wire sum, carry, diff, borrow;
    integer i;

    half_adder_subtractor dut (
        .a(a),
        .b(b),
        .sum(sum),
        .carry(carry),
        .diff(diff),
        .borrow(borrow)
    );
    initial begin
        repeat (2) begin
            for (i = 0; i < 4; i = i + 1) begin
                {a, b} = i[1:0];
                #10;

                if ({carry, sum} !== ({1'b0, a} + {1'b0, b}))
                    $display("ADDER FAIL: a=%b b=%b", a, b);

                if ({borrow, diff} !== ({1'b0, a} - {1'b0, b}))
                    $display("SUBTRACTOR FAIL: a=%b b=%b", a, b);
            end  // for
        end      // repeat

        $finish;
    end          // initial
endmodule        // tb_half_circuits
