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
