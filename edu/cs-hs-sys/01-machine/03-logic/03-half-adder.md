# The half adder

```lesson
(objective "Add two bits with a half adder.")
(minutes 15)
(keywords "half adder")
```

Gates can add. When you add two bits A and B, the answer has two bits:
a sum bit and a carry.

| A | B | A + B | Carry | Sum |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 1 | 0 | 1 |
| 1 | 1 | 2 | 1 | 0 |

Look at the Sum column: it is XOR. Look at the Carry column: it is AND.

```sources
(source "Timeless Computing (docs/tc.md), Digital Logic: Combinational Circuits")
```

```check
(choice
  (ask "Which gate gives the sum bit when two bits are added?")
  (right "XOR")
  (wrong "OR"
    "OR gives 1 for 1 + 1, but the sum bit of 1 + 1 is 0 (with a carry). That is XOR.")
  (wrong "AND"
    "AND gives the carry, which is 1 only for 1 + 1. The sum bit is 1 when exactly one input is 1.")
  (hint "The sum bit is 1 when the two bits differ."))
```

---

## Two gates, one adder

An XOR gate and an AND gate, fed the same two bits, make a
**half adder**: XOR gives the sum bit and AND gives the carry.

Tick the inputs: the two outputs, carry then sum, are A + B in binary.

```figure
(define a (if (toggle 'a "A = 1" #t) 1 0))
(define b (if (toggle 'b "B = 1" #t) 1 0))
(define s (sy1-gate 'xor 130 30 a b))
(text 160 22 "XOR: sum" 'centre 'small 'bold)
(define c (sy1-gate 'and 130 120 a b))
(text 160 112 "AND: carry" 'centre 'small 'bold)
(text 160 205 (string-append (fmt a 0) " + " (fmt b 0) " = " (fmt c 0) (fmt s 0) " in binary") 'centre 'body 'bold)
(caption "Carry and sum together make the 2-bit answer.")
```

```check
(text
  (ask "A half adder gets A = 1 and B = 1. Write its carry and sum together as a 2-bit number (carry first).")
  (accept "10")
  (wrong-if "11" "The sum bit of 1 + 1 is 0: XOR of 1 and 1 is 0. Only the carry is 1.")
  (wrong-if "01" "That swaps them. 1 + 1 makes a carry of 1 and a sum bit of 0.")
  (hint "1 + 1 is two, which is 10 in binary."))
```

---

## Why "half"?

A half adder adds two bits. But in the middle of a long sum, each
column must add three bits: the two digits and the carry from the
column to its right. A half adder has no input for that carry, so it
can only do the rightmost column. The next lesson fixes that.

```check
(choice
  (ask "Why can a half adder not add the middle columns of a 4-bit sum?")
  (right "It has no input for the carry from the column to its right")
  (wrong "It can only add 0s"
    "It adds any two bits correctly. What it lacks is a third input for the carry coming in.")
  (wrong "It has no output for a carry"
    "It does have a carry output, from its AND gate. The missing part is a carry input.")
  (hint "How many bits does a middle column add?"))
```

---

## Practice

```check
(choice
  (ask "A half adder gets A = 0 and B = 1. What are its outputs?")
  (right "Sum 1, carry 0")
  (wrong "Sum 0, carry 1"
    "A carry happens only for 1 + 1. Here 0 + 1 = 1, which fits in the sum bit.")
  (wrong "Sum 1, carry 1"
    "The carry is AND of 0 and 1, which is 0.")
  (hint "0 + 1 = 1."))
```

So: a half adder is an XOR for the sum bit and an AND for the carry.

# Lecture

## The smallest sum

Gates can decide. Now you will see them add. Start with the smallest
sum there is: one bit plus one bit.

There are only four cases. 0 plus 0 is 0. 0 plus 1 is 1, and so is 1
plus 0. And 1 plus 1 is 2.

But 2 does not fit in one bit. In binary it is one zero. So the answer
needs two bits: a carry on the left, and a sum bit on the right.

