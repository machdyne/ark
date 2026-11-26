# Reading the report

```lesson
(objective "Predict the flip-flops a design needs and read zfpga's report of LUTs, flip-flops and carry cells.")
(minutes 20)
```

zfpga tells you what your Verilog became. You can predict most of it
before you build, and that is a good check that the design is what you
meant.

For the blinky, the line after synthesis reads:

```text
zfpga: synthesised 0 LUTs, 24 flip-flops, 1 carry chains (12 cells)
```

The 24-bit counter `ctr` is 24 flip-flops. Adding 1 is a carry chain
of 12 cells, each adding 2 bits. No other logic is left, so there are
0 LUTs.

```sources
(source "docs/zfpga-test.md, section 2; docs/zfpga.md, sections 5.1 and 23")
```

```check
(number
  (ask "A design has one clocked block that sets its output reg [15:0] count with count <= count + 1. How many flip-flops should zfpga report?")
  (answer 16)
  (wrong-if 15 "[15:0] runs from 15 down to 0: 16 bits, one flip-flop each.")
  (wrong-if 8 "8 would be the carry cells, at 2 bits each. Each bit of count is a flip-flop.")
  (hint "One flip-flop for each bit set in a clocked block."))
```

---

## Counting flip-flops

Every bit set with `<=` in an `always @(posedge clk)` block is one
flip-flop, as long as something uses it (more on that below). Bits set
in `always @(*)` or by `assign` are logic, not flip-flops. Counts
worked out this way are predictions; the report shows what zfpga
really built.

```check
(number
  (ask "A design has reg [1:0] state in a clocked block, and output reg [6:0] seg set from state in an always @(*) block. How many flip-flops?")
  (answer 2)
  (wrong-if 9 "seg is set in always @(*), so it is combinational: LUTs, not flip-flops. Only state is clocked.")
  (hint "Only bits set in clocked blocks count."))
```

---

## Unused logic is removed

Synthesis sweeps away logic whose result nothing uses. An 8-bit
counter that drives the LED from `ctr[3]` needs only bits 0 to 3:
the zfpga docs report it as 4 flip-flops and 2 carry cells.

```verilog
reg [7:0] ctr;
always @(posedge clk) ctr <= ctr + 1;
assign led = ctr[3];
```

```sources
(source "docs/zfpga.md, sections 19.2 and 19.3")
```

```check
(choice
  (ask "Why are bits 4 to 7 of that counter removed?")
  (right "Nothing uses them, and bit 3 does not depend on them")
  (wrong "zfpga only builds 4-bit counters"
    "The 24-bit blinky keeps all 24 bits, because the LED uses the top one.")
  (hint "Which bits does led need?"))
```

---

## Worked example

```example
(example
  (problem "Predict zfpga's report for a 20-bit counter whose top bit drives an LED.")
  (step "The counter is set in a clocked block: 20 flip-flops.")
  (step "Adding 1 over 20 bits at 2 bits a cell: 10 carry cells.")
  (step "The LED is just bit 19: no other logic.")
  (answer "Worked out, not measured: 0 LUTs, 20 flip-flops, 1 carry chain of 10 cells."))
```

```example
(example
  (problem "Predict the flip-flops of the traffic light from the state machine lesson.")
  (step "state is reg [1:0], set in a clocked block.")
  (step "green, yellow and red are set by assign: logic, not flip-flops.")
  (step (number (ask "How many flip-flops?") (answer 2)
    (wrong-if 5 "The three lights are combinational outputs. Only the 2 bits of state are stored.")))
  (answer "2 flip-flops."))
```

---

## Practice

```check
(number
  (ask "The shift register q <= {q[2:0], in}, with q 4 bits wide. How many flip-flops?")
  (answer 4)
  (wrong-if 3 "q[2:0] is what is copied, but all 4 bits of q are stored.")
  (hint "Count the bits of q."))
```

```check
(number
  (ask "A 24-bit counter at 2 bits per carry cell. How many carry cells?")
  (answer 12) (from "24 / 2")
  (wrong-if 24 "Each carry cell adds 2 bits, so there are half as many cells as bits.")
  (hint "Divide by 2."))
```

---

So: count the bits set in clocked blocks to predict the flip-flops,
and expect logic nothing uses to be swept away.
