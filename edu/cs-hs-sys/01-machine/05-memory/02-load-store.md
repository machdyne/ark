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

# Lecture

## Two places for data

Inside the CPU, the registers are few and fast. Memory is huge, but
further away. Every program works with both.

RISC-V keeps a strict rule. Arithmetic, like add, works only on
registers. It never reaches into memory.

So two kinds of instruction carry data across. A load copies from
memory into a register. A store copies from a register into memory.
This design is called a load-store architecture.

```figure
(still
  (frame 20 40 130 150 'ink 1.5)
  (text 85 32 "CPU" 'centre 'small 'bold)
  (for-range 0 3
    (lambda (k)
      (text 54 (+ 76 (* 34 k)) (list-ref '("x5" "x6" "x7") k) 'right 'small)
      (frame 60 (+ 60 (* 34 k)) 70 24 'ink 1)))
  (frame 210 40 80 150 'ink 1.5)
  (text 250 32 "memory" 'centre 'small 'bold)
  (for-range 1 6
    (lambda (k) (line 210 (+ 40 (* 25 k)) 290 (+ 40 (* 25 k)) 'ink 1))))
(if (= (said) 0)
  (begin
    (text 85 210 "few, fast" 'centre 'small)
    (text 250 210 "big, further" 'centre 'small)))
(if (>= (said) 1) (text 85 180 "add: here only" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (arrow 208 84 152 84 'ink 1.5)
    (text 180 76 "load" 'centre 'small)
    (arrow 152 144 208 144 'ink 1.5)
    (text 180 136 "store" 'centre 'small)))
```

---

## A load

Here is a load. The instruction lw, short for load word, copies one
word from memory into a register. A word is four bytes: 32 bits.

Take lw x7, 0(x10). It reads the word at the address held in x10, and
puts it into x7.

It is a copy. The word is still in memory afterwards. Whatever x7 held
before is gone.

```figure
(define ph (min 1 (/ (modulo (seconds) 3) 1.5)))
(still
  (text 255 66 "memory" 'centre 'small 'bold)
  (text 214 91 "0x200" 'right 'small)
  (text 214 117 "0x204" 'right 'small)
  (frame 220 74 70 24 'ink 1)
  (frame 220 100 70 24 'ink 1)
  (text 255 91 "25" 'centre 'body)
  (text 255 117 "0" 'centre 'body))
(sy1-regs 10 74 '("x10" "x7") (list "0x200" (if (>= (said) 1) "25" "?")) (if (>= (said) 1) 1 -1))
(if (= (said) 0) (text 160 40 "lw: load word, 4 bytes" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 40 "lw x7, 0(x10)" 'centre 'body 'bold)
    (if (< ph 1) (text (lerp 255 105 ph) (lerp 91 116 ph) "25" 'centre 'body 'bold))
    (text 160 160 "address: x10 + 0 = 0x200" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "a copy: memory keeps 25" 'centre 'small 'bold))
```

---

## A store

A store goes the other way. The instruction sw, store word, copies a
register into four bytes of memory.

Take sw x7, 4(x10). It writes the value in x7 to memory, at the
address in x10 plus 4.

Again it is a copy, so x7 keeps its value. But the word that was in
memory there is overwritten, and gone for good.

```figure
(define ph (min 1 (/ (modulo (seconds) 3) 1.5)))
(still
  (text 255 66 "memory" 'centre 'small 'bold)
  (text 214 91 "0x200" 'right 'small)
  (text 214 117 "0x204" 'right 'small)
  (frame 220 74 70 24 'ink 1)
  (frame 220 100 70 24 'ink 1)
  (text 255 91 "25" 'centre 'body))
(sy1-regs 10 74 '("x10" "x7") '("0x200" "26") -1)
(text 255 117 (if (>= (said) 1) "26" "0") 'centre 'body (if (>= (said) 1) 'bold 'ink))
(if (= (said) 0) (text 160 40 "sw: store word, 4 bytes" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 40 "sw x7, 4(x10)" 'centre 'body 'bold)
    (frame 218 98 74 28 'warm 2)
    (if (< ph 1) (text (lerp 105 255 ph) (lerp 116 117 ph) "26" 'centre 'body 'bold))
    (text 160 160 "address: x10 + 4 = 0x204" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "x7 keeps 26; the old 0 is gone" 'centre 'small 'bold))
```

