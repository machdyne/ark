# The instruction set

```lesson
(objective "Explain what an instruction set architecture is, and name the one Zeitlos runs.")
(standards "3A-CS-02")
(minutes 20)
(keywords "instruction set architecture" "RISC-V" "RV32I" "extension (of RISC-V)")
```

The set of instructions a CPU understands, and exactly what each one
does, is its **instruction set architecture**, or ISA.

The ISA is a contract between the hardware and the software. A program
written for an ISA runs on any processor that has it, whoever built the
processor and however it works inside.

```sources
(source "Timeless Computing (docs/tc.md), The Computer: The Instruction Set")
```

```check
(choice
  (ask "Two different companies build CPUs with the same ISA. A program runs on the first. What about the second?")
  (right "It runs there too, because both understand the same instructions")
  (wrong "It must be rewritten, because the circuits inside differ"
    "The ISA hides the circuits. If both CPUs do the same instructions, the program cannot tell them apart.")
  (wrong "It runs only if both CPUs have the same clock speed"
    "Speed changes how long the program takes, not whether it runs. The ISA decides whether it runs.")
  (hint "The ISA is a contract about what each instruction does."))
```

---

## RISC-V

**RISC-V** is an open ISA, first published in 2011, that anyone may
build without paying for a license. It was designed to be simple and
regular, which also makes it easier to learn.

Its base set of instructions for 32-bit words is called **RV32I**: the
32 is the word size and the I stands for the base integer set. It has
about 40 instructions of a few kinds:

| What they do | Examples |
|---|---|
| compute: add, subtract, AND, OR | add, sub, and, or, addi |
| move words to and from memory | lw, sw |
| go elsewhere if a test holds | beq, bne |
| go elsewhere, and remember where from | jal, jalr |

```sources
(source "Timeless Computing (docs/tc.md), The Computer: The Instruction Set")
(source "The RISC-V Instruction Set Manual, Volume I: Unprivileged ISA (RISC-V International), RV32I Base Integer Instruction Set")
```

```check
(choice
  (ask "What does the 32 in RV32I mean?")
  (right "Its registers and words are 32 bits wide")
  (wrong "It has 32 instructions"
    "RV32I has about 40 instructions. The 32 is the word size in bits.")
  (wrong "It was the 32nd version"
    "The number is not a version. It gives the width of the words the CPU works on.")
  (hint "Think of the word size from the unit on bits."))
```

---

## Extensions

Optional **extensions** add more instructions to the base set. Each
has a letter: M adds multiply and divide, F adds fractions in floating
point, C adds short 16-bit instructions. A CPU's full ISA is written as
a name such as RV32IM: 32-bit, the base set, plus multiply and divide.

```check
(text
  (ask "A CPU has the 32-bit base set plus the C extension for short instructions. Write its ISA name.")
  (accept "RV32IC")
  (wrong-if "RV32C" "Every RISC-V CPU has a base set; the I must stay in the name: RV32I, then the extension letters.")
  (hint "RV32I, then the letter of the extension."))
```

---

## The CPU in Zeitlos

Zeitlos runs on RISC-V. Its CPU, PicoRV32 by default, is RV32IM: the
base set with multiply and divide. Zeitlos also has its own, newer core,
zeitlos32, which is still experimental. Both are RV32IM, so a program
that uses only RV32IM instructions runs on either without a change.

PicoRV32 also has a few extra instructions of its own. zeitlos32
copies most of them, but not one that Zeitlos now uses, which starts
a countdown. On zeitlos32 that instruction is not allowed, so the current
Zeitlos stops with an error early in starting up. A newer version of
the core, zeitlos32p, has it.

```sources
(source "docs/zeitlos32.md (zeitlos32: experimental, not the default; The IRQ timer: missing)")
(source "Zeitlos source, rtl/boards.vh: CPU core selection and CPU_MUL, CPU_DIV")
```

