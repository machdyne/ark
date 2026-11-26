# Interrupts

```lesson
(objective "Explain interrupts and name Zeitlos's interrupt lines for the timer and the UART.")
(standards "3A-CS-02")
(minutes 25)
(keywords "interrupt" "interrupt handler" "IRQ" "timer (device)")
```

Polling keeps the CPU busy asking. An **interrupt** lets the device ask
for attention instead. When a key is pressed, for example, the device
raises an interrupt signal. The CPU finishes its current instruction,
saves the program counter, and jumps to a piece of code called the
**interrupt handler**. The handler deals with the device and returns,
and the interrupted program goes on as if nothing had happened.

```sources
(source "Timeless Computing (docs/tc.md), The Computer: Interrupts")
```

```check
(choice
  (ask "Why must the CPU save the program counter before it jumps to the handler?")
  (right "So the interrupted program can go on from where it was")
  (wrong "So the handler knows which device called"
    "The PC says where the program was, not which device called. It is saved so the CPU can return there.")
  (wrong "Because the handler needs the PC to read the device"
    "The handler reads the device through its addresses. The saved PC is for getting back afterwards.")
  (hint "After the handler, where does the CPU go?"))
```

---

## Polling or interrupts?

Move the slider to see a key press arrive at step 4. With polling, the
CPU spends every step until then asking. With an interrupt, it does its
own work and is called away only once.

```figure
(define t (slider 't 0 8 8 "Time" 1))
(define (cell x y role word)
  (rect x y 30 30 role)
  (frame x y 30 30 'ink 1)
  (rect (+ x 5) (+ y 9) 20 12 'paper)
  (text (+ x 15) (+ y 19) word 'centre 'tiny 'bold))
(text 160 30 "polling" 'centre 'small 'bold)
(text 160 120 "interrupt" 'centre 'small 'bold)
(for-range 0 (+ t 1) (lambda (i)
  (let ((x (+ 20 (* 32 i))))
    (if (< i 4) (cell x 40 'grey "ask") (cell x 40 'cool "W"))
    (if (= i 4) (cell x 130 'warm "H") (cell x 130 'cool "W")))))
(arrow 163 196 163 164 'ink 1.5)
(text 163 208 "key pressed" 'centre 'small)
(text 20 90 "ask: asking the device   W: useful work" 'left 'tiny)
(text 20 180 "H: the interrupt handler" 'left 'tiny)
(caption "Same work, without the asking.")
```

```check
(choice
  (ask "A key is pressed only a few times a minute. Which way suits reading it, and why?")
  (right "An interrupt, so the CPU need not keep asking all the time")
  (wrong "Polling, because it never misses a key"
    "Polling works, but it spends the CPU's time asking when nothing has happened. An interrupt calls only when a key comes.")
  (wrong "Neither: the key must wait until the program ends"
    "Both ways read the key while the program runs. An interrupt simply wastes less time.")
  (hint "How often is there something to read?"))
```

---

## IRQ lines in Zeitlos

Each device that can interrupt has its own wire to the CPU, an
**IRQ**, interrupt request, line, with a number. In Zeitlos, IRQ 3
belongs to the **timer**, which the next step explains. Some of the
lines:

| IRQ | Device |
|---|---|
| 3 | the timer |
| 4 | the console UART |
| 5, 6 | USB |
| 7 | sound |

When an interrupt is taken, the Zeitlos CPU, whichever core it is,
jumps to address 0x10, where the handling begins. The handler then
finds out which IRQ lines are calling.

```sources
(source "Zeitlos source, rtl/sysctl.v: the cpu_irq assignments; PROGADDR_IRQ is 0x0000_0010")
(source "docs/zeitlos32.md, Compatibility with PicoRV32 (IRQ 4, the 16550)")
```

```check
(number
  (ask "A byte arrives at the Zeitlos console UART and it raises an interrupt. Which IRQ number is that?")
  (answer 4)
  (wrong-if 3 "IRQ 3 is the timer. The console UART is IRQ 4.")
  (hint "Look at the table."))
```

---

## The timer

A **timer** is a device that raises interrupts at a steady rate. In
Zeitlos it is a 16-bit counter on the 48 MHz clock: each time it wraps
round to 0, it raises IRQ 3. Part 2 of this course shows how these
regular interrupts let many apps share one CPU.

```sources
(source "Zeitlos source, rtl/sysctl.v: rtc_ctr (16 bits, about 732 Hz) and irq_timer")
```

```example
(example
  (problem "How many times a second does the Zeitlos timer interrupt?")
  (step "A 16-bit counter wraps round every 65,536 clock cycles.")
  (step "The clock has 48,000,000 cycles a second.")
  (step "48,000,000 / 65,536 = about 732.")
  (answer "About 732 times a second."))
```

```check
(choice
  (ask "Why does the timer interrupt come about 732 times a second, and not 48 million times?")
  (right "It fires only when the 16-bit counter wraps round, once every 65,536 clock cycles")
  (wrong "Because the clock runs at 732 Hz"
    "The clock runs at 48 MHz. The counter counts those cycles and fires only when it wraps round.")
  (wrong "Because the CPU can only handle 732 interrupts a second"
    "The rate is set by the counter's size: 2 to the power 16 cycles between interrupts.")
  (hint "Remember the counter in the logic unit."))
```

---

## Practice

```check
(choice
  (ask "What does the interrupt handler do when it has dealt with the device?")
  (right "It returns, and the interrupted program goes on")
  (wrong "It starts the interrupted program again from its beginning"
    "The PC was saved so the program can go on from exactly where it was, not from the start.")
  (wrong "It waits for the next interrupt forever"
    "The handler is short. It returns at once, and the program goes on until the next interrupt.")
  (hint "Think of the saved program counter."))
```

So: an interrupt calls the CPU away to a handler and back, each device
has an IRQ line, and the timer interrupts at a steady rate.
