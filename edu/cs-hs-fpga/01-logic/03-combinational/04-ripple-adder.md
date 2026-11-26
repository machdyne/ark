# A 4-bit adder

```lesson
(objective "Trace a 4-bit ripple-carry adder and say when its result is too big for 4 bits.")
(minutes 25)
(keywords "ripple-carry adder" "carry chain" "overflow (of an adder)")
```

To add two 4-bit numbers, use one full adder for each place, and wire
each carry out to the carry in of the next place on the left. These
carry wires form a **carry chain**. The carry into the LSB's adder
is 0.

This is a **ripple-carry adder**: a carry can ripple from the right
end to the left end, one full adder after another. Above each full
adder, the left bit is from A and the right one from B. Move the
sliders and follow the carries.

```figure
(define a (slider 'a 0 15 5 "A" 1))
(define b (slider 'b 0 15 3 "B" 1))
(define c1 (fp1-bit (+ (fp1-bit a 0) (fp1-bit b 0)) 1))
(define c2 (fp1-bit (+ (fp1-bit a 1) (fp1-bit b 1) c1) 1))
(define c3 (fp1-bit (+ (fp1-bit a 2) (fp1-bit b 2) c2) 1))
(define c4 (fp1-bit (+ (fp1-bit a 3) (fp1-bit b 3) c3) 1))
(define (carry i) (list-ref (list 0 c1 c2 c3 c4) i))
(define (sum i) (fp1-bit (+ (fp1-bit a i) (fp1-bit b i) (carry i)) 0))
(for-range 0 4 (lambda (i)
  (let ((x (- 250 (* i 70))))
    (fp1-box x 70 44 44 "FA")
    (fp1-wire (+ x 12) 40 (+ x 12) 70 (fp1-bit a i)) (fp1-wire (+ x 32) 40 (+ x 32) 70 (fp1-bit b i))
    (text (+ x 12) 34 (fmt (fp1-bit a i) 0) 'centre 'small) (text (+ x 32) 34 (fmt (fp1-bit b i) 0) 'centre 'small)
    (fp1-wire (+ x 22) 114 (+ x 22) 140 (sum i))
    (text (+ x 22) 156 (fmt (sum i) 0) 'centre 'body 'bold)
    (fp1-wire (+ x 44) 92 (+ x 70) 92 (carry i))
    (text (+ x 57) 86 (fmt (carry i) 0) 'centre 'tiny))))
(fp1-wire 10 92 40 92 (carry 4)) (text 20 86 (fmt (carry 4) 0) 'centre 'tiny)
(text 22 112 "Cout" 'centre 'tiny)
(text 4 37 "A B" 'small 'bold)
(text 160 190 (string-append (fmt a 0) " + " (fmt b 0) " = " (fp1-bin (+ a b) 5)
  (if (> (+ a b) 15) "  overflow!" "")) 'centre 'body)
(caption "4 full adders, the LSB on the right")
```

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 5.2.1, ripple-carry adder")
```

```check
(number
  (ask "Add 0101 + 0011 with the adder. How many of its 4 full adders have a carry out of 1?")
  (answer 3)
  (wrong-if 1 "Follow it: the 1s place gives a carry, and so do the 2s and 4s places, because each gets that carry plus a 1.")
  (wrong-if 4 "The MSB's adder gets 0 + 0 + carry 1, which is 01: it writes 1 and carries nothing out.")
  (hint "Set A = 5 and B = 3 and count the carry wires that are thick."))
```

---

## Too big for 4 bits

4 bits hold 0 to 15. If A + B is 16 or more, the sum does not fit, and
the MSB's adder has a carry out of 1. This is **overflow**: the 4 sum
bits alone are wrong.

For example, 1100 + 0110 is 12 + 6 = 18, which is 10010. The 4 sum
bits read 0010, which is 2, and the carry out is 1.

```check
(choice
  (ask "A 4-bit adder adds 1000 + 1000. What happens?")
  (right "The sum bits are 0000 and the carry out is 1: overflow")
  (wrong "The sum is 10000, all five bits kept"
    "Only 4 sum bits come out. The fifth bit is the carry out, which tells you the sum did not fit.")
  (wrong "The sum bits are 1111, the largest it can show"
    "An adder does not stop at the top. 8 + 8 = 16 is 10000: the sum bits are 0000, and the 1 goes to the carry out.")
  (hint "8 + 8 = 16. Write 16 in 5 bits."))
```

---

## A worked trace

```example
(example
  (problem "Trace 0110 + 0111 through the adder.")
  (step "1s place: 0 + 1 + 0 = 01. S = 1, carry 0.")
  (step "2s place: 1 + 1 + 0 = 10. S = 0, carry 1.")
  (step "4s place: 1 + 1 + 1 = 11. S = 1, carry 1.")
  (step "8s place: 0 + 0 + 1 = 01. S = 1, carry out 0.")
  (answer "Sum 1101, which is 13; no overflow."))
```

```example
(example
  (problem "Trace 1001 + 1000 through the adder.")
  (step "1s place: 1 + 0 + 0 = 01. S = 1, carry 0.")
  (step "2s and 4s places: 0 + 0 + 0. S = 0, carry 0.")
  (step (text (ask "8s place: 1 + 1 + 0. Write the carry out, then the S of this place.") (accept "10")
    (wrong-if "01" "1 + 1 is 10: the carry is 1 and S is 0.")))
  (answer "Sum bits 0001 with a carry out of 1: 9 + 8 = 17 overflows."))
```

---

## Practice

```check
(number
  (ask "A 4-bit adder adds 1010 + 0101. What is the sum, in base ten?")
  (answer 15) (from "10 + 5")
  (wrong-if 0 "No place has two 1s here, so there are no carries and no overflow. The sum is 1111.")
  (hint "Each place has exactly one 1."))
```

```check
(choice
  (ask "Which of these sums overflows a 4-bit adder?")
  (right "9 + 7")
  (wrong "7 + 7"
    "7 + 7 = 14, which fits: 4 bits reach 15.")
  (wrong "15 + 0"
    "15 + 0 = 15, the largest number that still fits.")
  (hint "Overflow means a sum of 16 or more."))
```

---

```check
(number
  (ask "A 4-bit adder adds 1111 + 0001. What number do its 4 sum bits show?")
  (answer 0)
  (true "15 + 1 - 16 = 0")
  (wrong-if 16 "16 needs 5 bits, 10000. The 4 sum bits are 0000; the 1 is the carry out.")
  (wrong-if 15 "The adder does not stop at 15. 1111 + 1 carries all the way out.")
  (hint "15 + 1 = 16 = 10000."))
```

So: a ripple-carry adder is a chain of full adders, each carry feeding
the next place, and a carry out of the MSB means overflow.
