# State tables

```lesson
(objective "Write a state diagram as a state table, and say how a register and gates make it run.")
(minutes 25)
(keywords "state table" "state encoding" "state register" "next-state logic" "Moore machine")
```

A diagram is easy to read, but to build a machine you need a table. A
**state table** has one row for each present state and input, and
gives the next state.

Here is the turnstile:

| present state | input | next state |
| LOCKED | none | LOCKED |
| LOCKED | C | UNLOCKED |
| LOCKED | P | LOCKED |
| UNLOCKED | none | UNLOCKED |
| UNLOCKED | C | UNLOCKED |
| UNLOCKED | P | LOCKED |

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 3.4: state transition tables, state encodings, Moore machines")
```

```check
(choice
  (ask "How many rows does a state table need for 3 states and 2 possible inputs?")
  (right "6")
  (wrong "5"
    "Every state needs a row for every input: 3 times 2 is 6, not 3 + 2.")
  (wrong "3"
    "One row per state is not enough: the next state depends on the input too. Each state needs a row for each input.")
  (hint "Every pair of a state and an input gets a row."))
```

---

## States as bits

The register that holds a machine's state is its **state register**.
A register can only hold bits, so each state gets a bit pattern. This
choice is the **state encoding**. For the turnstile, one bit S is
enough: LOCKED is 0 and UNLOCKED is 1.

With n flip-flops there are $2^n$ patterns, so 3 or 4 states need 2
flip-flops, and 5 to 8 states need 3.

```check
(number
  (ask "A state machine has 5 states. How many flip-flops does its state register need, at least?")
  (answer 3)
  (true "2^2 < 5") (true "2^3 >= 5")
  (wrong-if 5 "One flip-flop per state works, but it is more than needed. 3 bits make 8 patterns, enough for 5 states.")
  (wrong-if 2 "2 bits make only 4 patterns, one too few for 5 states.")
  (hint "Find the smallest n with $2^n$ at least 5."))
```

---

## The machine

A state machine is a state register plus combinational logic that
works out the next state, its **next-state logic**. With S, C and P as bits, the state table
becomes a truth table, and its expression is

`next S = C + SP'`

At each rising edge, the register stores the next S. Tick the toggles.

```figure
(define s (if (toggle 's "S now") 1 0))
(define c (if (toggle 'c "C") 1 0))
(define p (if (toggle 'p "P") 1 0))
(define ns (max c (* s (- 1 p))))
(fp1-box 40 70 80 60 "register")
(fp1-box 180 70 90 60 "C + SP'")
(fp1-wire 120 100 180 100 s) (text 150 92 (string-append "S = " (fmt s 0)) 'centre 'tiny)
(fp1-wire 150 40 180 80 c) (text 150 36 "C" 'centre 'tiny)
(fp1-wire 290 40 270 80 p) (text 290 36 "P" 'centre 'tiny)
(path '(225 130 225 170 20 170 20 100 40 100) 'ink (if (= ns 1) 3 1))
(text 120 190 (string-append "next S = " (fmt ns 0) (if (= ns 1) ": UNLOCKED" ": LOCKED")) 'centre 'body)
(caption "A state register and its next-state logic")
```

```check
(number
  (ask "With S = 1 (UNLOCKED), C = 0 and P = 1, what is the next S?")
  (answer 0)
  (wrong-if 1 "C is 0, and SP' is 1 · 0 = 0, so next S is 0. A push locks it again.")
  (hint "Work out C + SP'."))
```

---

## Outputs

The turnstile's lock is engaged exactly when the state is LOCKED. An
output that depends only on the present state is how a
**Moore machine** works: in a Moore machine, every output is set by
the state alone, not by the inputs.

```check
(choice
  (ask "In a Moore machine, when can an output change?")
  (right "Only when the state changes, at a clock edge")
  (wrong "Whenever an input changes"
    "That would make the output depend on the inputs directly. In a Moore machine, outputs come from the state alone.")
  (wrong "Never"
    "Outputs change with the state. Each state has its own outputs.")
  (hint "What does a Moore machine's output depend on?"))
```

