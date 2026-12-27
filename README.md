# SWYNEX VLSI Internship - Task 2: Write Verilog

## Project
A small synthesizable combinational digital controller based on the supplied fictional/synthetic practice dataset.

## Input files
- `input/practice-data.csv`: original 16-row practice dataset.
- `input/data-dictionary.csv`: definitions of the six dataset fields.
- `input/validation-template-original.csv`: untouched original validation template.

## Logic derived from the supplied dataset
The output is 1 only when reset=0, enable=1, input_a=1, and input_b=1. For all other supplied binary combinations, output is 0.

Boolean expression: `output_y = (~reset) & enable & input_a & input_b`

## Files
- `src/digital_controller.v`: synthesizable Verilog design.
- `sim/tb_digital_controller.v`: simulation testbench. It checks all 16 supplied rows and two additional simulation-only invalid-input cases.
- `results/`: save simulator console output and screenshots here.

## Tools
Use Icarus Verilog (`iverilog`) and its runtime (`vvp`) for simulation. A waveform viewer such as GTKWave is optional. These tools run locally; no production system or real account is accessed.

## Run on Windows
Open Command Prompt in this project folder and run:

```bat
iverilog -o results\controller_test.vvp src\digital_controller.v sim\tb_digital_controller.v
vvp results\controller_test.vvp
```

The console should show PASS for T01-T16, MISSING_INPUT, and CONSTRAINT_VIOLATION, followed by `RESULT: ALL TESTS PASSED`.

## Assumptions
1. `reset` is active-high: when reset=1, output is forced low.
2. All normal functional inputs are single-bit binary values (0 or 1).
3. `enable`, `input_a`, and `input_b` must all be 1 for output to become 1 while reset=0.
4. `case_id` is a dataset label, not a hardware input.
5. The preceding Task 1 output was not included in the files provided for this task. Therefore, this baseline was reconstructed from the supplied Task 2 practice dataset, as permitted by the Learning Guide.
6. `x` and `z` are used only in simulation to represent unknown/missing or invalid input conditions. They are not normal physical logic levels and are not part of the synthesizable design specification.

## Validation
The testbench checks all 16 supplied dataset rows. It also checks an unknown input (`x`) and a high-impedance/invalid input (`z`). Save the actual simulator output as evidence. Do not report a test as passed unless the simulator output confirms it.

## Limitations
This is a small simulated combinational logic exercise, not a complete real-world controller. No clock, sequential state, physical hardware, timing analysis, FPGA implementation, or ASIC synthesis is included because these were not specified in the supplied brief.
