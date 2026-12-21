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

# Lecture

## Two arrows

Verilog has two ways to assign: a plain equals sign, and the arrow made
of a less-than sign and an equals sign. Mixing them up is the most
common beginner's mistake.

Last time you used the arrow, the non-blocking assignment, for
flip-flops.

The plain equals sign is the blocking assignment. This lecture shows
what each one does, and when each is right.

```figure
(still
  (text 100 70 "=" 'centre 'big 'bold)
  (text 220 70 "<=" 'centre 'big 'bold))
(if (>= (said) 1) (text 220 95 "non-blocking" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 100 95 "blocking" 'centre 'small 'bold)
    (text 160 170 "which one, and when?" 'centre 'body 'bold)))
```

---

## At once

A blocking assignment takes effect at once. The next line already sees
the new value.

Say x is 1, and a clocked block says x equals 5, then y equals x. The
first line makes x 5. The second reads that 5, so y is 5.

Write the same with arrows, and y reads x from before the edge, so y
gets 1. Every arrow reads the old values.

```figure
(define s (said))
(still
  (text 160 35 "x is 1 before the edge" 'centre 'small)
  (line 160 50 160 170 'grey 1)
  (text 50 75 "x = 5;" 'body)
  (text 50 97 "y = x;" 'body))
(if (>= s 1) (text 85 140 "y = 5" 'centre 'big 'bold))
(if (>= s 2)
  (begin
    (text 200 75 "x <= 5;" 'body)
    (text 200 97 "y <= x;" 'body)
    (text 235 140 "y = 1" 'centre 'big 'bold)
    (text 160 200 "the arrow reads old values" 'centre 'small)))
```

---

## Why the names

Why these names? A blocking assignment blocks: the next line waits
until it is done. The lines go one after another: read, write, read,
write.

A non-blocking assignment does not hold up the next line. All the
arrows read first. Then all of them write, together, at the edge.

That second way is how real flip-flops work. Every flip-flop on a
clock samples at the same instant.

```figure
(define s (said))
(still
  (text 45 67 "=" 'right 'body 'bold)
  (fp2-box 60 50 50 24 "read")
  (fp2-box 115 50 50 24 "write")
  (fp2-box 170 50 50 24 "read")
  (fp2-box 225 50 50 24 "write"))
(if (>= s 1)
  (begin
    (text 45 127 "<=" 'right 'body 'bold)
    (fp2-box 60 110 50 24 "read")
    (fp2-box 115 110 50 24 "read")
    (fp2-box-on 170 110 105 24 "write all")))
(if (>= s 2) (text 160 195 "all flip-flops: one instant" 'centre 'body 'bold))
```

---

## A shift register with arrows

Now part 1's shift register: three flip-flops in a row. q1 takes in,
q2 takes q1, and q3 takes q2, all with arrows.

All three start at 0, and in is 1 for the first edge only. After edge
1, the 1 is in q1. After edge 2, it is in q2. After edge 3, in q3.

Each arrow read the old value of the stage before it, so the bit moves
one place per edge.

```figure
(define e (if (>= (said) 1) (modulo (floor (/ (seconds) 1.5)) 4) 0))
(define v (list-ref '("000" "100" "010" "001") e))
(still
  (text 40 50 "q1 <= in;" 'small)
  (text 40 66 "q2 <= q1;" 'small)
  (text 40 82 "q3 <= q2;" 'small)
  (for-range 0 3
    (lambda (i) (text (+ 117 (* 40 i)) 162 (string-append "q" (number->string (+ i 1))) 'centre 'small))))
(for-range 0 3
  (lambda (i)
    (let ((x (+ 100 (* 40 i))) (b (substring v i (+ i 1))))
      (if (string=? b "1") (rect x 110 34 34 'cool))
      (frame x 110 34 34 'ink 1.2)
      (text (+ x 17) 133 b 'centre 'body 'bold))))
(text 160 195 (string-append "after " (number->string e) (if (= e 1) " edge" " edges")) 'centre 'body)
```

---

## The same with equals signs

Now write every line with a plain equals sign. At the first edge, q1
takes the 1. Then q2 reads the new q1, and takes 1. Then q3 does the
same.

So all three hold 1 after one edge, and all three hold 0 after the
next. Nothing shifts. The three flip-flops act as one.

```figure
(define e (if (>= (said) 1) (modulo (floor (/ (seconds) 1.5)) 4) 1))
(define v (list-ref '("000" "111" "000" "000") e))
(still
  (text 40 50 "q1 = in;" 'small)
  (text 40 66 "q2 = q1;" 'small)
  (text 40 82 "q3 = q2;" 'small)
  (for-range 0 3
    (lambda (i) (text (+ 117 (* 40 i)) 162 (string-append "q" (number->string (+ i 1))) 'centre 'small))))
(for-range 0 3
  (lambda (i)
    (let ((x (+ 100 (* 40 i))) (b (substring v i (+ i 1))))
      (if (string=? b "1") (rect x 110 34 34 'cool))
      (frame x 110 34 34 'ink 1.2)
      (text (+ x 17) 133 b 'centre 'body 'bold))))
(text 160 195 (string-append "after " (number->string e) (if (= e 1) " edge" " edges")) 'centre 'body)
(if (>= (said) 1) (text 240 66 "no shift" 'centre 'body 'bold))
```

