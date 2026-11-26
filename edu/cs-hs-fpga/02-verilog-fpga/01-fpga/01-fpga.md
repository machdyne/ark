# Hardware you can change

```lesson
(objective "Say what an FPGA is: logic blocks and routing that a configuration sets to be a circuit.")
(minutes 15)
(keywords "FPGA" "logic block (FPGA)" "routing (FPGA)")
```

In part 1 you built circuits from gates. This lesson shows a chip that
can become almost any of those circuits, and then a different one.

An ordinary chip has its gates fixed when it is made. An **FPGA**
(field-programmable gate array) is a chip of many identical, unset
**logic blocks**. Settings loaded into the chip decide what each block
does. "Field-programmable" means you can set it after it leaves the
factory, out "in the field".

```figure
(define on (toggle 'set "Load settings"))
(for-range 0 3 (lambda (r) (for-range 0 4 (lambda (c)
  (let ((x (+ 40 (* c 64))) (y (+ 24 (* r 56))))
    (if (and on (< (+ r c) 3)) (fp2-box-on x y 44 36 "used") (fp2-box x y 44 36 "LB")))))))
(caption (if on "Settings loaded: some blocks are a circuit" "Blank: every logic block (LB) unset"))
```

```sources
(source "Timeless Computing (docs/tc.md), Inside an FPGA")
```

```check
(choice
  (ask "What makes an FPGA different from a chip of fixed gates?")
  (right "Its logic blocks are set by settings loaded after it is made")
  (wrong "It has no gates or logic at all"
    "It has plenty of logic: thousands of blocks. What differs is that their job is not fixed at the factory.")
  (wrong "It is a processor that runs programs"
    "A processor follows a list of instructions. An FPGA becomes the circuit itself; a processor is one circuit it can become.")
  (hint "What does field-programmable mean?"))
```

---

## Routing

The blocks are joined by **routing**: many wires running between the
blocks, with a switch wherever two can be connected. Each switch is on
or off, set like the blocks. Most of an FPGA's area is routing, not
logic.

```figure
(define a (toggle 'sw "Switch on"))
(fp2-box 30 40 70 50 "block A")
(fp2-box 220 150 70 50 "block B")
(line 100 65 180 65 'ink 1.5)
(line 180 65 180 120 (if a 'ink 'grey) 1.5)
(line 180 120 180 175 'ink 1.5)
(line 180 175 220 175 'ink 1.5)
(if a (circle 180 92 6 'ink) (ring 180 92 6 'ink 1.5))
(text 192 96 "switch" 'small)
(caption (if a "Switch on: A's output reaches B" "Switch off: A and B are not joined"))
```

```sources
(source "Timeless Computing (docs/tc.md), Inside an FPGA: Routing")
```

```check
(choice
  (ask "Two logic blocks must be connected. What sets that connection?")
  (right "Switches in the routing, set by the loaded settings")
  (wrong "A wire soldered between them on the board"
    "The connection is inside the chip. Its routing has switches, and the settings turn the right ones on.")
  (wrong "Nothing: every block is always joined to every other"
    "Then every output would drive every input. Switches join only the blocks that a design needs joined.")
  (hint "Turn the switch in the figure off and on."))
```

---

## Why FPGAs

An FPGA is slower than a chip designed for one job. But you can change
its circuit as often as you like, so it suits designs that are still
being made, studied or improved. The computers that run Zeitlos are
built on FPGAs: the whole computer is a circuit loaded into one.

```sources
(source "Timeless Computing (docs/tc.md), Inside an FPGA: FPGAs, Processors and Custom Chips")
(source "docs/zfpga.md, section 1.1")
```

```check
(choice
  (ask "A team wants to try 10 versions of a new processor design this month. Which chip suits them?")
  (right "An FPGA, which takes a new design without making a new chip")
  (wrong "A custom chip made for the job"
    "A custom chip is fastest, but each change means a new chip, which costs a great deal and takes months.")
  (hint "Which chip can be changed again and again?"))
```

---

## Practice

```check
(choice
  (ask "Which part of an FPGA takes up most of its area?")
  (right "The routing between blocks")
  (wrong "The logic blocks"
    "The blocks do the work, but the wires and switches that join them take more room.")
  (hint "Think of wires and switches between every pair of neighbors."))
```

```check
(choice
  (ask "An FPGA's settings change. What changes?")
  (right "Both what the blocks do and how they are joined")
  (wrong "Only what the blocks do"
    "The routing switches are settings too. A new design joins the blocks in new ways.")
  (wrong "Only the wires between the blocks"
    "The blocks are set as well: each one is told what to compute.")
  (hint "Both the blocks and the switches are set by the settings."))
```

---

So: an FPGA is a grid of logic blocks joined by routing, and loaded
settings make it a circuit.
