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

# Lecture

## A chip that can change

In part 1, you built circuits from gates on paper: adders, counters,
state machines.

To make one real, you would need a chip with exactly those gates,
joined in exactly that way.

This lesson is about a chip that can become almost any of those
circuits. And tomorrow, it can become a different one.

```figure
(fp1-gate 'and 30 40)
(fp1-gate 'or 30 100)
(fp1-gate 'not 30 160)
(if (>= (said) 1) (arrow 110 120 150 120 'ink 2))
(if (>= (said) 1) (fp2-box 160 85 70 70 "chip"))
(if (>= (said) 2)
  (begin
    (text 270 105 "this circuit," 'centre 'tiny)
    (text 270 120 "then another" 'centre 'tiny)))
```

---

## Fixed gates

An ordinary chip has its gates fixed when it is made. The factory draws
every wire and every gate into the silicon.

That chip can be very fast, and very cheap once millions are made. But
it does one job, forever. A mistake in it means a new chip.

```figure
(still
  (frame 60 40 200 140 'ink 2)
  (fp1-gate 'and 80 60)
  (fp1-gate 'or 170 100)
  (line 130 80 150 80 'ink 1.5) (line 150 80 150 110 'ink 1.5)
  (line 150 110 177 110 'ink 1.5)
  (fp1-gate 'not 80 120)
  (line 138 140 160 140 'ink 1.5) (line 160 140 160 130 'ink 1.5)
  (line 160 130 177 130 'ink 1.5))
(text 160 205 "fixed at the factory" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 228 "one job, forever" 'centre 'small))
```

---

## Logic blocks

An FPGA is different. It is a chip of many identical logic blocks, each
one unset: it does nothing yet.

Settings loaded into the chip decide what each block does.

FPGA stands for field-programmable gate array. Field-programmable means
you can set it after it leaves the factory, out in the field.

```figure
(define on (>= (said) 1))
(define n (floor (* 2 (seconds))))
(for-range 0 3 (lambda (r) (for-range 0 4 (lambda (c)
  (let ((x (+ 40 (* c 64))) (y (+ 24 (* r 56))) (i (+ c (* 4 r))))
    (if (and on (< i (modulo n 16)) (< (+ r c) 4))
      (fp2-box-on x y 44 36 "used")
      (fp2-box x y 44 36 "LB")))))))
(if (>= (said) 2) (text 160 210 "field-programmable gate array" 'centre 'small 'bold))
```

---

## Inside a block

What can a block become? Many FPGAs build each block around a small
table. For each pattern of its inputs, the table stores the output.

Fill the table with 0, 0, 0, 1, and the block is an AND gate.

Fill it with 0, 1, 1, 0, and the very same block is an XOR gate. With a
few more inputs, the table can hold any gate, or a small circuit of
gates.

```figure
(define g (if (>= (said) 2) 'xor 'and))
(define f (>= (said) 1))
(frame 90 40 140 130 'ink 1.5)
(text 70 84 "A" 'centre 'body 'bold) (text 70 124 "B" 'centre 'body 'bold)
(arrow 78 80 90 80 'ink 1.5) (arrow 78 120 90 120 'ink 1.5)
(arrow 230 100 256 100 'ink 1.5) (text 266 104 "Y" 'body 'bold)
(fp1-table 120 64 '("A" "B" "Y")
  (list (list 0 0 (if f (fp1-out g 0 0) "?")) (list 0 1 (if f (fp1-out g 0 1) "?"))
        (list 1 0 (if f (fp1-out g 1 0) "?")) (list 1 1 (if f (fp1-out g 1 1) "?")))
  -1)
(if f (text 160 200 (if (eq? g 'and) "now an AND gate" "now an XOR gate") 'centre 'body 'bold))
```

---

## Routing

Blocks alone are not a circuit. They must be joined. So between the
blocks run many wires, called routing.

Wherever two wires can be connected, there is a switch. Each switch is
on or off, set by the settings, just like the blocks.

There are so many wires and switches that most of an FPGA's area is
routing, not logic.

```figure
(define a (>= (said) 1))
(fp2-box 30 40 70 50 "block A")
(fp2-box 220 150 70 50 "block B")
(line 100 65 180 65 'ink 1.5)
(line 180 65 180 120 (if a 'ink 'grey) 1.5)
(line 180 120 180 175 'ink 1.5)
(line 180 175 220 175 'ink 1.5)
(if a (circle 180 92 6 'ink) (ring 180 92 6 'ink 1.5))
(text 192 96 (if a "switch on" "switch off") 'small)
(if (>= (said) 2) (text 160 225 "most of the area: routing" 'centre 'small 'bold))
```

---

## Loading the settings

Together, the settings for every block and every switch describe one
whole circuit. They are loaded into the chip as one long string of
bits.

On many FPGAs, the settings are forgotten when the power goes off. So
the board keeps them in a small memory chip, and loads them again each
time it starts.

