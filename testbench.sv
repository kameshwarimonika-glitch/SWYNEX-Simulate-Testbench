
module logic_testbench;

reg reset, enable, input_a, input_b;
wire expected_output;
reg expected;

integer i;
integer pass_count;
integer fail_count;

reg [4:0] test_data [0:15];

logic_design uut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .expected_output(expected_output)
);

initial begin

    // 16 supplied test cases
    test_data[0]  = 5'b00000;
    test_data[1]  = 5'b00010;
    test_data[2]  = 5'b00100;
    test_data[3]  = 5'b00110;
    test_data[4]  = 5'b01000;
    test_data[5]  = 5'b01010;
    test_data[6]  = 5'b01100;
    test_data[7]  = 5'b01111;
    test_data[8]  = 5'b10000;
    test_data[9]  = 5'b10010;
    test_data[10] = 5'b10100;
    test_data[11] = 5'b10110;
    test_data[12] = 5'b11000;
    test_data[13] = 5'b11010;
    test_data[14] = 5'b11100;
    test_data[15] = 5'b11110;

    pass_count = 0;
    fail_count = 0;

    $display("CASE | RESET ENABLE A B | EXPECTED OBSERVED RESULT");

    for (i = 0; i < 16; i = i + 1) begin

        {reset, enable, input_a, input_b, expected}
            = test_data[i];

        #10;

        if (expected_output === expected) begin
            $display("T%02d | %b %b %b %b | %b %b PASS",
                i+1, reset, enable, input_a, input_b,
                expected, expected_output);
            pass_count = pass_count + 1;
        end
        else begin
            $display("T%02d | %b %b %b %b | %b %b FAIL",
                i+1, reset, enable, input_a, input_b,
                expected, expected_output);
            fail_count = fail_count + 1;
        end
    end

    $display("-------------------------------");
    $display("Total Passed: %0d", pass_count);
    $display("Total Failed: %0d", fail_count);

    // Additional validation 1: Normal input
    $display("ADDITIONAL VALIDATION");

    reset = 0;
    enable = 1;
    input_a = 1;
    input_b = 1;
    #10;

    $display("Normal Case: Expected=1, Observed=%b",
             expected_output);

    // Additional validation 2: Missing input
    reset = 0;
    enable = 1;
    input_a = 1;
    input_b = 1'bx;
    #10;

    $display("Missing Input: Expected=X, Observed=%b",
             expected_output);

    // Additional validation 3: Constraint violation
    reset = 1'bz;
    enable = 1;
    input_a = 1;
    input_b = 1;
    #10;

    $display("Constraint Violation: Reset=Z, Observed=%b",
             expected_output);

    $finish;
end

endmodule
