`timescale 1ns/1ps

module tb_digital_controller;
    reg reset;
    reg enable;
    reg input_a;
    reg input_b;
    wire output_y;
    integer errors;

    digital_controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    task check_case;
        input [8*24-1:0] case_name;
        input expected;
        begin
            #5;
            if (output_y !== expected) begin
                $display("FAIL: %0s | expected=%b observed=%b", case_name, expected, output_y);
                errors = errors + 1;
            end else begin
                $display("PASS: %0s | expected=%b observed=%b", case_name, expected, output_y);
            end
        end
    endtask

    initial begin
        errors = 0;
        $display("SWYNEX Task 2 - Digital Controller validation");

        // All 16 supplied practice-data.csv cases (T01-T16)
        reset=0; enable=0; input_a=0; input_b=0; check_case("T01", 1'b0);
        reset=0; enable=0; input_a=0; input_b=1; check_case("T02", 1'b0);
        reset=0; enable=0; input_a=1; input_b=0; check_case("T03", 1'b0);
        reset=0; enable=0; input_a=1; input_b=1; check_case("T04", 1'b0);
        reset=0; enable=1; input_a=0; input_b=0; check_case("T05", 1'b0);
        reset=0; enable=1; input_a=0; input_b=1; check_case("T06", 1'b0);
        reset=0; enable=1; input_a=1; input_b=0; check_case("T07", 1'b0);
        reset=0; enable=1; input_a=1; input_b=1; check_case("T08", 1'b1);
        reset=1; enable=0; input_a=0; input_b=0; check_case("T09", 1'b0);
        reset=1; enable=0; input_a=0; input_b=1; check_case("T10", 1'b0);
        reset=1; enable=0; input_a=1; input_b=0; check_case("T11", 1'b0);
        reset=1; enable=0; input_a=1; input_b=1; check_case("T12", 1'b0);
        reset=1; enable=1; input_a=0; input_b=0; check_case("T13", 1'b0);
        reset=1; enable=1; input_a=0; input_b=1; check_case("T14", 1'b0);
        reset=1; enable=1; input_a=1; input_b=0; check_case("T15", 1'b0);
        reset=1; enable=1; input_a=1; input_b=1; check_case("T16", 1'b0);

        // Additional required validation: missing/unknown input.
        reset=0; enable=1; input_a=1; input_b=1'bx;
        check_case("MISSING_INPUT", 1'bx);

        // Additional required validation: violates binary-input constraint (Z is not 0 or 1).
        reset=0; enable=1; input_a=1'bz; input_b=1;
        check_case("CONSTRAINT_VIOLATION", 1'bx);

        if (errors == 0)
            $display("RESULT: ALL TESTS PASSED");
        else
            $display("RESULT: %0d TEST(S) FAILED", errors);
        $finish;
    end
endmodule
