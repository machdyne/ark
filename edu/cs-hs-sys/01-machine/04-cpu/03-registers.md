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

# Lecture

## Numbers close at hand

In the last lesson, you met the ISA: the instructions a processor
understands. Those instructions work on numbers. So where does the CPU
keep the numbers it is working on?

Memory is like a shelf, outside the CPU and across the bus. Every trip
there takes time, and the bus carries only one transfer at a time.

So the CPU has a few storage places of its own, inside it: registers.
Arithmetic happens between registers, so a program keeps its working
values there.

```figure
(still
  (frame 20 40 150 130 'ink 2)
  (text 95 34 "CPU" 'centre 'small 'bold)
  (sy1-box 220 40 80 130 "memory" 'paper)
  (rect 20 186 280 12 'grey)
  (frame 20 186 280 12 'ink 1)
  (line 95 170 95 186 'ink 3)
  (line 260 170 260 186 'ink 3))
(if (= (said) 1)
  (circle (lerp 95 260 (/ (modulo (seconds) 2) 2)) 192 5 'warm))
(if (>= (said) 2)
  (begin
    (for-range 0 16
      (lambda (k)
        (let ((x (+ 32 (* 34 (modulo k 4)))) (y (+ 56 (* 22 (floor (/ k 4))))))
          (if (and (= (floor (/ k 4)) 0) (< (modulo k 4) 3))
              (rect x y 30 18 (if (= k 2) 'warm 'accent)))
          (frame x y 30 18 'ink 1))))
    (text 95 160 "registers" 'centre 'small 'bold)))
```

---

## The register file

A RISC-V CPU has 32 registers, named x0 to x31. Each one holds one
32-bit word.

Together they are called the register file. Think of it as a tiny
table of 32 numbered slots.

How much does it hold? 32 registers of 4 bytes each: 128 bytes. Memory
holds millions of bytes. The register file is tiny, but it is the
fastest storage in the computer.

```figure
(still
  (for-range 0 32
    (lambda (k)
      (let ((x (+ 28 (* 66 (floor (/ k 8))))) (y (+ 30 (* 20 (modulo k 8)))))
        (frame x y 60 18 'ink 1)
        (text (+ x 30) (+ y 14) (string-append "x" (fmt k 0)) 'centre 'small)))))
(define h (modulo (floor (* 2 (seconds))) 32))
(frame (+ 26 (* 66 (floor (/ h 8)))) (+ 28 (* 20 (modulo h 8))) 64 22 'warm 2)
(if (= (said) 0) (text 160 212 "each: one 32-bit word" 'centre 'small 'bold))
(if (= (said) 1) (text 160 212 "the register file" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 212 "32 x 4 bytes = 128 bytes" 'centre 'small 'bold))
```

---

## x0 is always zero

One register is special. x0 always reads as 0.

A program may write 7 into x0. The CPU carries out the instruction,
but the 7 is thrown away. Read x0 again, and it is still 0.

Write 7 into x5, an ordinary register, and it keeps the 7.

```figure
(define f (/ (modulo (seconds) 2) 2))
(sy1-regs 70 60 '("x0" "x5") (list "0" (if (>= (said) 2) "7" "0")) (if (>= (said) 2) 1 0))
(if (= (said) 1)
  (begin
    (if (< f 0.8) (text (lerp 270 175 f) 76 "7" 'centre 'body 'bold))
    (text 160 150 "write 7 to x0: thrown away" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 150 "x0 still reads 0" 'centre 'small)
    (text 160 180 "x5 keeps its 7" 'centre 'small 'bold)))
```

---

## Why a zero helps

Why give up a register just to hold 0? Because 0 is needed all the
time, and having it in a register saves instructions.

To put the number 7 into x5, a program adds 7 to x0. Zero plus 7 is 7.

To copy x6 into x5, it adds 0 to x6. RISC-V has no separate copy
instruction: copying is just adding zero.

```figure
(still (text 160 44 "x0 = 0, always" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 90 "x5 = x0 + 7" 'centre 'body)
    (text 160 112 "a number into a register" 'centre 'tiny)))
(if (>= (said) 2)
  (begin
    (text 160 150 "x5 = x6 + 0" 'centre 'body)
    (text 160 172 "a copy" 'centre 'tiny)
    (text 160 205 "no copy instruction needed" 'centre 'small 'bold)))
```

---

## Addresses

Everything that is not in a register is in memory: a long row of
bytes.

Each byte has a number, its address. The CPU reads or writes a byte by
giving its address, the way a letter finds a house by its number.

On RISC-V, addresses are 32 bits. So there can be two to the 32 of
them: about four billion bytes.

Such long numbers are usually written in hex, like 0x4000_0000. The
underscore only helps your eyes, like the space in binary.

