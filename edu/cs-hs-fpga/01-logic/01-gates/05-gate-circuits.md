# Circuits of gates

```lesson
(objective "Find the output of a circuit of 2-3 gates for given inputs, following the wires.")
(minutes 25)
(keywords "logic circuit" "junction (of wires)")
```

Gates can feed each other: the output of one gate goes into an input
of the next. A set of gates wired together like this is a
**logic circuit**. To find its output, work from the inputs forward, one gate
at a time.

Here, input B goes to two gates. Where one wire splits into two, the
drawing shows a dot: a **junction**. Wires that only cross, with no
dot, are not connected.

```figure
(define a (if (toggle 'a "A") 1 0))
(define b (if (toggle 'b "B") 1 0))
(define c (if (toggle 'c "C") 1 0))
(define p (* a b))
(define q (fp1-out 'xor b c))
(define o (max p q))
(text 14 55 "A" 'body 'bold) (text 14 115 "B" 'body 'bold) (text 14 175 "C" 'body 'bold)
(fp1-wire 28 50 100 50 a)
(fp1-wire 28 110 70 110 b)
(fp1-wire 70 70 70 150 b) (dot 70 110)
(fp1-wire 70 70 100 70 b) (fp1-wire 70 150 (fp1-ix 'xor 100) 150 b)
(fp1-wire 28 170 (fp1-ix 'xor 100) 170 c)
(fp1-gate 'and 100 40)
(fp1-gate 'xor 100 140)
(fp1-wire 150 60 180 60 p) (fp1-wire 180 60 180 100 p) (fp1-wire 180 100 (fp1-ix 'or 200) 100 p)
(fp1-wire 150 160 186 160 q) (fp1-wire 186 160 186 120 q) (fp1-wire 186 120 (fp1-ix 'or 200) 120 q)
(fp1-gate 'or 200 90)
(fp1-wire 250 110 280 110 o)
(fp1-lamp 294 110 o)
(text 160 52 (fmt p 0) 'centre 'small) (text 160 176 (fmt q 0) 'centre 'small)
(text 294 140 (fmt o 0) 'centre 'big)
(caption "out = (A AND B) OR (B XOR C)")
```

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 2.1, combinational circuits as gates wired together")
```

```check
(choice
  (ask "In the figure, how many gates does input B feed?")
  (right "2: the AND gate and the XOR gate")
  (wrong "1: only the AND gate"
    "Follow B to the dot. The dot means the wire splits, and one branch goes down to the XOR gate.")
  (wrong "3: every gate"
    "B goes into the AND and the XOR. The OR gate's inputs come from those two gates, not from B.")
  (hint "Look for the dot on B's wire and follow both branches."))
