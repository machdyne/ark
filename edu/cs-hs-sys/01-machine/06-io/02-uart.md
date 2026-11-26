# A byte on a wire: the UART

```lesson
(objective "Follow a byte along a UART wire: start bit, 8 data bits, stop bit.")
(standards "3A-CS-02")
(minutes 25)
(keywords "serial (connection)" "UART" "baud rate" "start bit" "stop bit")
```

A byte can travel over 8 wires, one bit on each, all at once: that is
a parallel connection. Or it can travel over one wire, one bit after
another: that is a **serial** connection. Serial needs fewer wires and
is easier to keep in step at high speed, so USB and HDMI are both
serial.

```sources
(source "Timeless Computing (docs/tc.md), Talking to the World: Serial and Parallel")
```

```check
(choice
  (ask "Why have serial connections replaced parallel ones almost everywhere?")
  (right "They need fewer wires, and are easier to keep in step at high speed")
  (wrong "Serial sends all 8 bits at once"
    "That is parallel. Serial sends one bit after another over one wire.")
  (wrong "Serial does not need both ends to agree on anything"
    "Both ends of a serial link must agree on how the bits are sent, such as their speed.")
  (hint "Count the wires."))
```

---

## The UART

A **UART**, universal asynchronous receiver-transmitter, sends bytes
over one wire in each direction, with no shared clock. Both ends agree
in advance on the speed, the **baud rate**, in bits per second. Common
rates are 9600 and 115200.

The wire is high while idle. To send a byte:

1. The **start bit**: the wire goes low for one bit time, which tells
   the receiver to start timing.
2. The 8 data bits, least significant first.
3. The **stop bit**: the wire goes high for one bit time.

```sources
(source "Timeless Computing (docs/tc.md), Talking to the World: UART")
```

```check
(number
  (ask "How many bit times does one byte take on the wire, counting the start and stop bits?")
  (answer 10) (from "1 + 8 + 1")
  (wrong-if 8 "The 8 data bits need a start bit before them and a stop bit after.")
  (wrong-if 9 "There is a start bit and a stop bit: 1 + 8 + 1.")
  (hint "Start, 8 data bits, stop."))
```

---

## See it on the wire

Move the slider to pick a letter. The wire is drawn high or low for
each bit time, from left to right as it is sent.

```figure
(define k (slider 'k 0 25 0 "Letter" 1))
(define c (+ 65 k))
(define (lv i) (cond ((= i 0) 1) ((= i 1) 0) ((= i 10) 1) ((= i 11) 1) (else (sy1-bit c (- i 2)))))
(define (yy v) (if (= v 1) 70 110))
(let loop ((i 0) (pts '()))
  (if (> i 11) (path (reverse pts) 'ink 2)
      (let ((x0 (+ 16 (* 24 i))))
        (loop (+ i 1) (cons (yy (lv i)) (cons (+ x0 24) (cons (yy (lv i)) (cons x0 pts))))))))
(for-range 0 12 (lambda (i)
  (text (+ 28 (* 24 i)) 135 (list-ref '("idle" "st" "b0" "b1" "b2" "b3" "b4" "b5" "b6" "b7" "sp" "idle") i) 'centre 'tiny)
  (if (and (> i 1) (< i 10)) (text (+ 28 (* 24 i)) 60 (fmt (lv i) 0) 'centre 'small))))
(text 160 40 (string-append (substring "ABCDEFGHIJKLMNOPQRSTUVWXYZ" k (+ k 1)) " = 0x" (sy1-hex c 2) " = " (sy1-bin c 8)) 'centre 'body 'bold)
(text 160 190 "b0, the least significant bit, goes first" 'centre 'small)
(caption "st: start bit (low); sp: stop bit (high).")
```

```check
(choice
  (ask "The letter A is 0100 0001. Which data bit goes on the wire first?")
  (right "1, the least significant bit")
  (wrong "0, the most significant bit"
    "A UART sends the least significant bit first, so the rightmost bit of 0100 0001 goes first.")
  (hint "b0 is sent first."))
```

---

## Speed

At a baud rate of 115200, the wire carries 115,200 bit times a second.
Each byte takes 10 of them, so at most 11,520 bytes go through a
second.

The Zeitlos console runs much faster: its UART divides the 48 MHz clock
by 16 x 3, which gives 1,000,000 baud.

```sources
(source "docs/uart.md, Registers (baud is sys_clk / (16 * divisor))")
(source "Zeitlos source, sw/bios/bios.c: uart_init() (divisor 3); sw/common/zsoc.h: Z_SYSCLK_HZ 48000000")
```

```check
(number
  (ask "At 1,000,000 baud, with 10 bit times per byte, how many bytes can the Zeitlos console send each second?")
  (answer 100000) (from "1000000 / 10")
  (wrong-if 125000 "That divides by 8. Each byte also needs a start bit and a stop bit: 10 bit times.")
  (wrong-if 1000000 "That is bits a second. Each byte uses 10 of them.")
  (hint "Divide by 10."))
```

---

## Practice

```check
(number
  (ask "Two machines talk at 9600 baud. At most how many bytes a second can go one way?")
  (answer 960) (from "9600 / 10")
  (wrong-if 1200 "That divides by 8. Count the start and stop bits too: 10 bit times a byte.")
  (hint "10 bit times for each byte."))
```

---

```check
(choice
  (ask "Why does a UART need a start bit?")
  (right "With no shared clock, the receiver needs a mark to start timing the bits")
  (wrong "To say which device the byte is for"
    "A UART links just two ends. The start bit only marks when a byte begins.")
  (wrong "To make the byte one bit longer so it is harder to lose"
    "Its job is timing: the drop from idle high to low tells the receiver a byte is starting.")
  (hint "Both ends have their own clocks."))
```

So: a UART sends each byte as a start bit, 8 data bits from the least
significant, and a stop bit, at a speed both ends agree on.
