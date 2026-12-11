# The parts of a computer

```lesson
(objective "Name the parts of a computer and what each does.")
(standards "3A-CS-02")
(minutes 20)
(keywords "CPU" "instruction (of a CPU)" "stored program" "bus (of a computer)" "I/O")
```

Every computer, from a tiny board to the biggest machine, has the same
few parts:

- The **CPU**, central processing unit, or processor, follows
  instructions. An **instruction** is one small step it can do, such as
  "add these two numbers".
- Memory holds the instructions and the data they work on.
- **I/O**, input and output devices, connect the computer to people and
  to other machines: keyboard, screen, storage, sound.
- The **bus** is the set of wires, and the rules for using them, that
  joins the other parts.

```figure
(sy1-box 20 30 90 60 "CPU" 'cool)
(sy1-box 210 30 90 60 "memory" 'paper)
(rect 20 120 280 16 'grey)
(frame 20 120 280 16 'ink 1)
(rect 140 121 40 14 'paper)
(text 160 132 "bus" 'centre 'small 'bold)
(line 65 90 65 120 'ink 3)
(line 255 90 255 120 'ink 3)
(sy1-box 20 165 120 50 "input" 'paper)
(sy1-box 180 165 120 50 "output" 'paper)
(line 80 136 80 165 'ink 3)
(line 240 136 240 165 'ink 3)
(caption "Every part talks over the bus.")
```

```sources
(source "Timeless Computing (docs/tc.md), The Computer: The Parts of a Computer")
```

```check
(choice
  (ask "Which part of a computer follows the instructions?")
  (right "The CPU")
  (wrong "Memory"
    "Memory holds the instructions, as a shelf holds a recipe. The CPU reads them and does what they say.")
  (wrong "The bus"
    "The bus only carries values between the parts. It does no work on them.")
  (hint "The processor is another name for it."))
```

---

## The stored program

A computer follows a list of instructions kept in its own memory. This
idea is the **stored program**. It is what makes a computer different
from a calculator: to do a new job, the computer loads new
instructions, the same way it loads new data.

Instructions are numbers in memory, just like data.

```sources
(source "Timeless Computing (docs/tc.md), The Computer")
```

```check
(choice
  (ask "A computer runs a game, then a drawing app, without any change to its wires. What makes this possible?")
  (right "Its instructions are stored in memory and can be replaced")
  (wrong "It has a separate circuit for each app"
    "Every app runs on the same CPU and the same circuits. Only the instructions in memory change.")
  (wrong "The bus changes which parts are joined"
    "The bus joins the same parts all the time. New instructions in memory give the computer its new job.")
  (hint "Where are the instructions kept?"))
```

---

## Input or output?

Some devices only bring information in, some only send it out, and
some do both. Storage, such as a memory card, does both: the computer
writes to it and reads from it.

```check
(choice
  (ask "Which of these is an output device?")
  (right "A screen")
  (wrong "A keyboard"
    "A keyboard sends key presses into the computer, so it is an input device.")
  (wrong "A mouse"
    "A mouse sends movements and clicks into the computer, so it is an input device.")
  (hint "Which one does the computer send information to?"))
```

---

## The parts in a Zeitlos computer

In a Zeitlos computer, the CPU, the bus and the circuits that run the
input and output devices are a design loaded into one FPGA, a chip
whose circuits can be set up again and again. Main memory is in chips
beside it. The bus follows Wishbone, an open standard for buses inside
chips.

```sources
(source "Timeless Computing (docs/tc.md), The Computer: The Bus and the Address Map")
(source "docs/zeitlos32.md, Why and Design")
```

```check
(choice
  (ask "A keyboard press reaches the CPU. Which way does it go?")
  (right "Keyboard, then the keyboard's input circuit, then the bus, then the CPU")
  (wrong "Keyboard straight into memory, which tells the CPU"
    "Memory holds instructions and data; it does not watch the keyboard. The press goes to an input device on the bus.")
  (wrong "Keyboard straight into the CPU, with no bus"
    "The CPU talks to every other part over the bus. The keyboard reaches it through an input device on the bus.")
  (hint "Every part talks over the bus."))
```

So: the CPU follows instructions, memory holds them and the data, I/O
connects to the world, and the bus joins them all.

# Lecture

## The same few parts

A phone, a laptop and a tiny board on a desk look nothing alike. Open
them up, though, and you find the same few parts.

There is a processor that follows instructions. There is memory that
holds them. There are devices that connect to the world. And there are
wires that join it all.

Learn these four, and you can find your way around any computer.

