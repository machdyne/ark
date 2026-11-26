# = or <=

```lesson
(objective "Tell blocking from non-blocking assignment by what a two-register swap and a shift register do, and say when each is right.")
(minutes 25)
(keywords "blocking assignment")
```

Verilog has two assignment arrows, and mixing them up is the most
common beginner's mistake. This lesson shows what each one does.

A **blocking assignment** `=` takes effect at once: the next line
already sees the new value. A non-blocking assignment `<=` waits: every
`<=` in the block reads the old values, and all take effect together.

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: Two Kinds of Assignment")
```

```check
(choice
  (ask "In a clocked block, x is 1. The lines are x = 5; y = x; What does y get?")
  (right "5, because = changes x before the next line")
  (wrong "1, the value from before the edge"
    "That is what <= would give. With =, x is already 5 when the next line reads it.")
  (hint "Does = wait, or take effect at once?"))
```

---

## The swap

Two registers `a` and `b` hold 3 and 5. At one edge:

| Written | After the edge |
|---|---|
| `a <= b; b <= a;` | a = 5, b = 3: swapped |
| `a = b; b = a;` | a = 5, b = 5: not swapped |

With `<=`, both read the old values, like two flip-flops with crossed
wires. With `=`, `a` becomes 5 first, and then `b` copies the new `a`.

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: Two Kinds of Assignment")
```

```check
(choice
  (ask "Why does a <= b; b <= a; swap the two registers?")
  (right "Both lines read the values from before the edge, and both load together")
  (wrong "Because the second line runs first"
    "The order is not reversed. Each <= reads the old values, so the order of the two lines does not matter.")
  (hint "What values does each <= read?"))
```

---

## A shift register

Part 1's 3-stage shift register moves each bit one place at each edge:

```verilog
always @(posedge clk) begin
  q1 <= in;
  q2 <= q1;
  q3 <= q2;
end
```

All three start at 0, `in` is 1 for one edge, then 0. With `<=`, the 1
moves along. With `=` on every line, all three would load the 1 at the
first edge: `q2` reads the new `q1`, and `q3` the new `q2`.

```figure
(define e (slider 'e 0 3 1 "Edges" 1))
(define nb (list-ref '("000" "100" "010" "001") e))
(define bl (list-ref '("000" "111" "000" "000") e))
(text 70 50 "with <=" 'centre 'small 'bold)
(text 230 50 "with =" 'centre 'small 'bold)
(for-range 0 3 (lambda (i)
  (let ((x1 (+ 22 (* i 34))) (x2 (+ 182 (* i 34))))
    (if (string=? (substring nb i (+ i 1)) "1") (rect x1 70 30 30 'cool))
    (frame x1 70 30 30 'ink 1.2)
    (text (+ x1 15) 90 (substring nb i (+ i 1)) 'centre 'body)
    (text (+ x1 15) 115 (string-append "q" (number->string (+ i 1))) 'centre 'tiny)
    (if (string=? (substring bl i (+ i 1)) "1") (rect x2 70 30 30 'cool))
    (frame x2 70 30 30 'ink 1.2)
    (text (+ x2 15) 90 (substring bl i (+ i 1)) 'centre 'body)
    (text (+ x2 15) 115 (string-append "q" (number->string (+ i 1))) 'centre 'tiny))))
(text 160 160 (string-append "after " (number->string e) (if (= e 1) " edge" " edges")) 'centre 'body)
(caption "in is 1 for the first edge, then 0")
```

```check
(text
  (ask "With <=, what are q1 q2 q3 after 2 edges? Type 3 bits.")
  (accept "010") (accept "0 1 0")
  (wrong-if "111" "That is what = would give at the first edge. With <= the 1 moves one place per edge.")
  (wrong-if "001" "That is after 3 edges. After 2, the 1 has moved one place from q1.")
  (hint "Edge 1: the 1 enters q1. Edge 2: it moves to q2."))
```

---

## The rule

- In an `always @(posedge clk)` block, use `<=`.
- In an `always @(*)` block, use `=`, which is what you have done so
  far.
- Do not mix the two in one block.

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: Two Kinds of Assignment; Classic Mistakes")
```

```check
(choice
  (ask "Which arrow goes in an always @(*) block?")
  (right "= , the blocking assignment")
  (wrong "<= , the non-blocking assignment"
    "<= is for clocked blocks, where everything loads at the edge. Combinational blocks use =.")
  (hint "Clocked blocks use one arrow, combinational blocks the other."))
```

---

## Worked example

```example
(example
  (problem "Registers x = 2 and y = 7. At an edge: x <= y; y <= x + y; What are x and y after?")
  (step "Both lines read the old values: x = 2, y = 7.")
  (step "x gets old y: 7.")
  (step "y gets old x + old y: 2 + 7 = 9.")
  (answer "x = 7, y = 9."))
```

```example
(example
  (problem "The same, written with =: x = y; y = x + y; Start x = 2, y = 7.")
  (step "First line: x = 7 at once.")
  (step "Second line reads the new x: 7 + 7.")
  (step (number (ask "What is y after?") (answer 14) (from "7 + 7")
    (wrong-if 9 "9 uses the old x. With =, x is already 7 when the second line runs.")))
  (answer "x = 7, y = 14."))
```

---

## Practice

```check
(choice
  (ask "a and b hold 3 and 5. At an edge: a = b; b = a; What do they hold after?")
  (right "a = 5, b = 5")
  (wrong "a = 5, b = 3"
    "That is the swap <= makes. With =, a is already 5 when b = a runs.")
  (wrong "a = 3, b = 5"
    "The lines do change things: a becomes 5 first.")
  (hint "Run the lines in order, using each new value at once."))
```

```check
(text
  (ask "The shift register with <= starts at 000, and in is 1 for the first 2 edges, then 0. What are q1 q2 q3 after 3 edges? Type 3 bits.")
  (accept "011") (accept "0 1 1")
  (wrong-if "111" "After 3 edges the first 1 is in q3 and the second in q2, but q1 took the 0 at edge 3.")
  (wrong-if "110" "That is after 2 edges. At edge 3 everything moves on and q1 takes the 0.")
  (hint "Write the bits after each edge: 100, then 110, then ..."))
```

---

So: `<=` reads the old values and loads together, so it is right for
clocked blocks; `=` takes effect at once, for `always @(*)`.
