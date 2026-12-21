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

# Lecture

## A rule for bits

In the last lesson, every wire became a bit. High is 1, and low is 0.
Now you will make bits do something.

A logic gate is a small circuit with one or more input bits and one
output bit.

Its output depends only on its inputs, by a fixed rule. Give it the
same inputs, and it always gives the same output.

```figure
(still
  (fp1-box 110 70 100 70 "fixed rule")
  (line 50 90 110 90 'ink 1.5)
  (line 50 120 110 120 'ink 1.5)
  (line 210 105 260 105 'ink 1.5)
  (text 44 95 "A" 'right 'body 'bold)
  (text 44 125 "B" 'right 'body 'bold)
  (text 266 110 "out" 'small 'bold))
(if (>= (said) 1) (text 160 175 "bits in, one bit out" 'centre 'small))
(if (>= (said) 2) (text 160 200 "same inputs: same output" 'centre 'small 'bold))
```

---

## NOT

The simplest gate is the NOT gate. It has one input and one output, and
its output is always the opposite of its input.

Watch it. When A is 1, the output is 0, and the lamp is dark. When A is
0, the output is 1, and the lamp lights.

Its symbol is a triangle with a small circle at its tip. The triangle
points the way the signal goes. Because it turns each bit over, a NOT
gate is also called an inverter.

```figure
(define a (if (>= (said) 1) (modulo (floor (/ (seconds) 2)) 2) 1))
(still
  (fp1-gate 'not 110 80)
  (text 56 105 "A" 'right 'body 'bold))
(fp1-wire 64 100 110 100 a)
(fp1-wire 168 100 225 100 (- 1 a))
(fp1-lamp 245 100 (- 1 a))
(text 85 88 (fmt a 0) 'centre 'body 'bold)
(text 196 88 (fmt (- 1 a) 0) 'centre 'body 'bold)
(if (>= (said) 2)
  (begin
    (text 160 165 "a triangle with a circle" 'centre 'small)
    (text 160 187 "NOT gate, or inverter" 'centre 'small 'bold)))
```

---

## A truth table

A gate's whole rule fits in a small table. A truth table lists a
circuit's output for every pattern of its inputs, one pattern on each
row.

NOT has one input, so there are only two patterns, 0 and 1. Its table
has two rows. An input of 0 gives 1, and an input of 1 gives 0.

A gate with two inputs has four patterns: 0 0, 0 1, 1 0 and 1 1. Write
them in this order every time, and you never miss one.

```figure
(define r (modulo (floor (/ (seconds) 1.5)) 2))
(text 160 35 "truth tables" 'centre 'body 'bold)
(fp1-table 60 70 '("A" "out") '((0 1) (1 0)) (if (>= (said) 1) r -1))
(if (>= (said) 1) (text 85 150 "NOT: 2 rows" 'centre 'small))
(if (>= (said) 2)
  (begin
    (fp1-table 190 70 '("A" "B" "out") '((0 0 "?") (0 1 "?") (1 0 "?") (1 1 "?")) -1)
    (text 226 175 "2 inputs: 4 rows" 'centre 'small)))
```

---

## AND

An AND gate has two inputs, A and B. Its output is 1 only when A and B
are both 1.

Here it steps through all four rows of its table. Three rows give 0.
Only the last row, 1 and 1, lights the lamp.

Its symbol has a flat back and a round front, like the letter D.

```figure
(define k (if (>= (said) 1) (modulo (floor (/ (seconds) 2)) 4) 3))
(define a (floor (/ k 2)))
(define b (modulo k 2))
(still
  (fp1-gate 'and 80 60)
  (text 30 75 "A" 'body 'bold)
  (text 30 95 "B" 'body 'bold))
(fp1-wire 44 70 80 70 a)
(fp1-wire 44 90 80 90 b)
(fp1-wire 130 80 160 80 (* a b))
(fp1-lamp 172 80 (* a b))
(fp1-table 205 50 '("A" "B" "out") '((0 0 0) (0 1 0) (1 0 0) (1 1 1)) k)
(if (>= (said) 2) (text 160 175 "flat back, round front: a D" 'centre 'small))
```

---

## AND as two switches

You can picture AND as two switches in a row, between a battery and a
lamp. The lamp lights only if the first switch and the second are both
closed.

Machines use this for safety. Some presses work only while the worker
holds down two buttons, one for each hand. Then neither hand can be
under the press.

```figure
(define k (modulo (floor (/ (seconds) 1.5)) 4))
(define a (floor (/ k 2)))
(define b (modulo k 2))
(define (sw x v)
  (if (= v 1) (line x 80 (+ x 30) 80 'ink 2) (line x 80 (+ x 26) 62 'ink 2))
  (dot x 80)
  (dot (+ x 30) 80))
(still
  (path '(110 80 60 80 60 110) 'ink 1.5)
  (path '(60 140 60 170 151 170) 'ink 1.5)
  (path '(169 170 260 170 260 80 210 80) 'ink 1.5)
  (line 140 80 180 80 'ink 1.5)
  (fp1-box 45 110 30 30 "+")
  (text 125 45 "A" 'centre 'body 'bold)
  (text 195 45 "B" 'centre 'body 'bold))
(sw 110 a)
(sw 180 b)
(fp1-lamp 160 170 (* a b))
(if (>= (said) 1) (text 160 210 "two hands, two buttons" 'centre 'small))
```