```figure
(define (pt i)
  (if (>= (said) 1) (if (= i (modulo (floor (seconds)) 4)) 'cool 'paper) 'paper))
(if (= (said) 0)
  (begin
    (frame 30 60 40 70 'ink 1.5)
    (frame 100 70 110 60 'ink 1.5)
    (line 90 130 220 130 'ink 2)
    (frame 240 90 50 30 'ink 1.5)
    (text 160 180 "different outsides" 'centre 'body)))
(if (>= (said) 1)
  (begin
    (sy1-box 20 30 90 60 "CPU" (pt 0))
    (sy1-box 210 30 90 60 "memory" (pt 1))
    (sy1-box 20 165 120 50 "I/O" (pt 2))
    (rect 20 120 280 16 (if (eq? (pt 3) 'cool) 'cool 'grey))
    (frame 20 120 280 16 'ink 1)
    (rect 140 121 40 14 'paper)
    (text 160 132 "bus" 'centre 'small 'bold)
    (line 65 90 65 120 'ink 3)
    (line 255 90 255 120 'ink 3)
    (line 80 136 80 165 'ink 3)))
(if (>= (said) 2) (text 230 195 "four parts" 'centre 'body 'bold))
```

---

## The CPU

The CPU, the central processing unit, is also called the processor. It
follows instructions.

An instruction is one small step, such as "add these two numbers", or
"copy this value from memory". Each one does very little.

The CPU reads one instruction, does it, then goes on to the next. It
does this millions of times a second, and that is how little steps add
up to a game or a web page.

```figure
(define steps '("load a" "load b" "add a, b" "store sum" "load a" "load b"))
(define k (modulo (floor (/ (seconds) 1.2)) 4))
(sy1-box 20 80 100 60 "CPU" 'cool)
(if (>= (said) 1)
  (for-range 0 4
    (lambda (i)
      (frame 180 (+ 40 (* 30 i)) 110 24 'ink (if (and (>= (said) 2) (= i k)) 3 1))
      (text 235 (+ 57 (* 30 i)) (list-ref steps i) 'centre 'small))))
(if (>= (said) 2)
  (begin
    (arrow 178 (+ 52 (* 30 k)) 122 110 'ink 1.5)
    (text 160 210 "read one, do it, go to the next" 'centre 'small 'bold)))
```

---

## Memory and I/O

Memory holds the instructions, and the data they work on. Like a shelf
with a recipe and the ingredients, it holds things but does nothing to
them.

Input and output devices, I/O for short, connect the computer to people
and to other machines. A keyboard brings information in. A screen sends
it out.

Some devices do both. Storage, such as a memory card, is written to and
read from.

```figure
(if (>= (said) 0)
  (begin
    (sy1-box 20 30 120 60 "memory" 'paper)
    (text 80 108 "instructions + data" 'centre 'tiny)))
(if (>= (said) 1)
  (begin
    (sy1-box 190 30 110 30 "keyboard" 'paper)
    (arrow 245 64 245 86 'ink 1.5)
    (text 260 80 "in" 'left 'tiny)
    (sy1-box 190 90 110 30 "screen" 'paper)
    (arrow 245 124 245 146 'ink 1.5)
    (text 260 140 "out" 'left 'tiny)))
(if (>= (said) 2)
  (begin
    (sy1-box 190 160 110 30 "memory card" 'paper)
    (arrow 230 210 230 194 'ink 1.5)
    (arrow 260 194 260 210 'ink 1.5)
    (text 245 228 "both" 'centre 'tiny)))
```

---

## The bus

The bus is the set of wires that joins all the parts. It is also the
rules for using them: who may talk, when, and to which address.

Every part talks over the bus. The CPU uses it to read an instruction
from memory, to fetch data, and to reach a device.

Like a road through a town, it is shared. On a simple bus like this
one, only one message travels on it at a time.

```figure
(define t (seconds))
(define ph (/ (modulo t 3) 3))
(still
  (sy1-box 20 30 90 60 "CPU" 'cool)
  (sy1-box 210 30 90 60 "memory" 'paper)
  (sy1-box 20 165 120 50 "input" 'paper)
  (sy1-box 180 165 120 50 "output" 'paper)
  (rect 20 120 280 16 'grey)
  (frame 20 120 280 16 'ink 1)
  (line 65 90 65 120 'ink 3)
  (line 255 90 255 120 'ink 3)
  (line 80 136 80 165 'ink 3)
  (line 240 136 240 165 'ink 3))
(if (>= (said) 1)
  (circle (lerp 65 255 ph) 128 6 'warm))
(if (>= (said) 2) (text 160 112 "one at a time" 'centre 'tiny))
```

---

## The stored program

Here is the big idea. The instructions are kept in memory, as numbers,
just like the data.

This is called the stored program. It is what makes a computer
different from a calculator.

To change jobs, from a game to a drawing app, nothing in the wires
changes. The computer simply loads new instructions into memory, the
same way it loads new data.

The idea was written down early. One of the first descriptions came in
1945, in a report by John von Neumann on a planned computer called the
EDVAC.

```figure
(define game (= 0 (modulo (floor (/ (seconds) 3)) 2)))
(sy1-box 20 40 90 60 "CPU" 'cool)
(frame 180 30 120 150 'ink 1.5)
(text 240 24 "memory" 'centre 'small 'bold)
(for-range 0 5
  (lambda (i)
    (text 240 (+ 54 (* 18 i)) (sy1-bin (+ 3 (* 37 i) (if (and (>= (said) 2) (not game)) 90 0)) 8) 'centre 'small)))
(if (>= (said) 1) (text 240 160 "numbers: code and data" 'centre 'tiny))
(if (>= (said) 2)
  (text 65 140 (if game "a game" "a drawing app") 'centre 'body 'bold))
(if (>= (said) 3) (text 160 222 "EDVAC report, 1945" 'centre 'small))
```

