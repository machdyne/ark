# The multiplexer

```lesson
(objective "Say which input a 2-to-1 or 4-to-1 multiplexer passes for a given select value.")
(minutes 20)
(keywords "multiplexer" "mux" "select input")
```

A **multiplexer**, or **mux**, chooses one of its data inputs and passes
it to its one output. Which one it passes is set by its
**select input**, S.

A 2-to-1 mux has data inputs D0 and D1. When S = 0, the output Y
follows D0; when S = 1, Y follows D1. Its symbol is a trapezoid; in
the figure, a thin line inside shows which input is passed.

```figure
(define d0 (if (toggle 'd0 "D0") 1 0))
(define d1 (if (toggle 'd1 "D1") 1 0))
(define s (if (toggle 's "S") 1 0))
(define y (if (= s 0) d0 d1))
(poly '(130 40 180 65 180 135 130 160) 'paper)
(path '(130 40 180 65 180 135 130 160 130 40) 'ink 1.5)
(text 140 75 "0" 'small) (text 140 135 "1" 'small)
(text 30 75 "D0" 'small 'bold) (text 30 135 "D1" 'small 'bold)
(fp1-wire 54 70 130 70 d0) (fp1-wire 54 130 130 130 d1)
(fp1-wire 155 200 155 150 s) (text 155 218 "S" 'centre 'small 'bold)
(fp1-wire 180 100 250 100 y) (fp1-lamp 264 100 y)
(text 264 135 (string-append "Y = " (fmt y 0)) 'centre 'body)
(line 132 (if (= s 0) 70 130) 178 100 'ink 1)
(caption (if (= s 0) "S = 0: Y follows D0" "S = 1: Y follows D1"))
```

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 2.8.1, multiplexers")
```

```check
(number
  (ask "A 2-to-1 mux has D0 = 1, D1 = 0 and S = 1. What is Y?")
  (answer 0)
  (wrong-if 1 "S = 1 picks D1, not D0. D1 is 0, so Y = 0.")
  (hint "S = 1 passes D1."))
```

---

## Its gates

As an expression, a 2-to-1 mux is

`Y = S'D0 + SD1`

When S = 0, the term `SD1` is 0 and `S'D0` is just D0. When S = 1, it
is the other way round. So it is two ANDs, one NOT and an OR.

```check
(choice
  (ask "In `Y = S'D0 + SD1`, what does the term `S'D0` do when S = 1?")
  (right "It is 0, so it does not affect Y")
  (wrong "It passes D0 to Y"
    "S' is 0 when S = 1, and AND with 0 is 0. So D0 is shut out.")
  (wrong "It makes Y equal to 1"
    "With S = 1, `S'D0` is 0 whatever D0 is. Y then equals `SD1`, which is D1.")
  (hint "What is S' when S is 1?"))
```

---

## A 4-to-1 mux

A 4-to-1 mux has 4 data inputs, D0 to D3, so its select input needs 2
bits, S1 S0. Read them as a binary number: that number picks the data
input. S1 S0 = 10 is 2, so Y follows D2.

```check
(number
  (ask "A 4-to-1 mux has S1 S0 = 11. Which data input does it pass? Type its number.")
  (answer 3) (from "2 + 1")
  (wrong-if 2 "11 in binary is 3, not 2. The select bits read as a binary number pick D3.")
  (wrong-if 11 "Read 11 as a binary number: 2 + 1 = 3.")
  (hint "Binary 11 is which number?"))
```

---

## A worked example

```example
(example
  (problem "An 8-to-1 mux. How many select bits does it need, and which input does S2 S1 S0 = 101 pick?")
  (step "8 inputs need 8 patterns, and 3 bits make $2^3 = 8$.")
  (step "101 in binary is 4 + 1 = 5.")
  (answer "3 select bits; it picks D5."))
```

```check
(number
  (ask "How many select bits does a 16-to-1 mux need?")
  (answer 4)
  (true "2^4 = 16")
  (wrong-if 16 "One select bit per input would be wasteful. n bits make $2^n$ patterns, and 4 bits make 16.")
  (wrong-if 8 "8 bits make 256 patterns, far more than needed. 4 bits make 16.")
  (hint "Which power of 2 is 16?"))
```

---

## Practice

```check
(number
  (ask "A 4-to-1 mux has D0 = 0, D1 = 1, D2 = 1, D3 = 0 and S1 S0 = 01. What is Y?")
  (answer 1)
  (wrong-if 0 "S1 S0 = 01 is 1, so the mux passes D1, which is 1.")
  (hint "01 picks D1."))
```

```check
(choice
  (ask "A 2-to-1 mux has D0 = 1 and D1 = 1. What is Y?")
  (right "1, whatever S is")
  (wrong "It depends on S"
    "S chooses which input to pass, but both inputs are 1 here. Either way Y is 1.")
  (wrong "0, because the inputs are equal"
    "A mux does not compare its inputs. It passes one of them, and both are 1.")
  (hint "What would each choice of S pass?"))
```

So: a multiplexer passes the data input whose number is on its select
bits, and n select bits choose among $2^n$ inputs.
