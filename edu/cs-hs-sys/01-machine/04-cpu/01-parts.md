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
