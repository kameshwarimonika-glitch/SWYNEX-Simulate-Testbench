# SWYNEX VLSI Design Internship – Task 3

## Project Title
**Simulation of a Digital Controller Using Verilog Testbench**

## 1. Introduction
This project was completed as part of Task 3 of the SWYNEX VLSI Design Internship. The task focuses on simulating a Verilog testbench for a fictional digital controller.

The design accepts four input signals: reset, enable, input_a, and input_b. The simulation checks the controller's output for different input combinations and compares the observed output with the expected output.

The project uses practice data supplied for the assignment. It is a simulated learning exercise and does not represent a real-world production controller.

## 2. Objective
The main objectives are:

- To understand the purpose of a Verilog testbench.
- To simulate a digital logic design.
- To apply different input combinations.
- To compare expected and observed outputs.
- To identify whether each test case passes or fails.
- To validate normal, missing-input, and constraint-violation scenarios.
- To maintain screenshots and documentation as evidence.

## 3. Tools and Technologies Used

| Tool | Purpose |
|---|---|
| EDA Playground | Writing and simulating Verilog code |
| Icarus Verilog 12.0 | Verilog simulation |
| Notepad | Creating and editing source files |
| Microsoft Excel | Preparing validation results |
| GitHub | Storing and sharing project files |

## 4. Input Data Description

The supplied practice dataset contains 16 records and the following six fields:

| Field | Description |
|---|---|
| case_id | Identifies each test case |
| reset | Reset control input |
| enable | Enable control input |
| input_a | First logic input |
| input_b | Second logic input |
| expected_output | Expected controller output |

The original input files are preserved in the Input folder.

## 5. Design Specification

The digital controller uses the following Boolean expression:

**Output = NOT(reset) AND enable AND input_a AND input_b**

The output becomes HIGH when reset is LOW and all the other three inputs are HIGH. Otherwise, the output is LOW for valid binary inputs.

### Input and Output Signals

| Signal | Direction | Description |
|---|---|---|
| reset | Input | Reset control |
| enable | Input | Enables the logic operation |
| input_a | Input | First data input |
| input_b | Input | Second data input |
| expected_output | Output | Controller output |

## 6. Verilog Design Implementation

The design module was written in Verilog and saved as `design.sv`.

```verilog
module logic_design(
    input reset,
    input enable,
    input input_a,
    input input_b,
    output expected_output
);

assign expected_output = (~reset) & enable & input_a & input_b;

endmodule
```

The continuous assignment statement implements the Boolean expression and updates the output whenever an input changes.

## 7. Testbench Implementation

A testbench was created and saved as `testbench.sv`.

The testbench performs the following operations:

1. Declares the required input and output signals.
2. Instantiates the digital controller module.
3. Applies different input combinations.
4. Waits for the output to settle.
5. Compares the observed output with the expected value.
6. Displays PASS or FAIL for each comparison.
7. Maintains pass and fail counts.

A total of 16 test vectors were simulated in the main test sequence.

## 8. Simulation Environment

The simulation was carried out using EDA Playground with Icarus Verilog 12.0.

The design code was placed in the design editor, and the testbench code was placed in the testbench editor. The simulation was executed to observe the output values in the simulator log.

## 9. Validation and Test Cases

Three additional validation scenarios were considered.

### Test Case 1 – Normal Input

- Purpose: To verify the expected operation with valid binary inputs.
- Inputs: reset = 0, enable = 1, input_a = 1, input_b = 1.
- Expected output: 1.
- Observed output: 1.
- Result: PASS.

### Test Case 2 – Missing Input

- Purpose: To observe simulator behavior when an input is unknown.
- Test condition: input_b is assigned X.
- Expected observation: X.
- Observed output: X.
- Result: PASS for the documented X-propagation check.

### Test Case 3 – Constraint Violation

- Purpose: To observe the simulator response to a high-impedance input condition.
- Test condition: reset is assigned Z.
- Expected observation: X.
- Observed output: X.
- Result: PASS for the documented unknown-value behavior.

**Note:** X and Z are Verilog four-state simulation values. These two additional cases are simulator behavior checks, not valid binary operating conditions.

## 10. Validation Results

The additional validation cases were recorded in `validation-results.csv`.

| Test ID | Test Case | Expected | Observed | Result |
|---|---|---|---|---|
| T01 | Normal input | 1 | 1 | PASS |
| T02 | Missing input | X | X | PASS |
| T03 | Constraint violation | X | X | PASS |

The main testbench simulation also reported 16 passing test vectors.

## 11. Evidence and Screenshots

The Evidence folder contains the screenshots collected during the project.

- `Design_Code.png` – Verilog design module.
- `Testbench_Code.png` – Testbench source code.
- `Output_First_8.png` – Simulation results for the first eight test vectors.
- `Output_Last_8.png` – Simulation results for the remaining eight test vectors.
- `Normal_Case.png` – Normal input validation.
- `Missing_Input.png` – Missing-input simulation.
- `Constraint_Violation.png` – Constraint-violation simulation.

These screenshots provide supporting evidence of the design, testbench, and simulation results.

## 12. Project Folder Structure

```text
SWYNEX-Simulate-Testbench/
│
├── Input/
│   ├── practice-data.csv
│   ├── data-dictionary.csv
│   └── validation-template.csv
│
├── Testbench/
│   ├── design.sv
│   └── testbench.sv
│
├── Evidence/
│   ├── Design_Code.png
│   ├── Testbench_Code.png
│   ├── Output_First_8.png
│   ├── Output_Last_8.png
│   ├── Normal_Case.png
│   ├── Missing_Input.png
│   └── Constraint_Violation.png
│
└── Documentation/
    ├── validation-results.csv
    └── README.md
```

## 13. Assumptions

- The Boolean expression is interpreted according to the supplied practice specification.
- The design is treated as combinational logic.
- No clock signal or sequential behavior is specified in the supplied CSV fields.
- X and Z values are used only for simulator behavior checks.
- The practice dataset is used for educational validation.

## 14. Limitations

- This is a fictional digital controller simulation.
- No physical FPGA or hardware implementation was performed.
- Clock-based behavior is outside the scope of this design.
- The simulation results depend on the input values applied in the testbench.
- Unknown and high-impedance values do not represent normal binary operating conditions.

## 15. Conclusion

Task 3 of the SWYNEX VLSI Design Internship was completed by preparing a Verilog design module and testbench, executing the simulation using EDA Playground, and recording the results.

The main simulation reported 16 passing test vectors. Three additional validation scenarios were documented, including normal input, missing input, and constraint-violation behavior.

The source files, original practice data, validation results, and screenshots are organized into separate project folders for review.
