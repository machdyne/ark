# Devices at addresses

```lesson
(objective "Explain memory-mapped I/O and build a device's address with lui.")
(standards "3A-CS-02")
(minutes 25)
(keywords "memory-mapped I/O" "device register" "lui")
```

In the memory map, the screen, the pins and the other devices have
addresses just as memory does. The CPU reaches them with the same load
and store instructions: a store to a device's address sends a value to
the device, and a load reads one from it. This is
**memory-mapped I/O**. Nearly every modern processor talks to hardware
this way.

```sources
(source "Timeless Computing (docs/tc.md), The Computer: Memory-Mapped I/O")
```

```check
(choice
  (ask "How does a RISC-V CPU send a byte to a device in Zeitlos?")
  (right "With a store instruction to the device's address")
  (wrong "With a special output instruction"
    "RISC-V has no special output instruction. Devices have addresses, so an ordinary store reaches them.")
  (wrong "By writing the byte into main memory, where the device finds it"
    "The store goes straight to the device, because the device answers at its own addresses.")
  (hint "Devices are in the memory map."))
```

---

## Device registers

The addresses a device answers at are its **device registers**. They
are not the CPU's registers x0 to x31: they are places inside the
device. A typical device has a few:

- one holding a value to send, or one just received;
- one whose bits report how the device is doing, such as "a byte has
  arrived";
- one whose bits switch features on and off.

```check
(choice
  (ask "What is the difference between x5 and a device register?")
  (right "x5 is inside the CPU; a device register is inside a device, reached by an address")
  (wrong "There is none: device registers are x0 to x31"
    "x0 to x31 are the CPU's own registers. A device register has an address on the bus.")
  (wrong "A device register can only be read, never written"
    "Many device registers are written: that is how a program sends a byte or switches a feature on.")
  (hint "Where is each one, and how does the CPU reach it?"))
```

---

## Building an address with lui

To store to 0xF000_0000, the CPU first needs that address in a
register. addi's immediate has only 12 bits, too few. **lui**, load
upper immediate, puts a 20-bit immediate into the top 20 bits of a
register and clears the lowest 12 bits.

```asm
        lui  x7, 0xF0000     # x7 = 0xF000_0000
```

```sources
(source "Timeless Computing (docs/tc.md), The Computer: Memory-Mapped I/O (lui)")
(source "The RISC-V Instruction Set Manual, Volume I: Unprivileged ISA (RISC-V International), Integer Register-Immediate Instructions (LUI)")
```

```check
(text
  (ask "Which immediate does lui need to put 0x2000_0000 into a register? Answer in hex.")
  (accept "0x20000") (accept "20000")
  (wrong-if "0x2" "lui puts its immediate in the top 20 bits, which is 5 hex digits: 0x20000 becomes 0x2000_0000.")
  (wrong-if "0x20000000" "That is the whole address. lui's immediate is only its top 20 bits: 5 hex digits.")
  (hint "Take the top 5 hex digits of 0x2000_0000."))
```

---

## Sending a character

The device that carries the Zeitlos console's text is at 0xF000_0000.
A byte stored there is sent out. These three instructions send the
letter A:

```example
(example
  (problem "Send the letter A to the device at 0xF000_0000.")
  (step "lui x7, 0xF0000: x7 holds the device's address.")
  (step "addi x5, x0, 65: x5 holds 65, the ASCII code of A.")
  (step "sb x5, 0(x7): store the byte in x5 at the address in x7.")
  (answer "The device gets 65, and A goes out."))
```

```sources
(source "docs/uart.md (it answers 0xf000_0000, UART0, the console)")
(source "Zeitlos source, sw/bios/bios.c: putchar() writes the byte to 0xf0000000")
```

```check
(choice
  (ask "The program above uses sb, not sw. Why does a byte store fit here?")
  (right "One character is one byte, and the device takes one byte at a time")
  (wrong "sw cannot write to device addresses"
    "Stores of every size reach devices. The data here is one character, so one byte is enough.")
  (wrong "sb is faster because it skips the bus"
    "Every store goes over the bus. sb is chosen because the value is one byte.")
  (hint "How big is one ASCII character?"))
```

---

## Practice

```check
(text
  (ask "After lui x10, 0x40000, what does x10 hold? Answer in hex.")
  (accept "0x40000000") (accept "0x4000_0000") (accept "40000000") (accept "4000_0000")
  (wrong-if "0x40000" "lui puts the immediate in the top 20 bits: it is moved 12 bits, 3 hex digits, to the left.")
  (hint "Add 3 hex zeros after 0x40000."))
```

