# Reset and enable

```lesson
(objective "Add a synchronous reset and a clock enable to a register.")
(minutes 20)
(keywords "synchronous reset" "clock enable")
```

Part 1's registers had a reset input and an enable input. In Verilog,
both are an `if` inside the clocked block.

```verilog
module regre (input clk, input rst,
              input en, input [3:0] d,
              output reg [3:0] q);
  always @(posedge clk) begin
    if (rst)
      q <= 4'd0;
    else if (en)
      q <= d;
  end
endmodule
```

`rst` is a **synchronous reset**: it clears `q` at a rising edge, not
the moment it goes high, because it is tested inside the clocked block.
And because it comes first, it wins over `en`.

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: State Machines in Verilog")
(source "docs/zfpga.md, section 4.2")
```

```check
(choice
  (ask "In regre, q is 9. rst goes to 1 halfway between two edges. When does q become 0?")
  (right "At the next rising edge")
  (wrong "At once, when rst goes high"
    "rst is tested inside always @(posedge clk), so it acts only at an edge. That is what synchronous means.")
  (hint "When does the block run?"))
```

---

## Enable

`en` is a **clock enable**: at an edge where `en` is 0, no line sets
`q`, so `q` keeps its value. In a clocked block that is what you want:
the flip-flops simply do not load. It is not a latch, because the
value is only kept from one edge to the next, as flip-flops always do.

```figure
(define rst (toggle 'rst "rst"))
(define en (toggle 'en "en" #t))
(fp2-box 30 50 80 40 "d = 9")
(fp2-box 210 50 80 40 (cond (rst "q = 0") (en "q = 9") (else "q = 4")))
(arrow 110 70 206 70 (if (and en (not rst)) 'ink 'grey) 2)
(text 160 130 "q is 4 before the edge" 'centre 'small)
(text 160 155 (cond (rst "rst = 1: q is cleared") (en "en = 1: q loads d") (else "en = 0: q keeps 4")) 'centre 'body)
(caption "After one rising edge")
```

```check
(number
  (ask "In regre, q is 9, rst = 0, en = 0 and d = 4. What is q after the next edge?")
  (answer 9)
  (wrong-if 4 "en is 0, so the line q <= d does not run. q keeps 9.")
  (wrong-if 0 "rst is 0, so q is not cleared.")
  (hint "Which line runs when rst = 0 and en = 0?"))
```

---

## Worked example

```example
(example
  (problem "q is 9. At one edge rst = 1, en = 1 and d = 4. What is q after?")
  (step "rst is tested first, and it is 1.")
  (step "So q <= 4'd0 runs, and the else if is skipped.")
  (step "The enable does not matter here.")
  (answer "q = 0: reset wins."))
```

```example
(example
  (problem "q is 0. At one edge rst = 0, en = 1 and d = 9. What is q after?")
  (step "rst is 0, so go on to else if.")
  (step "en is 1, so q <= d runs.")
  (step (number (ask "What is q after the edge?") (answer 9)
    (wrong-if 0 "rst is 0 here, so q is not cleared: it loads d.")))
  (answer "q = 9."))
```

---

## Practice

```check
(choice
  (ask "Why is rst tested before en in regre?")
  (right "So that reset wins: q clears even if en is 1")
  (wrong "Verilog requires the reset to come first"
    "Verilog allows any order. The order decides which wins when both are 1.")
  (hint "What happens when both are 1?"))
```

```check
(choice
  (ask "A synchronous reset is held high for 3 rising edges. When is q 0?")
  (right "From the first of those edges on")
  (wrong "Only after the third edge"
    "Each edge with rst = 1 clears q. The first one already does.")
  (hint "What does each edge with rst = 1 do?"))
```

```check
(number
  (ask "In regre, q is 5. Edge 1: rst = 0, en = 1, d = 7. Edge 2: rst = 0, en = 0, d = 2. What is q after edge 2?")
  (answer 7)
  (wrong-if 2 "At edge 2 en is 0, so q does not load the 2. It keeps the 7 from edge 1.")
  (wrong-if 5 "At edge 1 en is 1, so q loads 7.")
  (hint "Go edge by edge."))
```

---

So: test a synchronous reset first and an enable second, both inside
the clocked block.
