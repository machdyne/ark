# Loads and stores

```lesson
(objective "Follow lw and sw as they move words between registers and memory.")
(standards "3A-CS-02")
(minutes 25)
(keywords "load instruction" "store instruction" "load-store architecture")
```

RISC-V does arithmetic only on registers. Separate instructions move
data between registers and memory:

- A **load instruction**, or load, copies from memory into a register.
  lw, load word, copies 4 bytes.
- A **store instruction**, or store, copies from a register into
  memory. sw, store word, writes 4 bytes.

This design is a **load-store architecture**.

```sources
(source "Timeless Computing (docs/tc.md), The Computer: Memory and Addresses")
(source "The RISC-V Instruction Set Manual, Volume I: Unprivileged ISA (RISC-V International), Load and Store Instructions")
```

```check
(choice
  (ask "A RISC-V program wants to add 1 to a number kept in memory. What must it do?")
  (right "Load it into a register, add 1, then store it back")
  (wrong "Use one add instruction on the memory address"
    "RISC-V's add works only on registers. The number has to come into a register first.")
  (wrong "Store 1 at the address"
    "That would replace the number with 1, not add to it.")
  (hint "Arithmetic happens only between registers."))
```

---

## Base and offset

A load or store names a register holding a base address, and a small
offset in bytes to add to it:

```asm
        lw   x7, 0(x10)      # x7 = the word at address x10 + 0
        sw   x7, 4(x10)      # the word at address x10 + 4 = x7
```

The offset is an immediate, like addi's. A base register plus offsets
lets a program reach every part of a group of data with the same
register. A word's address should be a multiple of 4; Zeitlos's CPUs
refuse lw and sw at any other address.

```check
(text
  (ask "x10 holds 0x4000_0100. Which address does lw x7, 8(x10) read? Answer in hex.")
  (accept "0x40000108") (accept "0x4000_0108") (accept "40000108") (accept "4000_0108")
  (wrong-if "0x40000100" "That is the base alone. The offset 8 is added to it.")
  (wrong-if "0x40000180" "The offset is 8 bytes, not 0x80. 0x100 + 8 = 0x108.")
  (hint "Add 8 to the base address."))
```

---

## A trace with memory

Move the slider through 3 instructions. Memory starts with 25 at
address 0x200 and 0 at 0x204; x10 holds 0x200.

```figure
(define k (slider 'k 0 3 0 "Step" 1))
(define code '("lw x7, 0(x10)" "addi x7, x7, 1" "sw x7, 4(x10)"))
(define x7 '("?" "25" "26" "26"))
(define m4 '("0" "0" "0" "26"))
(for-range 0 3 (lambda (i)
  (let ((y (+ 34 (* 20 i))))
    (if (= i (- k 1)) (rect 8 (- y 13) 130 18 'accent))
    (if (= i (- k 1)) (rect 12 (- y 11) 122 14 'paper))
    (text 14 y (list-ref code i) 'left 'small))))
(sy1-regs 150 20 '("x10" "x7") (list "0x200" (list-ref x7 k)) -1)
(text 160 112 "memory" 'centre 'small 'bold)
(sy1-regs 60 124 '("0x200" "0x204") (list "25" (list-ref m4 k)) (if (= k 3) 1 -1))
(caption "lw reads memory; sw writes it.")
```

```check
(number
  (ask "Use the slider. After all 3 steps, what is the word at address 0x204?")
  (answer 26) (from "25 + 1")
  (wrong-if 25 "25 is still at 0x200. The program loaded it, added 1, and stored 26 at 0x204.")
  (wrong-if 0 "The last step, sw x7, 4(x10), writes x7 to 0x200 + 4.")
  (hint "Where does sw x7, 4(x10) write?"))
```

---

## Smaller pieces

Besides words, RISC-V can load and store single bytes, with lb and sb,
and half-words of 16 bits, with lh and sh. Text is often handled a byte
at a time, one character each.

```check
(choice
  (ask "A program copies a text one character at a time. Which pair of instructions suits it?")
  (right "lb and sb, a byte at a time")
  (wrong "lw and sw, a word at a time"
    "A word is 4 bytes, so it would move 4 characters at once. One ASCII character is one byte.")
  (wrong "add and addi"
    "These work on registers only. Moving data to and from memory needs loads and stores.")
  (hint "An ASCII character is 1 byte."))
```

---

## Practice

```check
(choice
  (ask "After sw x5, 0(x6), what has changed?")
  (right "Memory at the address in x6 now holds the value of x5")
  (wrong "x5 now holds the value from memory"
    "That would be a load. A store copies the register out to memory; x5 is unchanged.")
  (wrong "x6 now holds the value of x5"
    "x6 only gives the address. The value of x5 goes into memory at that address.")
  (hint "Store: register to memory."))
```

So: loads copy memory into registers and stores copy registers into
memory, at a base address plus an offset.
