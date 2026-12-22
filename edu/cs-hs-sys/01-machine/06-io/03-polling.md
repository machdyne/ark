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

# Lecture

## Too fast for the wire

In the last lesson, the UART sent each byte as ten bit times on the
wire. At the Zeitlos console's million baud, that is 10 microseconds
for every byte.

The CPU can store a byte far faster than that. And the UART can hold
only 16 bytes waiting to be sent.

So a program that stores bytes as fast as it can soon fills the UART
up. The bytes after that have nowhere to go, and are lost.

The cure is simple: before sending, ask whether the UART is ready.

```figure
(define t (seconds))
(define n (if (>= (said) 2) (floor (* 8 (modulo t 4))) 3))
(still
  (sy1-box 20 60 70 50 "CPU" 'cool)
  (text 174 54 "UART: 16 waiting" 'centre 'small 'bold)
  (line 240 85 290 85 'ink 2)
  (arrow 92 85 108 85 'ink 1.5))
(for-range 0 16
  (lambda (k)
    (if (< k (min n 16)) (rect (+ 110 (* 8 k)) 75 8 20 'grey))
    (frame (+ 110 (* 8 k)) 75 8 20 'ink 1)))
(text 160 125 "the wire: 10 microseconds a byte" 'centre 'small)
(if (>= (said) 1) (text 160 148 "the CPU stores far faster" 'centre 'small))
(if (and (>= (said) 2) (> n 16)) (text 160 175 "full: bytes lost!" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 205 "ask first: is it ready?" 'centre 'body 'bold))
```

---

## The status register

The UART answers at several addresses. A store to 0xF000_0000 sends a
byte, and a load from it reads a byte that has arrived.

At 0xF000_0014 is the line status register. A status register is a
device register whose bits report how the device is doing.

Two of its bits matter here. Bit 0 is 1 when a byte has arrived and is
waiting to be read. Bit 5 is 1 when nothing is waiting to be sent, so
a new byte can go.

```figure
(still
  (text 120 44 "0xF000_0000" 'right 'small)
  (text 130 44 "data: send or receive" 'left 'small))
(if (>= (said) 1)
  (begin
    (text 120 68 "0xF000_0014" 'right 'small 'bold)
    (text 130 68 "line status" 'left 'small 'bold)
    (sy1-bits 28 100 8 33 32 '("7" "6" "5" "4" "3" "2" "1" "0"))))
(if (>= (said) 2)
  (begin
    (frame 90 98 36 36 'warm 3)
    (frame 256 98 36 36 'warm 3)
    (text 108 160 "bit 5: ready" 'centre 'small 'bold)
    (text 108 176 "to send" 'centre 'small)
    (text 250 160 "bit 0: byte" 'centre 'small 'bold)
    (text 250 176 "arrived" 'centre 'small)))
```

---

## Bit 5

Bits are counted from 0, at the right. So bit 5 is the sixth bit from
the right, and it is worth 32. In hex, 32 is 0x20.

Say the status register reads 0x60. In binary that is 0110 0000. Bit
5 is 1, so the UART is ready, even though bit 6 is 1 as well.

```figure
(still
  (for-range 0 8
    (lambda (k)
      (text (+ 44 (* 32 k) (* 6 (floor (/ k 4)))) 60 (fmt (- 7 k) 0) 'centre 'small)
      (text (+ 44 (* 32 k) (* 6 (floor (/ k 4)))) 44 (fmt (expt 2 (- 7 k)) 0) 'centre 'tiny))))
(sy1-bits 28 70 8 (if (>= (said) 1) 96 32) 32 #f)
(frame 90 68 36 36 'warm 3)
(text 160 140 (if (>= (said) 1) "0x60 = 0110 0000" "bit 5 = 32 = 0x20") 'centre 'body 'bold)
(if (>= (said) 1) (text 160 170 "bit 5 is 1: ready" 'centre 'small))
```

---

## One bit, with AND

How does a program look at one bit and ignore the rest? It ANDs the
register with a number that has only that bit set. Such a number is
often called a mask.

AND works bit by bit. Where the mask has a 0, the answer is 0. Where
it has its single 1, the register's bit comes through.

So 0x60 AND 0x20 is 0x20: not zero, so the UART is ready. But 0x01 AND
0x20 is 0: not ready yet.

```figure
(define v (if (and (>= (said) 2) (= 1 (modulo (floor (/ (seconds) 2.5)) 2))) 1 96))
(sy1-bits 30 40 8 v 28 #f)
(text 266 60 (if (= v 1) "0x01" "0x60") 'left 'small)
(if (>= (said) 0)
  (begin
    (sy1-bits 30 84 8 32 28 #f)
    (text 266 104 "0x20" 'left 'small)
    (text 160 130 "mask: only bit 5" 'centre 'tiny)))
(if (>= (said) 1)
  (begin
    (line 30 140 262 140 'ink 1.5)
    (sy1-bits 30 148 8 (if (= v 1) 0 32) 28 #f)
    (text 266 168 (if (= v 1) "0" "0x20") 'left 'small 'bold)))
(if (>= (said) 2) (text 160 205 (if (= v 1) "zero: not ready" "not zero: ready") 'centre 'body 'bold))
```

---

