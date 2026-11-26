# The full adder

```lesson
(objective "Add two 4-bit numbers with a chain of full adders.")
(minutes 25)
(keywords "full adder" "ripple-carry adder" "propagation delay")
```

A **full adder** adds three bits: A, B and a carry in from the column
to its right. Like a half adder, it gives a sum bit and a carry out.

- The sum bit is 1 when an odd number of the three inputs are 1.
- The carry out is 1 when at least two of the three inputs are 1.

A full adder can be built from two half adders and an OR gate.

```sources
(source "Timeless Computing (docs/tc.md), Digital Logic: Combinational Circuits")
```

```check
(choice
  (ask "A full adder gets A = 1, B = 1 and carry in = 1. What are its outputs?")
  (right "Sum 1, carry out 1")
  (wrong "Sum 0, carry out 1"
    "1 + 1 + 1 is three, which is 11 in binary: sum 1 and carry 1.")
  (wrong "Sum 1, carry out 0"
    "Three 1s add up to three, more than one bit can hold, so there is a carry.")
  (hint "1 + 1 + 1 = 3. Write 3 in 2 bits."))
```

---

## A chain of full adders

Put 4 full adders side by side, one per column. Each one's carry out
feeds the next one's carry in, to its left. The rightmost carry in is 0.
This chain is a **ripple-carry adder**: the carry ripples from right to
left.

Move the sliders and follow the carries.

```figure
(define a (slider 'a 0 15 6 "A" 1))
(define b (slider 'b 0 15 7 "B" 1))
(define (bt n i) (sy1-bit n i))
(define c1 (if (>= (+ (bt a 0) (bt b 0)) 2) 1 0))
(define c2 (if (>= (+ (bt a 1) (bt b 1) c1) 2) 1 0))
(define c3 (if (>= (+ (bt a 2) (bt b 2) c2) 2) 1 0))
(define c4 (if (>= (+ (bt a 3) (bt b 3) c3) 2) 1 0))
(define cs (list 0 c1 c2 c3 c4))
(for-range 0 4 (lambda (i)
  (let* ((x (- 250 (* 70 i))) (cin (list-ref cs i))
         (s (modulo (+ (bt a i) (bt b i) cin) 2)))
    (frame x 70 44 40 'ink 1.5)
    (text (+ x 22) 95 "FA" 'centre 'small 'bold)
    (text (+ x 12) 45 (fmt (bt a i) 0) 'centre 'body)
    (text (+ x 32) 45 (fmt (bt b i) 0) 'centre 'body)
    (line (+ x 12) 50 (+ x 12) 70 'ink 1)
    (line (+ x 32) 50 (+ x 32) 70 'ink 1)
    (arrow (+ x 22) 110 (+ x 22) 130 'ink 1)
    (text (+ x 22) 148 (fmt s 0) 'centre 'big 'bold)
    (arrow (+ x 60) 90 (+ x 46) 90 'ink 1)
    (text (+ x 56) 84 (fmt cin 0) 'centre 'small))))
(text 30 84 (fmt c4 0) 'centre 'small)
(arrow 40 90 22 90 'ink 1)
(text 16 45 "A, B" 'left 'tiny)
(text 160 185 (string-append (fmt a 0) " + " (fmt b 0) " = " (fmt (+ a b) 0)
  (if (> (+ a b) 15) (string-append ", but 4 bits keep " (fmt (- (+ a b) 16) 0)) "")) 'centre 'small 'bold)
(caption "Each carry out goes left into the next adder.")
```

```check
(number
  (ask "The adder adds 0011 and 0001. How many of its 4 full adders send out a carry of 1?")
  (answer 2)
  (wrong-if 1 "The rightmost column gives 1 + 1 = 10, a carry. Then the next column adds 1 + 0 + that carry, which carries again.")
  (wrong-if 0 "1 + 1 in the rightmost column already makes a carry.")
  (hint "3 + 1 = 4, which is 0100. Follow the carries from the right."))
```

---

## Waiting for the ripple

A gate does not answer at once: its output changes a short time after
its input, its **propagation delay**. In a ripple-carry adder, a carry
may have to pass through every column before the top sum bit is right.
So a 32-bit ripple adder is much slower than a 4-bit one. Faster adders
use more gates to work the carries out side by side.

```sources
(source "Timeless Computing (docs/tc.md), Digital Logic: Propagation Delay")
```

```check
(choice
  (ask "Which sum keeps a 4-bit ripple-carry adder waiting longest for its answer?")
  (right "0111 + 0001, where a carry passes through every column")
  (wrong "0000 + 0000, where nothing carries"
    "With no carries, every column is right as soon as its own gates settle. The wait is longest when a carry has to ripple all the way.")
  (wrong "Every sum takes exactly the same time"
    "The time depends on how far a carry has to ripple. A chain of carries through every column is the slowest case.")
  (hint "Where must the carry travel furthest?"))
```

---

## Subtracting too

The same adder can subtract. To work out A - B, turn over every bit of
B (with XOR gates) and set the first carry in to 1. That adds the
two's complement of B, which is -B.

```check
(choice
  (ask "To make the adder work out A - B, what must the rightmost carry in be?")
  (right "1, to add the 1 that two's complement needs")
  (wrong "0, as for adding"
    "Turning over B's bits gives -B - 1. The carry in of 1 adds the missing 1.")
  (hint "Negate = turn over every bit, then add 1."))
```

---

## Practice

```check
(text
  (ask "A 4-bit ripple-carry adder adds 1001 and 0101. What 4-bit sum comes out?")
  (accept "1110")
  (wrong-if "1100" "Check the rightmost column: 1 + 1 = 10, so write 0 and carry 1. The next column is 0 + 0 + 1 = 1.")
  (hint "9 + 5 = 14."))
```

So: a full adder adds two bits and a carry, and a chain of them, each
passing its carry left, adds whole numbers.