---

## Base and offset

Look at how the address is written: a number, then a register in
brackets. The register holds a base address. The number is an offset
in bytes, added to it.

So in lw x7, 12(x10), with x10 holding 0x4000_0200, the address is
0x4000_0200 plus 12. Twelve is C in hex, so the address is the word
at 0x4000_020C.

The offset is an immediate: a number written into the instruction
itself, just like the one in addi. It is small, from minus 2,048 up
to plus 2,047.

```figure
(still
  (text 160 50 "lw x7, 12(x10)" 'centre 'big 'bold)
  (text 166 78 "offset" 'centre 'small)
  (text 210 78 "base" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 118 "x10 = 0x4000_0200" 'centre 'body)
    (text 160 142 "12 = 0xC" 'centre 'body)
    (text 160 172 "address: 0x4000_020C" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 210 "offset: -2,048 to 2,047" 'centre 'small))
```

---

## One base, many words

Why a base and an offset? Data often comes in groups. Say a game keeps
a player's score, lives and level as three words in a row.

Put the address of the first word in x10. Then the score is at
0(x10), the lives at 4(x10), and the level at 8(x10).

One register reaches the whole group. To work on the next player, the
program changes only x10.

```figure
(still
  (for-range 0 3
    (lambda (k)
      (frame 120 (+ 60 (* 30 k)) 120 26 'ink 1)
      (text 180 (+ 78 (* 30 k)) (list-ref '("score: 120" "lives: 3" "level: 2") k) 'centre 'small))))
(if (>= (said) 1)
  (begin
    (frame 30 60 50 26 'ink 1.5)
    (text 55 78 "x10" 'centre 'small 'bold)
    (arrow 82 73 118 73 'ink 1.5)
    (for-range 0 3
      (lambda (k)
        (text 248 (+ 78 (* 30 k)) (list-ref '("0(x10)" "4(x10)" "8(x10)") k) 'left 'small)))))
(if (>= (said) 2) (text 160 200 "next player: change x10 only" 'centre 'small 'bold))
```

---

## A trace, slowly

Now a short program, traced one step at a time. Memory holds 25 at
address 0x200, and 0 at 0x204. Register x10 holds 0x200.

First, lw x7, 0(x10). x7 gets 25, copied from address 0x200.

Next, addi x7, x7, 1. This works on the register only: x7 becomes 26.
Memory has not changed yet.

Last, sw x7, 4(x10). The 26 is copied to 0x200 plus 4: address 0x204.

Load, work, store. That is how a RISC-V program changes a number kept
in memory.

```figure
(define k (min 3 (said)))
(define code '("lw x7, 0(x10)" "addi x7, x7, 1" "sw x7, 4(x10)"))
(define x7 '("?" "25" "26" "26"))
(define m4 '("0" "0" "0" "26"))
(for-range 0 3
  (lambda (i)
    (let ((y (+ 40 (* 20 i))))
      (if (= i (- k 1)) (rect 20 (- y 13) 116 18 'accent))
      (if (= i (- k 1)) (rect 24 (- y 11) 108 14 'paper))
      (text 26 y (list-ref code i) 'left 'small))))
(sy1-regs 150 26 '("x10" "x7") (list "0x200" (list-ref x7 k)) (if (and (>= k 1) (<= k 2)) 1 -1))
(text 160 116 "memory" 'centre 'small 'bold)
(sy1-regs 60 126 '("0x200" "0x204") (list "25" (list-ref m4 k)) (if (= k 3) 1 -1))
(if (>= (said) 4) (text 160 210 "load, work, store" 'centre 'body 'bold))
```

---

## Multiples of four

One more rule. A word's address should be a multiple of 4. In hex, it
ends in 0, 4, 8 or C.

Then the words sit neatly side by side, each one starting where the
last one ends. That keeps the hardware simple.