```check
(choice
  (ask "A program uses only RV32IM instructions, and it runs on PicoRV32. What happens on zeitlos32?")
  (right "It runs the same, because both cores have the RV32IM ISA")
  (wrong "It must be written again for the new core"
    "The ISA is the contract. Both cores do the same RV32IM instructions, so a program that uses only those runs on both.")
  (wrong "It runs only if it does not multiply"
    "Both cores have the M extension, so multiplying works the same on both.")
  (hint "What do the two cores have in common?"))
```

---

## Practice

```check
(choice
  (ask "Which of these is part of an ISA?")
  (right "What the instruction add does to its registers")
  (wrong "How many gates the adder inside the CPU uses"
    "That is how one CPU is built inside. The ISA only says what each instruction does, not how.")
  (wrong "How fast the CPU's clock runs"
    "Clock speed belongs to one chip. CPUs with the same ISA can run at very different speeds.")
  (hint "The ISA is what software can see."))
```

So: an ISA is the list of instructions and what each does; Zeitlos's
CPUs run RISC-V's RV32IM.

# Lecture

## A contract

A processor does only what its instructions tell it. The set of
instructions it understands, and exactly what each one does, is its
instruction set architecture: ISA for short.

Think of the ISA as a contract. Above it sits the software, written as
those instructions. Below it sits the hardware, which promises to carry
out each one exactly.

Neither side needs to know how the other works inside. They only need
to agree on the contract.

```figure
(still
  (rect 30 100 260 40 'paper)
  (frame 30 100 260 40 'ink 2)
  (text 160 125 "ISA:  add  sub  lw  sw  beq ..." 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (sy1-box 70 40 180 40 "software" 'grey)
    (sy1-box 70 160 180 40 "hardware" 'grey)
    (arrow 160 82 160 98 'ink 1.5)
    (arrow 160 142 160 158 'ink 1.5)))
(if (>= (said) 2) (text 160 215 "they agree only on the ISA" 'centre 'small))
```

---

## What the contract says

The contract lists every instruction. For each one, it says how it is
written in bits, and what it does: which registers it reads, what it
works out, and where the result goes.

It does not say how the processor is built. How many gates the adder
uses, or how fast the clock runs, belongs to one chip, not to the ISA.

Here is a good test. Could a program find it out from the results? A
program sees what add puts in a register. It cannot tell which gates
did the work.

```figure
(still
  (text 85 44 "in the ISA" 'centre 'body 'bold)
  (line 160 30 160 170 'grey 1))
(text 85 75 "the instructions" 'centre 'small)
(text 85 98 "their bits" 'centre 'small)
(text 85 121 "what each does" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 235 44 "not in it" 'centre 'body 'bold)
    (text 235 75 "the gates" 'centre 'small)
    (text 235 98 "the clock speed" 'centre 'small)
    (text 235 121 "the inside" 'centre 'small)))
(if (>= (said) 2) (text 160 205 "can a program see it?" 'centre 'body 'bold))
```

---

## Same ISA, many chips

So two companies can build processors with the same ISA in completely
different ways. One might be tiny and slow, made to use little power.
Another might be large and fast.

A program written for that ISA runs on both, unchanged. It finishes
sooner on one, but it gives the same answers on both.

```figure
(define t (seconds))
(define p1 (/ (modulo t 8) 8))
(define p2 (/ (modulo t 2) 2))
(still
  (sy1-box 100 30 120 36 "program" 'grey)
  (arrow 140 68 80 98 'ink 1.5)
  (arrow 180 68 240 98 'ink 1.5)
  (frame 50 100 60 40 'ink 1.5)
  (frame 190 100 100 60 'ink 2)
  (text 80 124 "small" 'centre 'small)
  (text 240 134 "large" 'centre 'small)
  (frame 30 178 100 12 'ink 1)
  (frame 190 178 100 12 'ink 1))
(rect 31 179 (* 98 p1) 10 'grey)
(rect 191 179 (* 98 p2) 10 'grey)
(if (>= (said) 1) (text 160 213 "same program, same answers" 'centre 'small 'bold))
```

---

## Different ISAs

