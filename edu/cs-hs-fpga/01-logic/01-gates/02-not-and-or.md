# NOT, AND and OR

```lesson
(objective "Say what NOT, AND and OR gates output for any inputs, and read their truth tables.")
(minutes 20)
(keywords "logic gate" "truth table" "NOT gate" "inverter" "AND gate" "OR gate")
```

A **logic gate** is a small circuit with one or more input bits and
one output bit. Its output depends only on its inputs, by a fixed rule.

The simplest is the **NOT gate**, also called an **inverter**. Its
output is the opposite of its one input: 1 in gives 0 out, 0 in gives
1 out. Its symbol is a triangle with a small circle at its tip.

Tick A. A thick wire is a 1, a thin wire a 0, and the lamp is filled
when the output is 1.

```figure
(fp1-demo 'not (if (toggle 'a "A") 1 0) 0)
(caption "A NOT gate: the output is the opposite of A.")
```

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 1.5, logic gates")
```

```check
(choice
  (ask "The input of a NOT gate is 0. What is its output?")
  (right "1")
  (wrong "0"
    "That would pass the input straight through, as a plain wire does. A NOT gate always gives the opposite.")
  (hint "NOT turns each bit into the other one."))
```

---

## AND

An **AND gate** has two inputs, A and B. Its output is 1 only when A
and B are both 1. Its symbol has a flat back and a round front, like
the letter D.

A **truth table** lists a circuit's output for every pattern of its
inputs, one pattern a row. The framed row is the one the toggles set.
Try all four.

```figure
(fp1-demo 'and (if (toggle 'a "A") 1 0) (if (toggle 'b "B") 1 0))
(caption "An AND gate: 1 only when A and B are both 1.")
```

```check
(choice
  (ask "An AND gate has A = 1 and B = 0. What is its output?")
  (right "0")
  (wrong "1"
    "One input at 1 is not enough for AND. Both must be 1 for the output to be 1.")
  (hint "Find the row A = 1, B = 0 in the table."))
```

---

## OR

An **OR gate** outputs 1 when A is 1, or B is 1, or both are. Its
output is 0 only when both inputs are 0. Its symbol has a curved back
and a pointed front.

```figure
(fp1-demo 'or (if (toggle 'a "A") 1 0) (if (toggle 'b "B") 1 0))
(caption "An OR gate: 1 when A or B is 1, or both.")
```

```check
(choice
  (ask "An OR gate has A = 1 and B = 1. What is its output?")
  (right "1")
  (wrong "0"
    "In everyday speech \"or\" often means one or the other, not both. A logic OR includes both: it is 1 whenever at least one input is 1.")
  (hint "Tick both A and B and look at the lamp."))
```

---

## Which gate?

```example
(example
  (problem "A machine may start only when its lid is closed and its start button is pressed. Each is a bit, 1 when true. Which gate makes the start signal?")
  (step "The start signal must be 1 only when both bits are 1.")
  (step "That is exactly the AND gate's truth table.")
  (answer "An AND gate, with the lid bit and the button bit as its inputs."))
```

```example
(example
  (problem "A hall light should come on when the button at either end of the hall is pressed. Which gate?")
  (step "Either button alone must turn the light on.")
  (step (choice (ask "So the gate gives 1 when at least one input is 1. Which gate is that?")
    (right "OR")
    (wrong "AND" "AND needs both buttons pressed at once. Here one button is enough.")))
  (answer "An OR gate."))
```

---

## Practice

```check
(number
  (ask "An AND gate has A = 1 and B = 1. What is its output?")
  (answer 1)
  (wrong-if 0 "AND is 0 unless both inputs are 1. Here both are 1, so the output is 1.")
  (hint "Are both inputs 1?"))
```

```check
(number
  (ask "An OR gate has A = 0 and B = 0. What is its output?")
  (answer 0)
  (wrong-if 1 "OR needs at least one input at 1. Both are 0, so its output is 0.")
  (hint "Is any input a 1?"))
```

---

```check
(choice
  (ask "A gate's output is 0 for the inputs 0 0, 0 1 and 1 0, and 1 for 1 1. Which gate is it?")
  (right "AND")
  (wrong "OR"
    "OR would give 1 for 0 1 and 1 0 as well. Only one row is 1 here: both inputs 1.")
  (wrong "NOT"
    "NOT has only one input. This gate has two.")
  (hint "Which gate is 1 only when both inputs are 1?"))
```

```check
(choice
  (ask "An inverter's output is 1. What is its input?")
  (right "0")
  (wrong "1"
    "An inverter turns its input over. An output of 1 comes from an input of 0.")
  (hint "Inverter is another name for a NOT gate."))
```

So: NOT gives the opposite, AND is 1 only when both inputs are 1, OR is
1 when at least one input is, and a truth table lists the output for
every pattern of inputs.
