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

# Lecture

## Memory at last

Everything you have written in Verilog so far has had no memory. Its
outputs follow its inputs, and forget them the moment they change.

But a counter, a state machine or a computer must remember. For that,
you need flip-flops: circuits that store a bit at each rising edge of
the clock.

In this lecture you will write one in Verilog, and then eight side by
side.

```figure
(define k (modulo (floor (* 2 (seconds))) 8))
(define a (fp2-bit k 0))
(fp2-box 40 60 90 50 "gates")
(text 85 130 "forget" 'centre 'small)
(if (>= (said) 1)
  (begin
    (fp2-box-on 190 60 90 50 "flip-flop")
    (text 235 130 "remembers" 'centre 'small 'bold)))
(if (>= (said) 2) (fp2-bits 90 170 8 (* 29 (floor (/ (seconds) 2))) 18))
```

---

## A flip-flop in Verilog

Here is a D flip-flop, as a module. Its inputs are clk, the clock, and
d, the data. Its output is q, declared reg, because it is set in an
always block.

The block starts with always, at sign, and in brackets: posedge clk.

Inside is one line: q, arrow, d. The arrow is made of a less-than sign
and an equals sign.

```figure
(define s (said))
(text 30 50 "module dff (input clk, input d," 'small)
(text 30 66 "            output reg q);" 'small)
(text 30 90 "  always @(posedge clk)" 'small)
(text 30 110 "    q <= d;" 'small)
(text 30 130 "endmodule" 'small)
(if (= s 1) (frame 40 77 165 18 'ink 1.5))
(if (= s 2) (frame 54 97 70 18 'ink 1.5))
(if (>= s 2) (text 160 190 "q <= d" 'centre 'big 'bold))
```

---

## posedge

Posedge is short for positive edge: a rising edge, when the clock goes
from 0 up to 1.

So the block says: at each rising edge of clk, q takes the value of d.

And between edges? Nothing happens. q holds what it took. That is
memory: q keeps one bit for a whole clock cycle.

```figure
(define d '(0 0 1 1 1 1 0 0 1 0 0 0 1 1 0 0))
(still
  (fp2-wave 50 30 16 30 (fp2-clock 8) "clk")
  (fp2-wave 50 90 16 30 d "d"))
(if (>= (said) 0)
  (for-range 0 8 (lambda (i)
    (arrow (+ 66 (* 32 i)) 76 (+ 66 (* 32 i)) 64 'ink 1))))
(if (>= (said) 1)
  (begin
    (fp2-wave 50 150 16 30 (fp2-dffq d 0) "q")
    (fp2-edges 50 16 8 25 190)))
(if (>= (said) 2) (text 160 222 "between edges, q holds" 'centre 'small 'bold))
```

---

## Watching time pass

Follow the line as time moves on. The d input changes whenever it
likes.

But q only looks at d at a rising edge. Then it copies d, and holds.

Look closely and you will see q always changes just at an edge, never
in between. It is as if q takes a photograph of d at each edge.

```figure
(define d '(0 0 1 1 1 1 0 0 1 0 0 0 1 1 0 0))
(define x (+ 50 (* 16 (- (* 4 (seconds)) (* 16 (floor (/ (* 4 (seconds)) 16)))))))
(still
  (fp2-wave 50 30 16 30 (fp2-clock 8) "clk")
  (fp2-wave 50 90 16 30 d "d")
  (fp2-wave 50 150 16 30 (fp2-dffq d 0) "q")
  (fp2-edges 50 16 8 25 190))
(line x 20 x 195 'warm 2)
(if (>= (said) 2) (text 160 222 "q: a photo of d at each edge" 'centre 'small 'bold))
```

---

## A pulse between edges

Here is the common mistake. Suppose d goes up and back down again,
between two rising edges, and is low at every edge.

You might expect q to copy the pulse. It does not. At every edge, d is
0, so q stays 0. The pulse is simply missed.

If d must be seen, it has to still be there at an edge.

```figure
(define d '(0 0 0 0 0 1 0 0 0 0 0 0 0 0 0 0))
(still
  (fp2-wave 50 30 16 30 (fp2-clock 8) "clk")
  (fp2-wave 50 90 16 30 d "d")
  (fp2-edges 50 16 8 25 190))
(if (>= (said) 1)
  (begin
    (fp2-wave 50 150 16 30 (fp2-dffq d 0) "q")
    (text 160 222 "the pulse is missed" 'centre 'small 'bold)))
```

