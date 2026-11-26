# Waiting for the UART: polling

```lesson
(objective "Send a character by polling the UART's status register, as the Zeitlos BIOS does.")
(standards "3A-CS-02")
(minutes 25)
(keywords "status register" "polling")
```

The CPU can store bytes far faster than a UART can send them. At
1,000,000 baud a byte takes 10 microseconds on the wire, and the UART
holds at most 16 bytes waiting. So before sending, a program must ask
the UART whether it is ready.

The Zeitlos console UART has these device registers:

| Address | Read | Write |
|---|---|---|
| 0xF000_0000 | the byte received | a byte to send |
| 0xF000_0014 | the line status | (nothing) |

```sources
(source "docs/uart.md, Registers (16-byte FIFOs; LSR at offset 0x14)")
```

```check
(choice
  (ask "A program stores 100 bytes to 0xF000_0000 as fast as it can, without asking. What can go wrong?")
  (right "The UART cannot keep up, so bytes are lost")
  (wrong "Nothing: the UART sends every byte at once"
    "Each byte takes 10 bit times on the wire, and the UART holds only 16 waiting. The rest arrive with nowhere to go.")
  (wrong "The bytes go to main memory instead"
    "The address belongs to the UART, so the stores go there. It simply cannot take them that fast.")
  (hint "Compare the CPU's speed with the wire's."))
```

---

## The status register

A **status register** is a device register whose bits report how the
device is doing. In the UART's line status register at 0xF000_0014:

- bit 0 is 1 when a byte has arrived and is waiting to be read;
- bit 5 is 1 when nothing is waiting to be sent, so a new byte can go.

To test one bit, a program ANDs the register with a number that has
only that bit set. Bit 5 is worth 32, which is 0x20.

```sources
(source "docs/uart.md, THRE means empty, not \"has room\" (LSR bit 5)")
(source "Zeitlos source, sw/bios/bios.c: getchar() tests LSR bit 0")
```

```check
(choice
  (ask "The line status register reads 0x60. Can the program send a byte now?")
  (right "Yes: 0x60 AND 0x20 is 0x20, so bit 5 is 1")
  (wrong "No: 0x60 is not equal to 0x20"
    "The other bits do not matter. Only bit 5 is tested, and 0x60 is 0110 0000, which has bit 5 set.")
  (hint "Write 0x60 in binary and look at bit 5, counting from 0 at the right."))
```

---

## Polling

Asking a device again and again until its status changes is
**polling**. The Zeitlos BIOS sends each character this way. In C, the
language it is written in:

```c
while ((reg_uart0_lsr & 0x20) == 0);   /* wait until bit 5 is 1 */
reg_uart0_data = (char)c;              /* then send the byte */
```

The same loop in RISC-V assembly (lbu loads one byte; andi ANDs a
register with an immediate):

```asm
        lui  x7, 0xF0000     # x7 = 0xF000_0000, the UART
wait:   lbu  x6, 0x14(x7)    # read the line status
        andi x6, x6, 0x20    # keep only bit 5
        beq  x6, x0, wait    # still 0: ask again
        sb   x5, 0(x7)       # send the byte in x5
```

```sources
(source "Zeitlos source, sw/bios/bios.c: putchar()")
```

```check
(choice
  (ask "In the loop above, what happens while bit 5 stays 0?")
  (right "The beq branches back and the status is read again")
  (wrong "The byte is sent anyway"
    "The sb comes after the loop. It is reached only when bit 5 is 1 and the beq falls through.")
  (wrong "The program stops for good"
    "It keeps reading the status. As soon as the UART has sent its bytes, bit 5 becomes 1.")
  (hint "What does beq do when x6 equals x0?"))
```

---

## The cost of polling

Polling is simple, but while it waits the CPU does nothing useful. At
48 MHz, 10 microseconds is 480 clock cycles of asking. The next lesson
shows another way: letting the device call for attention.

```sources
(source "docs/zeitlos32.md, A software bug this core exposed (480 CPU cycles per character at 1 Mbaud)")
```

```check
(number
  (ask "A 48 MHz CPU polls for 10 microseconds. How many clock cycles pass? (1 microsecond is a millionth of a second.)")
  (answer 480) (from "48 * 10")
  (wrong-if 48 "48 MHz is 48 cycles in each microsecond, and the wait is 10 microseconds.")
  (hint "48 cycles a microsecond, for 10 microseconds."))
```

---

## Practice

```check
(choice
  (ask "The line status register reads 0x01. What does that tell the program?")
  (right "A byte has arrived, and bytes are still waiting to be sent")
  (wrong "The UART is ready to send"
    "That needs bit 5. 0x01 has only bit 0 set: a byte has arrived.")
  (wrong "The UART is broken"
    "0x01 is a normal status: bit 0 says a received byte is waiting.")
  (hint "0x01 is bit 0 only."))
```

So: a status register's bits report a device's state, and polling reads
it again and again until the device is ready.
