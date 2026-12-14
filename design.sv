module logic_design(
    input reset,
    input enable,
    input input_a,
    input input_b,
    output expected_output
);

assign expected_output = (~reset) & enable & input_a & input_b;

endmodule