---

## OR

An OR gate also has two inputs. Its output is 1 when A is 1, or B is
1, or both are.

So OR gives 0 in just one row: when both inputs are 0. Every other row
lights the lamp.

Its symbol has a curved back and a pointed front.

```figure
(define k (modulo (floor (/ (seconds) 2)) 4))
(define a (floor (/ k 2)))
(define b (modulo k 2))
(define o (max a b))
(still
  (fp1-gate 'or 80 60)
  (text 30 75 "A" 'body 'bold)
  (text 30 95 "B" 'body 'bold))
(fp1-wire 44 70 87 70 a)
(fp1-wire 44 90 87 90 b)
(fp1-wire 130 80 160 80 o)
(fp1-lamp 172 80 o)
(fp1-table 205 50 '("A" "B" "out") '((0 0 0) (0 1 1) (1 0 1) (1 1 1)) k)
(if (>= (said) 2) (text 160 175 "curved back, pointed front" 'centre 'small))
```

---

## The everyday "or"

Here is the mistake people make. In everyday speech, "or" often means
one or the other, but not both. "Tea or coffee?" expects one answer.

A logic OR is not like that. When both inputs are 1, its output is 1.
Both counts.

There is a gate for "one or the other, but not both". It is called
XOR, and you meet it in the next lesson.

```figure
(define v (if (>= (said) 1) 1 0))
(still
  (fp1-gate 'or 110 60)
  (text 64 75 "A" 'body 'bold)
  (text 64 95 "B" 'body 'bold)
  (fp1-wire 76 70 117 70 1)
  (fp1-wire 76 90 117 90 1)
  (text 160 150 "everyday or: one, not both" 'centre 'small))
(fp1-wire 160 80 200 80 v)
(fp1-lamp 212 80 v)
(if (= (said) 0) (text 240 85 "?" 'body 'bold))
(if (>= (said) 1) (text 160 172 "logic OR: 1 and 1 give 1" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 200 "one, not both: XOR, next" 'centre 'small))
```

---

## An example, slowly

A garden lamp has two sensors. D is 1 when it is dark. M is 1 when
something moves nearby. The lamp should light only when it is dark and
someone is there.

Write the table row by row. D 0, M 0: daytime, nobody there, so the
lamp is off. D 0, M 1: someone walks by in daylight. Still off.

D 1, M 0: dark, but nobody there. Off again. D 1, M 1: dark, and
someone is there. Now the lamp is on.

Compare. The table has a 1 in the last row only. That is the AND
gate's table, so one AND gate does the job.

If you had picked OR, the lamp would light in daylight whenever someone
walked past. Checking every row catches that.

```figure
(define s (said))
(define (o n v) (if (>= s n) v "?"))
(fp1-table 40 60 '("D" "M" "lamp")
  (list (list 0 0 (o 1 0)) (list 0 1 (o 1 0)) (list 1 0 (o 2 0)) (list 1 1 (o 2 1)))
  (if (>= s 3) 3 -1))
(text 95 170 "D: dark   M: moving" 'centre 'small)
(if (>= s 3)
  (begin
    (fp1-gate 'and 190 70)
    (line 160 80 190 80 'ink 1.5)
    (line 160 100 190 100 'ink 1.5)
    (text 154 84 "D" 'right 'small 'bold)
    (text 154 104 "M" 'right 'small 'bold)
    (line 240 90 262 90 'ink 1.5)
    (fp1-lamp 274 90 1)
    (text 225 140 "AND" 'centre 'body 'bold)))
(if (>= s 4) (text 160 205 "OR would light it by day" 'centre 'small))
```

---

## In short

A logic gate turns input bits into one output bit by a fixed rule. A
truth table lists that rule, one row for each pattern of inputs.

NOT, the inverter, gives the opposite. AND gives 1 only when both
inputs are 1. OR gives 1 when at least one input is 1, and both counts.

Next, the practice: you will read these tables and pick the right gate.

```figure
(still
  (fp1-gate 'not 40 60)
  (fp1-gate 'and 135 60)
  (fp1-gate 'or 230 60)
  (text 65 130 "NOT" 'centre 'small 'bold)
  (text 160 130 "AND" 'centre 'small 'bold)
  (text 255 130 "OR" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 65 152 "the opposite" 'centre 'small)
    (text 160 152 "both 1" 'centre 'small)
    (text 255 152 "one or both" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "next: practice" 'centre 'body 'bold))
```
