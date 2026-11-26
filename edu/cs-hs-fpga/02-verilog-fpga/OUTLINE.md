# Outline: Verilog and FPGAs

Part `02-verilog-fpga` of `cs-hs-fpga`, Digital Logic and FPGAs (high school, ages 14+): 6 units, 30 lessons. This file has no number, so learn ignores it. Each lesson has exactly the file name and objective below; the keywords are the terms it teaches, each defined in bold in the step where it first appears. The course has no standard codes (the map says "--"): no `(standards ...)` anywhere.

## Figures

Own procedures go in `lib/fp2.scm` only, every name starting with `fp2-`, at most 10 KB. Do not use part 1's `fp1-` procedures.

- `fp2-box`, `fp2-box-on` -- a labelled box (a module, a stage, a block of the chip), plain or picked out
- `fp2-lut` -- a LUT as a little table of inputs and output, one row picked out
- `fp2-wave` -- a timing diagram trace from a list of 0s and 1s, one value a half clock period, drawn truthfully (a flip-flop's output changes only at a rising edge)
- `fp2-led` -- an LED, lit or dark
- `fp2-bits` -- a row of bit boxes with their index above
- `fp2-state` -- a state as a circle with its name, for state diagrams
- `fp2-module`, `fp2-table`, `fp2-seg7`, `fp2-clock`, `fp2-dffq`, `fp2-edges`, `fp2-bin`, `fp2-bit` -- a module with its ports, a table as text, a 7-segment digit, a clock's levels, a D flip-flop's Q, rising-edge marks, bits as text

Built-in procedures that suit this part: `label`, `caption`, `graph`/`plot` (rarely), `bar-chart` (rarely). Truth tables are Markdown tables or text in figures.

## Words

- Terms from part 1 used freely (from 01-logic/OUTLINE.md): voltage, bit, logic level, logic gate, truth table, the gates, Boolean expression, De Morgan's laws, sum of products, binary number, MSB, LSB, half adder, full adder, carry, carry in, carry out, ripple-carry adder, overflow, combinational circuit, multiplexer, mux, select input, decoder, one-hot, seven-segment display, segment, propagation delay, critical path, clock signal, clock cycle, rising edge, falling edge, timing diagram, frequency, hertz, sequential circuit, flip-flop, D flip-flop, setup time, register, enable, reset, counter, wrap around, shift register, serial, parallel, state, state machine, transition, state diagram, state table, next state, state encoding, Moore machine. Part 1's everyday words (input, output, wire, signal, pin, circuit, chip) are never unbracketed keywords here.
- Verilog keywords are written as code (`wire`, `reg`, `assign`). Everyday words used as terms get a bracketed note in keywords: "module (Verilog)", "port (Verilog)".
- Do not say "testbench" before 03-always/05, "parameter" before 04-clocked/05, "non-blocking" or "blocking" before 04-clocked/01-02, "synthesis" before 01-fpga/05, "LUT" before 01-fpga/02, "bitstream" before 01-fpga/04.
- Every Verilog example is plain Verilog-2001 (no SystemVerilog), with no declarations inside `begin ... end`, one driver per signal, and was simulated with iverilog.
- High-school words: sentences of 25 words or fewer, "you", present tense, numbers as digits, US spelling.

## 01-fpga/ -- What an FPGA is

Say what is inside an FPGA and how a design gets into it.

1. `01-fpga.md` -- Say what an FPGA is: logic blocks and routing that a configuration sets to be a circuit.  
   Keywords: "FPGA", "logic block (FPGA)", "routing (FPGA)".
2. `02-luts.md` -- Fill in a LUT's table so that it acts as a given gate, and say why one 4-input LUT can be any function of 4 inputs.  
   Keywords: "look-up table", "LUT".
3. `03-inside.md` -- Name the other parts of an FPGA: flip-flops beside the LUTs, IO pins, block RAM, carry chains.  
   Keywords: "logic cell (FPGA)", "IO pin (FPGA)", "block RAM", "carry chain".
4. `04-bitstream.md` -- Say what a bitstream is, where it is kept, and why the FPGA loads it at power-on.  
   Keywords: "configuration memory", "bitstream", "configuration flash", "gateware".
5. `05-hdl.md` -- Say why circuits are described in a hardware description language, and what simulation and synthesis do with the description.  
   Keywords: "hardware description language", "Verilog", "simulation (of a circuit)", "synthesis".

## 02-verilog/ -- Modules and wires

Describe combinational circuits in Verilog with modules, wires, `assign` and instances.

1. `01-modules.md` -- Read a module's header: its name and its input and output ports.  
   Keywords: "module (Verilog)", "port (Verilog)", "comment (Verilog)".
2. `02-assign.md` -- Write a gate as an `assign` with Verilog's bitwise operators, and say that it holds all the time.  
   Keywords: "continuous assignment", "bitwise operator".
3. `03-vectors.md` -- Use vectors, bit selects, sized constants and concatenation.  
   Keywords: "vector (Verilog)", "bit select", "sized constant", "hexadecimal", "concatenation".
4. `04-conditional.md` -- Write a multiplexer with the conditional operator and compare values with `==`.  
   Keywords: "conditional operator".
5. `05-instances.md` -- Build a full adder from two half-adder instances, connecting ports by name.  
   Keywords: "instance (Verilog)", "hierarchy (of modules)", "top module".

## 03-always/ -- Always blocks

Describe combinational logic with `always @(*)`, `if` and `case`, and check it with a testbench.

1. `01-always.md` -- Write combinational logic in an `always @(*)` block and say why its output is declared `reg`.  
   Keywords: "always block", "sensitivity list".
2. `02-if.md` -- Use `if` and `else` inside an always block to choose a value.  
   Keywords: (none new).
3. `03-case.md` -- Write a decoder and a 7-segment decoder with `case` and `default`.  
   Keywords: "case statement", "default (Verilog)".
4. `04-latches.md` -- Spot an output not set on every path, say why it makes a latch, and keep to one driver per signal.  
   Keywords: "latch", "driver (of a signal)", "multiple drivers".
5. `05-testbench.md` -- Read a short testbench that sets inputs, waits and prints outputs, and predict what it prints.  
   Keywords: "testbench", "initial block", "delay (Verilog)", "design under test".

## 04-clocked/ -- Clocked logic

Describe flip-flops, registers and counters with `always @(posedge clk)` and the right kind of assignment.

1. `01-posedge.md` -- Write a D flip-flop and a register with `always @(posedge clk)` and non-blocking assignment.  
   Keywords: "non-blocking assignment".
2. `02-blocking.md` -- Tell blocking from non-blocking assignment by what a two-register swap and a shift register do, and say when each is right.  
   Keywords: "blocking assignment".
3. `03-reset.md` -- Add a synchronous reset and a clock enable to a register.  
   Keywords: "synchronous reset", "clock enable".
4. `04-counter.md` -- Write a counter, predict its value after a number of clock edges, and say how it wraps.  
   Keywords: (none new).
5. `05-parameters.md` -- Give a module a parameter for its width and override it per instance.  
   Keywords: "parameter (Verilog)", "localparam".

## 05-circuits/ -- Part 1's circuits in Verilog

Write the adder, the shift register, two state machines and a blinking LED in Verilog, and simulate them.

1. `01-adder.md` -- Write a 4-bit adder two ways, as a ripple of full adders and as `+`, and predict its sum and carry.  
   Keywords: (none new).
2. `02-shift.md` -- Write a shift register and a pattern in it, and predict its contents after some clock edges.  
   Keywords: (none new).
3. `03-fsm.md` -- Write a traffic-light state machine with a state register, `localparam` state codes and a `case` for the next state.  
   Keywords: (none new; "state register" and "next-state logic" are part 1's words).
4. `04-fsm-inputs.md` -- Write a state machine that reacts to an input (a vending machine) and trace it through a sequence of inputs.  
   Keywords: (none new).
5. `05-blink.md` -- Blink an LED with a clock divider and work out the blink rate from the clock frequency and the counter's width.  
   Keywords: "clock divider".

## 06-zfpga/ -- Building with zfpga

Build a design on Zeitlos with zfpga (experimental), and say what each stage does.

1. `01-stages.md` -- Say what synthesis, placing, routing and packing do, and which file each writes.  
   Keywords: "zfpga", "netlist", "placement (FPGA)", "packing (FPGA)".
2. `02-build.md` -- Build the example blinky with `zfpga build ... -b <board>`, with a whole path, and know what it writes.  
   Keywords: "constraints file", "board profile (FPGA)".
3. `03-subset.md` -- Say which Verilog zfpga synth takes and which it refuses, and why a testbench is for the simulator only.  
   Keywords: (none new).
4. `04-reading.md` -- Predict the flip-flops a design needs and read zfpga's report of LUTs, flip-flops and carry cells.  
   Keywords: (none new).
5. `05-your-design.md` -- Change the blinky into your own design, build it, and choose a safe way to try it.  
   Keywords: (none new).
