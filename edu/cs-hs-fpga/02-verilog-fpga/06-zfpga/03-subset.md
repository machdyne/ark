# The Verilog zfpga reads

```lesson
(objective "Say which Verilog zfpga synth takes and which it refuses, and why a testbench is for the simulator only.")
(minutes 20)
```

zfpga reads Verilog-2001, the plain Verilog this course uses. It also
refuses some things, with the file and line, rather than build
something wrong.

Everything in this part's working designs is accepted: modules and
instances, parameters and `localparam`, `wire`, `reg` with starting values,
`assign`, `always @(*)` and `always @(posedge clk)`, `if`, `case`, and
the operators you have met, including `+`.

```sources
(source "docs/zfpga-formats.md, section 8.1")
```

```check
(choice
  (ask "Will zfpga synth take the counter with a parameter WIDTH from the lesson on parameters?")
  (right "Yes: parameters, instances and clocked blocks are all supported")
  (wrong "No: zfpga only takes a single module with no parameters"
    "An early version read only one module. The current one reads parameters, instances and many modules.")
  (hint "Is parameter on the list of what zfpga reads?"))
```

---

## What it refuses

Among the things zfpga refuses, with the file and line:

- `initial` blocks;
- latches, and two drivers on one bit;
- `x` in a number, and `/` or `%` on values that are not constant;
- `generate`, tasks, and the tristate value `z`.

The rule behind it: a wrong bitstream does not crash, it configures
the chip into a circuit nobody designed. A tool that refuses is
better than one that builds the wrong thing.

```sources
(source "docs/zfpga-formats.md, section 8.2; docs/zfpga.md, section 4.2")
```

```check
(choice
  (ask "A design sets led in two always blocks. What does zfpga do?")
  (right "It refuses it, naming the file and line")
  (wrong "It builds it and lets the last block win"
    "Two drivers on one bit are refused. zfpga would rather stop than build a circuit with two outputs fighting.")
  (hint "Is a signal with two drivers on the refused list?"))
```

---

## Testbenches stay in the simulator

A testbench runs its steps in an `initial` block, with delays and
`$display`, which cannot become hardware. zfpga refuses `initial`, so a testbench is
never built: you check a design in a simulator, then build the design
alone.

```sources
(source "docs/zfpga-formats.md, section 8.2")
(source "Timeless Computing (docs/tc.md), Describing Hardware: Classic Mistakes")
```

```check
(choice
  (ask "You give zfpga build a file holding the testbench tb_and from the testbench lesson. What happens?")
  (right "It refuses: a testbench uses an initial block")
  (wrong "It builds a bitstream that prints the results"
    "An FPGA cannot print by itself, and zfpga refuses initial blocks anyway. Build the design, not the testbench.")
  (hint "Is initial on the refused list?"))
```

---

## No timing check

Bigger tools work out the fastest clock a design can take. zfpga has
no timing analysis at all: a design either works at the clock you give
it or it does not, and zfpga will not tell you which. So keep designs
small and simple, and simulate them first.

```sources
(source "docs/zfpga.md, section 1 (non-goals) and section 23.3")
```

```check
(choice
  (ask "zfpga built your design without an error. What does that tell you about its speed?")
  (right "Nothing: zfpga does not check timing")
  (wrong "That it works at the board's clock"
    "zfpga has no timing analysis. A clean build says nothing about whether the logic is fast enough.")
  (hint "Does zfpga analyse timing?"))
```

---

## Practice

```check
(choice (several)
  (ask "Which of these will zfpga refuse? Choose all that it refuses.")
  (right "An initial block that sets a reg")
  (right "An always @(*) block where y is not set when en is 0")
  (wrong "reg [7:0] count = 0;"
    "A starting value on a reg is accepted. Only initial blocks are refused.")
  (wrong "assign {cout, sum} = a + b;"
    "+ and concatenation are both supported.")
  (hint "Think of the latch lesson, and of testbenches."))
```

```check
(choice
  (ask "Why does zfpga refuse things instead of making its best guess?")
  (right "A wrong bitstream still loads, and configures a circuit nobody designed")
  (wrong "Guessing would make zfpga too slow"
    "Speed is not the reason. A wrong guess gives hardware that does the wrong thing, with no error to warn you.")
  (hint "What happens when a wrong bitstream is loaded?"))
```

---

So: zfpga takes the plain Verilog of this course, refuses what would
build wrongly, and does not check timing; testbenches stay in the
simulator.
