# A vending machine

```lesson
(objective "Design a vending machine's states for coins and trace it for a sequence of coins.")
(minutes 30)
```

A machine sells a drink for 15 cents. It takes two kinds of coin: a
5-cent coin (input N, a nickel) and a 10-cent coin (input D, a dime).
At most one coin goes in per clock cycle.

What must the machine remember? Only how much money is in it so far.
So the states are amounts: S0, S5 and S10 for 0, 5 and 10 cents. In
a tick with no coin, each of these stays as it is.

```check
(choice
  (ask "Why does the machine not need a state for each order of coins, such as \"nickel then dime\"?")
  (right "Only the total so far decides what happens next")
  (wrong "Because coins always come in the same order"
    "Coins can come in any order. But a nickel then a dime and a dime then a nickel both make 15 cents, and that total is all that matters.")
  (wrong "Because the machine has no memory"
    "It does have memory: its state register. It just needs to remember only the total.")
  (hint "Does the machine care how it got to 10 cents?"))
```

---

## Paying and change

Two more states finish the job:

- S15: 15 cents are in. The output VEND is 1: a drink drops.
- S20: 20 cents are in, from 10 + a dime. VEND is 1, and CHANGE is 1:
  a nickel comes back.

From S15 and S20 the machine goes back to S0 at the next tick, ready
for the next customer. The outputs depend only on the state: a Moore
machine. The diagram leaves out the loops for a tick with no coin.

```figure
(define n (slider 'n 0 7 0 "Ticks" 1))
(define ins '("N" "N" "D" "-" "D" "N" "-"))
(define (nx st i) (cond ((>= st 3) 0) ((string=? i "N") (+ st 1)) ((string=? i "D") (+ st 2)) (else st)))
(define (st k) (if (= k 0) 0 (nx (st (- k 1)) (list-ref ins (- k 1)))))
(define x (st n))
(fp1-state 45 125 22 "S0" (= x 0))
(fp1-state 150 60 22 "S5" (= x 1))
(fp1-state 150 180 22 "S10" (= x 2))
(fp1-state 265 90 22 "S15" (= x 3))
(fp1-state 265 180 22 "S20" (= x 4))
(fp1-link 45 125 150 60 22 0 "N")
(fp1-link 45 125 150 180 22 0 "D")
(fp1-link 150 60 150 180 22 0 "N")
(fp1-link 150 60 265 90 22 0 "D")
(fp1-link 150 180 265 90 22 0 "N")
(fp1-link 150 180 265 180 22 0 "D")
(path '(265 68 265 14 45 14) 'ink 1.5) (arrow 45 14 45 103 'ink 1.5)
(path '(265 202 265 226 45 226) 'ink 1.5) (arrow 45 226 45 147 'ink 1.5)
(text 300 140 (if (= x 3) "VEND" (if (= x 4) "VEND" "")) 'centre 'tiny 'bold)
(text 300 150 (if (= x 4) "CHANGE" "") 'centre 'tiny 'bold)
(text 255 34 (if (= n 0) "start" (string-append "tick " (fmt n 0) ": " (list-ref ins (- n 1)))) 'right 'small)
```

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 3.4, finite state machine design")
```

```check
(choice
  (ask "The machine is in S10 and a dime goes in. What is the next state, and what comes out?")
  (right "S20: a drink and a nickel of change")
  (wrong "S15: a drink"
    "10 + 10 is 20 cents, not 15. The machine owes 5 cents back, so it goes to S20, which gives change too.")
  (wrong "S0: nothing"
    "20 cents is enough to pay. The machine goes to S20 and gives a drink and change.")
  (hint "10 cents plus a dime is how much?"))