---

## A worked example

```example
(example
  (problem "Encode 4 states, W, X, Y, Z, in 2 bits, counting from 00.")
  (step "4 states need 2 bits, since $2^2 = 4$.")
  (step "Give them the patterns in counting order.")
  (answer "W = 00, X = 01, Y = 10, Z = 11."))
```

```check
(number
  (ask "With `next S = C + SP'`, S = 0, C = 1, P = 0. What is the next S?")
  (answer 1)
  (wrong-if 0 "C is 1, and OR with 1 gives 1. A coin unlocks it.")
  (hint "C = 1."))
```

So: a state table lists the next state for each state and input; the
states are encoded as bits in a register, and gates work out the next
one.

# Lecture

## From picture to circuit

Last time you followed a state diagram, arrow by arrow. A diagram is
easy for people to read.

But to build the machine, you need something more exact: a table, then
bits, then gates.

This lesson takes the turnstile all the way from its diagram to a
circuit.

```figure
(still
  (fp1-state 90 100 32 "LOCKED" #f)
  (fp1-state 240 100 32 "UNLOCKED" #f)
  (fp1-link 90 100 240 100 32 -14 "C")
  (fp1-link 240 100 90 100 32 -14 "P")
  (fp1-loop 90 100 32 "P")
  (fp1-loop 240 100 32 "C"))
(if (>= (said) 1)
  (begin
    (fp1-box 40 155 70 30 "table")
    (fp1-box 125 155 70 30 "bits")
    (fp1-box 210 155 70 30 "gates")
    (arrow 110 170 125 170 'ink 1.5)
    (arrow 195 170 210 170 'ink 1.5)))
(if (>= (said) 2) (text 160 210 "from diagram to circuit" 'centre 'small 'bold))
```

---

## The state table

A state table has one row for each present state and each input. Each
row gives the next state.

Read the diagram one arrow at a time. From LOCKED: no input, stay
LOCKED. A coin, C, leads to UNLOCKED. A push, P, stays LOCKED.

From UNLOCKED: no input, stay. A coin, stay UNLOCKED. A push leads back
to LOCKED.

Every arrow, and every stay, is now one row. Nothing is left to guess.

```figure
(define s (said))
(define (nx r v) (if (>= s r) v "?"))
(fp1-table 50 40 '("present state" "input" "next state")
  (list (list "LOCKED" "none" (nx 1 "LOCKED"))
        (list "LOCKED" "C" (nx 1 "UNLOCKED"))
        (list "LOCKED" "P" (nx 1 "LOCKED"))
        (list "UNLOCKED" "none" (nx 2 "UNLOCKED"))
        (list "UNLOCKED" "C" (nx 2 "UNLOCKED"))
        (list "UNLOCKED" "P" (nx 2 "LOCKED")))
  (if (>= s 3) (modulo (floor (seconds)) 6) -1))
(if (>= s 3) (text 160 190 "one row per arrow" 'centre 'body 'bold))
```

---

## How many rows?

How many rows does a table need? Every state needs a row for every
input.

The turnstile has 2 states and 3 inputs: none, C and P. That is 2
times 3, which is 6 rows.

The common slip is to add, 2 plus 3, and get 5. But each state meets
each input, so you multiply.

```figure
(still
  (text 150 60 "none" 'centre 'small 'bold)
  (text 200 60 "C" 'centre 'small 'bold)
  (text 250 60 "P" 'centre 'small 'bold)
  (text 120 95 "LOCKED" 'right 'small 'bold)
  (text 120 135 "UNLOCKED" 'right 'small 'bold)
  (for-range 0 6
    (lambda (i) (frame (+ 128 (* 50 (modulo i 3))) (+ 75 (* 40 (floor (/ i 3)))) 44 30 'ink 1))))
(if (>= (said) 1)
  (for-range 0 6
    (lambda (i)
      (text (+ 150 (* 50 (modulo i 3))) (+ 96 (* 40 (floor (/ i 3)))) (fmt (+ i 1) 0) 'centre 'body 'bold))))
(if (>= (said) 2) (text 160 195 "2 x 3 = 6, not 2 + 3" 'centre 'body 'bold))
```

---

## States as bits

A register can only hold bits, so each state gets a bit pattern. That
choice is the state encoding.

The turnstile needs only one bit, S. Say LOCKED is 0 and UNLOCKED
is 1. The register that holds S is the state register: here, a single
flip-flop.

More states need more bits. Each extra flip-flop doubles the patterns:
2 bits give 4, and 3 bits give 8.

So 5 states need 3 flip-flops. 2 bits make only 4 patterns, one too
few. 3 bits make 8, and 3 of those go unused.

```figure
(define s (said))
(text 90 50 (if (>= s 1) "LOCKED = 0" "LOCKED = ?") 'centre 'body)
(text 230 50 (if (>= s 1) "UNLOCKED = 1" "UNLOCKED = ?") 'centre 'body)
(if (>= s 1)
  (begin
    (fp1-box 130 68 60 30 "S")
    (text 160 116 "state register: 1 flip-flop" 'centre 'small)))
(if (>= s 2)
  (begin
    (text 60 150 "1 bit: 2 patterns" 'small)
    (text 60 170 "2 bits: 4 patterns" 'small)
    (text 60 190 "3 bits: 8 patterns" 'small)))
(if (>= s 3)
  (begin
    (text 250 165 "5 states:" 'centre 'small 'bold)
    (text 250 185 "3 bits" 'centre 'body 'bold)))
```

---

## The table as bits

Now write the table again with bits. S is the present state. C and P
are 1 when a coin or a push comes. Next S is the state after the edge.

Next S is 1 in two cases. A coin comes in: C. Or the turnstile is
already unlocked and nobody pushes: S and not P.

So next S equals C plus S P prime. The gates that work out the next
state are called the next-state logic.

C and P never come in the same cycle here, so these six rows are all
the machine ever sees.

```figure
(define s (said))
(fp1-table 30 40 '("S" "C" "P" "next S")
  '((0 0 0 0) (0 1 0 1) (0 0 1 0) (1 0 0 1) (1 1 0 1) (1 0 1 0))
  (if (= s 1) (list-ref '(1 3 4) (modulo (floor (seconds)) 3)) -1))
(if (>= s 1)
  (begin
    (text 235 70 "coin: C = 1" 'centre 'small)
    (text 235 92 "or S = 1, P = 0" 'centre 'small)))
(if (>= s 2) (text 160 190 "next S = C + SP'" 'centre 'big 'bold))
(if (>= s 3)
  (begin
    (text 235 125 "C and P never" 'centre 'small)
    (text 235 143 "come together" 'centre 'small)))
```

---

## Register and gates

Put the parts together. The state register holds S. The next-state
logic takes S, C and P, and works out the next S.

At each rising edge, the register stores the next S, and that becomes
the new present state. Then the logic works out the one after.

Here the inputs are C, then none, then P, then none. A coin unlocks
it, it stays unlocked, and a push locks it again.

```figure
(define e (modulo (floor (/ (seconds) 2)) 4))
(define c (list-ref '(1 0 0 0) e))
(define p (list-ref '(0 0 1 0) e))
(define s (list-ref '(0 1 1 0) e))
(define ns (max c (* s (- 1 p))))
(still
  (fp1-box 40 70 80 60 "register")
  (fp1-box 180 70 90 60 "C + SP'")
  (text 150 36 "C" 'centre 'small)
  (text 280 36 "P" 'centre 'small)
  (arrow 100 160 100 131 'ink 1.5)
  (text 106 156 "clk" 'small))
(fp1-wire 120 100 180 100 s)
(text 150 92 (string-append "S = " (fmt s 0)) 'centre 'small)
(fp1-wire 150 42 180 80 c)
(fp1-wire 280 42 262 70 p)
(path '(225 130 225 170 20 170 20 100 40 100) 'ink (if (= ns 1) 3 1))
(text 120 195 (string-append "next S = " (fmt ns 0) (if (= ns 1) ": UNLOCKED" ": LOCKED")) 'centre 'body)
(if (>= (said) 2) (text 160 213 "inputs: C, none, P, none" 'centre 'small))
```

---

## An example, slowly

Here is an example. The turnstile is UNLOCKED, so S is 1. This cycle,
C is 0 and P is 1: someone pushes.

Work out C plus S P prime, NOT first. P prime is 0.

Then the AND: S P prime is 1 and 0, which is 0.

Then the OR: C plus 0 is 0 plus 0, which is 0. So the next S is 0:
LOCKED. The person went through, and it locked behind them.

Check it against the table: UNLOCKED with P leads to LOCKED. The two
agree.

```figure
(define s (said))
(still
  (text 160 40 "S = 1, C = 0, P = 1" 'centre 'body 'bold)
  (text 160 65 "next S = C + SP'" 'centre 'body))
(if (>= s 1) (text 160 95 "P' = 0" 'centre 'body))
(if (>= s 2) (text 160 120 "SP' = 1 AND 0 = 0" 'centre 'body))
(if (>= s 3)
  (begin
    (text 160 145 "C + 0 = 0 + 0 = 0" 'centre 'body)
    (text 160 175 "next S = 0: LOCKED" 'centre 'big 'bold)))
(if (>= s 4) (text 160 205 "table: UNLOCKED, P: LOCKED" 'centre 'small))
```

---

## Outputs

A machine also has outputs. The turnstile's lock is engaged exactly
when the state is LOCKED: lock equals S prime.

That output depends only on the state, not on the inputs. A machine
whose outputs all come from the state alone is a Moore machine.

So a Moore machine's outputs change only when its state changes, at a
clock edge. A coin dropped in partway through a cycle does nothing to
the lock until the next edge.

```figure
(define cl '(0 0 0 0 1 1 0 0 0 0 0 0))
(define lk '(1 1 1 1 1 1 0 0 0 0 0 0))
(still
  (fp1-wave 80 50 17 24 (fp1-clock 3) "clk")
  (fp1-wave 80 100 17 24 cl "C")
  (fp1-wave 80 150 17 24 lk "lock"))
(define s (said))
(if (= s 0) (text 160 207 "lock = S'" 'centre 'body 'bold))
(if (= s 1) (text 160 207 "outputs from the state alone" 'centre 'small 'bold))
(if (>= s 2)
  (begin
    (frame 145 94 40 36 'ink 1.5)
    (frame 172 144 20 36 'ink 1.5)
    (line 182 44 182 180 'grey 1)
    (text 160 207 "lock changes only at the edge" 'centre 'small 'bold)))
```

---

## In short

A state table lists the next state for every present state and every
input: states times inputs rows.

The state encoding gives each state a bit pattern. A state register
holds it, and next-state logic, made of gates, works out the next one.

In a Moore machine, the outputs come from the state alone. Next, the
practice.

```figure
(still
  (fp1-box 40 70 90 50 "register")
  (fp1-box 190 70 100 50 "next-state")
  (arrow 130 85 190 85 'ink 1.5)
  (text 160 78 "S" 'centre 'small 'bold)
  (path '(240 120 240 150 25 150 25 105) 'ink 1.5)
  (arrow 25 105 40 105 'ink 1.5))
(define s (said))
(text 160 195
  (cond ((= s 0) "a row per state and input")
        ((= s 1) "encoding, register, logic")
        (else "Moore: outputs from the state"))
  'centre 'small 'bold)
```
