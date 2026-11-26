# Registers and the program counter

```lesson
(objective "Say what the 32 registers and the program counter of a RISC-V CPU hold.")
(standards "3A-CS-02")
(minutes 20)
(keywords "register file" "address (in memory)" "program counter")
```

A RISC-V CPU keeps the numbers it is working on in registers inside
itself. It has 32 of them, named x0 to x31, each holding one 32-bit
word. Together they are the **register file**.

Arithmetic happens between registers, so a program keeps its working
values there. Register x0 is special: it always reads as 0, whatever is
written to it.

```sources
(source "Timeless Computing (docs/tc.md), The Computer: Inside the CPU")
(source "The RISC-V Instruction Set Manual, Volume I: Unprivileged ISA (RISC-V International), RV32I: Programmers' Model")
```

```check
(number
  (ask "How many bytes do the 32 registers hold together?")
  (answer 128) (from "32 * 4")
  (wrong-if 32 "That counts registers. Each one is a 32-bit word, which is 4 bytes.")
  (wrong-if 1024 "1,024 is the number of bits: 32 x 32. Divide by 8 for bytes.")
  (hint "Each register is 4 bytes."))
```

---

## x0 is always 0

A program can ask the CPU to put 7 into x0, and the CPU does the
instruction, but x0 still reads 0 afterwards. That sounds useless, but
a constant 0 is needed so often that having it in a register saves
instructions.

```check
(choice
  (ask "A program writes 25 into x3 and 25 into x0. What do x3 and x0 hold then?")
  (right "x3 holds 25, x0 holds 0")
  (wrong "Both hold 25"
    "x3 does, but x0 always reads 0. A write to x0 is thrown away.")
  (wrong "Both hold 0"
    "Only x0 is fixed at 0. x3 is an ordinary register and keeps the 25.")
  (hint "Which register is special?"))
```

---

## Addresses

Memory is a long row of bytes. Each byte has a number, its **address**,
and the CPU reads or writes a byte by giving its address. Addresses are
32 bits, and they are usually written in hex, such as 0x4000_0000.

An instruction is one 32-bit word, so it takes 4 bytes of memory. The
instructions of a program sit one after another, 4 addresses apart.

```sources
(source "Timeless Computing (docs/tc.md), The Computer: Memory and Addresses")
```

```check
(text
  (ask "An instruction is at address 0x100. At which address is the next one? Answer in hex.")
  (accept "0x104") (accept "104") (accept "0x0104")
  (wrong-if "0x101" "Each address names one byte, and an instruction is 4 bytes long. The next one starts 4 bytes on.")
  (hint "Add 4."))
```

---

## The program counter

The **program counter**, or PC, is a register that holds the address
of the next instruction to run. Each time an instruction is done, the
PC moves on to the next one, 4 bytes further, unless the instruction
sends it somewhere else.

When a Zeitlos computer is switched on, its CPU, whichever core it is,
starts with the PC at address 0.

Move the slider to step through 4 instructions.

```figure
(define k (slider 'k 0 3 0 "Step" 1))
(define pcs '("0x0000_0000" "0x0000_0004" "0x0000_0008" "0x0000_000C"))
(for-range 0 4 (lambda (i)
  (let ((y (+ 30 (* 30 i))))
    (if (= i k) (rect 150 y 150 24 'accent))
    (frame 150 y 150 24 'ink 1)
    (rect 162 (+ y 5) 126 14 'paper)
    (text 225 (+ y 17) (string-append "instruction " (fmt (+ i 1) 0)) 'centre 'small)
    (text 140 (+ y 17) (list-ref pcs i) 'right 'tiny))))
(text 20 180 "PC" 'left 'body 'bold)
(frame 60 165 110 22 'ink 1)
(text 115 181 (list-ref pcs k) 'centre 'small 'bold)
(arrow 172 176 148 (+ 42 (* 30 k)) 'ink 1)
(caption "The PC points at the next instruction.")
```

```sources
(source "Timeless Computing (docs/tc.md), The Computer: Inside the CPU")
(source "Zeitlos source, rtl/sysctl.v: PROGADDR_RESET is 0x0000_0000 for every core")
```

```check
(text
  (ask "The PC holds 0x0000_0008, and the instruction there does not send the PC elsewhere. What does the PC hold after it?")
  (accept "0x0000000C") (accept "0x0000_000C") (accept "0xC") (accept "C") (accept "0x0C") (accept "0000000C") (accept "0000_000C") (accept "12")
  (wrong-if "0x00000009" "The PC moves by a whole instruction, which is 4 bytes, not 1.")
  (wrong-if "0x00000010" "8 + 4 is 12, which is C in hex. 0x10 is 16.")
  (hint "8 + 4 = 12. Write 12 in hex."))
```

---

## Practice

```check
(choice
  (ask "What does the program counter hold?")
  (right "The address of the next instruction")
  (wrong "The number of instructions run so far"
    "It counts in a way, but what it holds is an address: where the next instruction is in memory.")
  (wrong "The next instruction itself"
    "The instruction stays in memory. The PC only holds where to find it.")
  (hint "It points to something in memory."))
```

So: a RISC-V CPU has 32 registers, x0 always 0, and the program counter
holds the address of the next instruction.
