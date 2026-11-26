# Setup time

```lesson
(objective "Say why D must be steady for a short time before the clock edge, and find the fastest safe clock.")
(minutes 25)
(keywords "setup time" "hold time")
```

A flip-flop is made of gates, and gates have delays. So it cannot
catch D in zero time. D must be steady for a short time before the
rising edge, and stay steady a short time after it.

- The **setup time** is how long D must be steady before the edge.
- The **hold time** is how long D must stay steady after the edge.

If D changes inside that window, the flip-flop may store 0 or 1, and
may even take extra time to decide. Its output cannot be trusted.

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 3.5, timing of sequential logic: setup and hold time, metastability")
```

Move the slider to change when D rises. The shaded band is the window
around the edge, here with a setup time of 2 ns and a hold time of
1 ns.

```figure
(define t (slider 't -6 4 -5 "D rises at (ns)" 1))
(define (tx u) (+ 160 (* 15 u)))
(rect (tx -2) 30 45 150 'grey)
(line (tx 0) 25 (tx 0) 185 'ink 1)
(path (list 40 110 (tx 0) 110 (tx 0) 80 300 80) 'ink 1.5)
(text 34 100 "clk" 'right 'small 'bold)
(path (list 40 160 (tx t) 160 (tx t) 130 300 130) 'ink 1.5)
(text 34 150 "D" 'right 'small 'bold)
(text 160 205 (if (or (<= t -2) (>= t 1)) "steady in the window: safe" "changes in the window: not safe") 'centre 'small 'bold)
(text (tx 0) 20 "edge" 'centre 'tiny)
```

```check
(choice
  (ask "With a setup time of 2 ns, D changes 1 ns before the rising edge. What happens?")
  (right "The stored bit cannot be trusted")
  (wrong "The flip-flop stores the new value of D"
    "It might, but it might not: D changed inside the setup time, so nothing is promised.")
  (wrong "The flip-flop stores the old value of D"
    "It might, but it might not. Inside the setup time, either value, or a slow decision, can happen.")
  (hint "Is 1 ns before the edge inside the 2 ns setup window?"))
```

---

## The fastest clock

In a sequential circuit, flip-flops feed combinational logic, which
feeds flip-flops again. After a rising edge:

1. the first flip-flop's Q changes, after its own small delay;
2. the new value runs through the logic's critical path;
3. it must then arrive at least a setup time before the next edge.

So one clock cycle must be at least the sum of those three times.

```check
(number
  (ask "A flip-flop's delay is 1 ns, the logic's critical path is 6 ns, and the setup time is 1 ns. What is the shortest safe clock cycle, in ns?")
  (answer 8) (from "1 + 6 + 1")
  (wrong-if 6 "The critical path is not all. The flip-flop's own delay comes first, and the setup time must be left before the next edge.")
  (wrong-if 7 "Do not forget the setup time: the value must arrive before the edge, not at it.")
  (hint "Add all three times."))
```

---

## A worked example

```example
(example
  (problem "The shortest safe cycle is 8 ns. What is the fastest clock frequency?")
  (step "Frequency is 1 divided by the cycle time.")
  (step "1 / 0.000000008 s = 125,000,000 Hz.")
  (answer "125 MHz."))
```

```check
(number
  (ask "A circuit needs a cycle of at least 20 ns. What is its fastest clock, in MHz?")
  (answer 50) (from "1000 / 20")
  (wrong-if 20 "20 is the time, in ns. The frequency is 1 divided by it: 1 / 20 ns is 50 million cycles a second.")
  (hint "1 second divided by 20 ns."))
```

---

## Practice

```check
(choice
  (ask "A design fails because its logic is too slow for its clock. What is one fix?")
  (right "Slow the clock down, so each cycle is longer")
  (wrong "Speed the clock up"
    "A faster clock gives the logic even less time. The cycle must be at least the flip-flop's delay plus the critical path plus the setup time.")
  (wrong "Add more gates to the critical path"
    "More gates on the critical path make it slower still.")
  (hint "Which way gives the logic more time?"))
```

```check
(number
  (ask "A flip-flop's delay is 2 ns, the critical path is 15 ns, and the setup time is 3 ns. What is the shortest safe cycle, in ns?")
  (answer 20) (from "2 + 15 + 3")
  (wrong-if 15 "The critical path is only part of it. Add the flip-flop's delay and the setup time.")
  (hint "Add the three times."))
```

So: D must be steady for the setup time before each edge and the hold
time after it, and that sets how fast the clock can run.
