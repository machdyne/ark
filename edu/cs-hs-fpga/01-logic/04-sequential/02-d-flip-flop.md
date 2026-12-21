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

# Lecture

## Circuits that remember

Every circuit so far forgets. Change its inputs back, and its outputs
go back too. The top lamp is on only while the button is held.

The bottom lamp should stay on after one press. For that, the circuit
must remember that the press happened.

A circuit whose outputs depend on what it has stored, not only on its
inputs now, is a sequential circuit.

```figure
(define p (if (< (modulo (seconds) 3) 1) 1 0))
(define (btn y v)
  (if (= v 1) (rect 40 (- y 12) 40 24 'grey))
  (frame 40 (- y 12) 40 24 'ink 1.5)
  (text 60 (+ y 5) "push" 'centre 'small))
(btn 80 p)
(fp1-wire 80 80 180 80 p)
(fp1-lamp 192 80 p)
(text 212 85 "while held" 'small)
(if (>= (said) 1)
  (begin
    (btn 150 p)
    (fp1-wire 80 150 110 150 p)
    (fp1-box 110 135 60 30 "memory")
    (fp1-wire 170 150 180 150 1)
    (fp1-lamp 192 150 1)
    (text 212 155 "stays on" 'small)))
(if (>= (said) 2) (text 160 205 "sequential: it remembers" 'centre 'small 'bold))
```

---

## The D flip-flop

The memory of a sequential circuit is built from flip-flops. Each
flip-flop stores one bit.

The most used kind is the D flip-flop. It has a data input, D, a clock
input, and an output, Q. Q shows the bit it stores.

In its symbol, the small triangle marks the clock input.

```figure
(still
  (fp1-box 110 60 100 100 "")
  (path '(110 126 122 134 110 142) 'ink 1.5)
  (line 50 90 110 90 'ink 1.5)
  (line 50 134 110 134 'ink 1.5)
  (line 210 90 270 90 'ink 1.5))
(if (= (said) 0) (text 160 115 "1 bit" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 122 95 "D" 'small 'bold)
    (text 196 95 "Q" 'small 'bold)
    (text 44 95 "D" 'small 'right)
    (text 44 139 "clk" 'small 'right)
    (text 276 95 "Q" 'small)
    (text 160 200 "D flip-flop" 'centre 'body 'bold)))
(if (>= (said) 2) (arrow 160 178 126 140 'ink 1.5))
```

---

## The rule

Here is the whole rule. At each rising edge of the clock, Q takes the
value that D has just before the edge.

At every other moment, Q keeps its value, whatever D does.

Think of a camera that takes one photo at each rising edge. Q shows
the latest photo of D. Between photos, D can move around, and the
photo does not change.

```figure
(define d '(0 1 1 1 1 0 0 1 0 0 0 1))
(still
  (fp1-wave 70 70 18 24 (fp1-clock 3) "clk")
  (fp1-wave 70 115 18 24 d "D")
  (fp1-wave 70 160 18 24 (fp1-dff d 0) "Q")
  (for-range 0 3 (lambda (i) (line (+ 106 (* 72 i)) 64 (+ 106 (* 72 i)) 188 'grey 1))))
(define s (said))
(if (>= s 2) (for-range 0 3 (lambda (i) (text (+ 106 (* 72 i)) 58 "snap" 'centre 'small))))
(text 160 210
  (cond ((= s 0) "rising edge: Q takes D")
        ((= s 1) "between edges: Q holds")
        (else "a photo of D at each edge"))
  'centre 'small 'bold)
```

---

## Watch it

Now watch a timing diagram drawn as time passes. Q starts at 0.

At each rising edge, look at D just before it. Edge 1: D is 0, so Q
stays 0. Edge 2: D is 1, so Q becomes 1.

Edge 3: D is 0, so Q drops to 0. Edge 4: D is 0 again. Edge 5: D is 1,
and Q rises.

Notice that Q only ever changes at a rising edge. Every step in Q lines
up with a step up in the clock.

```figure
(define d '(0 0 0 1 1 1 1 1 1 0 0 1 0 0 0 1 1 1 1 1))
(define q (fp1-dff d 0))
(define clk (fp1-clock 5))
(define k (min 20 (+ 1 (modulo (floor (* 2 (seconds))) 24))))
(define (ex e) (+ 60 (* 11 (- (* 4 e) 2))))
(fp1-wavef 60 45 11 24 k (lambda (j) (list-ref clk j)) "clk")
(fp1-wavef 60 100 11 24 k (lambda (j) (list-ref d j)) "D")
(fp1-wavef 60 155 11 24 k (lambda (j) (list-ref q j)) "Q")
(if (>= (said) 1)
  (for-range 1 6
    (lambda (e) (if (> k (- (* 4 e) 2)) (text (ex e) 36 (fmt e 0) 'centre 'small)))))
(if (>= (said) 3)
  (for-range 1 6 (lambda (e) (line (ex e) 40 (ex e) 184 'grey 1))))
```

---

## Two mistakes

The first mistake is to let Q follow D at once, as a wire would.
Between edges 3 and 4, D goes up to 1 for a moment.

A wire would pass that pulse on. The flip-flop does not. At edge 4, D
is back at 0, so the pulse is never stored.

The second mistake is to be one edge late, giving Q the D of the edge
before. At each edge, Q takes the D of that same edge, from just
before it.

