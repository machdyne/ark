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
