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

# Lecture

## A beat

The gates you have met answer at once. Change an input, and the output
follows. But a circuit that remembers, or counts, or works in steps,
needs to know when to take its next step.

So most such circuits work in time with a beat, like musicians
following a drummer. That beat is the clock signal.

The clock is just a wire that goes high and low, over and over, at a
steady rate. This lamp follows a slow clock: one cycle every second.

```figure
(define on (if (< (- (seconds) (floor (seconds))) 0.5) 0 1))
(fp1-lamp 160 90 on)
(text 190 95 (if (= on 1) "high" "low") 'small)
(if (>= (said) 1) (text 160 160 "the clock: a steady beat" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 190 "one cycle a second" 'centre 'small))
```

---

## A timing diagram

To see signals change, engineers draw a timing diagram. Time runs from
left to right.

A line up high means the signal is 1 at that moment. A line down low
means 0.

Here the clock is drawn as it happens. Each time the lamp lights, the
line steps up.

```figure
(define clk (fp1-clock 3))
(define k (+ 1 (modulo (floor (* 4 (seconds))) 12)))
(define on (list-ref clk (- k 1)))
(still
  (text 160 225 "time" 'centre 'tiny)
  (arrow 190 220 240 220 'ink 1))
(fp1-wavef 60 120 20 30 k (lambda (j) (list-ref clk j)) "clk")
(fp1-lamp 160 60 on)
(if (>= (said) 1)
  (begin
    (text 306 125 "1" 'small 'bold)
    (text 306 153 "0" 'small 'bold)))
```

---

## Edges

The moment the clock jumps from 0 up to 1 is called a rising edge.

The moment it drops from 1 back to 0 is a falling edge.

Edges matter because each is an instant, not a stretch of time. In the
next lessons, memory circuits act at a rising edge, and at no other
moment.

```figure
(still (fp1-wave 60 120 20 30 (fp1-clock 3) "clk"))
(for-range 0 3 (lambda (k)
  (arrow (+ 100 (* k 80)) 175 (+ 100 (* k 80)) 158 'ink 1)
  (text (+ 100 (* k 80)) 190 "rise" 'centre 'tiny)))
(if (>= (said) 1)
  (for-range 0 2 (lambda (k)
    (arrow (+ 140 (* k 80)) 98 (+ 140 (* k 80)) 114 'ink 1)
    (text (+ 140 (* k 80)) 92 "fall" 'centre 'tiny))))
(if (>= (said) 2) (text 160 225 "an edge is an instant" 'centre 'small 'bold))
```

---

## A cycle

One clock cycle is the time from one rising edge to the next. It holds
one low part and one high part.

A common mistake is to count every edge. Each cycle has one rising
edge and one falling edge, so counting both gives twice too many.

So count only the rising edges: one rising edge, one cycle. This
diagram shows three rising edges, so three cycles.

```figure
(still (fp1-wave 60 120 20 30 (fp1-clock 3) "clk"))
(line 100 100 180 100 'ink 1)
(line 100 95 100 105 'ink 1)
(line 180 95 180 105 'ink 1)
(text 140 92 "1 cycle" 'centre 'small 'bold)
(if (>= (said) 1) (text 160 225 "not every edge" 'centre 'small))
(if (>= (said) 2)
  (for-range 0 3 (lambda (k)
    (arrow (+ 100 (* k 80)) 175 (+ 100 (* k 80)) 158 'ink 1)
    (text (+ 100 (* k 80)) 192 (number->string (+ k 1)) 'centre 'body 'bold))))
```

---

## How fast

How fast is a clock? Its frequency is how many cycles it makes in one
second.

Frequency is measured in hertz, written H z. One hertz is one cycle a
second.

The top lamp blinks at 1 hertz. The bottom one blinks at 2 hertz: twice
as many cycles each second, and each cycle half as long.

