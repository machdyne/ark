# The half adder

```lesson
(objective "Build a half adder from an XOR and an AND gate and give its sum and carry.")
(minutes 20)
(keywords "combinational circuit" "half adder" "sum bit")
```

Every circuit so far has been a **combinational circuit**: its outputs
depend only on its inputs right now. It has no memory, so the same
inputs always give the same outputs.

The first useful one adds two bits. Adding A + B gives a 2-bit answer:
a **sum bit** S, for the 1s place, and a carry C, for the 2s place.

| A | B | C | S |
| 0 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 |
| 1 | 1 | 1 | 0 |

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 2.1 (combinational circuits) and section 5.2.1 (half adder)")
```

```check
(choice
  (ask "Look at the S column. Which gate gives exactly that output?")
  (right "XOR")
  (wrong "OR"
    "OR gives 1 for 1 1, but S is 0 there, because 1 + 1 is 10. S is 1 only when the bits differ.")
  (wrong "AND"
    "AND matches the carry column, not S.")
  (hint "S is 1 for 01 and 10, and 0 for 00 and 11."))
```

---

## Two gates

S is A XOR B, and C is A AND B. The circuit of these two gates is a
**half adder**. Try all four inputs: the two lamps read as a 2-bit
number, C then S.

```figure
(define a (if (toggle 'a "A") 1 0))
(define b (if (toggle 'b "B") 1 0))
(define s (fp1-out 'xor a b))
(define c (* a b))
(text 14 65 "A" 'body 'bold) (text 14 105 "B" 'body 'bold)
(fp1-wire 28 60 (fp1-ix 'xor 120) 60 a) (dot 60 60) (fp1-wire 60 60 60 140 a) (fp1-wire 60 140 120 140 a)
(fp1-wire 28 100 80 100 b) (dot 80 100) (fp1-wire 80 80 80 160 b)
(fp1-wire 80 80 (fp1-ix 'xor 120) 80 b) (fp1-wire 80 160 120 160 b)
(fp1-gate 'xor 120 50) (fp1-gate 'and 120 130)
(fp1-wire 170 70 230 70 s) (fp1-lamp 244 70 s) (text 270 75 "S" 'body 'bold)
(fp1-wire 170 150 230 150 c) (fp1-lamp 244 150 c) (text 270 155 "C" 'body 'bold)
(text 160 215 (string-append (fmt a 0) " + " (fmt b 0) " = " (fmt c 0) (fmt s 0)) 'centre 'big)
(caption "A half adder: S = A XOR B, C = A AND B")
```

```check
(text
  (ask "A half adder gets A = 1, B = 1. Write its outputs as C then S, two bits.")
  (accept "10") (accept "1 0")
  (wrong-if "01" "That puts the bits the wrong way round, or adds as OR. 1 + 1 is two, 10: the carry C is 1 and the sum S is 0.")
  (wrong-if "11" "S is A XOR B, and 1 XOR 1 is 0. Only the carry is 1.")
  (hint "1 + 1 = 10 in binary."))
```

---

## Why "half"

A half adder adds two bits. But in the middle of a longer sum, each
place must add three: two bits and the carry from the place to its
right. A half adder has no input for that carry. The next lesson adds
it.

```check
(choice
  (ask "Why is a half adder not enough for the 2s place of 0011 + 0001?")
  (right "That place must also add the carry from the 1s place")
  (wrong "It cannot add two 1s"
    "It can: 1 + 1 gives S = 0 and C = 1. The problem is a third bit, the carry coming in.")
  (wrong "Its sum is only one bit"
    "One sum bit per place is right. The trouble is that the 2s place has three bits to add, not two.")
  (hint "How many bits does each middle place add?"))
```

---

## Practice

```example
(example
  (problem "A half adder gets A = 0, B = 1. Find S and C.")
  (step "S = 0 XOR 1 = 1, since the bits differ.")
  (step "C = 0 AND 1 = 0.")
  (answer "S = 1, C = 0: the sum is 01, which is 1."))
```

```check
(number
  (ask "A half adder gets A = 1, B = 0. What is its carry C?")
  (answer 0)
  (wrong-if 1 "1 + 0 is just 1, with nothing to carry. C is A AND B, which is 0.")
  (hint "C = A AND B."))
```

---

```check
(choice
  (ask "Which of these is a combinational circuit?")
  (right "A half adder")
  (wrong "A circuit that remembers the last button pressed"
    "Remembering means its output depends on the past, not only on its inputs now. A combinational circuit has no memory.")
  (hint "Combinational means the outputs depend only on the inputs right now."))
```

```check
(number
  (ask "How many gates does a half adder have?")
  (answer 2)
  (wrong-if 1 "It has two outputs, S and C, and each comes from its own gate: an XOR and an AND.")
  (hint "One gate for S, one for C."))
```

So: a half adder adds two bits with an XOR for the sum and an AND for
the carry, and like every circuit so far, it is combinational.

# Lecture

## One column

Last time you added binary numbers by hand, column by column, from the
right.

Look at just the rightmost column, the 1s place. It adds two bits, one
from each number.

Now you build a circuit that does that one job. It is the first circuit
in this course that does arithmetic.

```figure
(define (dg k y d) (text (+ 70 (* k 30)) y d 'centre 'big))
(still
  (dg 0 80 "0") (dg 1 80 "1") (dg 2 80 "0") (dg 3 80 "1")
  (dg 0 110 "0") (dg 1 110 "0") (dg 2 110 "1") (dg 3 110 "1")
  (text 35 110 "+" 'centre 'big)
  (line 50 120 180 120 'ink 1.5))
(if (>= (said) 1) (frame 146 58 28 60 'ink 1.5))
(if (>= (said) 2)
  (begin
    (arrow 182 88 216 88 'ink 1.5)
    (fp1-box 220 68 60 40 "adder")
    (text 160 170 "one column: two bits in" 'centre 'small 'bold)))
```

---

## No memory

Every circuit so far has been combinational. Its outputs depend only on
its inputs, right now.

It has no memory. It does not know what its inputs were a second ago,
so the same inputs always give the same outputs.

Not every circuit is like this. A circuit that counts button presses
must remember how many it has seen. You will build those later.

```figure
(still
  (fp1-box 100 60 120 60 "combinational")
  (line 50 75 100 75 'ink 1.5)
  (line 50 105 100 105 'ink 1.5)
  (line 220 90 270 90 'ink 1.5)
  (text 44 80 "in" 'right 'small)
  (text 276 95 "out" 'small))
(if (>= (said) 1) (text 160 150 "no memory: same in, same out" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 190 "a counter must remember: later" 'centre 'small))
```

---

## Two bits out

Adding two bits can give 0, 1 or two. Two is written 1 0 in binary, so
the answer needs two bits.

The 1s place of the answer is the sum bit, S. The 2s place is the
carry, C. Read together, C then S, they make the answer.

Here are all four cases. 0 plus 0 is 0 0. 0 plus 1 and 1 plus 0 are
both 0 1. And 1 plus 1 is 1 0.

```figure
(define s (said))
(still (text 160 40 "A + B = C S" 'centre 'big 'bold))
(if (= s 0) (text 160 70 "0, 1 or two; two is 10" 'centre 'small))
(if (>= s 1) (text 160 70 "C: the 2s place   S: the 1s place" 'centre 'small))
(if (>= s 2)
  (fp1-table 116 105 '("A" "B" "C" "S")
    '((0 0 0 0) (0 1 0 1) (1 0 0 1) (1 1 1 0))
    (modulo (floor (/ (seconds) 1.5)) 4)))
```

---

## The carry is AND

Now look at each output column on its own. Start with C. It is 1 in
one row only: when A and B are both 1.

You have seen that table before. It is AND. So the carry is A AND B.

```figure
(still
  (fp1-table 40 60 '("A" "B" "C" "S") '((0 0 0 0) (0 1 0 1) (1 0 0 1) (1 1 1 0)) -1)
  (frame 83 47 24 92 'ink 1.5))
(if (>= (said) 1)
  (begin
    (fp1-gate 'and 190 70)
    (line 170 80 190 80 'ink 1.5)
    (line 170 100 190 100 'ink 1.5)
    (text 164 84 "A" 'right 'small 'bold)
    (text 164 104 "B" 'right 'small 'bold)
    (line 240 90 260 90 'ink 1.5)
    (text 266 95 "C" 'small 'bold)
    (text 215 160 "C = A AND B" 'centre 'body 'bold)))
```

---

## The sum is XOR

Now S. It is 1 for 0 1 and for 1 0, and 0 for 0 0 and 1 1. It is 1
exactly when the bits differ.

That is the XOR gate. So the sum is A XOR B.

Here is the mistake people make: using OR for the sum. OR agrees in
three rows. But in the last row OR gives 1, and 1 plus 1 is 1 0, so S
must be 0.

```figure
(still
  (fp1-table 40 60 '("A" "B" "C" "S") '((0 0 0 0) (0 1 0 1) (1 0 0 1) (1 1 1 0)) -1)
  (frame 105 47 24 92 'ink 1.5))
(if (= (said) 1)
  (begin
    (fp1-gate 'xor 200 70)
    (line 175 80 198 80 'ink 1.5)
    (line 175 100 198 100 'ink 1.5)
    (text 170 84 "A" 'right 'small 'bold)
    (text 170 104 "B" 'right 'small 'bold)
    (line 250 90 266 90 'ink 1.5)
    (text 272 95 "S" 'small 'bold)))
(if (>= (said) 1) (text 215 165 "S = A XOR B" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 155 60 "OR" 'centre 'small 'bold)
    (line 140 65 170 65 'ink 1)
    (text 155 80 "0" 'centre 'small)
    (text 155 97 "1" 'centre 'small)
    (text 155 114 "1" 'centre 'small)
    (text 155 131 "1" 'centre 'small)
    (frame 38 118 134 17 'ink 1)
    (text 160 205 "1 + 1 = 10, so S is 0" 'centre 'small 'bold)))
```

---

## The half adder

Put the two gates side by side and feed both from the same inputs.
That is a half adder.

A dot shows where a wire splits, so A goes to both gates, and so does
B. Where two wires cross without a dot, they do not touch.

Watch it run through all four inputs. The lamps read as a 2-bit
number, C then S.

```figure
(define k (modulo (floor (/ (seconds) 2)) 4))
(define a (floor (/ k 2)))
(define b (modulo k 2))
(define s (fp1-out 'xor a b))
(define c (* a b))
(still
  (fp1-gate 'xor 130 50)
  (fp1-gate 'and 130 130)
  (text 24 65 "A" 'body 'bold)
  (text 24 105 "B" 'body 'bold)
  (text 274 75 "S" 'body 'bold)
  (text 274 155 "C" 'body 'bold))
(fp1-wire 38 60 128 60 a) (dot 70 60) (fp1-wire 70 60 70 140 a) (fp1-wire 70 140 130 140 a)
(fp1-wire 38 100 90 100 b) (dot 90 100) (fp1-wire 90 80 90 160 b)
(fp1-wire 90 80 128 80 b) (fp1-wire 90 160 130 160 b)
(fp1-wire 180 70 240 70 s) (fp1-lamp 254 70 s)
(fp1-wire 180 150 240 150 c) (fp1-lamp 254 150 c)
(if (= (said) 1) (begin (ring 70 60 8 'ink 1) (ring 90 100 8 'ink 1)))
(if (>= (said) 2)
  (text 160 205 (string-append (fmt a 0) " + " (fmt b 0) " = " (fmt c 0) (fmt s 0)) 'centre 'big))
```

---

## An example, slowly

Follow one case slowly: A equal to 1, and B equal to 1.

The XOR gate sees two 1s. Its inputs are the same, so S is 0.

The AND gate sees two 1s. Both are 1, so C is 1.

Read C, then S: 1 0. That is two, and 1 plus 1 is two. It checks.

Read them the other way round, S then C, and you get 0 1, which is
one. The carry always goes on the left.

```figure
(define sd (said))
(define c (if (>= sd 2) 1 0))
(still
  (fp1-gate 'xor 130 50)
  (fp1-gate 'and 130 130)
  (text 24 65 "A" 'body 'bold)
  (text 24 105 "B" 'body 'bold)
  (text 274 75 "S" 'body 'bold)
  (text 274 155 "C" 'body 'bold)
  (fp1-wire 38 60 128 60 1) (dot 70 60) (fp1-wire 70 60 70 140 1) (fp1-wire 70 140 130 140 1)
  (fp1-wire 38 100 90 100 1) (dot 90 100) (fp1-wire 90 80 90 160 1)
  (fp1-wire 90 80 128 80 1) (fp1-wire 90 160 130 160 1))
(fp1-wire 180 70 240 70 0) (fp1-lamp 254 70 0)
(fp1-wire 180 150 240 150 c) (fp1-lamp 254 150 c)
(if (>= sd 1) (text 210 62 "0" 'centre 'small 'bold))
(if (>= sd 2) (text 210 142 "1" 'centre 'small 'bold))
(text 160 205
  (cond ((= sd 0) "A = 1, B = 1")
        ((= sd 1) "S = 1 XOR 1 = 0")
        ((= sd 2) "C = 1 AND 1 = 1")
        ((= sd 3) "C S = 10: two")
        (else "not 01: carry on the left"))
  'centre 'body 'bold)
```

---

## Why half?

Why is it called a half adder? Look at a longer sum:
0 0 1 1 plus 0 0 0 1.

The 1s column adds two bits, 1 plus 1. A half adder can do that. It
gives 0, and a carry of 1.

But the 2s column must add three bits: 1, 0, and the carry that came
in. A half adder has only two inputs, so it cannot.

The fix is the full adder, with a third input for the carry. It is the
next lesson.

```figure
(define s (said))
(define (dg k y d) (text (+ 100 (* k 30)) y d 'centre 'big))
(still
  (dg 0 90 "0") (dg 1 90 "0") (dg 2 90 "1") (dg 3 90 "1")
  (dg 0 120 "0") (dg 1 120 "0") (dg 2 120 "0") (dg 3 120 "1")
  (text 65 120 "+" 'centre 'big)
  (line 80 130 210 130 'ink 1.5))
(if (= s 1) (frame 176 70 28 98 'ink 1.5))
(if (>= s 1) (begin (dg 3 160 "0") (text 160 62 "1" 'centre 'small 'bold)))
(if (>= s 2) (frame 146 50 28 118 'ink 1.5))
(if (>= s 1)
  (text 160 200
    (cond ((= s 1) "two bits: a half adder can")
          ((= s 2) "three bits: 1 + 0 + carry 1")
          (else "a full adder: next lesson"))
    'centre 'small 'bold))
```

---

## Adding 1

Half adders still do real work. To add 1 to a number, as a counter
does, each place adds just two bits: its own bit, and the carry from
the place to its right.

So a chain of half adders adds 1. Watch 0 1 1 1 become 1 0 0 0. Each
carry is passed to the left, one adder after another.

```figure
(define st (modulo (floor (seconds)) 6))
(define outs '(0 0 0 1))
(define bits '(1 1 1 0))
(define (bx i) (- 220 (* 60 i)))
(still
  (for-range 0 4
    (lambda (i)
      (fp1-box (bx i) 90 40 40 "HA")
      (text (+ (bx i) 20) 60 (fmt (list-ref bits i) 0) 'centre 'body 'bold)
      (line (+ (bx i) 20) 66 (+ (bx i) 20) 90 'ink 1.5)))
  (arrow 292 110 262 110 'ink 1.5)
  (text 280 100 "+1" 'centre 'small 'bold)
  (for-range 1 4 (lambda (i) (arrow (bx (- i 1)) 110 (+ (bx i) 42) 110 'ink 1.5))))
(if (>= (said) 1)
  (begin
    (for-range 0 4
      (lambda (i)
        (if (> st i)
          (begin
            (line (+ (bx i) 20) 130 (+ (bx i) 20) 146 'ink 1.5)
            (text (+ (bx i) 20) 165 (fmt (list-ref outs i) 0) 'centre 'body 'bold)))))
    (for-range 0 3
      (lambda (i) (if (> st i) (text (- (bx i) 10) 104 "1" 'centre 'small))))
    (text 160 205 "0111 + 1 = 1000" 'centre 'body 'bold)))
```

---

## In short

A half adder adds two bits. Its sum bit S is A XOR B, and its carry C
is A AND B.

Like every circuit so far, it is combinational: its outputs depend
only on its inputs right now.

It has no input for a carry coming in. The full adder adds one, next.
First, the practice.

```figure
(still
  (fp1-gate 'xor 60 50)
  (fp1-gate 'and 60 110)
  (text 130 75 "S = A XOR B" 'small 'bold)
  (text 130 135 "C = A AND B" 'small 'bold))
(if (>= (said) 1) (text 160 180 "combinational: no memory" 'centre 'small))
(if (>= (said) 2) (text 160 205 "no carry in: next, the full adder" 'centre 'small))
```