```

---

## Tracing it

The slider runs the inputs N, N, D, none, D, N, none: a dash is a tick
with no coin. Move it and watch the present state.

```figure
(define n (slider 'n 0 7 0 "Ticks" 1))
(define ins '("N" "N" "D" "-" "D" "N" "-"))
(define (nx st i) (cond ((>= st 3) 0) ((string=? i "N") (+ st 1)) ((string=? i "D") (+ st 2)) (else st)))
(define (st k) (if (= k 0) 0 (nx (st (- k 1)) (list-ref ins (- k 1)))))
(define x (st n))
(fp1-state 45 125 22 "S0" (= x 0))
(fp1-state 150 60 22 "S5" (= x 1))
(fp1-state 150 180 22 "S10" (= x 2))
(fp1-state 265 90 22 "S15" (= x 3))
(fp1-state 265 180 22 "S20" (= x 4))
(fp1-link 45 125 150 60 22 0 "N")
(fp1-link 45 125 150 180 22 0 "D")
(fp1-link 150 60 150 180 22 0 "N")
(fp1-link 150 60 265 90 22 0 "D")
(fp1-link 150 180 265 90 22 0 "N")
(fp1-link 150 180 265 180 22 0 "D")
(path '(265 68 265 14 45 14) 'ink 1.5) (arrow 45 14 45 103 'ink 1.5)
(path '(265 202 265 226 45 226) 'ink 1.5) (arrow 45 226 45 147 'ink 1.5)
(text 300 140 (if (= x 3) "VEND" (if (= x 4) "VEND" "")) 'centre 'tiny 'bold)
(text 300 150 (if (= x 4) "CHANGE" "") 'centre 'tiny 'bold)
(text 255 34 (if (= n 0) "start" (string-append "tick " (fmt n 0) ": " (list-ref ins (- n 1)))) 'right 'small)
```

```check
(text
  (ask "Which state is the machine in after tick 3 (N, N, D)?")
  (accept "S20")
  (wrong-if "S15" "N, N makes 10 cents, and then a dime makes 20. That is S20: a drink and change.")
  (wrong-if "S10" "Count all three coins: 5 + 5 + 10.")
  (hint "Add the coins: 5 + 5 + 10."))
```

```check
(text
  (ask "And after tick 6 (D, N, starting from S0 at tick 4)?")
  (accept "S15")
  (wrong-if "S20" "From S0, a dime makes 10 and a nickel makes 15: exactly the price, so no change.")
  (hint "10 + 5."))
```

---

## Building it

The machine has 5 states, so its state register needs 3 flip-flops
($2^2 = 4$ is too few). The next-state logic is combinational: a truth
table with the 3 state bits and the 2 coin bits as inputs. VEND and
CHANGE come from gates on the state bits alone.

```example
(example
  (problem "List the states for the coins N, N, N from S0, and say when a drink comes out.")
  (step "N: S5. N: S10.")
  (step "N: S15, where VEND is 1.")
  (answer "S5, S10, S15: the drink comes out in S15."))
```

```check
(number
  (ask "How many rows does the state table need, with 5 states and 3 possible inputs (none, N, D)?")
  (answer 15) (from "5 * 3")
  (wrong-if 8 "Every state needs a row for every input: 5 times 3, not 5 + 3.")
  (hint "One row per state and input."))
```

---

## Practice

```check
(choice
  (ask "The price goes up to 20 cents. Which change to the states is needed?")
  (right "Add a state for 15 cents that does not vend yet, and vend at 20 and 25")
  (wrong "No change: S15 still vends"
    "At 20 cents, 15 is not enough to pay. The machine must remember 15 cents and wait for more.")
  (wrong "Remove S5"
    "Nickels still exist, and 5 cents must still be remembered.")
  (hint "Which amounts must the machine now remember before it can vend?"))
```

```check
(text
  (ask "Starting at S0, the coins are D, D. Which state is the machine in after the second coin?")
  (accept "S20")
  (wrong-if "S15" "Two dimes make 20 cents. The machine vends and gives 5 cents back, in S20.")
  (hint "10 + 10."))
```

So: a state machine's states are what it must remember; here, the money
so far, with outputs set by the state.