---

## Where people go wrong

A common mistake is to think memory does some of the work. It does
not. Memory only holds values. The CPU does every step.

Another is to think a keyboard is wired straight into the CPU. It is
not. A key press goes to the keyboard's input circuit, and the CPU
reaches that circuit over the bus, just like memory.

So: one worker, the CPU; one shelf, memory; and one shared road, the
bus.

```figure
(sy1-box 20 40 90 50 "CPU" 'cool)
(sy1-box 210 40 90 50 "memory" 'paper)
(text 255 110 "holds, does not work" 'centre 'tiny)
(if (>= (said) 1)
  (begin
    (sy1-box 20 160 90 40 "keyboard" 'paper)
    (line 110 180 150 120 'bad 2)
    (text 135 165 "no" 'left 'small 'bold)
    (rect 20 125 280 12 'grey)
    (frame 20 125 280 12 'ink 1)
    (line 65 90 65 125 'ink 3)
    (line 65 137 65 160 'ink 3)
    (line 255 90 255 125 'ink 3)))
(if (>= (said) 2) (text 220 220 "worker, shelf, road" 'centre 'small 'bold))
```

---

## A key press, slowly

Let's follow one key press, the letter A, all the way through.

You press the key. The keyboard's input circuit notes which key it was,
as a number.

The CPU, following its instructions, reads that number over the bus.

It stores the letter in memory, again over the bus, with the rest of
your text.

Then it sends the dots for the letter to the screen's output circuit,
and an A appears. The CPU made three trips, and every one of them used
the bus.

```figure
(still
  (sy1-box 20 30 90 50 "CPU" 'cool)
  (sy1-box 210 30 90 50 "memory" 'paper)
  (sy1-box 20 165 120 40 "keyboard" 'paper)
  (sy1-box 180 165 120 40 "screen" 'paper)
  (rect 20 115 280 14 'grey)
  (frame 20 115 280 14 'ink 1)
  (line 65 80 65 115 'ink 3)
  (line 255 80 255 115 'ink 3)
  (line 80 129 80 165 'ink 3)
  (line 240 129 240 165 'ink 3))
(define ph (/ (modulo (seconds) 2) 2))
(if (>= (said) 1) (text 80 225 "key: A" 'centre 'small 'bold))
(if (= (said) 2) (circle 72 (lerp 165 80 ph) 5 'warm))
(if (= (said) 3) (circle (lerp 65 255 ph) 122 5 'warm))
(if (= (said) 4) (circle (lerp 65 240 ph) 122 5 'warm))
(if (>= (said) 4) (text 240 225 "A" 'centre 'body 'bold))
```

---

## Inside a Zeitlos computer

In a Zeitlos computer, the CPU, the bus and the circuits that run the
devices are not separate chips. They are a design loaded into one FPGA:
a chip whose circuits can be set up again and again.

Main memory is in chips beside it.

The bus follows Wishbone, an open standard for buses inside chips. So
parts designed by different people can plug into the same road.

```figure
(frame 20 40 200 150 'ink 2)
(text 120 32 "one FPGA" 'centre 'small 'bold)
(sy1-box 34 56 70 40 "CPU" 'cool)
(sy1-box 130 56 76 40 "devices" 'paper)
(rect 34 116 172 12 'grey)
(frame 34 116 172 12 'ink 1)
(line 69 96 69 116 'ink 2)
(line 168 96 168 116 'ink 2)
(if (>= (said) 1)
  (begin
    (sy1-box 240 90 66 50 "memory" 'paper)
    (line 206 122 240 115 'ink 3)))
(if (>= (said) 2) (text 120 160 "Wishbone bus" 'centre 'small 'bold))
```

---

## In short

Every computer has a CPU that follows instructions, one small step at
a time.

Memory holds those instructions and the data. Because instructions are
stored like data, the same machine can do any job: the stored program.

Input and output devices connect it to the world, and the bus joins
every part.

Next, the practice: which part does what.

```figure
(sy1-box 20 30 90 60 "CPU" (if (>= (said) 0) 'cool 'paper))
(sy1-box 210 30 90 60 "memory" (if (>= (said) 1) 'cool 'paper))
(rect 20 120 280 16 (if (>= (said) 2) 'cool 'grey))
(frame 20 120 280 16 'ink 1)
(rect 140 121 40 14 'paper)
(text 160 132 "bus" 'centre 'small 'bold)
(line 65 90 65 120 'ink 3)
(line 255 90 255 120 'ink 3)
(sy1-box 20 165 120 50 "input" (if (>= (said) 2) 'cool 'paper))
(sy1-box 180 165 120 50 "output" (if (>= (said) 2) 'cool 'paper))
(line 80 136 80 165 'ink 3)
(line 240 136 240 165 'ink 3)
```

```sources
(source "John von Neumann, First Draft of a Report on the EDVAC (1945)")
```
