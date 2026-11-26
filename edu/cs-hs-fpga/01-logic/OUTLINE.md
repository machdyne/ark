# Outline: Logic

Part `01-logic` of `cs-hs-fpga`, Digital Logic and FPGAs: 5 units, 30
lessons. This file has no number, so learn ignores it. Each lesson has
exactly the file name, objective and keywords below; the keywords are
the terms the lesson teaches, each defined in bold in the step where it
first appears. No standard codes exist for this course: no `(standards
...)` anywhere.

The course `needs` nothing, so this part starts from zero: it teaches
"voltage", "bit" and binary numbers itself, at the level of "high and
low".

## Figures

Figure procedures for this part are in `lib/fp1.scm`, every name
starting with `fp1-` (at most 10 KB). Part 2 may call them too (the lib
files are joined for every figure of the course), but should not change
them; they are:

- `(fp1-gate g x y)` -- a gate symbol, US distinctive shapes, 50 x 40
  units from (x, y), `g` one of `'not 'and 'or 'nand 'nor 'xor 'xnor`;
  inputs at y+10 and y+30 (NOT: y+20), output at y+20; returns the x
  of its output. `(fp1-ix g x)`: the x where an input wire ends.
- `(fp1-out g a b)` -- a gate's output for bits a and b.
- `(fp1-wire x0 y0 x1 y1 v)` -- a wire, thick when v is 1, thin when 0;
  `(fp1-lamp x y v)` a lamp, filled when v is 1; wires join only at a
  `(dot x y)`.
- `(fp1-table x y heads rows hi)` -- a truth table as text, the row
  number `hi` framed (-1 for none).
- `(fp1-wave x y w h levels name)` -- a timing diagram row: `levels` a
  list of 0, 1 (or `'u` for unknown), each slot w units wide.
  `(fp1-clock n)` the levels of a clock of n cycles, 4 slots a cycle
  (0 0 1 1: the rising edge at slot 2, 6, 10 ...); `(fp1-dff d q0)` the
  Q of a D flip-flop for the D levels d (it takes D just before each
  rising edge), starting at q0.
- `(fp1-state x y r name on)` -- a state circle, a double ring when it
  is the present state; `(fp1-link x0 y0 x1 y1 r bend label)` an arrow
  between two states; `(fp1-loop x y r label)` an arrow from a state
  to itself.
- `(fp1-seg7 x y s segs)` -- a 7-segment digit, the segments in the
  string `segs` ("abcdefg") lit; `(fp1-digit-segs n)` the segments of
  digit n, 0-9.
- `(fp1-bin n d)` -- n as d binary digits; `(fp1-bit n i)` bit i of n.
- `(fp1-box x y w h label)` -- a block with its name.

Built-in procedures that suit the part: `label`, `caption`, `text`,
`toggle`, `slider`, `choice`, `(seconds)` for a clock that runs.

## Words

- Grade 9-10 words: sentences of 25 words or fewer, "you", present
  tense, numbers as digits, US spelling.
- Everyday words used as plain English, not as terms: input, output,
  wire, signal, pin, circuit, chip, switch, time, lamp. **Part 2: do not
  put these in your keywords unbracketed** (write `"wire (in Verilog)"`,
  `"module (in Verilog)"`), or terms.py flags every use here.
- Words this part does not use, because part 2 teaches them: FPGA,
  LUT, look-up table, Verilog, HDL, module, synthesis, routing,
  bitstream, block RAM, testbench, simulation, blocking, non-blocking,
  `assign`, `always`, `reg`, latch, clock enable, synchronous reset,
  hexadecimal, driver.
- Terms this part teaches that part 2 may use freely (all listed
  below): voltage, bit, logic level, logic gate, truth table, the six
  gates, Boolean expression, De Morgan's laws, universal gate, sum of
  products, binary number, MSB, LSB, half adder, full adder, carry,
  ripple-carry adder, carry chain, combinational circuit, multiplexer, select input,
  decoder, seven-segment display, propagation delay, critical path,
  clock signal, clock cycle, rising edge, falling edge, timing
  diagram, sequential circuit, flip-flop, D flip-flop, setup time,
  hold time, register, enable, reset, counter, shift register, serial,
  parallel, state, state machine, transition, state diagram, state
  table, next state, state encoding, state register, next-state
  logic, Moore machine, delay (of a gate), glitch.
- Notation: AND as `A · B` (or `AB`), OR as `A + B`, NOT as `A'`
  (said "A prime" or "not A"); written in `code` in the words.

## 01-gates/ -- Bits and gates

Read high and low signals as bits and say what each basic gate outputs.

1. `01-high-and-low.md` -- Read a wire's voltage as a bit: high is 1 and low is 0.  
   Keywords: "voltage", "bit", "digital (signal)", "logic level".
2. `02-not-and-or.md` -- Say what NOT, AND and OR gates output for any inputs, and read their truth tables.  
   Keywords: "logic gate", "truth table", "NOT gate", "inverter", "AND gate", "OR gate".
3. `03-nand-nor-xor.md` -- Say what NAND, NOR, XOR and XNOR gates output and recognize their symbols.  
   Keywords: "NAND gate", "NOR gate", "XOR gate", "XNOR gate", "bubble (on a gate)".
