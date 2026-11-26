# The D flip-flop

```lesson
(objective "Say what a D flip-flop's output is after each rising clock edge, from a timing diagram.")
(minutes 25)
(keywords "sequential circuit" "flip-flop" "D flip-flop")
```

A combinational circuit forgets: change its inputs back, and its
outputs go back too. To count, or to remember a key press, a circuit
needs memory.

A **sequential circuit** is one whose outputs depend on what it has
stored, not only on its inputs now. Its memory is built from
**flip-flops**: circuits that each store one bit.

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 3.2, latches and flip-flops; section 3.2.3, the D flip-flop")
```

```check
(choice
  (ask "Which of these needs a sequential circuit?")
  (right "A lamp that turns on at one button press and stays on")
  (wrong "A lamp that is on only while a button is held"
    "That lamp just follows the button now: a wire, or a combinational circuit, does it. Staying on after the press needs memory.")
  (wrong "Adding two 4-bit numbers"
    "An adder's outputs depend only on its inputs now. It is combinational.")
  (hint "Which one must remember something that happened before?"))
```

---

## The D flip-flop

The most used flip-flop is the **D flip-flop**. It has a data input D,
a clock input, and an output Q.

- At each rising edge of the clock, Q takes the value D has just
  before the edge.
- At all other times, Q keeps its value, whatever D does.

Its symbol is a box with a small triangle at the clock input.

```figure
(fp1-box 110 60 100 100 "")
(text 122 95 "D" 'small 'bold) (text 196 95 "Q" 'small 'bold)
(path '(110 126 122 134 110 142) 'ink 1.5)
(fp1-wire 50 90 110 90 0) (text 44 95 "D" 'small 'right)
(fp1-wire 50 134 110 134 0) (text 44 139 "clk" 'small 'right)
(fp1-wire 210 90 270 90 0) (text 276 95 "Q" 'small)
(caption "A D flip-flop: the triangle marks the clock input")
```

```check
(choice
  (ask "D changes from 0 to 1 halfway between two rising edges. When does Q change?")
  (right "At the next rising edge")
  (wrong "At once, when D changes"
    "That is what a plain wire or a gate would do. A D flip-flop changes Q only at a rising clock edge.")
  (wrong "Never: Q keeps its first value for ever"
    "Q is updated at every rising edge. At the next one, it takes the new D.")
  (hint "When does a D flip-flop look at D?"))
```

---

## In a timing diagram

Here Q starts at 0. Follow it: at each rising edge, look at D just
before the edge, and Q takes that value until the next edge. Move the
slider to a rising edge.

```figure
(define d '(0 0 0 1 1 1 1 1 1 0 0 1 0 0 0 1 1 1 1 1))
(define q (fp1-dff d 0))
(define e (slider 'e 1 5 1 "Edge" 1))
(define ex (+ 60 (* 12 (- (* 4 e) 2))))
(line ex 30 ex 190 'grey 1)
(fp1-wave 60 40 12 24 (fp1-clock 5) "clk")
(fp1-wave 60 95 12 24 d "D")
(fp1-wave 60 150 12 24 q "Q")
(text 160 210 (string-append "edge " (fmt e 0) ": D was " (fmt (list-ref d (- (* 4 e) 3)) 0)
  ", so Q = " (fmt (list-ref q (- (* 4 e) 2)) 0)) 'centre 'small)
```

```check
(choice
  (ask "Between edges 3 and 4, D goes up to 1 for a moment and back down. What does Q do?")
  (right "Nothing: Q stays 0, because D is 0 again at edge 4")
  (wrong "Q goes up to 1 with it"
    "Q only changes at rising edges. At edge 4, D is back at 0, so the short pulse is never stored.")
  (wrong "Q goes to 1 at edge 4"
    "At edge 4, D is 0, not 1. The flip-flop stores what D is at the edge, not what it was earlier.")
  (hint "Move the slider to edge 4: what is D just before it?"))
```

---

## A worked example

```example
(example
  (problem "Q is 0. D is 1 before edge 1, 1 before edge 2, and 0 before edge 3. What is Q after each edge?")
  (step "Edge 1: D is 1, so Q becomes 1.")
  (step "Edge 2: D is still 1, so Q stays 1.")
  (step "Edge 3: D is 0, so Q becomes 0.")
  (answer "Q is 1, 1, 0."))
```

```check
(text
  (ask "Q is 1. D is 0, 0, 1, 1 just before the next 4 rising edges. Write Q after each edge, 4 bits.")
  (accept "0011")
  (wrong-if "1001" "That is Q one edge late. At each edge Q takes the D of that same edge, so after edge 1 Q is 0.")
  (wrong-if "1100" "That turns D over. A D flip-flop copies D; it does not invert it.")
  (hint "After each edge, Q equals the D just before that edge."))
```

---

## Practice

```check
(number
  (ask "In this timing diagram, Q starts at 0. What is Q just after edge 2?")
  (answer 1)
  (wrong-if 0 "Just before edge 2, D is 1, so Q becomes 1 there.")
  (hint "Find edge 2 and look at D just before it."))
```

```figure
(define d '(0 0 0 1 1 1 1 1 1 0 0 1 0 0 0 1 1 1 1 1))
(fp1-wave 60 50 12 24 (fp1-clock 5) "clk")
(fp1-wave 60 120 12 24 d "D")
(for-range 1 6 (lambda (e)
  (let ((ex (+ 60 (* 12 (- (* 4 e) 2)))))
    (line ex 40 ex 150 'grey 1)
    (text ex 34 (fmt e 0) 'centre 'tiny))))
(caption "The numbers mark the rising edges.")
```

```check
(choice
  (ask "How many bits does one flip-flop store?")
  (right "1")
  (wrong "8"
    "8 bits need 8 flip-flops, one each. A single flip-flop stores one bit.")
  (wrong "As many as the clock cycles it has seen"
    "It keeps only its latest value. Each edge replaces the bit it held.")
  (hint "It has one output, Q."))
```

So: a D flip-flop copies D to Q at each rising clock edge and holds it
until the next one; flip-flops are the memory of sequential circuits.
