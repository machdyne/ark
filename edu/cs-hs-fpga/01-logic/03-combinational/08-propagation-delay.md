# Propagation delay

```lesson
(objective "Find how long a circuit takes to settle from its gate delays and its longest path.")
(minutes 25)
(keywords "delay (of a gate)" "propagation delay" "critical path" "glitch")
```

A gate's output does not change at the very instant its inputs do.
Transistors take a little time to switch, so there is a **delay**. The
longest time from an
input changing to the output being steady again is the gate's
**propagation delay**.

In chips today these delays are tiny, often well under a nanosecond
(ns), which is a billionth of a second. But a circuit has many gates,
one after another, and their delays add up.

In this lesson, suppose each gate has a delay of exactly 1 ns. Real
gates differ, but the method is the same.

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 2.9, timing: propagation delay, critical path, glitches")
```

```check
(number
  (ask "A signal passes through 3 gates, one after another, each with a delay of 1 ns. How many ns until the last output is steady?")
  (answer 3) (from "3 * 1")
  (wrong-if 1 "The gates work one after another: the second cannot settle before the first has. The delays add.")
  (hint "Add up the delays along the way."))
```

---

## The critical path

An input may reach the output along several paths, through different
gates. The output is only steady when the slowest path has settled.
The path with the longest delay is the **critical path**, and its delay
is the circuit's propagation delay.

```example
(example
  (problem "In `Y = A'B + C`, built as a NOT, an AND and an OR, find the critical path. Each gate takes 1 ns.")
  (step "A goes through the NOT, the AND and the OR: 3 ns.")
  (step "B goes through the AND and the OR: 2 ns.")
  (step "C goes through the OR only: 1 ns.")
  (answer "The critical path is from A: 3 ns."))
```

```check
(number
  (ask "In the circuit `(A AND B) OR (B XOR C)`, each gate takes 1 ns. What is its propagation delay, in ns?")
  (answer 2)
  (wrong-if 3 "There are 3 gates, but no path goes through all of them. Each input passes through 2: the AND or the XOR, then the OR.")
  (wrong-if 1 "Every input passes through two gates on its way out, so it takes 2 ns.")
  (hint "Count the gates along the longest path from an input to the output."))
```

---

## A glitch

While a circuit settles, its output can be wrong for a moment. A short
wrong pulse like this is a **glitch**.

`Y = A + A'` should always be 1. But when A falls from 1 to 0, the NOT
gate's output rises 1 ns late. For that 1 ns, both inputs of the OR
are 0, and the OR, 1 ns later again, gives a 0 pulse.

```figure
(define (at l k) (if (< k 0) (car l) (list-ref l k)))
(define a '(1 1 1 0 0 0 0 0 0 0))
(define na (map (lambda (k) (- 1 (at a (- k 1)))) '(0 1 2 3 4 5 6 7 8 9)))
(define y (map (lambda (k) (max (at a (- k 1)) (at na (- k 1)))) '(0 1 2 3 4 5 6 7 8 9)))
(for-range 0 11 (lambda (k) (line (+ 60 (* k 24)) 30 (+ 60 (* k 24)) 170 'grey 0.5)))
(fp1-wave 60 40 24 24 a "A")
(fp1-wave 60 90 24 24 na "A'")
(fp1-wave 60 140 24 24 y "Y")
(for-range 0 10 (lambda (k) (text (+ 72 (* k 24)) 190 (fmt k 0) 'centre 'tiny)))
(text 180 206 "time (ns)" 'centre 'tiny)
(caption "Y = A + A': a glitch when A falls")
```

```check
(number
  (ask "In the figure, how many ns long is the glitch on Y?")
  (answer 1)
  (wrong-if 2 "The two OR inputs are both 0 for only 1 ns, from 3 to 4. So the 0 pulse on Y is 1 ns long, just delayed by the OR.")
  (hint "For how long are A and A' both 0?"))
```

---

## Why it matters

Because of delays, a circuit's outputs can be used only after its
critical path has settled. The next unit shows how a clock makes a
whole computer wait just long enough.

```example
(example
  (problem "In a 4-bit ripple-carry adder, suppose a carry takes 2 ns to pass through each full adder. How long can the carry take to ripple from the LSB's adder out of the MSB's?")
  (step "The carry may have to pass through all 4 full adders.")
  (step "4 times 2 ns is 8 ns.")
  (answer "8 ns."))
```

```check
(number
  (ask "With the same 2 ns per full adder, how long can the carry take in a 32-bit ripple-carry adder, in ns?")
  (answer 64) (from "32 * 2")
  (wrong-if 8 "That is for 4 bits. A 32-bit adder has 32 full adders in its carry chain.")
  (wrong-if 34 "The delays multiply by the number of adders, not add 2 once: 32 times 2 ns.")
  (hint "32 full adders, 2 ns each."))
```

---

## Practice

```check
(choice
  (ask "Why do bigger ripple-carry adders get slower?")
  (right "The carry chain gets longer, so the critical path does too")
  (wrong "Their gates are slower"
    "Each gate is just as fast. There are more of them in a row on the carry path.")
  (wrong "They have more inputs to read"
    "All the input bits arrive at once. The time goes on the carry passing from adder to adder.")
  (hint "Where is the critical path in a ripple-carry adder?"))
```

```check
(number
  (ask "Each gate takes 1 ns. A circuit's paths go through 2, 4 and 3 gates. When is its output steady, in ns?")
  (answer 4)
  (wrong-if 9 "The paths run side by side, not one after another. Only the longest one counts.")
  (wrong-if 2 "The output is steady only when the slowest path has settled.")
  (hint "Find the critical path."))
```

So: every gate takes a little time, the longest path sets how soon the
output is steady, and before that it may glitch.