```figure
(still (text 160 40 "one bit + one bit" 'centre 'body 'bold))
(if (>= (said) 1)
  (for-range 0 4
    (lambda (k)
      (text 160 (+ 76 (* 24 k)) (list-ref '("0 + 0 = 0" "0 + 1 = 1" "1 + 0 = 1" "1 + 1 = 2") k) 'centre 'body))))
(if (>= (said) 2)
  (begin
    (frame 100 132 120 22 'warm 2)
    (text 160 185 "2 = 10: carry 1, sum 0" 'centre 'body 'bold)
    (text 160 208 "two bits out" 'centre 'small)))
```

---

## Carrying, as on paper

You know this from adding on paper. Seven plus five is twelve. You
write the 2, and carry the 1 to the next column.

Binary works the same way, only sooner. 1 plus 1 is two, written one
zero. You write 0, and carry 1.

So every addition of two bits gives two outputs: the sum bit to write
down, and the carry to pass to the left.

```figure
(still
  (text 90 30 "decimal" 'centre 'small 'bold)
  (text 110 80 "7" 'right 'big)
  (text 110 108 "+ 5" 'right 'big)
  (line 60 118 115 118 'ink 1)
  (text 110 145 "12" 'right 'big 'bold)
  (text 96 54 "1" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 230 30 "binary" 'centre 'small 'bold)
    (text 250 80 "1" 'right 'big)
    (text 250 108 "+ 1" 'right 'big)
    (line 200 118 255 118 'ink 1)
    (text 250 145 "10" 'right 'big 'bold)
    (text 236 54 "1" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 185 "sum bit: write it down" 'centre 'small)
    (text 160 205 "carry: pass it left" 'centre 'small 'bold)))
```

---

## Two columns, two gates

Put the four cases in a table: the inputs A and B, then the carry,
then the sum.

Look down the sum column: 0, 1, 1, 0. It is 1 when the inputs differ.
That is XOR, from the last lesson.

Now the carry column: 0, 0, 0, 1. It is 1 only when both inputs
are 1. That is AND.

```figure
(still
  (text 80 50 "A" 'centre 'small 'bold)
  (text 120 50 "B" 'centre 'small 'bold)
  (text 190 50 "carry" 'centre 'small 'bold)
  (text 250 50 "sum" 'centre 'small 'bold)
  (for-range 0 4
    (lambda (k)
      (let ((y (+ 76 (* 22 k))))
        (text 80 y (fmt (sy1-bit k 1) 0) 'centre 'body)
        (text 120 y (fmt (sy1-bit k 0) 0) 'centre 'body)
        (text 190 y (if (= k 3) "1" "0") 'centre 'body)
        (text 250 y (if (or (= k 1) (= k 2)) "1" "0") 'centre 'body)))))
(if (>= (said) 1)
  (begin
    (frame 228 60 44 90 'warm 2)
    (text 250 175 "XOR" 'centre 'body 'bold)
    (text 250 195 "differ" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (frame 168 60 44 90 'warm 2)
    (text 190 175 "AND" 'centre 'body 'bold)
    (text 190 195 "both 1" 'centre 'small)))
```

---

## Two gates, one adder

So feed the same two bits into an XOR gate and an AND gate, side by
side. That pair is called a half adder.

XOR gives the sum bit. AND gives the carry. Read them together, carry
first, and you have A plus B in binary.

Watch it run through all four cases. Every answer is right.

```figure
(define r (if (>= (said) 2) (modulo (floor (/ (seconds) 1.5)) 4) 1))
(define a (sy1-bit r 1))
(define b (sy1-bit r 0))
(define s (sy1-gate 'xor 130 40 a b))
(text 154 32 "XOR: sum" 'centre 'small 'bold)
(define c (sy1-gate 'and 130 120 a b))
(text 154 112 "AND: carry" 'centre 'small 'bold)
(text 160 200
  (if (>= (said) 1)
      (string-append (fmt a 0) " + " (fmt b 0) " = " (fmt c 0) (fmt s 0))
      "a half adder")
  'centre 'big 'bold)
```

---

## One plus one, slowly

Take the hardest case, slowly. A is 1, and B is 1.