```figure
(define d '(0 0 0 1 1 1 1 1 1 0 0 1 0 0 0 1 1 1 1 1))
(define (ex e) (+ 60 (* 11 (- (* 4 e) 2))))
(still
  (fp1-wave 60 45 11 24 (fp1-clock 5) "clk")
  (fp1-wave 60 100 11 24 d "D")
  (fp1-wave 60 155 11 24 (fp1-dff d 0) "Q")
  (for-range 1 6 (lambda (e) (text (ex e) 36 (fmt e 0) 'centre 'small))))
(define s (said))
(if (<= s 1) (frame 175 94 24 36 'ink 1.5))
(if (= s 1) (frame 175 149 24 36 'ink 1.5))
(if (= s 0) (text 160 207 "a short pulse on D" 'centre 'small))
(if (= s 1) (text 160 207 "never stored: Q stays 0" 'centre 'small 'bold))
(if (>= s 2)
  (begin
    (line (ex 2) 40 (ex 2) 184 'grey 1)
    (frame (- (ex 2) 13) 94 12 36 'ink 1.5)
    (text 160 207 "Q takes the D just before this edge" 'centre 'small 'bold)))
```

---

## An example, slowly

Here is an example. Q starts at 1. Just before the next four rising
edges, D is 0, 0, 1 and 1.

Edge 1: D is 0, so Q drops to 0. It held a 1, but the flip-flop copies
D, whatever it held before.

Edge 2: D is still 0, so Q stays 0.

Edge 3: D is now 1, so Q becomes 1. Edge 4: D is 1 again, and Q
stays 1.

So after the four edges, Q is 0, 0, 1, 1: the D values, one for each
edge.

```figure
(define d '(0 0 0 0 0 0 0 0 1 1 1 1 1 1 1 1))
(define q (fp1-dff d 1))
(define s (said))
(define (ex e) (+ 70 (* 13 (- (* 4 e) 2))))
(define qn (cond ((= s 0) 2) ((= s 1) 6) ((= s 2) 10) (else 16)))
(still
  (fp1-wave 70 50 13 24 (fp1-clock 4) "clk")
  (fp1-wave 70 100 13 24 d "D")
  (for-range 1 5 (lambda (e) (text (ex e) 38 (fmt e 0) 'centre 'small))))
(fp1-wavef 70 150 13 24 qn (lambda (j) (list-ref q j)) "Q")
(if (and (>= s 1) (<= s 3)) (line (ex s) 44 (ex s) 178 'grey 1))
(if (= s 3) (line (ex 4) 44 (ex 4) 178 'grey 1))
(if (>= s 4) (text 160 207 "Q after each edge: 0 0 1 1" 'centre 'small 'bold))
```

---

## Why an edge?

Why only at an edge? Gates take a little time to settle after their
inputs change. For a moment, their outputs can even be wrong.

A flip-flop that takes its photo only at the edge ignores all of that.
By the time the edge comes, the values have settled.

And every flip-flop on the same clock steps at the same instant. The
whole circuit moves in clean, separate steps.

There is a catch: D must be steady for a short time before the edge.
That is the next lesson.

```figure
(still
  (fp1-wave 80 40 25 24 (fp1-clock 2) "clk")
  (fp1-wave 80 85 25 24 '(0 0 0 1 0 1 1 1) "gate"))
(define s (said))
(if (= s 0) (frame 150 78 60 38 'ink 1.5))
(if (>= s 1)
  (begin
    (line 230 34 230 115 'grey 1)
    (text 220 130 "settled by the edge" 'centre 'small)))
(if (>= s 2)
  (begin
    (fp1-box 60 140 50 26 "FF")
    (fp1-box 135 140 50 26 "FF")
    (fp1-box 210 140 50 26 "FF")
    (line 50 180 235 180 'ink 1.5)
    (for-range 0 3 (lambda (i) (line (+ 85 (* 75 i)) 166 (+ 85 (* 75 i)) 180 'ink 1.5)))
    (text 44 184 "clk" 'right 'small)))
(if (>= s 3) (text 160 210 "D steady before the edge: next" 'centre 'small 'bold))
```

---

## Everywhere

Flip-flops are the memory inside every digital chip. One flip-flop
holds one bit, so 8 bits need 8 flip-flops, side by side on one clock.

Soon you will put them in rows to make registers, and add gates to make
counters and shift registers.

```figure
(define n (list-ref '(178 77 200 15) (modulo (floor (/ (seconds) 2)) 4)))
(still
  (for-range 0 8
    (lambda (k)
      (frame (+ 50 (* 30 k)) 80 24 30 'ink 1.5)
      (line (+ 62 (* 30 k)) 110 (+ 62 (* 30 k)) 130 'ink 1.5)))
  (line 50 130 284 130 'ink 1.5)
  (text 44 134 "clk" 'right 'small)
  (text 160 60 "8 flip-flops, one clock" 'centre 'small 'bold))
(for-range 0 8
  (lambda (k) (text (+ 62 (* 30 k)) 101 (if (= 1 (fp1-bit n (- 7 k))) "1" "0") 'centre 'body 'bold)))
(if (>= (said) 1) (text 160 190 "register, counter, shift register" 'centre 'small))
```

---

## In short

A sequential circuit remembers. Its memory is made of flip-flops, each
storing one bit.

A D flip-flop copies D to Q at each rising clock edge, using the value
D has just before the edge.

Between edges, Q holds, whatever D does. Next, the practice.

```figure
(still
  (fp1-box 110 40 100 80 "")
  (path '(110 96 122 104 110 112) 'ink 1.5)
  (text 122 70 "D" 'small 'bold)
  (text 196 70 "Q" 'small 'bold))
(if (= (said) 0) (text 160 160 "flip-flop: 1 bit" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 160 "rising edge: Q takes D" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 190 "between edges: Q holds" 'centre 'body))
```