So: devices answer at addresses, the CPU reaches their registers with
loads and stores, and lui builds the address.

# Lecture

## Two instructions for everything

To reach memory, the CPU has two kinds of instruction. A load reads a
value from an address. A store writes a value to an address.

But a computer must also talk to a screen, to pins, and to a serial
line. Does it need a new kind of instruction for each one?

No. Each device is simply given addresses of its own, just as memory
is. Then the same loads and stores reach it.

```figure
(sy1-box 20 90 80 60 "CPU" 'cool)
(text 60 175 "load, store" 'centre 'small 'bold)
(if (>= (said) 0)
  (begin
    (sy1-box 200 30 100 40 "memory" 'paper)
    (arrow 102 110 198 52 'ink 1.5)))
(if (>= (said) 1)
  (begin
    (sy1-box 200 100 100 40 "screen" 'paper)
    (sy1-box 200 170 100 40 "serial" 'paper)
    (text 150 230 "a new instruction each?" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (arrow 102 120 198 120 'ink 1.5)
    (arrow 102 130 198 188 'ink 1.5)))
```

---

## The memory map

Here is the idea drawn out. It is the memory map: every address the CPU
can name, from 0 at the top to the last one at the bottom.

On a Zeitlos computer, main memory starts at 0x4000_0000. The device
that carries the console's text answers at 0xF000_0000.

A store puts an address on the bus. Whatever answers at that address
takes the value: memory for one address, a device for another. This is
memory-mapped I/O.

```figure
(define rows
  (list (list "0x0000_0000" "") (list "0x1000_0000" "") (list "0x2000_0000" "")
        (list "0x3000_0000" "") (list "0x4000_0000" "main memory") (list "0x5000_0000" "")
        (list "0x6000_0000" "") (list "0x7000_0000" "") (list "0x8000_0000" "")
        (list "0x9000_0000" "") (list "0xA000_0000" "") (list "0xB000_0000" "")
        (list "0xC000_0000" "") (list "0xD000_0000" "") (list "0xE000_0000" "")
        (list "0xF000_0000" "devices")))
(define hi (if (>= (said) 2) (if (= 0 (modulo (floor (/ (seconds) 2)) 2)) 4 15) (if (>= (said) 1) 4 -1)))
(sy1-memmap 0 8 150 rows hi)
(if (>= (said) 1) (text 272 80 "memory" 'centre 'small))
(if (>= (said) 1) (text 272 220 "console" 'centre 'small))
(if (>= (said) 2) (text 272 150 "who answers?" 'centre 'tiny))
```

---

## Device registers

The addresses a device answers at are its device registers. A typical
device has only a few.

One holds a value to send, or a value just received. One has bits that
report how the device is doing, such as "a byte has arrived". And one
has bits that switch features on and off.

Careful with the word "register". The CPU's own registers, x0 to x31,
are inside the CPU. A device register is inside the device, and the CPU
reaches it only by its address, over the bus.

```figure
(sy1-box 20 40 80 50 "CPU" 'cool)
(text 60 110 "x0 ... x31 inside" 'centre 'tiny)
(if (>= (said) 0)
  (begin
    (frame 130 30 180 120 'ink 1.5)
    (text 220 24 "a device" 'centre 'small 'bold)))
(if (>= (said) 1)
  (sy1-regs 160 50 '("data" "status" "ctrl") '("0x41" "0000 0001" "0000 0011") (modulo (floor (seconds)) 3)))
(if (>= (said) 2)
  (begin
    (arrow 102 65 128 65 'ink 1.5)
    (text 160 200 "reached by address, over the bus" 'centre 'small 'bold)))
```

---

## A store, not a special trick

A common mistake is to think the CPU writes a byte into main memory,
and the device finds it there later.

That is not what happens. The store goes straight to the device,
because the device is the one that answers at that address. Main
memory never sees it.

RISC-V has no special output instruction at all. An ordinary store is
enough.

```figure
(define ph (/ (modulo (seconds) 2) 2))
(still
  (sy1-box 20 90 80 50 "CPU" 'cool)
  (sy1-box 210 40 90 40 "memory" 'paper)
  (sy1-box 210 150 90 40 "device" 'paper))
(if (= (said) 0)
  (circle (lerp 104 206 ph) (lerp 110 60 ph) 5 'grey))
(if (>= (said) 1)
  (begin
    (line 104 100 206 62 'bad 1)
    (circle (lerp 104 206 ph) (lerp 125 170 ph) 5 'warm)
    (text 255 215 "straight here" 'centre 'small 'bold)))
(if (>= (said) 2) (text 60 175 "just sb or sw" 'centre 'small))
```

