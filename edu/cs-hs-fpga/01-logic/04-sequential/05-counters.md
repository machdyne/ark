# Counters

```lesson
(objective "Build a counter from a register and an adder, and give its value after n clock edges.")
(minutes 25)
(keywords "counter" "wrap around")
```

Feed a register's output Q into an adder that adds 1, and feed the sum
back into the register's D. At every rising edge, the register stores
Q + 1. This circuit is a **counter**: it counts clock edges.

Most sequential circuits in a computer have this shape: a register,
and combinational logic that works out what the register stores next.

```figure
(fp1-box 60 70 70 60 "register")
(fp1-box 190 70 60 60 "+1")
(arrow 130 100 190 100 'ink 1.5)
(path '(250 100 280 100 280 170 40 170 40 100) 'ink 1.5)
(arrow 40 100 60 100 'ink 1.5)
(path '(60 116 70 122 60 128) 'ink 1.5)
(line 20 122 60 122 'ink 1) (text 16 126 "clk" 'right 'tiny)
(text 176 92 "Q" 'centre 'small) (text 160 190 "Q + 1" 'centre 'small)
(dot 160 100) (line 160 100 160 40 'ink 1.5) (text 160 32 "count" 'centre 'small)
(caption "A counter: the register stores Q + 1 at each edge")
```

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 5.4.1, counters")
```

```check
(number
  (ask "A counter starts at 0. What does it show after 5 rising edges?")
  (answer 5)
  (wrong-if 4 "It adds 1 at every rising edge, the first one included: 1, 2, 3, 4, 5.")
  (wrong-if 6 "Each edge adds 1, once. Starting from 0, 5 edges give 5.")
  (hint "One more at each edge."))
```

---

## Wrapping around

A 4-bit counter holds 0 to 15. At the edge after 15, the adder gives
10000, but only the low 4 bits, 0000, fit in the register. So the count
goes 14, 15, 0, 1, and so on. The counter is said to
**wrap around**, like a car's odometer going back to all zeros.

```check
(number
  (ask "A 4-bit counter starts at 0. What does it show after 20 rising edges?")
  (answer 4) (from "20 - 16")
  (wrong-if 20 "20 does not fit in 4 bits: the largest is 15. After 16 edges it wraps around to 0, then counts 4 more.")
  (wrong-if 15 "A counter does not stop at its top value. It wraps around to 0 and keeps counting.")
  (hint "After 16 edges it is back at 0."))
```

---

## The bits of a count

Here are the low 3 bits of a counter, Q0 to Q2, over 8 clock cycles.
Q0 changes at every rising edge, so it runs at half the clock's
frequency. Q1 runs at a quarter, and Q2 at an eighth.

```figure
(define (cnt k) (floor (/ (+ k 2) 4)))
(fp1-wavef 60 30 7 20 32 (lambda (k) (if (< (modulo k 4) 2) 0 1)) "clk")
(fp1-wavef 60 70 7 20 32 (lambda (k) (fp1-bit (cnt k) 0)) "Q0")
(fp1-wavef 60 110 7 20 32 (lambda (k) (fp1-bit (cnt k) 1)) "Q1")
(fp1-wavef 60 150 7 20 32 (lambda (k) (fp1-bit (cnt k) 2)) "Q2")
(for-range 0 8 (lambda (c) (text (+ 60 (* 28 c) 28) 195 (fmt (cnt (+ 2 (* 4 c))) 0) 'centre 'tiny)))
(text 30 195 "count" 'right 'tiny)
(caption "Each bit is half as fast as the one above it")
```

```check
(number
  (ask "A 4-bit counter runs on a 16 MHz clock. At what frequency does its bit Q3 go up and down, in MHz?")
  (answer 1) (from "16 / 16")
  (wrong-if 8 "That is Q0, at half the clock. Each bit halves it again: 8, 4, 2, 1 MHz for Q0 to Q3.")
  (wrong-if 2 "That is Q2. Q3 halves once more.")
  (hint "Halve 16 four times."))
```

---

## A worked example

```example
(example
  (problem "A 3-bit counter is at 6. What does it show after 3 more edges?")
  (step "A 3-bit counter holds 0 to 7.")
  (step "6, then 7, then it wraps around to 0, then 1.")
  (answer "1"))
```

```check
(number
  (ask "A 3-bit counter is at 5. What does it show after 4 more edges?")
  (answer 1) (from "(5 + 4) - 8")
  (wrong-if 9 "9 does not fit in 3 bits, which hold 0 to 7. After 7 it wraps around to 0.")
  (hint "6, 7, 0, ..."))
```

---

## Practice

```check
(number
  (ask "How many different values does an 8-bit counter step through before it wraps around?")
  (answer 256) (from "2^8")
  (wrong-if 255 "255 is the largest value, but the count starts at 0. That makes 256 values.")
  (wrong-if 8 "8 is the number of bits. 8 bits make $2^8$ patterns.")
  (hint "0 to 255."))
```

```check
(choice
  (ask "A counter has an enable input like a register's. What happens at an edge with EN = 0?")
  (right "It keeps its count")
  (wrong "It goes back to 0"
    "That is what reset does. EN = 0 makes the register keep its value, so the count holds.")
  (wrong "It counts by 2"
    "EN = 0 means the register keeps Q. Nothing is added.")
  (hint "What does EN = 0 do to a register?"))
```

So: a counter is a register that stores Q + 1 at every edge, and it
wraps around to 0 after its largest value.
