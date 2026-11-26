# Flip-flops in Verilog

```lesson
(objective "Write a D flip-flop and a register with always @(posedge clk) and non-blocking assignment.")
(minutes 20)
(keywords "non-blocking assignment")
```

Everything so far had no memory. Now you describe flip-flops, which
store a bit at each rising edge of the clock signal.

```verilog
module dff (input clk, input d,
            output reg q);
  always @(posedge clk)
    q <= d;
endmodule
```

`@(posedge clk)` means "at each rising edge of `clk`" (posedge is
short for positive edge). At that moment `q` takes the value of `d`;
between edges, `q` holds. This is part 1's D flip-flop.

```figure
(define d '(0 0 1 1 1 1 0 0 1 0 0 0 1 1 0 0))
(fp2-wave 50 30 16 30 (fp2-clock 8) "clk")
(fp2-wave 50 90 16 30 d "d")
(fp2-wave 50 150 16 30 (fp2-dffq d 0) "q")
(fp2-edges 50 16 8 25 190)
(caption "q changes only at a rising edge of clk")
```

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: Registers and Clocks")
```

```check
(choice
  (ask "In dff, d changes from 0 to 1 halfway between two rising edges. When does q become 1?")
  (right "At the next rising edge of clk")
  (wrong "At once, when d changes"
    "That is what assign would do. In @(posedge clk), q only takes d at a rising edge.")
  (wrong "Never, because d changed between edges"
    "q takes whatever d is at the next edge. d is 1 by then, so q becomes 1.")
  (hint "When does an always @(posedge clk) block run?"))
```

---

## <=

The arrow `<=` is a **non-blocking assignment**. All the non-blocking
assignments in a clocked block take effect together at the edge, each
using the values from just before the edge, as real flip-flops do. Use
`<=` for everything set in an `always @(posedge clk)` block.

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: Two Kinds of Assignment")
```

```check
(choice
  (ask "Which line belongs in always @(posedge clk)?")
  (right "q <= d;")
  (wrong "assign q = d;"
    "assign is a continuous assignment, outside always blocks. Inside a clocked block, use <=.")
  (wrong "q == d;"
    "== compares two values; it does not store anything.")
  (hint "Which line stores d at the edge?"))
```

---

## A register

The same block with vectors is a register: 8 flip-flops sharing one
clock, loading all 8 bits at each edge.

```verilog
module reg8 (input clk, input [7:0] d,
             output reg [7:0] q);
  always @(posedge clk)
    q <= d;
endmodule
```

```check
(number
  (ask "How many flip-flops does reg8 make?")
  (answer 8)
  (wrong-if 1 "q is a vector of 8 bits, and each bit needs a flip-flop of its own.")
  (hint "One flip-flop per bit of q."))
```

---

## Worked example

```example
(example
  (problem "In reg8, q is 8'd12. d becomes 8'd40, and then a rising edge comes. Then d becomes 8'd7, with no edge yet. What is q?")
  (step "At the edge, q takes d, which is 40.")
  (step "d then changes to 7, but no edge comes.")
  (step "q holds between edges.")
  (answer "q is 8'd40."))
```

```example
(example
  (problem "In dff, q is 0. Before edge 1, d = 1. Before edge 2, d = 0. Before edge 3, d = 0. Find q after edge 3.")
  (step "Edge 1: q takes 1.")
  (step "Edge 2: q takes 0.")
  (step (number (ask "Edge 3: q takes d. What is q? Type 0 or 1.") (answer 0)
    (wrong-if 1 "Each edge q takes the d of that moment. Before edge 3, d is 0.")))
  (answer "q = 0."))
```

---

## Practice

```check
(choice
  (ask "What does always @(posedge clk) q <= d; describe?")
  (right "A D flip-flop: q takes d at each rising edge of clk")
  (wrong "A wire from d to q"
    "A wire would pass changes at once. Here q changes only at rising edges and holds between them.")
  (wrong "A gate that ANDs clk with d"
    "There is no gate here. q stores d when clk rises, which is a flip-flop.")
  (hint "When does q change?"))
```

```check
(choice
  (ask "In dff, d goes high and back low between two rising edges, and is low at every edge. What does q do?")
  (right "Nothing: q never sees a d that comes and goes between edges")
  (wrong "q goes high and low with d"
    "q only looks at d at the rising edges. A short pulse between them is missed.")
  (hint "When does q look at d?"))
```

---

So: `always @(posedge clk)` with `<=` describes flip-flops that load at
each rising edge and hold in between.