The XOR gate sees two inputs that are the same. So it gives 0: the
sum bit is 0.

The AND gate sees that both inputs are 1. So it gives 1: the carry
is 1.

Carry, then sum: one zero. That is two in binary, and one plus one is
two.

```figure
(still
  (sy1-gate 'xor 130 40 1 1)
  (text 154 32 "XOR" 'centre 'small 'bold)
  (sy1-gate 'and 130 120 1 1)
  (text 154 112 "AND" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (frame 207 47 20 22 'warm 2)
    (text 270 64 "same: 0" 'centre 'tiny)))
(if (>= (said) 2)
  (begin
    (frame 201 127 20 22 'warm 2)
    (text 270 144 "both 1: 1" 'centre 'tiny)))
(if (>= (said) 3) (text 160 200 "carry, sum: 10 = 2" 'centre 'big 'bold))
```

---

## The usual slip

A common slip is to use OR for the sum bit. OR looks right in three
rows out of four.

But in the last row, OR gives 1. Then 1 plus 1 would come out as
carry 1 and sum 1: one one, which is three.

The sum bit must be 0 when both inputs are 1. Only XOR does that.

```figure
(define x (>= (said) 2))
(sy1-gate (if x 'xor 'or) 130 50 1 1)
(text 154 42 (if x "XOR as sum" "OR as sum?") 'centre 'small 'bold)
(if (= (said) 0) (text 160 150 "right for 00, 01, 10" 'centre 'small))
(if (= (said) 1)
  (begin
    (text 160 150 "1 + 1 = 11 = 3?" 'centre 'body)
    (line 100 146 220 146 'bad 2)))
(if x (text 160 150 "1 + 1: sum 0, carry 1" 'centre 'body 'bold))
(if x (text 160 190 "both 1: the sum bit is 0" 'centre 'small))
```

---

## Why half?

Why is it called a half adder? Add bigger numbers, and look at a
middle column.

Take 3 plus 1: zero zero one one, plus zero zero zero one. In the right
column, 1 plus 1 gives sum 0, carry 1.

The next column must add 1, 0, and the carry: three bits. A half adder
has only two inputs.

So it can only do the rightmost column. The next lesson builds an
adder with a third input, for the carry coming in.

```figure
(still
  (for-range 0 4
    (lambda (k)
      (text (+ 130 (* 30 k)) 80 (substring "0011" k (+ k 1)) 'centre 'body)
      (text (+ 130 (* 30 k)) 108 (substring "0001" k (+ k 1)) 'centre 'body)))
  (text 105 108 "+" 'centre 'body)
  (line 115 118 235 118 'ink 1)
  (text 260 80 "3" 'left 'small)
  (text 260 108 "1" 'left 'small))
(if (= (said) 1)
  (frame 206 62 28 88 'warm 2))
(if (>= (said) 1)
  (begin
    (text 220 140 "0" 'centre 'body 'bold)
    (text 190 54 "1" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (frame 176 40 28 110 'warm 2)
    (text 160 180 "three bits in: 1, 0 and a carry" 'centre 'small)))
(if (>= (said) 3) (text 160 205 "it needs a carry input" 'centre 'small 'bold))
```

---

## In short

Adding two bits gives two bits: a sum and a carry.

The sum is XOR: 1 when the bits differ. The carry is AND: 1 when both
are 1. Together they make a half adder.

It handles only the rightmost column. That is the first step toward
adding whole numbers.

Next, the practice: half adders and their outputs.

```figure
(define r (modulo (floor (/ (seconds) 1.5)) 4))
(define a (sy1-bit r 1))
(define b (sy1-bit r 0))
(define s (sy1-gate 'xor 110 30 a b))
(define c (sy1-gate 'and 110 110 a b))
(text 250 55 "sum" 'left 'small)
(text 250 135 "carry" 'left 'small)
(if (>= (said) 1)
  (text 160 195 (string-append (fmt a 0) " + " (fmt b 0) " = " (fmt c 0) (fmt s 0)) 'centre 'big 'bold))
```