## The loop

Asking a device again and again, until its status changes, is called
polling. The Zeitlos BIOS sends every character this way.

Here is the loop in RISC-V assembly. First, lui puts the UART's
address, 0xF000_0000, into x7.

Then lbu loads the status byte from 0x14 past that address, and andi
keeps only bit 5.

If the result equals x0, which is zero, beq jumps back to ask again.
Once bit 5 is 1, the loop falls through, and sb sends the byte in x5.

```figure
(define code '("lui  x7, 0xF0000" "lbu  x6, 0x14(x7)" "andi x6, x6, 0x20" "beq  x6, x0, wait" "sb   x5, 0(x7)"))
(define hi (cond ((= (said) 1) '(0)) ((= (said) 2) '(1 2)) ((>= (said) 3) '(3 4)) (else '())))
(for-each (lambda (i) (frame 84 (+ 36 (* 26 i)) 136 20 'warm 2)) hi)
(still
  (text 78 77 "wait:" 'right 'small)
  (for-range 0 5
    (lambda (i) (text 90 (+ 50 (* 26 i)) (list-ref code i) 'left 'small))))
(if (= (said) 0) (text 160 200 "polling: ask, again and again" 'centre 'small 'bold))
(if (>= (said) 3)
  (begin
    (path '(226 124 250 124 250 72) 'ink 1.5)
    (arrow 250 72 226 72 'ink 1.5)
    (text 160 200 "0: ask again   not 0: send" 'centre 'small 'bold)))
```

---

## Round and round, slowly

Follow it slowly. The UART is still sending, so the status reads 0x00.
AND 0x20 gives 0. beq sees a zero, and jumps back.

Again the status is 0x00, and back it goes. Again, and again. Each
trip round the loop takes only a few clock cycles.

Then the UART runs out of bytes to send. Bit 5 turns on, and the
status reads 0x60. AND 0x20 gives 0x20, which is not zero. beq does
not jump, and sb sends the next byte.

```figure
(define ready (>= (said) 2))
(define trips (if (= (said) 1) (floor (* 4 (seconds))) 1))
(sy1-regs 70 40 '("status" "x6") (if ready '("0x60" "0x20") '("0x00" "0x00")) (if ready 1 -1))
(if (not ready)
  (text 160 120 "x6 = 0: jump back" 'centre 'body))
(if (= (said) 1) (text 160 150 (string-append "trips round: " (fmt trips 0)) 'centre 'small 'bold))
(if ready
  (begin
    (text 160 120 "x6 is not 0: fall through" 'centre 'body)
    (text 160 160 "sb: the byte goes out" 'centre 'body 'bold)))
```

---

## The cost

Polling is simple, and it works. But look at what the CPU does while
it waits: nothing useful at all.

The CPU runs at 48 megahertz: 48 clock cycles every microsecond. A
byte takes 10 microseconds, so the CPU spends about 480 cycles asking,
for every character.

A line of 80 characters costs 80 times 480: 38,400 cycles of asking.
The next lesson shows another way, in which the device calls for
attention.

```figure
(define t (seconds))
(still (text 160 40 "48 cycles a microsecond" 'centre 'small))
(if (>= (said) 0)
  (begin
    (frame 40 60 240 20 'ink 1)
    (rect 41 61 (* 238 (/ (modulo t 2) 2)) 18 'grey)
    (text 160 98 "asking, asking, asking ..." 'centre 'tiny)))
(if (>= (said) 1) (text 160 130 "48 x 10 = 480 cycles a byte" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 160 165 "80 x 480 = 38,400 cycles a line" 'centre 'small)
    (text 160 195 "next: the device calls" 'centre 'small 'bold)))
```

---

## The usual slips

A common slip is to test whether the status equals 0x20. When the
status is 0x60, it does not, so the program waits forever, although
the UART is ready.

Another slip is to count bits from 1. Bit 5 is counted from 0 at the
right, so it is worth 32, not 16.

```figure
(text 160 44 "status == 0x20 ?" 'centre 'body)
(text 160 70 "0x60: no match, waits forever" 'centre 'small)
(line 90 40 230 40 'bad 2)
(text 160 100 "(status AND 0x20) != 0" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 160 150 "bit 5 = 16?" 'centre 'small)
    (line 110 146 210 146 'bad 2)
    (text 160 178 "from 0: bit 5 = 32 = 0x20" 'centre 'body 'bold)))
```

---

## In short

A status register's bits report how a device is doing.

To test one bit, AND with a mask that has only that bit set. For the
UART's bit 5, the mask is 0x20.

Polling reads the status again and again until the device is ready.
It is simple, but meanwhile the CPU can do nothing else.

Next, the practice: status bits and the polling loop.

```figure
(define ready (= 1 (modulo (floor (/ (seconds) 2)) 2)))
(sy1-regs 70 40 '("status") (list (if ready "0x60" "0x00")) -1)
(text 160 100 (if ready "AND 0x20 = 0x20: send" "AND 0x20 = 0: ask again") 'centre 'small 'bold)
(if (>= (said) 1) (text 160 140 "mask 0x20 = bit 5" 'centre 'small))
(if (>= (said) 2) (text 160 175 "polling: simple, but busy" 'centre 'body))
```
