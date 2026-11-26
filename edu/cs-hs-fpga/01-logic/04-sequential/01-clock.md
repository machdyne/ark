# The clock

```lesson
(objective "Read a clock signal in a timing diagram: cycles, rising and falling edges, frequency.")
(minutes 20)
(keywords "clock signal" "clock cycle" "rising edge" "falling edge" "timing diagram" "frequency" "hertz")
```

Most circuits that remember things work in time with a beat. That beat is
the **clock signal**: a wire that goes high and low, over and over, at
a steady rate. The lamp in the figure follows a slow clock: one cycle a second.

A **timing diagram** draws signals against time, left to right: a line
up high for 1, down low for 0.

```figure
(still
  (fp1-wave 60 120 20 30 (fp1-clock 3) "clk")
  (for-range 0 3 (lambda (k)
    (arrow (+ 100 (* k 80)) 175 (+ 100 (* k 80)) 158 'ink 1)
    (text (+ 100 (* k 80)) 190 "rise" 'centre 'tiny)))
  (text 160 225 "time" 'centre 'tiny)
  (arrow 190 220 240 220 'ink 1))
(define on (if (< (- (seconds) (floor (seconds))) 0.5) 0 1))
(fp1-lamp 160 50 on)
(text 200 55 (if (= on 1) "high" "low") 'small)
```

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), sections 3.2 and 3.5: the clock and timing diagrams")
```

```check
(choice
  (ask "In a timing diagram, what does a line drawn up high mean?")
  (right "The signal is 1 at that time")
  (wrong "The signal is getting faster"
    "Height shows the value, not speed. High is 1 and low is 0; time runs left to right.")
  (wrong "The signal is 0"
    "Low is 0. A line up high is a 1.")
  (hint "Up is high, and high is 1."))
```

---

## Edges

The moment the clock goes from 0 to 1 is a **rising edge**. The moment
it goes from 1 to 0 is a **falling edge**. Each arrow in the figure
marks a rising edge.

One **clock cycle** is the time from one rising edge to the next: one
low part and one high part.

```figure
(fp1-wave 60 120 20 30 (fp1-clock 3) "clk")
(for-range 0 3 (lambda (k)
  (arrow (+ 100 (* k 80)) 175 (+ 100 (* k 80)) 158 'ink 1)
  (text (+ 100 (* k 80)) 190 "rise" 'centre 'tiny)))
(text 160 225 "time" 'centre 'tiny)
(arrow 190 220 240 220 'ink 1)
```

```check
(number
  (ask "The figure shows 3 clock cycles. How many rising edges does it show?")
  (answer 3)
  (wrong-if 6 "That counts every edge, rising and falling. Only the jumps from 0 up to 1 are rising edges.")
  (hint "Count the arrows."))
```

---

## How fast

A clock's **frequency** is how many cycles it makes in a second. It is
measured in **hertz** (Hz): 1 Hz is one cycle a second. A megahertz
(MHz) is a million hertz.

The time of one cycle is 1 divided by the frequency. A 50 MHz clock
makes 50 million cycles a second, so each cycle lasts
$1/50000000$ s, which is 20 ns.

```check
(number
  (ask "A clock runs at 100 MHz. How long is one cycle, in ns?")
  (answer 10) (from "1000 / 100")
  (wrong-if 100 "Faster clocks have shorter cycles. 100 million cycles share one second, so each is 10 ns.")
  (wrong-if 20 "20 ns is the cycle of a 50 MHz clock. Twice the frequency gives half the time.")
  (hint "1 second is 1,000,000,000 ns. Divide it by 100,000,000."))
```

---

## A worked example

```example
(example
  (problem "A clock's cycle is 40 ns. What is its frequency?")
  (step "Frequency is 1 divided by the cycle time.")
  (step "1 / 0.000000040 s = 25,000,000 Hz.")
  (answer "25 MHz."))
```

```check
(number
  (ask "A clock's cycle is 1 second. What is its frequency, in Hz?")
  (answer 1) (from "1/1")
  (wrong-if 60 "One cycle every second is 1 cycle a second, which is 1 Hz.")
  (hint "How many cycles happen in a second?"))
```

---

## Practice

```check
(choice
  (ask "What happens at a falling edge of the clock?")
  (right "The clock goes from 1 to 0")
  (wrong "The clock goes from 0 to 1"
    "That is a rising edge. A falling edge goes down, from 1 to 0.")
  (wrong "The clock stops"
    "A clock keeps going. A falling edge is just the moment it drops from 1 to 0.")
  (hint "Falling means going down."))
```

```check
(number
  (ask "A 25 MHz clock. How many rising edges does it make in one second, in millions?")
  (answer 25)
  (wrong-if 50 "Each cycle has one rising edge and one falling edge. 25 million cycles give 25 million rising edges.")
  (hint "One rising edge per cycle."))
```

So: a clock is a steady 0-1 beat; a cycle runs from one rising edge to
the next, and its frequency in hertz is cycles per second.
