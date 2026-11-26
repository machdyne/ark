# RAM, ROM and flash

```lesson
(objective "Compare RAM, ROM and flash, and say what each holds in a Zeitlos computer.")
(standards "3A-DA-10")
(minutes 25)
(keywords "RAM" "volatile (memory)" "non-volatile (memory)" "ROM" "flash memory" "BIOS")
```

Main memory is **RAM**, random-access memory: any address can be read
or written as quickly as any other. RAM is **volatile**: it loses
everything when the power goes off.

Memory that keeps its contents without power is **non-volatile**. A
computer runs from fast RAM, and keeps everything of lasting value in
non-volatile storage.

```sources
(source "Timeless Computing (docs/tc.md), Memory and Storage: The Memory Hierarchy")
```

```check
(choice
  (ask "You are writing a long text and the power fails before you save. Why is the text lost?")
  (right "It was only in RAM, which is volatile")
  (wrong "RAM wears out when the power fails"
    "RAM does not wear out. It simply needs power to hold its bits, and loses them all when the power goes.")
  (wrong "The CPU deletes RAM when it stops"
    "The CPU does nothing to it. RAM itself cannot hold bits without power.")
  (hint "Which kind of memory needs power to keep its bits?"))
```

---

## Kinds of RAM

- **Static RAM** keeps each bit in a small loop of transistors. It is
  fast and simple, but costs about 6 transistors a bit.
- **Dynamic RAM** keeps each bit as a tiny charge with one transistor.
  It is dense and cheap, so it is the main memory of nearly every
  computer, but the charge leaks, and every row must be refreshed
  (read and written back) at least every 64 milliseconds.

Zeitlos boards use both kinds, depending on the board: static RAM
(SRAM), or a kind of dynamic RAM (SDRAM, PSRAM or DDR3).

```sources
(source "Timeless Computing (docs/tc.md), Memory and Storage: Static RAM; Dynamic RAM")
(source "docs/hwmap.md (slot 0x4 is SRAM or SDRAM or PSRAM); docs/ddr3.md")
```

```check
(choice
  (ask "Why is dynamic RAM used for main memory, even though it needs refreshing?")
  (right "One transistor a bit makes it dense and cheap")
  (wrong "It is faster than static RAM"
    "Static RAM is the faster and simpler one. Dynamic RAM wins on cost, with one transistor a bit instead of about 6.")
  (wrong "It keeps its bits without power"
    "Both kinds of RAM are volatile. Dynamic RAM even leaks while the power is on, which is why it is refreshed.")
  (hint "Compare the transistors per bit."))
```

---

## ROM and flash

A computer needs some instructions the moment it is switched on.
Early computers kept them in **ROM**, read-only memory, written once
at the factory.

**Flash memory** is its modern descendant: non-volatile, and
rewritable, but erased in large pieces, often 4 KB or more, before it
can be written. Each piece survives a limited number of erases: often
around 100,000 for the kind that holds programs, far fewer for the
densest kinds. Memory cards and USB sticks are flash.

```sources
(source "Timeless Computing (docs/tc.md), Memory and Storage: Read-Only Memory and Its Descendants; Flash Memory")
```

```check
(choice
  (ask "Which kind of memory suits a program that must still be there after the power is off, and can be updated now and then?")
  (right "Flash memory")
  (wrong "RAM"
    "RAM is volatile: the program would be gone after the power is off.")
  (wrong "ROM written at the factory"
    "It keeps the program, but it cannot be updated.")
  (hint "Non-volatile, and rewritable."))
```

---

## In a Zeitlos computer

| Address | Holds | Kind |
|---|---|---|
| 0x0000_0000 | the BIOS, 8 KB | memory inside the FPGA |
| 0x1000_0000 | the flash, read only here | flash |
| 0x4000_0000 | main memory | RAM |

The **BIOS** is the first program the CPU runs, from address 0. It
comes inside the FPGA's design, which the FPGA loads from the flash
chip when it starts. The BIOS then copies the main program of Zeitlos
from the flash into main memory and jumps there.

```sources
(source "docs/boot.md, Sequence (the BIOS runs from block RAM baked into the bitstream)")
(source "Timeless Computing (docs/tc.md), Memory and Storage: Flash Memory (a small flash chip holds an FPGA board's configuration)")
(source "docs/zsys.md, the address table; docs/spiflash.md, The map")
```

```check
(choice
  (ask "Why can the BIOS not be kept in main memory?")
  (right "Main memory is RAM, which is empty when the power comes on")
  (wrong "Main memory is too small for 8 KB"
    "Main memory is 1 MB or more. The trouble is that RAM holds nothing until something is copied into it.")
  (wrong "The CPU cannot run instructions from RAM"
    "It can: the rest of the system runs from main memory once it is copied there.")
  (hint "What is in RAM right after power-on?"))
```

---

## Practice

```check
(choice
  (ask "Which of these is non-volatile?")
  (right "The flash chip that holds the FPGA's design")
  (wrong "The CPU's registers"
    "Registers are flip-flops, which need power to hold their bits.")
  (wrong "Main memory"
    "Main memory is RAM, which is volatile.")
  (hint "Which one still holds the design after the power is off?"))
```

So: RAM is fast and volatile, flash and ROM keep their contents, and a
Zeitlos computer starts its BIOS from memory inside the FPGA at address 0.