```

---

## Work forward

For A = 1, B = 1, C = 1:

- the AND gate gets 1 and 1, so it gives 1;
- the XOR gate gets 1 and 1, the same, so it gives 0;
- the OR gate gets 1 and 0, so it gives 1.

Set the toggles to check each gate's output, written beside it.

```figure
(define a (if (toggle 'a "A") 1 0))
(define b (if (toggle 'b "B") 1 0))
(define c (if (toggle 'c "C") 1 0))
(define p (* a b))
(define q (fp1-out 'xor b c))
(define o (max p q))
(text 14 55 "A" 'body 'bold) (text 14 115 "B" 'body 'bold) (text 14 175 "C" 'body 'bold)
(fp1-wire 28 50 100 50 a)
(fp1-wire 28 110 70 110 b)
(fp1-wire 70 70 70 150 b) (dot 70 110)
(fp1-wire 70 70 100 70 b) (fp1-wire 70 150 (fp1-ix 'xor 100) 150 b)
(fp1-wire 28 170 (fp1-ix 'xor 100) 170 c)
(fp1-gate 'and 100 40)
(fp1-gate 'xor 100 140)
(fp1-wire 150 60 180 60 p) (fp1-wire 180 60 180 100 p) (fp1-wire 180 100 (fp1-ix 'or 200) 100 p)
(fp1-wire 150 160 186 160 q) (fp1-wire 186 160 186 120 q) (fp1-wire 186 120 (fp1-ix 'or 200) 120 q)
(fp1-gate 'or 200 90)
(fp1-wire 250 110 280 110 o)
(fp1-lamp 294 110 o)
(text 160 52 (fmt p 0) 'centre 'small) (text 160 176 (fmt q 0) 'centre 'small)
(text 294 140 (fmt o 0) 'centre 'big)
(caption "out = (A AND B) OR (B XOR C)")
```

```check
(number
  (ask "In the same circuit, A = 0, B = 1 and C = 0. What does the XOR gate output?")
  (answer 1)
  (wrong-if 0 "The XOR gate's inputs are B and C, here 1 and 0. They differ, so XOR gives 1.")
  (hint "XOR's inputs are B and C."))
```

```check
(number
  (ask "With A = 0, B = 1 and C = 0, what is the circuit's output?")
  (answer 1)
  (wrong-if 0 "The AND gate gives 0, since A is 0. But the XOR gives 1, and OR needs only one input at 1.")
  (hint "AND gives 0 here. What does OR do with 0 and 1?"))
```

---

## Crossing and joining

A circuit drawing may have wires that cross. Without a dot, they are
two separate wires that happen to pass over each other on paper. With
a dot, they are one connected wire.

```check
(choice
  (ask "Two wires cross on a drawing with no dot where they meet. What does that mean?")
  (right "They are not connected")
  (wrong "They are connected"
    "Only a dot joins wires. Without one, the drawing just shows one wire passing over the other.")
  (wrong "The drawing is wrong"
    "Crossings are normal in large drawings. The rule is simply that a dot joins and a bare crossing does not.")
  (hint "What does a dot show?"))
```

---

## A worked circuit

```example
(example
  (problem "A NOT gate turns A over, and its output and B go into a NAND gate. Find the output for A = 0, B = 1.")
  (step "The NOT gate gets 0, so it gives 1.")
  (step "The NAND gate gets 1 and 1. AND would give 1; the bubble turns it into 0.")
  (answer "The output is 0."))
```

```example
(example
  (problem "Same circuit: NOT A and B into a NAND. Find the output for A = 1, B = 1.")
  (step "The NOT gate gets 1, so it gives 0.")
  (step (number (ask "The NAND gate gets 0 and 1. What does it give?") (answer 1)
    (wrong-if 0 "NAND is 0 only when both inputs are 1. One input is 0 here.")))
  (answer "The output is 1."))
```

---

## Practice

```check
(number
  (ask "Two inputs A and B go into an OR gate, and its output goes into a NOT gate. What is the output for A = 0, B = 0?")
  (answer 1)
  (wrong-if 0 "OR of 0 and 0 is 0, and the NOT turns that over into 1.")
  (hint "OR first, then NOT."))
```

```check
(number
  (ask "In the first figure's circuit, out = (A AND B) OR (B XOR C). For A = 1, B = 0 and C = 1, what is the output?")
  (answer 1)
  (wrong-if 0 "The AND gate gives 0 because B is 0. But B XOR C is 0 XOR 1, which is 1, and the OR passes it on.")
  (hint "Work out the AND gate and the XOR gate first."))
```

---

```check
(number
  (ask "For the same circuit, out = (A AND B) OR (B XOR C), how many of the 8 input patterns give an output of 0?")
  (answer 3)
  (true "3 = 8 - 5")
  (wrong-if 5 "That counts the patterns that give 1. The output is 0 only for 000, 011 and 100.")
  (wrong-if 1 "000 gives 0, but so do 011 and 100: in each, A AND B is 0 and B equals C.")
  (hint "The output is 0 only when A AND B is 0 and B XOR C is 0, so B must equal C."))
```

So: to find a circuit's output, work forward from the inputs, one gate
at a time, and follow every wire through its junctions.