Load a different set, and the same chip becomes a different circuit.

```figure
(define t (seconds))
(define k (modulo (floor (* 8 t)) 24))
(fp2-box 20 90 70 50 "memory")
(arrow 90 115 150 115 'ink 1.5)
(text 120 108 (fp1-bin (* 37 (floor (* 8 t))) 4) 'centre 'tiny)
(frame 150 50 150 130 'ink 2)
(text 225 44 "FPGA" 'centre 'small 'bold)
(for-range 0 3 (lambda (r) (for-range 0 4 (lambda (c)
  (let ((x (+ 160 (* c 35))) (y (+ 60 (* r 40))))
    (if (< (+ c (* 4 r)) (/ k 2)) (rect x y 26 28 'cool))
    (frame x y 26 28 'ink 1))))))
(if (>= (said) 2) (text 160 220 "new settings: a new circuit" 'centre 'small 'bold))
```

---

## Not a processor

Here is a common mix-up. An FPGA is not a processor running a program.

A processor is one fixed circuit. It reads a list of instructions, one
after another, and does each.

An FPGA becomes the circuit itself. All its blocks work at once, every
clock cycle. And a processor is just one of the circuits an FPGA can
become.

```figure
(fp2-box 30 50 110 50 "processor")
(text 85 125 "reads instructions" 'centre 'tiny)
(text 85 137 "one after another" 'centre 'tiny)
(if (>= (said) 2)
  (begin
    (fp2-box 180 50 110 50 "FPGA")
    (text 235 125 "becomes the circuit:" 'centre 'tiny)
    (text 235 137 "all blocks at once" 'centre 'tiny)))
(if (>= (said) 2) (text 160 200 "an FPGA can become a processor" 'centre 'small 'bold))
```

---

## An example, slowly

Say you want the circuit Y equals A B plus C prime on an FPGA.

First, one block is set as an AND gate, with inputs A and B.

Next, a second block is set to take that result and C, and give the
first one OR not C.

Then a switch in the routing is turned on, so the first block's output
reaches the second block.

Load these settings, and the chip is your circuit. The lamp lights
exactly when Y is 1.

```figure
(define s (said))
(text 160 30 "Y = AB + C'" 'centre 'big 'bold)
(if (>= s 1) (fp2-box-on 40 70 80 50 "AND") (fp2-box 40 70 80 50 "LB"))
(if (>= s 2) (fp2-box-on 200 120 80 50 "X + C'") (fp2-box 200 120 80 50 "LB"))
(text 28 88 "A" 'right 'small) (text 28 108 "B" 'right 'small)
(line 30 85 40 85 'ink 1.5) (line 30 105 40 105 'ink 1.5)
(text 188 163 "C" 'right 'small) (line 190 160 200 160 'ink 1.5)
(line 120 95 160 95 'ink 1.5)
(line 160 95 160 135 (if (>= s 3) 'ink 'grey) 1.5)
(line 160 135 200 135 'ink 1.5)
(if (>= s 3) (circle 160 115 5 'ink) (ring 160 115 5 'ink 1.5))
(line 280 145 300 145 'ink 1.5)
(if (>= s 4) (fp1-lamp 300 190 1) (fp1-lamp 300 190 0))
(line 300 145 300 181 'ink 1.5)
```

---

## Why FPGAs?

An FPGA is slower than a chip designed for one job. So why use one?

Because you can change its circuit as often as you like. That suits
designs that are still being made, studied or improved. A team can try
ten versions of a new processor in a month, without making a single
new chip.

The computers that run Zeitlos are built this way: the whole computer
is a circuit loaded into one FPGA.

```figure
(define v (+ 1 (modulo (floor (/ (seconds) 0.8)) 10)))
(text 160 40 "slower, but changeable" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (fp2-box-on 110 80 100 50 (string-append "version " (number->string v)))
    (text 160 150 "same chip, new design" 'centre 'small)))
(if (>= (said) 2) (text 160 210 "Zeitlos: a computer in an FPGA" 'centre 'small 'bold))
```

---

## In short

An FPGA is a grid of identical logic blocks, joined by routing with
switches.

Loaded settings decide what each block does and which switches are on.
Together, they make the chip a circuit.

Change the settings, and you change the circuit. Next, the practice.

```figure
(for-range 0 2 (lambda (r) (for-range 0 4 (lambda (c)
  (let ((x (+ 40 (* c 64))) (y (+ 30 (* r 56))))
    (if (and (>= (said) 1) (< (+ r c) 3)) (fp2-box-on x y 44 36 "used") (fp2-box x y 44 36 "LB")))))))
(text 160 165 "blocks + routing" 'centre 'body)
(if (>= (said) 1) (text 160 190 "settings make a circuit" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 215 "new settings, new circuit" 'centre 'small))
```

```sources
(source "Timeless Computing (docs/tc.md), Inside an FPGA")
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 5.6, logic arrays: FPGAs and lookup tables")
```
