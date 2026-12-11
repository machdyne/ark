# States and transitions

```lesson
(objective "Follow a state diagram: find the next state from the present state and the inputs.")
(minutes 25)
(keywords "state (of a machine)" "state machine" "transition (between states)" "state diagram" "next state")
```

A counter's register holds a number. Many machines need to hold
something else: where they are in a job. A coin-operated turnstile,
the gate at a subway entrance, is either locked or unlocked.

Each such situation is a **state**. A **state machine** is a
sequential circuit that is always in exactly one of a fixed set of
states, and at each rising clock edge moves to a state chosen by its
present state and its inputs.

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 3.4, finite state machines")
```

```check
(choice
  (ask "A state machine has the states LOCKED and UNLOCKED. How many of them is it in at one time?")
  (right "Exactly one")
  (wrong "Both, sometimes"
    "A state machine is always in exactly one state. Being locked and unlocked at once is not one of its states.")
  (wrong "None, between clock edges"
    "Its register always holds one state. It may move to another at a clock edge, but it is never in none.")
  (hint "A state machine is in one state at a time."))
```

---

## The state diagram

A move from one state to another is a **transition**. A
**state diagram** draws each state as a circle and each transition as
an arrow, labeled with the input that causes it. An arrow from a state
back to itself means "stay". The state an arrow leads to is the
**next state**: the state after the next clock edge.

The turnstile has two inputs, each 1 for one clock cycle: C when a
coin goes in, and P when someone pushes the arm. Here they never come
in the same cycle.

```figure
(fp1-state 90 120 32 "LOCKED" #t)
(fp1-state 240 120 32 "UNLOCKED" #f)
(fp1-link 90 120 240 120 32 -14 "C")
(fp1-link 240 120 90 120 32 -14 "P")
(fp1-loop 90 120 32 "P")
(fp1-loop 240 120 32 "C")
(text 160 210 "no input: stay in the same state" 'centre 'small)
(caption "The turnstile: the double ring is the present state")
```

```check
(choice
  (ask "The turnstile is LOCKED and P = 1: someone pushes. What is the next state?")
  (right "LOCKED")
  (wrong "UNLOCKED"
    "Pushing a locked turnstile does not open it. The arrow labeled P from LOCKED loops back to LOCKED.")
  (hint "Find the arrow labeled P that starts at LOCKED."))
```

---

## Following inputs

To trace a state machine, start at its present state and follow one
arrow per clock edge, chosen by the input in that cycle.

Move the slider through the cycles. The inputs are, in order: C, P, P,
C, C, P.

```figure
(define n (slider 'n 0 6 0 "Edges" 1))
(define ins '("C" "P" "P" "C" "C" "P"))
(define (step s i) (if (string=? i "C") 1 (if (string=? i "P") 0 s)))
(define (st k) (if (= k 0) 0 (step (st (- k 1)) (list-ref ins (- k 1)))))
(define s (st n))
(fp1-state 90 110 32 "LOCKED" (= s 0))
(fp1-state 240 110 32 "UNLOCKED" (= s 1))
(fp1-link 90 110 240 110 32 -14 "C")
(fp1-link 240 110 90 110 32 -14 "P")
(fp1-loop 90 110 32 "P")
(fp1-loop 240 110 32 "C")
(text 160 190 (if (= n 0) "start: LOCKED"
  (string-append "edge " (fmt n 0) ", input " (list-ref ins (- n 1)))) 'centre 'body)
```

```check
(choice
  (ask "Starting LOCKED, the inputs are C, P, P. What is the state after the 3rd edge?")
  (right "LOCKED")
  (wrong "UNLOCKED"
    "C unlocks it, then the first P locks it again. The second P pushes a locked arm, which keeps it LOCKED.")
  (hint "Use the slider and stop at 3 edges."))
```

---

## A worked example

```figure
(fp1-state 90 110 32 "LOCKED" #f)
(fp1-state 240 110 32 "UNLOCKED" #f)
(fp1-link 90 110 240 110 32 -14 "C")
(fp1-link 240 110 90 110 32 -14 "P")
(fp1-loop 90 110 32 "P")
(fp1-loop 240 110 32 "C")
(text 160 190 "no input: stay in the same state" 'centre 'small)
```

```example
(example
  (problem "The turnstile is UNLOCKED. The inputs are C, C, P. What are the states after each edge?")
  (step "C: a coin while unlocked. The arrow C from UNLOCKED loops back: UNLOCKED.")
  (step "C again: still UNLOCKED.")
  (step "P: someone goes through, and it locks: LOCKED.")
  (answer "UNLOCKED, UNLOCKED, LOCKED. The second coin was wasted."))
```

```check
(text
  (ask "Starting LOCKED, the inputs are P, C, nothing, P. What is the state after the 4th edge?")
  (accept "LOCKED")
  (wrong-if "UNLOCKED" "The coin at edge 2 unlocks it, and with no input it stays unlocked. But the push at edge 4 locks it again.")
  (hint "Follow one arrow per edge."))
```

---

## Practice

```figure
(fp1-state 90 110 32 "LOCKED" #f)
(fp1-state 240 110 32 "UNLOCKED" #f)
(fp1-link 90 110 240 110 32 -14 "C")
(fp1-link 240 110 90 110 32 -14 "P")
(fp1-loop 90 110 32 "P")
(fp1-loop 240 110 32 "C")
(text 160 190 "no input: stay in the same state" 'centre 'small)
```

```check
(number
  (ask "Every state of the turnstile has 2 arrows drawn leaving it, plus staying put with no input. How many arrows does its diagram have in all?")
  (answer 4) (from "2 * 2")
  (wrong-if 2 "Each of the 2 states has 2 arrows: one for C and one for P. That is 4, loops included.")
  (hint "2 states, 2 inputs."))
```

```check
(choice
  (ask "In a state diagram, what does an arrow that starts and ends at the same circle mean?")
  (right "For that input, the machine stays in that state")
  (wrong "The machine stops working"
    "The machine keeps running. The loop just says that, for this input, the next state is the same as the present one.")
  (wrong "That input is not allowed"
    "It is allowed. The loop shows what happens: the state does not change.")
  (hint "Where does the arrow lead?"))
```

So: a state machine is always in one state, and at each clock edge
follows the arrow its input picks in the state diagram.

# Lecture

## Where am I?

A counter holds a number. But many machines need to hold something
else: where they are in a job.

Think of a turnstile, the coin-operated gate at a subway entrance. At
any moment, it is either locked or unlocked.

Put in a coin, and it unlocks. Push through, and it locks again behind
you.

To build one, the circuit must remember which of these it is in. That
is what this lesson is about.

```figure
(define u (if (>= (said) 2) (modulo (floor (/ (seconds) 2)) 2) 0))
(fp1-box 110 30 100 36 "count: 5")
(if (>= (said) 1)
  (begin
    (rect 120 100 16 90 'grey)
    (frame 120 100 16 90 'ink 1)
    (if (= u 0)
      (line 136 120 220 120 'ink 4)
      (line 136 120 200 170 'ink 4))
    (text 250 110 (if (= u 0) "LOCKED" "UNLOCKED") 'centre 'small 'bold)))
(if (>= (said) 2) (text 250 135 (if (= u 0) "push: locks" "coin: unlocks") 'centre 'tiny))
(if (>= (said) 3) (text 160 225 "the circuit must remember" 'centre 'small))
```

---

## States

Each such situation is called a state. The turnstile has two: LOCKED
and UNLOCKED.

A state machine is a circuit that is always in exactly one of a fixed
set of states. Never two at once, and never none.

It can move only at a rising clock edge. Between edges, it holds its
state. A double ring marks the present state.

```figure
(fp1-state 90 120 32 "LOCKED" (>= (said) 2))
(fp1-state 240 120 32 "UNLOCKED" #f)
(if (>= (said) 1) (text 160 200 "exactly one at a time" 'centre 'body 'bold))
(if (>= (said) 2) (text 90 172 "present state" 'centre 'tiny))
```

---

## Arrows

A move from one state to another is a transition. A state diagram draws
each state as a circle, and each transition as an arrow.

Each arrow is labelled with the input that causes it. The turnstile has
two inputs. C is 1 for one cycle when a coin goes in. P is 1 when
someone pushes the arm.

The state an arrow leads to is the next state: the state the machine
will be in after the next clock edge.

```figure
(define lab (>= (said) 1))
(fp1-state 90 120 32 "LOCKED" #t)
(fp1-state 240 120 32 "UNLOCKED" #f)
(fp1-link 90 120 240 120 32 -14 (if lab "C" ""))
(fp1-link 240 120 90 120 32 -14 (if lab "P" ""))
(if lab (text 160 200 "C: coin     P: push" 'centre 'small))
(if (>= (said) 2) (text 160 222 "next state: after the next edge" 'centre 'small 'bold))
```

---

## Staying put

Some arrows leave a state and come straight back. A loop like this
means: for this input, stay.

Push a locked arm, and nothing happens. So P loops on LOCKED.

Put a coin into an unlocked turnstile, and it stays unlocked. The coin
is wasted. So C loops on UNLOCKED.

And with no input at all, the machine stays where it is.

```figure
(fp1-state 90 120 32 "LOCKED" #f)
(fp1-state 240 120 32 "UNLOCKED" #f)
(fp1-link 90 120 240 120 32 -14 "C")
(fp1-link 240 120 90 120 32 -14 "P")
(if (>= (said) 1) (fp1-loop 90 120 32 "P"))
(if (>= (said) 2) (fp1-loop 240 120 32 "C"))
(if (= (said) 0) (text 160 210 "a loop: stay" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 210 "no input: stay" 'centre 'body 'bold))
```

---

## One arrow at a time

People often read a state diagram like a map of roads, as if the
machine runs along every arrow at once. It does not.

At each clock edge, it takes exactly one arrow: the one that starts at
the present state and carries the present input.

So pushing a locked turnstile does not open it. Find the P arrow that
starts at LOCKED. It loops straight back.

```figure
(fp1-state 90 120 32 "LOCKED" #t)
(fp1-state 240 120 32 "UNLOCKED" #f)
(fp1-link 90 120 240 120 32 -14 "C")
(fp1-link 240 120 90 120 32 -14 "P")
(fp1-loop 90 120 32 "P")
(fp1-loop 240 120 32 "C")
(if (>= (said) 1) (text 160 200 "one edge: one arrow" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (arrow 40 56 76 76 'ink 1.5)
    (text 44 50 "this one" 'centre 'tiny)
    (text 160 222 "P from LOCKED: stay LOCKED" 'centre 'small)))
```

---

## Tracing

To trace a machine, start at its present state, and follow one arrow
per clock edge, chosen by that cycle's input.

Here the inputs are C, P, P, C, C, P. Watch the double ring move.

Coin: unlocked. Push: locked. Push again: still locked. Coin: unlocked.
Coin again: still unlocked, and a coin is wasted. Push: locked.

```figure
(define ins '("C" "P" "P" "C" "C" "P"))
(define e (if (>= (said) 1) (modulo (floor (/ (seconds) 1.5)) 7) 0))
(define (step s i) (if (string=? i "C") 1 0))
(define (st k) (if (= k 0) 0 (step (st (- k 1)) (list-ref ins (- k 1)))))
(define s (st e))
(fp1-state 90 110 32 "LOCKED" (= s 0))
(fp1-state 240 110 32 "UNLOCKED" (= s 1))
(fp1-link 90 110 240 110 32 -14 "C")
(fp1-link 240 110 90 110 32 -14 "P")
(fp1-loop 90 110 32 "P")
(fp1-loop 240 110 32 "C")
(text 160 195 (if (= e 0) "start: LOCKED"
  (string-append "edge " (fmt e 0) ", input " (list-ref ins (- e 1)))) 'centre 'body)
(if (>= (said) 1) (text 160 222 "C  P  P  C  C  P" 'centre 'small))
```

---

## An example, slowly

Start LOCKED. The inputs are P, then C, then nothing, then P.

Edge 1, input P. The P arrow from LOCKED loops back. Still LOCKED.

Edge 2, input C. The C arrow leads to UNLOCKED.

Edge 3, no input. Stay: UNLOCKED.

Edge 4, input P. The P arrow from UNLOCKED leads to LOCKED. After four
edges, the turnstile is locked again.

```figure
(define s (list-ref '(0 0 1 1 0) (said)))
(fp1-state 90 110 32 "LOCKED" (= s 0))
(fp1-state 240 110 32 "UNLOCKED" (= s 1))
(fp1-link 90 110 240 110 32 -14 "C")
(fp1-link 240 110 90 110 32 -14 "P")
(fp1-loop 90 110 32 "P")
(fp1-loop 240 110 32 "C")
(text 160 195
  (list-ref '("start: LOCKED" "edge 1, P: LOCKED" "edge 2, C: UNLOCKED"
              "edge 3, none: UNLOCKED" "edge 4, P: LOCKED") (said))
  'centre 'body 'bold)
```

---

## Inside the circuit

How does a circuit hold a state? With a register, like a counter's. The
turnstile's state fits in one bit: say 0 for LOCKED, and 1 for
UNLOCKED.

At each rising edge, the register takes in the next state. Gates work
out that next state from the present state and the inputs.

More states need more bits. Four states fit in two bits, and eight in
three.

```figure
(fp1-box 40 80 100 50 "next state")
(fp1-box 190 80 90 50 "register")
(arrow 140 105 190 105 'ink 1.5)
(line 280 105 300 105 'ink 1.5)
(line 300 105 300 190 'ink 1.5)
(line 300 190 20 190 'ink 1.5)
(line 20 190 20 115 'ink 1.5)
(arrow 20 115 40 115 'ink 1.5)
(text 160 184 "present state" 'centre 'tiny)
(if (= (said) 0) (text 235 70 "0 or 1" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (arrow 70 45 70 80 'ink 1.5) (text 70 40 "C" 'centre 'small 'bold)
    (arrow 110 45 110 80 'ink 1.5) (text 110 40 "P" 'centre 'small 'bold)
    (arrow 235 165 235 130 'ink 1.5) (text 235 176 "clk" 'centre 'tiny)))
(if (>= (said) 2) (text 160 225 "4 states: 2 bits    8 states: 3 bits" 'centre 'small))
```

---

## Everywhere

State machines are everywhere. A traffic light steps from green, to
yellow, to red, and back to green.

A washing machine moves from filling, to washing, to rinsing, to
spinning. A vending machine keeps track of the money put in so far.

Inside a processor, a state machine often decides what to do next.
Later in this course, you will write state machines yourself, in
Verilog.

```figure
(define p (modulo (floor (/ (seconds) 1.5)) 3))
(fp1-state 160 60 26 "GREEN" (= p 0))
(fp1-state 240 170 26 "YELLOW" (= p 1))
(fp1-state 80 170 26 "RED" (= p 2))
(fp1-link 160 60 240 170 26 0 "")
(fp1-link 240 170 80 170 26 0 "")
(fp1-link 80 170 160 60 26 0 "")
(if (>= (said) 1) (text 160 225 "fill, wash, rinse, spin" 'centre 'small))
```

---

## In short

A state machine is always in exactly one state. At each rising clock
edge, it moves to a next state chosen by its present state and its
inputs.

A state diagram draws states as circles and transitions as arrows,
each labelled with its input. A loop means stay.

To trace it, follow one arrow per edge. Next, the practice.

```figure
(fp1-state 90 110 32 "LOCKED" #t)
(fp1-state 240 110 32 "UNLOCKED" #f)
(fp1-link 90 110 240 110 32 -14 "C")
(fp1-link 240 110 90 110 32 -14 "P")
(if (>= (said) 1)
  (begin
    (fp1-loop 90 110 32 "P")
    (fp1-loop 240 110 32 "C")))
(if (>= (said) 2) (text 160 205 "one arrow per edge" 'centre 'body 'bold))
```

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 3.4, finite state machines")
```
