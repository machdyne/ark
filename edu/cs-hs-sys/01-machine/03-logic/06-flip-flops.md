# Storing bits: flip-flops and registers

```lesson
(objective "Explain how a clock and flip-flops store bits in a register.")
(minutes 25)
(keywords "clock (signal)" "rising edge" "flip-flop" "register (of bits)")
```

The gates so far have no memory: when their inputs change, the old
result is gone. A computer also needs circuits that remember.

Almost every digital circuit is run by a **clock**: one signal that
changes steadily between 0 and 1, back and forth. The moment it goes from 0 to 1 is
the **rising edge**. The circuit's memory changes only at rising edges.

The clock's speed is counted in hertz (Hz), cycles a second. 1 MHz is
a million cycles a second.

```sources
(source "Timeless Computing (docs/tc.md), Digital Logic: The Clock and the Flip-Flop")
```

```check
(number
  (ask "A clock runs at 48 MHz. How many rising edges does it have in one second?")
  (answer 48000000) (from "48 * 1000000")
  (wrong-if 48 "MHz means millions of cycles a second, and each cycle has one rising edge.")
  (wrong-if 96000000 "Each cycle goes up once and down once, but only the change from 0 to 1 is a rising edge.")
  (hint "Each cycle has one rising edge."))
```

---

## The D flip-flop

A **flip-flop** stores one bit. The common kind, the D flip-flop, has a
data input D, a clock input and an output Q. At each rising edge, Q
takes the value D has at that moment. Q then holds it until the next
rising edge, whatever D does in between.

Move the time slider. The dotted lines mark the rising edges.

```figure
(define t (slider 't 1 32 32 "Time" 1))
(define D '(0 0 0 0 0 1 1 1 1 1 1 0 0 0 0 0 0 1 1 0 0 0 0 1 1 0 0 0 1 1 1 1))
(define Q '(0 0 0 0 0 0 1 1 1 1 1 1 1 1 0 0 0 0 1 1 1 1 0 0 0 0 0 0 0 0 1 1))
(define (lv k) (if (= 2 (modulo k 4)) 1 (if (= 3 (modulo k 4)) 1 0)))
(define (wave get y)
  (let loop ((k 0) (pts '()))
    (if (>= k t) (path (reverse pts) 'ink 1.5)
        (let* ((x0 (+ 60 (* 7.5 k))) (x1 (+ x0 7.5)) (yy (- y (* 20 (get k)))))
          (loop (+ k 1) (cons yy (cons x1 (cons yy (cons x0 pts)))))))))
(for-range 0 8 (lambda (c)
  (let ((x (+ 60 (* 30 c) 15)))
    (if (< (+ (* 4 c) 2) t) (path (list x 20 x 200) 'grey 1)))))
(text 50 52 "clock" 'right 'small 'bold)
(wave lv 60)
(text 50 112 "D" 'right 'small 'bold)
(wave (lambda (k) (list-ref D k)) 120)
(text 50 172 "Q" 'right 'small 'bold)
(wave (lambda (k) (list-ref Q k)) 180)
(caption "Q changes only at a rising edge.")
```

```check
(choice
  (ask "Near the end, D goes to 1 and back to 0 between two rising edges. What does Q do?")
  (right "Nothing: Q only looks at D at the rising edges")
  (wrong "Q goes to 1 and back with it"
    "Q copies D only at the rising edge. A change of D that is over before the next edge is never seen.")
  (wrong "Q goes to 1 and stays there"
    "At the next rising edge D is 0 again, so Q takes 0.")
  (hint "Look at the dotted lines: what is D at each one?"))
```

---

## Settle, then capture

Between two rising edges, the gates have time to settle. At the edge,
every flip-flop captures its settled input at once. Then the gates
settle again from the new values. So the circuit moves in steps, one
per clock cycle. This is how processors are built.

```check
(choice
  (ask "Why does a clock that is too fast give wrong results?")
  (right "The gates have not settled before the next rising edge")
  (wrong "The flip-flops forget their bits"
    "A flip-flop holds its bit between edges at any speed. The trouble is capturing a value the gates have not finished working out.")
  (wrong "The rising edges come too late"
    "A faster clock makes the edges come sooner, not later.")
  (hint "Think about the propagation delay of the gates."))
```

---

## Registers

Several flip-flops side by side on the same clock store a number of
several bits. This is a **register**. A 32-bit register is 32
flip-flops; at each rising edge it can take a new 32-bit value.

```sources
(source "Timeless Computing (docs/tc.md), Digital Logic: Registers, Counters and Shift Registers")
```

```check
(number
  (ask "How many flip-flops make an 8-bit register?")
  (answer 8)
  (wrong-if 1 "One flip-flop stores one bit. An 8-bit register needs one for each bit.")
  (wrong-if 256 "256 is how many values 8 bits can hold. Storing them needs only 8 flip-flops.")
  (hint "One flip-flop per bit."))
```

---

## A counter

A register whose output goes through an adder that adds 1, and back
into its input, counts: at every rising edge its value goes up by 1.
Processors use a counter like this to step through their work.

```check
(number
  (ask "A 4-bit counter starts at 0 and gets 20 rising edges. What does it hold then?")
  (answer 4) (from "20 - 16")
  (wrong-if 20 "20 does not fit in 4 bits. After 15 the counter wraps round to 0.")
  (wrong-if 15 "The counter does not stop at 15. It wraps round to 0 and keeps counting.")
  (hint "After 16 edges it is back at 0."))
```

So: a flip-flop copies its input at the clock's rising edge and holds
it, and a register is a row of flip-flops holding one number.
