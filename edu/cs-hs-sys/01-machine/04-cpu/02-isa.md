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
