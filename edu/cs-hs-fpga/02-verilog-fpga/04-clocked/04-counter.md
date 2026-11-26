# A counter

```lesson
(objective "Write a counter, predict its value after a number of clock edges, and say how it wraps.")
(minutes 20)
```

Part 1 built a counter from a register and an adder. In Verilog it is
one line in a clocked block.

```verilog
module counter (input clk, input rst,
                output reg [3:0] count);
  always @(posedge clk) begin
    if (rst)
      count <= 4'd0;
    else
      count <= count + 4'd1;
  end
endmodule
```

At each edge, `count` loads its own value plus 1. The `+` is the adder;
the 4 flip-flops of `count` are the register.

```figure
(define n (slider 'n 0 20 3 "Edges" 1))
(define v (modulo n 16))
(fp2-bits 90 60 4 v 36)
(text 160 140 (string-append "count = " (number->string v)) 'centre 'big)
(caption (if (>= n 16) "It passed 15 and wrapped around to 0" "Counting up from 0"))
```

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: Registers and Clocks")
```

```check
(number
  (ask "counter is reset to 0. What is count after 6 more rising edges?")
  (answer 6)
  (wrong-if 7 "Each edge adds 1, starting from 0: after 1 edge it is 1, so after 6 it is 6.")
  (hint "Each edge adds 1."))
```

---

## Wrapping around

`count` has 4 bits, so it holds 0 to 15. At 15, `count + 1` is 16,
which needs 5 bits; the top bit is dropped, so `count` becomes 0. The
counter wraps around, as in part 1.

```check
(number
  (ask "counter is reset to 0. What is count after 20 more edges?")
  (answer 4) (from "20 - 16")
  (wrong-if 20 "count has 4 bits, so it cannot hold 20. After 16 edges it is back at 0.")
  (wrong-if 15 "count does not stop at 15. It wraps to 0 and keeps counting.")
  (hint "After 16 edges it is back at 0. How many edges are left?"))
```

---

## Counting only sometimes

Add an enable, as in the last lesson, and the counter counts only at
edges where `en` is 1:

```verilog
always @(posedge clk) begin
  if (rst)
    count <= 4'd0;
  else if (en)
    count <= count + 4'd1;
end
```

```check
(number
  (ask "This counter is at 4. Then come 3 edges with en = 1 and 2 edges with en = 0. What is count?")
  (answer 7) (from "4 + 3")
  (wrong-if 9 "At the 2 edges with en = 0 the counter does not count. Only 3 edges add 1.")
  (hint "Only edges with en = 1 add 1."))
```

---

## Worked example

```example
(example
  (problem "An 8-bit counter, reset to 0, gets 300 edges. What is its value?")
  (step "8 bits hold 0 to 255: it wraps every 256 edges.")
  (step "300 edges is 256 edges, back to 0, then 44 more.")
  (step "So it shows 44.")
  (answer "44"))
```

```example
(example
  (problem "A 4-bit counter is at 13. What is it after 5 more edges?")
  (step "13 + 5 is 18.")
  (step "A 4-bit counter wraps at 16.")
  (step (number (ask "So what does it show?") (answer 2) (from "18 - 16")
    (wrong-if 18 "18 needs 5 bits. The 4-bit counter wraps: 18 - 16.")))
  (answer "2"))
```

---

## Practice

```check
(number
  (ask "A 3-bit counter is reset to 0. What is it after 10 edges?")
  (answer 2) (from "10 - 8")
  (wrong-if 10 "3 bits hold 0 to 7. The counter wraps after 8 edges.")
  (hint "3 bits wrap every 8 edges."))
```

```check
(number
  (ask "How many edges does a 4-bit counter take to come back to the value it started from?")
  (answer 16) (from "2^4")
  (wrong-if 15 "15 is the largest value. Counting 0 to 15 and back to 0 takes 16 edges.")
  (hint "How many different values can 4 bits hold?"))
```

```check
(choice
  (ask "What hardware does count <= count + 4'd1; in a clocked block make?")
  (right "A 4-bit register and an adder feeding it its own value plus 1")
  (wrong "A loop that adds 1 forever, as fast as it can"
    "It adds 1 only at each rising edge. Between edges the register holds.")
  (hint "Which part stores, and which part adds?"))
```

---

So: `count <= count + 1` in a clocked block is a counter; it adds 1 at
each edge and wraps around when it passes its largest value.