---

## Order

There is a twist. With equals signs, the order of the lines changes
the circuit. Write them backwards, q3 first, and each line reads a
value not yet changed. Then it does shift.

That is fragile. Move one line, and you have a different circuit. With
arrows, the order never matters, because every line reads the old
values.

So do not rely on the order. In a clocked block, use arrows.

```figure
(define s (said))
(still
  (text 85 45 "backwards, with =" 'centre 'small 'bold)
  (text 50 70 "q3 = q2;" 'small)
  (text 50 86 "q2 = q1;" 'small)
  (text 50 102 "q1 = in;" 'small)
  (text 85 130 "shifts" 'centre 'small))
(if (>= s 1)
  (begin
    (line 160 35 160 140 'grey 1)
    (text 235 45 "with <=" 'centre 'small 'bold)
    (text 235 75 "any order:" 'centre 'small)
    (text 235 93 "shifts" 'centre 'small)
    (text 160 170 "move a line of =: a new circuit" 'centre 'small)))
(if (>= s 2) (text 160 200 "clocked block: use <=" 'centre 'body 'bold))
```

---

## An example, slowly

An example, slowly. Registers a and b hold 4 and 1. At an edge: a
arrow a plus b, and b arrow a.

Both lines read the old values, 4 and 1. a gets 4 plus 1, which is 5.
b gets the old a, which is 4.

So after the edge, a is 5 and b is 4.

With equals signs, a becomes 5 at once, and b copies the new a: both
end up 5. That is a different circuit.

Keep clocking the arrow version. 4 and 1 become 5 and 4, then 9 and 5,
then 14 and 9. Each new a is the sum of the two before.

```figure
(define s (said))
(still
  (text 40 42 "a <= a + b;" 'small 'bold)
  (text 40 58 "b <= a;" 'small 'bold)
  (text 230 50 "a = 4, b = 1" 'centre 'small))
(if (>= s 1)
  (begin
    (text 60 92 "a: 4 + 1 = 5" 'body)
    (text 60 114 "b: old a = 4" 'body)))
(if (>= s 2) (text 160 142 "after: a = 5, b = 4" 'centre 'body 'bold))
(if (>= s 3) (text 160 167 "with =:  a = 5, b = 5" 'centre 'small))
(if (>= s 4) (text 160 197 "(4,1) (5,4) (9,5) (14,9)" 'centre 'small 'bold))
```

---

## Where = belongs

So where does the plain equals sign belong? In always at-star blocks:
the combinational ones you wrote before.

There, one line often works out a value that the next line uses. Here
t is a and b, then y is t or c. With equals signs, y uses the new t at
once, just as one gate feeds the next.

t is declared as a reg at the top of the module, never inside the
block.

```figure
(define s (said))
(still
  (text 40 40 "module and_or (" 'small)
  (text 40 56 "  input a, input b, input c," 'small)
  (text 40 72 "  output reg y);" 'small)
  (text 40 88 "  reg t;" 'small)
  (text 40 104 "  always @(*) begin" 'small)
  (text 40 120 "    t = a & b;" 'small)
  (text 40 136 "    y = t | c;" 'small)
  (text 40 152 "  end" 'small)
  (text 40 168 "endmodule" 'small))
(if (= s 0) (frame 50 92 132 16 'ink 1.5))
(if (= s 1) (frame 64 108 104 32 'ink 1.5))
(if (= s 2) (frame 50 76 66 16 'ink 1.5))
(if (>= s 1) (text 250 130 "t, then y" 'centre 'small 'bold))
```

---

## The rule

So here is the rule. In an always block with posedge, use the arrow.

In an always block with a star, use the plain equals sign.

And never mix the two in one block. Each block is either clocked or
combinational, and its assignments should say which.

```figure
(define s (said))
(still
  (fp2-box-on 40 50 160 36 "always @(posedge clk)")
  (arrow 200 68 230 68 'ink 1.5)
  (text 250 74 "<=" 'centre 'big 'bold))
(if (>= s 1)
  (begin
    (fp2-box 40 110 160 36 "always @(*)")
    (arrow 200 128 230 128 'ink 1.5)
    (text 250 134 "=" 'centre 'big 'bold)))
(if (>= s 2) (text 160 195 "never mix them in one block" 'centre 'body 'bold))
```

---

## In short

A blocking assignment, the equals sign, takes effect at once: the next
line sees the new value.

A non-blocking assignment, the arrow, reads the old values, and all of
them load together at the edge, like real flip-flops.

Arrows in clocked blocks, equals signs in combinational ones. Next,
the practice.

```figure
(define s (said))
(still (text 160 50 "=  at once" 'centre 'body 'bold))
(if (>= s 1) (text 160 95 "<=  old values, all together" 'centre 'body 'bold))
(if (>= s 2)
  (begin
    (text 160 150 "posedge: <=" 'centre 'body)
    (text 160 175 "@(*): =" 'centre 'body)))
```