Different ISAs are different contracts. The same pattern of bits can
mean add to one processor, and something else entirely to another.

That is why a program built for one ISA will not run on another. Most
desktop computers use an ISA called x86, and most phones use one
called ARM. A program made for one has to be built again for the
other.

```figure
(still
  (frame 60 40 200 30 'ink 1.5)
  (text 160 60 "one pattern of bits" 'centre 'small 'bold))
(arrow 120 72 80 108 'ink 1.5)
(arrow 200 72 240 108 'ink 1.5)
(text 80 126 "ISA A" 'centre 'small 'bold)
(text 80 146 "add" 'centre 'small)
(text 240 126 "ISA B" 'centre 'small 'bold)
(text 240 146 "something else" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 185 "PCs: mostly x86   phones: mostly ARM" 'centre 'small)
    (text 160 210 "build again for each ISA" 'centre 'small 'bold)))
```

---

## RISC-V

The ISA in this course is RISC-V, said "risk five". It was first
published in 2011, and it is open: anyone may build a RISC-V processor
without paying for a license.

It was designed to be simple and regular. For example, the bits that
name the registers sit in the same places in almost every instruction.
That makes processors easier to build, and RISC-V easier to learn.

Zeitlos runs on RISC-V. So the instructions you will read in the
lessons ahead are the ones its processor really runs.

```figure
(still (text 160 44 "RISC-V" 'centre 'big 'bold))
(if (= (said) 0)
  (begin
    (text 160 100 "first published 2011" 'centre 'body)
    (text 160 130 "open: no license fee" 'centre 'body)))
(if (>= (said) 1)
  (begin
    (text 56 126 "add" 'right 'small)
    (frame 60 110 224 24 'ink 1)
    (for-each (lambda (x) (line x 110 x 134 'ink 1)) '(109 144 179 200 235))
    (text 126 126 "rs2" 'centre 'small)
    (text 56 166 "addi" 'right 'small)
    (frame 60 150 224 24 'ink 1)
    (for-each (lambda (x) (line x 150 x 174 'ink 1)) '(144 179 200 235))
    (text 102 166 "number" 'centre 'small)
    (for-range 0 2
      (lambda (k)
        (text 161 (+ 126 (* 40 k)) "rs1" 'centre 'small)
        (text 217 (+ 126 (* 40 k)) "rd" 'centre 'small)
        (text 259 (+ 126 (* 40 k)) "opcode" 'centre 'small)))
    (frame 142 104 39 76 'warm 2)
    (frame 198 104 39 76 'warm 2)
    (text 160 205 "the same places" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 80 "Zeitlos runs on it" 'centre 'small))
```

---

## RV32I

RISC-V comes in pieces. The base set for 32-bit words is called RV32I.

RV is RISC-V. The 32 means its registers and words are 32 bits wide.
The I stands for the base integer set: whole numbers only.

It has only about forty instructions, of four kinds. Some work things
out, like add and sub. Some move words to and from memory: lw and sw.
Some jump only if a test holds, like beq. And some jump and remember
where they came from, like jal.

```figure
(still
  (text 110 50 "RV" 'centre 'big 'bold)
  (text 160 50 "32" 'centre 'big 'bold)
  (text 205 50 "I" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 105 74 "RISC-V" 'centre 'small)
    (text 160 74 "32 bits" 'centre 'small)
    (text 215 74 "integer" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 70 112 "compute: add, sub" 'left 'small)
    (text 70 140 "memory: lw, sw" 'left 'small)
    (text 70 168 "test and jump: beq" 'left 'small)
    (text 70 196 "jump, remember: jal" 'left 'small)))
```

---

## Extensions

More instructions come as optional extensions, each named by a letter.
M adds multiply and divide. F adds numbers with fractions, in floating
point. C adds short, 16-bit instructions, so programs take less memory.

A processor's full name lists its letters after the base. RV32IM is the
32-bit base set, plus multiply and divide.

So the name tells a programmer exactly which instructions they may
use.

