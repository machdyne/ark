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

# Lecture

## What a CPU can read

A CPU runs only one thing: instruction words. On RISC-V each one is a
32-bit number, split into fields that say what to do.

Here is one: 0x00A00293. To the CPU it means "put 10 into register
x5".

Nobody wants to write programs as numbers like this. So people write
something else, and the computer translates it. This lecture is about
that something else.

```figure
(text 160 40 "0x00A00293" 'centre 'big 'bold)
(if (>= (said) 0)
  (sy1-fields 14 70 "00000000101000000000001010010011" '(12 5 3 5 7) '("imm: 10" "x0" "kind" "x5" "op")))
(if (>= (said) 1) (text 160 160 "addi x5, x0, 10" 'centre 'body))
(if (>= (said) 2) (text 160 205 "people write something else" 'centre 'small 'bold))
```

---

## Source code

What people write is source code: the text of a program, as a person
writes and reads it, saved in a file.

Here is one line of source code in the language C: total equals price
times count.

To a CPU, this line is just bytes of letters and symbols. Fed straight
to it, they would not mean "multiply". They must be translated into
instruction words first.

```figure
(define t (seconds))
(text 160 60 "total = price * count;" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 90 "source code, in C" 'centre 'small))
(if (>= (said) 2)
  (begin
    (sy2-flow 10 140 90 36 15 '("source" "translate" "machine code") (modulo (floor t) 3))
    (text 160 220 "only the last one runs" 'centre 'small)))
```

---

## High and low

C is a high-level language. Its statements say what the program should
do, in words and symbols close to mathematics. They never name
registers or single instructions.

BASIC, Scheme and Python are high-level languages too.

Assembly language is not. Each of its lines is exactly one instruction,
like addi x5, x0, 10. It is still text, though. A program called an
assembler turns it into the number you saw.

```figure
(sy2-box 20 40 130 36 "C, BASIC," #f)
(text 85 98 "high level" 'centre 'small 'bold)
(if (>= (said) 1) (text 85 120 "Scheme, Python" 'centre 'small))
(if (>= (said) 2)
  (begin
    (sy2-box 170 40 130 36 "assembly" #f)
    (text 235 98 "one line:" 'centre 'small 'bold)
    (text 235 112 "one instruction" 'centre 'small)
    (sy2-flow 30 160 120 34 30 '("addi x5, x0, 10" "0x00A00293") 1)))
```

---

## One line, several instructions

One line of a high-level language often becomes several instructions.

Say x is a word in memory, at the address in register x8. Then x equals
x plus 1 takes three RISC-V instructions.

lw loads x into register x5. addi adds 1 to it. sw stores it back.

Why three? Because RISC-V does arithmetic only on registers. A value in
memory must be loaded, changed, and stored back.

```figure
(define k (modulo (floor (/ (seconds) 1.3)) 3))
(text 160 40 "x = x + 1;" 'centre 'big 'bold)
(if (>= (said) 1) (arrow 160 50 160 74 'ink 1.5))
(if (>= (said) 2)
  (for-range 0 3
    (lambda (i)
      (sy2-box 70 (+ 80 (* 32 i)) 180 28
        (list-ref '("lw   x5, 0(x8)" "addi x5, x5, 1" "sw   x5, 0(x8)") i) (= i k)))))
(if (>= (said) 3) (text 160 200 "load, change, store" 'centre 'small 'bold))
```

---

## The usual mistake

A common mistake is to think the CPU understands C, with an
instruction for each line.

It does not. The CPU knows only its own small instruction set. A
translator, itself a program, turns each line of C into several of
those instructions.

And every program, in any language, finally runs as instructions on
registers. The language only hides them.

```figure
(text 160 50 "CPU runs C?" 'centre 'body)
(line 100 46 220 46 'bad 2)
(if (>= (said) 1)
  (sy2-flow 10 90 90 36 15 '("C" "translator" "instructions") 1))
(if (>= (said) 2) (text 160 190 "registers are hidden, not gone" 'centre 'small 'bold))
```

---

## Why write source code?

So why not write instructions directly? High-level source code has
three big advantages.

First, it is shorter and clearer. One line says what three or thirty
instructions do. There is less to read, and fewer places for a mistake.

Second, you use names instead of addresses. You write price, and the
translator decides where in memory price lives.

Third, it is portable. That one needs a scene of its own.

```figure
(if (>= (said) 1)
  (begin
    (text 40 60 "1" 'centre 'big 'bold)
    (text 70 60 "shorter, clearer" 'left 'body)))
(if (>= (said) 2)
  (begin
    (text 40 110 "2" 'centre 'big 'bold)
    (text 70 110 "names, not addresses" 'left 'body)))
(if (>= (said) 3)
  (begin
    (text 40 160 "3" 'centre 'big 'bold)
    (text 70 160 "portable" 'left 'body)))
(if (= (said) 0) (text 160 120 "three advantages" 'centre 'body 'bold))
```

---

## One source, many machines

Machine code runs only on the instruction set it was made for. A
laptop with a different CPU cannot run RISC-V machine code, however
fast it is. The same 32 bits mean something else to it, or nothing.

But the same C source can be translated again: once for a RISC-V CPU,
once for the CPU in a phone, once for a laptop.

So the source code is what people keep and share. The machine code is
made from it, for each machine.

```figure
(sy2-box 110 30 100 34 "C source" #t)
(if (>= (said) 1)
  (begin
    (arrow 130 66 60 110 'ink 1.5)
    (arrow 160 66 160 110 'ink 1.5)
    (arrow 190 66 260 110 'ink 1.5)
    (sy2-box 10 112 100 34 "RISC-V" #f)
    (sy2-box 115 112 90 34 "phone" #f)
    (sy2-box 210 112 100 34 "laptop" #f)))
(if (= (said) 0) (text 160 120 "RISC-V code: RISC-V only" 'centre 'small))
(if (>= (said) 2) (text 160 195 "keep the source; make the code" 'centre 'small 'bold))
```

---

## Levels

You can picture a running program as levels. Each level is built from
the one below it, and hides its details.

At the top, you write source code. A translator turns it into machine
code. And at the bottom, the CPU and memory run it.

The programmer writing price times count never thinks about registers.
The level below takes care of that.

```figure
(define hi (if (>= (said) 1) (modulo (floor (/ (seconds) 1.2)) 4) -1))
(sy2-stack 70 20 180 36 '("source code (C)" "translator" "machine code" "CPU and memory") hi)
(text 40 50 "you" 'centre 'small)
(text 40 158 "the" 'centre 'small)
(text 40 172 "machine" 'centre 'small)
(if (>= (said) 2) (text 160 190 "each level hides the one below" 'centre 'small 'bold))
```

---

## In short

A CPU runs only machine code: numbers.

People write source code, usually in a high-level language like C. It
is shorter, uses names, and can be translated for many machines.

Before it can run, a translator turns it into machine code. The next
lessons are about the two kinds of translator.

```figure
(sy2-flow 10 90 90 40 15 '("source" "translator" "machine code") (min 2 (said)))
(if (>= (said) 1) (text 160 170 "shorter, names, portable" 'centre 'small))
```