4. `04-truth-tables.md` -- Write the full truth table of a gate or circuit with 2 or 3 inputs, rows in counting order.  
   Keywords: (none new).
5. `05-gate-circuits.md` -- Find the output of a circuit of 2-3 gates for given inputs, following the wires.  
   Keywords: "logic circuit", "junction (of wires)".

## 02-boolean/ -- Boolean algebra

Write circuits as Boolean expressions, simplify them with a few laws, and build any of them from NAND gates.

1. `01-expressions.md` -- Write a circuit as a Boolean expression and draw the circuit of an expression.  
   Keywords: "Boolean algebra", "Boolean expression", "complement (of a variable)".
2. `02-evaluating.md` -- Evaluate a Boolean expression for given inputs, NOT first, then AND, then OR, and make its truth table.  
   Keywords: "precedence (of operators)".
3. `03-laws.md` -- Use the basic laws (with 0 and 1, idempotent, complement, double complement, commutative, distributive) to rewrite expressions.  
   Keywords: "law (of Boolean algebra)", "equivalent (expressions)".
4. `04-de-morgan.md` -- Use De Morgan's laws to rewrite a NOT of an AND or of an OR.  
   Keywords: "De Morgan's laws".
5. `05-simplifying.md` -- Simplify an expression with the laws and check the result with a truth table.  
   Keywords: "simplify (an expression)", "absorption (law)".
6. `06-sum-of-products.md` -- Write an expression from a truth table as a sum of products, and draw it as AND gates into an OR.  
   Keywords: "sum of products", "product term".
7. `07-nand-universal.md` -- Build NOT, AND and OR from NAND gates alone, and say why NAND is called universal.  
   Keywords: "universal gate".

## 03-combinational/ -- Circuits that compute

Build adders, multiplexers and decoders from gates, and say why outputs take time to settle.

1. `01-binary-numbers.md` -- Read and write 4-bit binary numbers and add them by hand with carries.  
   Keywords: "binary number", "most significant bit", "MSB", "least significant bit", "LSB", "carry (in adding)".
2. `02-half-adder.md` -- Build a half adder from an XOR and an AND gate and give its sum and carry.  
   Keywords: "combinational circuit", "half adder", "sum bit".
3. `03-full-adder.md` -- Give the sum and carry out of a full adder for any three input bits.  
   Keywords: "full adder", "carry in", "carry out".
4. `04-ripple-adder.md` -- Trace a 4-bit ripple-carry adder and say when its result is too big for 4 bits.  
   Keywords: "ripple-carry adder", "carry chain", "overflow (of an adder)".
5. `05-multiplexer.md` -- Say which input a 2-to-1 or 4-to-1 multiplexer passes for a given select value.  
   Keywords: "multiplexer", "mux", "select input".
6. `06-decoder.md` -- Say which output of a 2-to-4 decoder is 1 for each input, and build it from gates.  
   Keywords: "decoder", "one-hot".
7. `07-seven-segment.md` -- Say which segments a 7-segment decoder lights for a digit, and write a segment's truth table.  
   Keywords: "seven-segment display", "segment (of a display)".
8. `08-propagation-delay.md` -- Find how long a circuit takes to settle from its gate delays and its longest path.  
   Keywords: "delay (of a gate)", "propagation delay", "critical path", "glitch".

## 04-sequential/ -- Flip-flops and registers

Store bits in flip-flops on the clock edge, and build registers, counters and shift registers from them.

1. `01-clock.md` -- Read a clock signal in a timing diagram: cycles, rising and falling edges, frequency.  
   Keywords: "clock signal", "clock cycle", "rising edge", "falling edge", "timing diagram", "frequency", "hertz".
2. `02-d-flip-flop.md` -- Say what a D flip-flop's output is after each rising clock edge, from a timing diagram.  
   Keywords: "sequential circuit", "flip-flop", "D flip-flop".
3. `03-setup-time.md` -- Say why D must be steady for a short time before the clock edge, and find the fastest safe clock.  
   Keywords: "setup time", "hold time".
4. `04-registers.md` -- Say what a register with enable and reset holds after each clock edge.  
   Keywords: "register", "enable (input)", "reset (input)".
5. `05-counters.md` -- Build a counter from a register and an adder, and give its value after n clock edges.  
   Keywords: "counter", "wrap around".
6. `06-shift-registers.md` -- Give the contents of a shift register after each clock edge, and use one to turn serial data into parallel.  
   Keywords: "shift register", "serial (data)", "parallel (data)".

## 05-state-machines/ -- State machines

Describe a machine that steps through states as a state diagram and a state table, and build one from a register and gates.

1. `01-states.md` -- Follow a state diagram: find the next state from the present state and the inputs.  
   Keywords: "state (of a machine)", "state machine", "transition (between states)", "state diagram", "next state".
2. `02-state-tables.md` -- Write a state diagram as a state table, and say how a register and gates make it run.  
   Keywords: "state table", "state encoding", "state register", "next-state logic", "Moore machine".
3. `03-traffic-light.md` -- Design a traffic-light controller as states with a timer, and trace it cycle by cycle.  
   Keywords: (none new).
4. `04-vending-machine.md` -- Design a vending machine's states for coins and trace it for a sequence of coins.  
   Keywords: (none new).
