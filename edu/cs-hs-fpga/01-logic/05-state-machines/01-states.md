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