```figure
(define t (seconds))
(define (on f) (if (< (- (* f t) (floor (* f t))) 0.5) 0 1))
(fp1-lamp 120 70 (on 1))
(text 150 75 "1 Hz" 'body 'bold)
(if (>= (said) 1) (text 160 30 "1 Hz = 1 cycle a second" 'centre 'small))
(if (>= (said) 2)
  (begin
    (fp1-lamp 120 150 (on 2))
    (text 150 155 "2 Hz" 'body 'bold)
    (text 160 210 "twice the cycles, half as long" 'centre 'small)))
```

---

## Very fast clocks

Real clocks are much faster. A megahertz is a million hertz. A 50
megahertz clock makes 50 million cycles every second.

If millions of cycles share one second, each must be very short. The
time of one cycle is one divided by the frequency: $T = 1/f$.

```say
(say "If millions of cycles share one second, each must be very short. The time of one cycle is one divided by the frequency: T equals one over f.")
```

Such times are measured in nanoseconds. A nanosecond is a billionth of
a second.

```figure
(text 160 50 "1 MHz = 1,000,000 Hz" 'centre 'body 'bold)
(if (>= (said) 1) (math 160 110 "T = 1/f" 28))
(if (>= (said) 2) (text 160 190 "1 ns = 1 billionth of a second" 'centre 'small 'bold))
```

---

## An example, slowly

Take a 50 megahertz clock. How long is one cycle?

One second holds a billion nanoseconds.

Share them among 50 million cycles. A billion divided by 50 million
is 20.

So each cycle lasts 20 nanoseconds. For a clock that is low half the
time, as drawn here, that is 10 low, then 10 high.

Watch for the common slip. A faster clock does not have longer cycles.
Double the frequency to 100 megahertz, and each cycle halves, to 10
nanoseconds.

```figure
(text 30 36 "50 MHz: one cycle?" 'body 'bold)
(if (>= (said) 1) (text 30 62 "1 s = 1,000,000,000 ns" 'body))
(if (>= (said) 2) (text 30 88 "1,000,000,000 / 50,000,000 = 20" 'small))
(if (>= (said) 3)
  (begin
    (fp1-wave 60 120 20 30 (fp1-clock 3) "clk")
    (line 100 166 180 166 'ink 1)
    (line 100 161 100 171 'ink 1)
    (line 180 161 180 171 'ink 1)
    (text 140 184 "20 ns" 'centre 'small 'bold)))
(if (>= (said) 4) (text 160 222 "faster clock: shorter cycle" 'centre 'small 'bold))
```

---

## Where the beat comes from

On a real board, the clock usually comes from a small part with a
quartz crystal inside. The crystal vibrates at a very steady rate, and
a circuit turns each vibration into a clean high and low.

When you read that a computer runs at some number of megahertz, or
gigahertz, that number is its clock frequency: how many beats its
circuits follow every second.

A gigahertz is a thousand megahertz. One cycle then lasts just one
nanosecond.

```figure
(define n (floor (* 4 (seconds))))
(still (fp1-box 30 95 80 50 "crystal"))
(line 110 120 128 120 'ink 1.5)
(fp1-wavef 130 105 20 30 8 (lambda (k) (fp1-bit (+ k n) 1)) "")
(if (>= (said) 1) (text 160 200 "MHz, GHz: the clock frequency" 'centre 'small))
(if (>= (said) 2) (text 160 222 "1 GHz: 1 ns a cycle" 'centre 'small 'bold))
```

---

## In short

A clock is a wire that goes high and low at a steady beat. A timing
diagram draws it, with time running left to right.

A rising edge goes from 0 to 1. A cycle runs from one rising edge to
the next.

Frequency, in hertz, counts cycles each second, and one cycle lasts one
over the frequency. Next, the practice.

```figure
(still (fp1-wave 60 60 20 30 (fp1-clock 3) "clk"))
(if (>= (said) 1)
  (begin
    (arrow 100 115 100 98 'ink 1)
    (text 100 128 "rise" 'centre 'tiny)
    (line 100 140 180 140 'ink 1)
    (text 140 155 "1 cycle" 'centre 'small)))
(if (>= (said) 2) (text 160 205 "f in Hz;  T = 1/f" 'centre 'body 'bold))
```

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), sections 3.2 and 3.5: the clock and timing diagrams")
```