```figure
(still
  (frame 50 40 60 40 'ink 1.5)
  (frame 130 40 60 40 'ink 1.5)
  (frame 210 40 60 40 'ink 1.5)
  (text 80 68 "M" 'centre 'big 'bold)
  (text 160 68 "F" 'centre 'big 'bold)
  (text 240 68 "C" 'centre 'big 'bold)
  (text 80 98 "multiply" 'centre 'small)
  (text 160 98 "fractions" 'centre 'small)
  (text 240 98 "short" 'centre 'small))
(define go (min 1 (/ (seconds) 2)))
(if (>= (said) 1)
  (begin
    (text 160 150 "RV32I" 'centre 'big 'bold)
    (text (lerp 80 198 go) (lerp 68 150 go) "M" 'centre 'big 'bold)
    (if (>= go 1) (text 160 180 "RV32IM: base + multiply" 'centre 'small))))
(if (>= (said) 2) (text 160 210 "the name lists what you may use" 'centre 'small 'bold))
```

---

## The usual slips

The usual slip is to read RV32I as thirty-two instructions. The 32 is
the width of a word, in bits. The base set has about forty
instructions.

Another slip is to drop the I. Every RISC-V processor has a base set,
so the I always stays. The base set with multiply and short
instructions is RV32IMC, never RV32MC.

```figure
(text 160 50 "RV32I = 32 instructions?" 'centre 'small)
(line 70 46 250 46 'bad 2)
(text 160 76 "32 = bits in a word" 'centre 'body 'bold)
(text 160 98 "about 40 instructions" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 150 "RV32MC" 'centre 'body)
    (line 120 145 200 145 'bad 2)
    (text 160 182 "RV32IMC" 'centre 'big 'bold)
    (text 160 208 "the I always stays" 'centre 'small)))
```

---

## The CPU in Zeitlos

Zeitlos runs on RISC-V. Its processor, PicoRV32 by default, is RV32IM:
the base set, plus multiply and divide.

Zeitlos also has a newer core of its own, zeitlos32, which is still
experimental. It is RV32IM too, so a program that uses only RV32IM
instructions runs on either one without a change.

There is a catch. PicoRV32 has a few extra instructions of its own,
outside the standard. zeitlos32 lacks one that Zeitlos now uses, which
starts a countdown, so the current Zeitlos stops with an error early as
it starts up. A newer version, zeitlos32p, has that instruction.

That is the contract at work. Keep to the standard instructions, and a
program runs on every core that has them.

```figure
(still
  (sy1-box 100 30 120 34 "program" 'grey)
  (arrow 140 66 90 98 'ink 1.5)
  (arrow 180 66 230 98 'ink 1.5)
  (frame 30 100 120 50 'ink 1.5)
  (text 90 120 "PicoRV32" 'centre 'small 'bold)
  (text 90 140 "RV32IM" 'centre 'small))
(if (>= (said) 1)
  (begin
    (frame 170 100 120 50 'ink 1.5)
    (text 230 120 "zeitlos32" 'centre 'small 'bold)
    (text 230 140 "RV32IM" 'centre 'small)
    (text 230 168 "experimental" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 90 168 "extra: countdown" 'centre 'small)
    (text 230 188 "countdown: missing" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 212 "standard only: runs on both" 'centre 'small 'bold))
```

---

## In short

An ISA is the list of instructions a processor understands, and
exactly what each does: a contract between hardware and software.

RISC-V is an open ISA. RV32I is its 32-bit base set, and letters such
as M add extensions.

Zeitlos's processors are RV32IM.

Next, the practice: what belongs to an ISA, and how the names are
built.

```figure
(still
  (sy1-box 70 30 180 34 "software" 'grey)
  (rect 30 74 260 30 'paper)
  (frame 30 74 260 30 'ink 2)
  (text 160 94 "ISA: the contract" 'centre 'small 'bold)
  (sy1-box 70 114 180 34 "hardware" 'grey))
(if (>= (said) 1) (text 160 180 "RV32I + M = RV32IM" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 208 "Zeitlos: RV32IM" 'centre 'small))
```
