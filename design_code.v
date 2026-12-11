module half_adder_subtractor (
    input  wire a, b,
    output wire sum, carry,
    output wire diff, borrow
);

    assign sum        = a ^ b;
    assign carry      = a & b;
    assign diff       = a ^ b;
    assign borrow     = (~a) & b;

endmodule
