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