Zeitlos's processors refuse lw and sw at any other address. Ask for a
word at 0x202, across the edge between two words, and they refuse.

```figure
(still
  (text 28 66 "from 0x200" 'left 'small)
  (for-range 0 12
    (lambda (i)
      (frame (+ 28 (* 22 i)) 80 22 26 'ink 1)
      (text (+ 39 (* 22 i)) 124 (substring "0123456789AB" i (+ i 1)) 'centre 'small)))
  (for-range 0 3 (lambda (w) (frame (+ 28 (* 88 w)) 78 88 30 'ink 2.5))))
(for-range 0 3 (lambda (w) (rect (+ 28 (* 88 w)) 130 22 4 'ink)))
(text 160 160 "word addresses end in 0, 4, 8, C" 'centre 'small)
(if (>= (said) 1) (text 160 184 "side by side, no gaps" 'centre 'small))
(if (>= (said) 2)
  (begin
    (frame 72 72 88 42 'bad 2)
    (text 160 210 "0x202: refused" 'centre 'body 'bold)))
```

---

## The usual slips

Two slips are common. The first is the direction. In both lw and sw,
the data register comes first, so the two look alike.

But lw x7 writes into x7, while sw x7 reads from x7. Say it as you
read it: load into x7, store from x7.

The second slip is the offset. It counts bytes, not words. So 4(x10)
is the next word along, and 8(x10) is the one after that.

```figure
(still (text 160 44 "the data register comes first" 'centre 'small))
(text 60 82 "lw x7, 0(x10)" 'left 'body)
(text 60 120 "sw x7, 0(x10)" 'left 'body)
(if (>= (said) 1)
  (begin
    (text 200 82 "into x7" 'left 'small 'bold)
    (text 200 120 "from x7" 'left 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 165 "4(x10): the next word" 'centre 'small)
    (text 160 192 "offsets count bytes" 'centre 'body 'bold)))
```

---

## Smaller pieces

Not everything is a word. RISC-V can also load and store a single
byte, with lb and sb, and a half-word of 16 bits, with lh and sh.

Text is often handled one byte at a time, because each plain ASCII
character fits in one byte. A program copying a name can use lb and
sb, one letter at a time.

```figure
(still
  (text 60 64 "lb sb" 'right 'small)
  (frame 66 50 56 20 'ink 1.5)
  (text 94 64 "8 bits" 'centre 'small)
  (text 60 94 "lh sh" 'right 'small)
  (frame 66 80 112 20 'ink 1.5)
  (text 122 94 "16 bits" 'centre 'small)
  (text 60 124 "lw sw" 'right 'small)
  (frame 66 110 224 20 'ink 1.5)
  (text 178 124 "32 bits" 'centre 'small))
(if (>= (said) 1)
  (begin
    (for-range 0 3
      (lambda (i)
        (frame (+ 121 (* 26 i)) 150 26 28 'ink 1)
        (text (+ 134 (* 26 i)) 170 (list-ref '("H" "i" "!") i) 'centre 'body 'bold)))
    (text 160 205 "one byte each" 'centre 'small)))
```

---

## In short

RISC-V does arithmetic only in registers.

Loads copy from memory into a register: lw for a word. Stores copy from
a register into memory: sw.

The address is a base register plus an offset in bytes, and a word's
address is a multiple of 4.

Next, the practice: following loads and stores yourself.

```figure
(still
  (frame 30 40 100 60 'ink 1.5)
  (text 80 75 "registers" 'centre 'small 'bold)
  (frame 190 40 100 60 'ink 1.5)
  (text 240 75 "memory" 'centre 'small 'bold))
(text 80 125 "add: here" 'centre 'small)
(if (>= (said) 1)
  (begin
    (arrow 188 58 132 58 'ink 1.5)
    (text 160 52 "lw" 'centre 'small)
    (arrow 132 84 188 84 'ink 1.5)
    (text 160 98 "sw" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 160 "base + offset, in bytes" 'centre 'body 'bold)
    (text 160 185 "words: multiples of 4" 'centre 'small)))
```
