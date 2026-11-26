# The full adder

```lesson
(objective "Give the sum and carry out of a full adder for any three input bits.")
(minutes 20)
(keywords "full adder" "carry in" "carry out")
```

A **full adder** adds three bits: A, B, and a **carry in**, written Cin,
that comes from the place to its right. Its outputs are the sum bit S
and a **carry out**, Cout, that goes to the place to its left.

Three bits add up to at most 3, which is 11 in binary, so two output
bits are always enough.

```figure
(define a (if (toggle 'a "A") 1 0))
(define b (if (toggle 'b "B") 1 0))
(define ci (if (toggle 'ci "Cin") 1 0))
(define (row k) (let* ((x (fp1-bit k 2)) (y (fp1-bit k 1)) (z (fp1-bit k 0)) (t (+ x y z)))
  (list x y z (fp1-bit t 1) (fp1-bit t 0))))
(fp1-table 14 30 '("A" "B" "Cin" "Cout" "S")
  (list (row 0) (row 1) (row 2) (row 3) (row 4) (row 5) (row 6) (row 7)) (+ (* 4 a) (* 2 b) ci))
(define t (+ a b ci))
(fp1-box 200 60 70 70 "FA")
(fp1-wire 220 30 220 60 a) (fp1-wire 250 30 250 60 b) (text 220 24 "A" 'centre 'small) (text 250 24 "B" 'centre 'small)
(fp1-wire 270 95 300 95 ci) (text 300 88 "Cin" 'right 'tiny)
(fp1-wire 170 95 200 95 (fp1-bit t 1)) (text 170 88 "Cout" 'left 'tiny)
(fp1-wire 235 130 235 160 (fp1-bit t 0)) (text 235 175 "S" 'centre 'small)
(text 235 205 (string-append (fmt a 0) "+" (fmt b 0) "+" (fmt ci 0) " = " (fp1-bin t 2)) 'centre 'body)
(caption "A full adder and its truth table")
```

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 5.2.1, half and full adders")
```

```check
(text
  (ask "A full adder gets A = 1, B = 0, Cin = 1. Write Cout then S, two bits.")
  (accept "10") (accept "1 0")
  (wrong-if "01" "1 + 0 + 1 is two, which is 10: Cout = 1 and S = 0. 01 would be one.")
  (wrong-if "11" "11 is three. Here only two of the inputs are 1.")
  (hint "Count the 1s among the three inputs, then write the count in binary."))
```

---

## Count the ones

A full adder simply counts how many of its three inputs are 1, and
writes that count as two bits:

- no 1s: Cout S = 00
- one 1: 01
- two 1s: 10
- three 1s: 11

```check
(text
  (ask "A full adder gets A = 1, B = 1, Cin = 1. Write Cout then S.")
  (accept "11") (accept "1 1")
  (wrong-if "10" "That is two. All three inputs are 1, so the count is three: 11.")
  (hint "Three in binary."))
```

---

## Its gates

As expressions:

- `S = A XOR B XOR Cin`: S is 1 when an odd number of inputs are 1.
- `Cout = AB + ACin + BCin`: Cout is 1 when at least two inputs are 1.

Cout is the vote circuit from the Boolean algebra unit. One common way
to build a full adder is from two half adders and an OR gate.

```check
(choice
  (ask "Why is S 1 when an odd number of the inputs are 1?")
  (right "One 1 gives sum 01 and three 1s give 11: both end in 1")
  (wrong "Because S is the AND of the three inputs"
    "AND gives 1 only when all three are 1. But one input at 1 also makes S = 1.")
  (wrong "Because S is the OR of the three inputs"
    "OR gives 1 for two 1s as well, but two 1s add to 10, so S = 0.")
  (hint "Look at the list of counts: which ones end in 1?"))
```

---

## Practice

```example
(example
  (problem "A full adder gets A = 0, B = 1, Cin = 1. Find Cout and S.")
  (step "Two of the inputs are 1.")
  (step "Two is 10 in binary.")
  (answer "Cout = 1, S = 0."))
```

```check
(number
  (ask "A full adder gets A = 0, B = 0, Cin = 1. What is S?")
  (answer 1)
  (wrong-if 0 "The carry in counts as an input bit too. One input is 1, so the sum is 01, and S = 1.")
  (hint "Count all three inputs, Cin included."))
```

---

```check
(number
  (ask "In how many of the 8 rows of the full adder's table is Cout = 1?")
  (answer 4)
  (true "4 = 3 + 1")
  (wrong-if 1 "Cout is 1 whenever at least two inputs are 1, not only when all three are. That is rows 011, 101, 110 and 111.")
  (wrong-if 3 "Rows with exactly two 1s give Cout = 1, and so does 111.")
  (hint "Count the rows with two or three 1s."))
```

```check
(choice
  (ask "Where does a full adder's Cout go, in a longer sum?")
  (right "To the Cin of the full adder for the next place on the left")
  (wrong "To the Cin of the full adder on the right"
    "A carry moves to the place worth more, which is on the left, as in base ten.")
  (wrong "It is thrown away"
    "Only the last carry, out of the MSB, has nowhere to go. Every other carry goes into the next place.")
  (hint "In base ten, where does a carry go?"))
```

So: a full adder adds A, B and a carry in, giving a sum bit and a carry
out, which is just the count of its 1s in binary.