---

## Getting the address into a register

To store to 0xF000_0000, the CPU first needs that address in a
register.

addi will not do it. Its immediate, the number written inside the
instruction, has only 12 bits. That reaches about two thousand either
side of zero, nowhere near 0xF000_0000.

So RISC-V has another instruction for the big part of a number: lui.

```figure
(text 160 50 "need: 0xF000_0000" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 160 100 "addi: 12-bit immediate" 'centre 'body)
    (text 160 125 "-2048 to 2047" 'centre 'small)
    (line 80 96 240 96 'bad 1)))
(if (>= (said) 2) (text 160 180 "lui: load upper immediate" 'centre 'body 'bold))
```

---

## lui

lui means load upper immediate. It takes a 20-bit immediate and puts
it into the top 20 bits of a register. The lowest 12 bits are cleared
to 0.

In hex, 20 bits are 5 digits, and 12 bits are 3. So lui x7, 0xF0000
gives x7 the value 0xF000_0000: the 5 digits, then 3 zeros.

The common slip is to think lui just copies its immediate. It does not.
It moves it 12 bits to the left.

```figure
(sy1-fields 16 40 "11110000000000000000000000000000" '(20 12) '("upper 20 bits: from lui" "lower 12: cleared"))
(if (>= (said) 1)
  (begin
    (text 160 130 "lui x7, 0xF0000" 'centre 'body)
    (text 160 155 "x7 = 0xF000_0000" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 205 "not 0x000F_0000: moved 12 bits" 'centre 'small))
```

---

## Sending an A, slowly

Now send the letter A to the console, at 0xF000_0000. It takes three
instructions.

First, lui x7, 0xF0000. Now x7 holds the device's address.

Second, addi x5, x0, 65. x0 is always zero, so x5 now holds 65, the
ASCII code for A.

Third, sb x5, 0(x7). Store the byte in x5 at the address in x7, plus
0.

The byte crosses the bus to the device, and an A goes out on the
console. A store of one byte fits, because one character is one byte.

```figure
(define ph (/ (modulo (seconds) 2) 2))
(sy1-regs 0 40 '("x7" "x5")
  (list (if (>= (said) 1) "0xF000_0000" "?") (if (>= (said) 2) "65" "?"))
  (cond ((= (said) 1) 0) ((= (said) 2) 1) (else -1)))
(text 80 120
  (cond ((= (said) 1) "lui x7, 0xF0000") ((= (said) 2) "addi x5, x0, 65")
        ((>= (said) 3) "sb x5, 0(x7)") (else "three steps"))
  'centre 'body 'bold)
(sy1-box 210 40 100 50 "console" 'paper)
(if (= (said) 3) (circle (lerp 150 210 ph) 75 5 'warm))
(if (>= (said) 4)
  (begin
    (frame 210 120 100 60 'ink 1.5)
    (text 260 160 "A" 'centre 'big 'bold)))
```

---

## Everywhere

Nearly every modern processor talks to its hardware this way. A
keyboard, a sound chip and a network card are all, to the CPU, a few
addresses.

That keeps the CPU simple. It needs no new instructions for a new
device. A new device only needs addresses that nothing else is using.

And remember the huge, mostly empty address space from the last
lesson. This is what the spare room is for.

```figure
(define rows
  (list (list "0x0000_0000" "") (list "0x4000_0000" "memory")
        (list "0x8000_0000" "") (list "0xC000_0000" "")
        (list "0xF000_0000" "devices")))
(sy1-memmap 30 40 150 rows (if (>= (said) 1) 4 -1))
(if (>= (said) 0) (text 160 150 "keyboard, sound, network: addresses" 'centre 'small))
(if (>= (said) 1) (text 160 180 "no new instructions" 'centre 'body))
(if (>= (said) 2) (text 160 210 "spare addresses put to use" 'centre 'small 'bold))
```

---

## In short

Devices have addresses, just as memory does. This is memory-mapped
I/O.

The places a device answers at are its device registers. The CPU
reaches them with ordinary loads and stores.

lui puts a 20-bit immediate in the top of a register, which builds an
address like 0xF000_0000 in one step.

Next, the practice: building addresses with lui.

```figure
(sy1-box 20 40 80 50 "CPU" 'cool)
(arrow 102 65 198 65 'ink 1.5)
(sy1-box 200 40 100 50 "device" 'paper)
(text 150 58 "store" 'centre 'tiny)
(if (>= (said) 1) (text 160 130 "device registers, by address" 'centre 'small))
(if (>= (said) 2) (text 160 175 "lui x7, 0xF0000" 'centre 'body 'bold))
```