```figure
(still
  (for-range 0 8
    (lambda (k)
      (frame (+ 32 (* 32 k)) 70 30 30 'ink 1))))
(if (>= (said) 1)
  (for-range 0 8
    (lambda (k)
      (text (+ 47 (* 32 k)) 118 (fmt k 0) 'centre 'small))))
(if (>= (said) 1) (text 160 52 "each byte: an address" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 150 "32-bit addresses" 'centre 'small)
    (text 160 170 "2 to the 32 = 4,294,967,296" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 205 "0x4000_0000" 'centre 'big 'bold))
```

---

## Instructions, four bytes apart

An instruction is one 32-bit word, so it takes four bytes of memory.

A program's instructions sit one after another. The first is at
address 0, the next at 4, then 8, then 12.

In hex, 12 is C. So the addresses go 0x0, 0x4, 0x8, 0xC, and then
0x10, which is sixteen.

```figure
(still
  (for-range 0 4
    (lambda (i)
      (let ((gx (+ 26 (* 68 i))))
        (for-range 0 4 (lambda (j) (frame (+ gx (* 16 j)) 80 16 24 'ink 1)))
        (frame gx 80 64 24 'ink 2.5)))))
(if (>= (said) 1)
  (for-range 0 4
    (lambda (i)
      (let ((gx (+ 26 (* 68 i))))
        (text (+ gx 32) 124 (list-ref '("1st" "2nd" "3rd" "4th") i) 'centre 'small)
        (text gx 72 (list-ref (if (>= (said) 2) '("0x0" "0x4" "0x8" "0xC") '("0" "4" "8" "12")) i) 'left 'tiny)))))
(if (= (said) 0) (text 160 150 "one instruction: 4 bytes" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 165 "next: 0x10 = 16" 'centre 'body 'bold))
```

---

## The program counter

Now the program counter, or PC. It is one more register, apart from x0
to x31. It holds the address of the next instruction to run.

Each time an instruction is done, the PC moves on by 4, to the next
one. That is, unless the instruction sends it somewhere else; you will
meet those instructions later.

When a Zeitlos computer is switched on, the PC starts at address 0. So
the first instruction it ever runs is the one at address 0.

Its name is a little misleading. The PC does not count how many
instructions have run. It points at where the next one is.

```figure
(define k (if (>= (said) 1) (modulo (floor (/ (seconds) 1.5)) 4) 0))
(define pcs '("0x0000_0000" "0x0000_0004" "0x0000_0008" "0x0000_000C"))
(still
  (for-range 0 4
    (lambda (i)
      (let ((y (+ 30 (* 30 i))))
        (frame 150 y 140 24 'ink 1)
        (text 220 (+ y 17) (string-append "instruction " (fmt (+ i 1) 0)) 'centre 'small)
        (text 140 (+ y 17) (list-ref pcs i) 'right 'tiny))))
  (text 30 181 "PC" 'left 'body 'bold))
(frame 152 (+ 32 (* 30 k)) 136 20 'warm 2)
(frame 60 165 110 22 'ink 1)
(text 115 181 (list-ref pcs k) 'centre 'small 'bold)
(arrow 172 176 148 (+ 42 (* 30 k)) 'ink 1)
(if (= (said) 2) (text 160 210 "switched on: PC = 0" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 210 "it points; it does not count" 'centre 'small 'bold))
```

---

## The usual slips

The commonest slip is to add 1 to the PC. But each address names one
byte, and an instruction is four bytes long. So the PC moves by 4.

The second slip is with hex. After 0x8 comes 0xC, not 0x12: eight plus
four is twelve, and twelve in hex is C. After 0xC comes 0x10.

And the PC does not hold the instruction itself. The instruction stays
in memory. The PC holds only where to find it.

```figure
(text 160 44 "0x8 + 1 = 0x9?" 'centre 'small)
(line 105 40 215 40 'bad 2)
(text 160 68 "0x8 + 4 = 0xC" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 160 104 "0x8 + 4 = 0x12?" 'centre 'small)
    (line 100 100 220 100 'bad 2)
    (text 160 128 "8 + 4 = 12 = 0xC" 'centre 'small)
    (text 160 150 "0xC + 4 = 0x10" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 185 "PC: where, not what" 'centre 'body 'bold)
    (text 160 205 "the instruction stays in memory" 'centre 'small)))
```

---

## In short

A RISC-V CPU has 32 registers, x0 to x31, each one 32-bit word.
Arithmetic happens between them.

x0 always reads as 0, and that saves instructions.

Memory is a row of bytes, each with an address. The PC holds the
address of the next instruction, and moves on by 4.

Next, the practice: registers, addresses and the PC.

```figure
(define k (modulo (floor (/ (seconds) 1.5)) 4))
(sy1-regs 70 40 '("x0" "x5" "PC")
  (list "0" "7" (list-ref '("0x0" "0x4" "0x8" "0xC") k))
  (min 2 (said)))
(if (>= (said) 1) (text 160 140 "x0: always 0" 'centre 'small))
(if (>= (said) 2) (text 160 165 "PC: next address, + 4" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 200 "32 registers x 4 bytes = 128 bytes" 'centre 'small))
```
