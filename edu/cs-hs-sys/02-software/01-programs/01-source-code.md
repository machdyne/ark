# Source code

```lesson
(objective "Explain why a program written in a high-level language must be translated before a CPU can run it.")
(standards "3A-CS-02")
(minutes 15)
(keywords "source code" "high-level language")
```

A CPU runs only machine code, so every program a person writes must be
translated before it can run. This part of the course follows a program
from the text you type to a running program, and then looks at the
software that runs it, its files and the network.

People rarely write machine code. They write **source code**: the text
of a program, as a person writes and reads it, saved in a file. Here is
one line of source code in the language C:

```c
total = price * count;
```

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), The Computer: Machine Code and Assembly; Thinking in Programs: Compilers and Interpreters")
```

```check
(choice
  (ask "Which of these can a RISC-V CPU run just as it is?")
  (right "The 32-bit number 0x00A00293")
  (wrong "The text total = price * count;"
    "That is source code: letters and symbols in a file. The CPU decodes only instruction words, so this text must be translated first.")
  (wrong "The assembly line addi x5, x0, 10"
    "Assembly is closer, but it is still text. An assembler must turn it into the number 0x00A00293 first.")
  (hint "The CPU fetches 32-bit instruction words and decodes their fields."))
```

---

## High-level languages

C is a **high-level language**: a language whose statements say what a
program should do, in words and symbols close to mathematics, without
naming registers or single instructions. BASIC, Scheme and Python are
high-level languages too. Assembly language is not: each of its lines
is one instruction.

One line of a high-level language often becomes several instructions.
If `x` is a word in memory at the address in register x8, then
`x = x + 1;` needs three RISC-V instructions:

```text
lw   x5, 0(x8)     load x into x5
addi x5, x5, 1     add 1
sw   x5, 0(x8)     store it back
```

```check
(choice
  (ask "Why does x = x + 1; need a load and a store, and not only an addi?")
  (right "addi works on registers, and x is kept in memory")
  (wrong "Because addi can only add numbers up to 1"
    "addi can add any 12-bit immediate, from -2048 to 2047. The load and store are there because x lives in memory, not in a register.")
  (wrong "Because the CPU checks the answer by storing it twice"
    "There is one store. RISC-V does arithmetic only on registers, so the value is loaded, changed, and stored back.")
  (hint "RISC-V is a load-store architecture."))
```

---

## Why people write source code

High-level source code has three big advantages over machine code:

- **Shorter and clearer.** One line says what three or thirty
  instructions do, so there is less to read and fewer places for a
  mistake.
- **Names instead of addresses.** You write `price`, and the translator
  decides where in memory `price` lives.
- **Portable.** The same C source can be translated for a RISC-V CPU,
  for the CPU in a phone, or for the one in a laptop. Machine code
  runs only on the instruction set it was written for.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Thinking in Programs: Compilers and Interpreters; One Language, Many Machines")
```

```check
(choice
  (ask "A program is written in RISC-V machine code. Can a laptop with a different instruction set run that machine code?")
  (right "No: machine code runs only on the instruction set it was made for")
  (wrong "Yes: machine code is the same on every computer"
    "Each instruction set has its own instructions and its own encoding. The same 32 bits mean something else, or nothing, to another CPU.")
  (wrong "Yes, if the laptop is fast enough"
    "Speed is not the problem. The laptop's CPU decodes a different set of instructions. The source code, translated again, would run.")
  (hint "Which of the three advantages is about other computers?"))
```

---

## Levels

You can picture a running program as levels. Each level is built from
the one below it and hides its details.

```figure
(sy2-stack 70 20 180 36 '("source code (C)" "translator" "machine code" "CPU and memory") -1)
(text 40 50 "you" 'centre 'small)
(text 40 158 "the" 'centre 'small)
(text 40 172 "machine" 'centre 'small)
(arrow 160 57 160 63 'ink 1)
(arrow 160 93 160 99 'ink 1)
(arrow 160 129 160 135 'ink 1)
(caption "Each level hides the details of the one below.")
```

The translator is itself a program. The rest of this unit is about the
two kinds of translator and the tools around them.

```check
(choice
  (ask "A programmer writes price * count and never thinks about which registers hold the numbers. What lets her do that?")
  (right "The high-level language hides the registers; the translator chooses them")
  (wrong "The CPU has a special instruction for each line of C"
    "The CPU only knows its own small instruction set. A translator turns each C line into several of those instructions.")
  (wrong "C programs do not use registers"
    "Every program, in any language, finally runs as instructions on registers. The language only hides them.")
  (hint "What does each level hide from the one above it?"))
```

---

## Practice

```check
(choice
  (several)
  (ask "Which of these are high-level languages?")
  (right "C")
  (right "BASIC")
  (right "Scheme")
  (wrong "RISC-V assembly language"
    "Each line of assembly is exactly one instruction of one CPU. That is a low level: it names registers and instructions.")
  (hint "A high-level language does not name registers or single instructions."))
```

```check
(number
  (ask "A line of C becomes a load, an addi and a store. How many 32-bit instruction words is that?")
  (answer 3)
  (wrong-if 1 "The one line of C becomes three separate instructions, and every RISC-V instruction is its own 32-bit word.")
  (wrong-if 12 "12 is the number of bytes: 3 instructions of 4 bytes each. The question asks for words.")
  (hint "Count the instructions: one word each."))
```

```check
(text
  (ask "What is the text of a program, as a person writes it, called? (two words)")
  (accept "source code")
  (accept "source")
  (wrong-if "machine code" "Machine code is what the CPU runs: numbers. The text a person writes is the other end.")
  (hint "It is where the program comes from: its ___ code."))
```

So: people write source code in a high-level language, and it must be
translated into machine code before the CPU can run it.