---

## The non-blocking arrow

The arrow is called a non-blocking assignment.

In a clocked block, all the non-blocking assignments take effect
together, at the edge. Each one uses the values from just before the
edge. That is exactly how real flip-flops behave: they all sample at
the same instant.

So the rule is simple. Use the arrow for everything set in an always
block with posedge.

```figure
(text 160 50 "<=" 'centre 'big 'bold)
(text 160 75 "non-blocking assignment" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 115 "all at the edge, together" 'centre 'body)
    (text 160 135 "using values from just before" 'centre 'small)))
(if (>= (said) 2) (text 160 190 "posedge block: use <=" 'centre 'body 'bold))
```

---

## Why together matters

Here is why. Two registers, a and b, hold 3 and 5. A clocked block
says: a arrow b, and b arrow a.

At the edge, both use the old values. a takes 5, and b takes 3. The
two have swapped, just as two real flip-flops would.

Write them with a plain equals sign instead, and they run one after the
other. a becomes 5 first. Then b takes the new a, which is also 5. The
3 is lost.

```figure
(define s (said))
(define (pair y av bv lab)
  (fp2-box 60 y 50 30 (string-append "a = " av))
  (fp2-box 130 y 50 30 (string-append "b = " bv))
  (text 200 (+ y 20) lab 'small))
(pair 30 "3" "5" "before the edge")
(if (>= s 1)
  (begin
    (text 30 100 "a <= b;  b <= a;" 'small 'bold)
    (pair 110 "5" "3" "swapped")))
(if (>= s 2)
  (begin
    (text 30 175 "a = b;  b = a;" 'small 'bold)
    (pair 185 "5" "5" "3 lost")))
```

---

## A register

The same block with vectors is a register. Give d and q eight bits
each, numbered 7 down to 0.

Now the block makes eight flip-flops, all on one clock. At each rising
edge, all eight bits load together.

Put an adder in front, so that the block says q arrow q plus 1, and you
have a counter.

```figure
(define n (floor (seconds)))
(text 20 40 "input [7:0] d,  output reg [7:0] q" 'small)
(text 20 60 "always @(posedge clk) q <= d;" 'small)
(if (>= (said) 1)
  (begin
    (fp2-bits 88 110 8 (if (>= (said) 2) (modulo n 256) 165) 18)
    (text 160 160 "8 flip-flops, one clock" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 205 "q <= q + 1: a counter" 'centre 'body 'bold))
```

---

## An example, slowly

In the 8-bit register, q holds 12. Now d becomes 40.

Nothing happens to q yet. It waits.

A rising edge comes. At that instant, q takes d: q is 40.

Then d changes to 7. But no edge comes, so q holds. q is still 40.

```figure
(define s (said))
(text 40 40 "d" 'body 'bold) (text 40 70 "q" 'body 'bold)
(text 100 40 (if (>= s 3) "7" "40") 'body)
(text 100 70 (if (>= s 2) "40" "12") 'body 'bold)
(text 160 120
  (list-ref '("d changes" "no edge: q waits" "edge: q takes d" "no edge: q holds") s)
  'centre 'body 'bold)
(fp2-wave 80 160 20 24 (list 0 1 0 1 0 1 0 1 0 1) "clk")
(if (>= s 2) (arrow 140 210 140 190 'ink 1.5))
```

---

## In short

always, at sign, posedge clk, describes flip-flops. At each rising edge
they load. Between edges, they hold.

Use the non-blocking arrow inside such a block. Every assignment then
takes effect together, from the values just before the edge.

With vectors, the same block is a register: one flip-flop for each
bit. Next, the practice.

```figure
(text 160 50 "always @(posedge clk)" 'centre 'body 'bold)
(text 160 72 "load at the edge, hold between" 'centre 'small)
(if (>= (said) 1) (text 160 120 "q <= d;  all together" 'centre 'body))
(if (>= (said) 2) (fp2-bits 88 165 8 40 18))
```

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: Registers and Clocks")
(source "Timeless Computing (docs/tc.md), Describing Hardware: Two Kinds of Assignment")
```
