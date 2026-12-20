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

# Lecture

## After the store

In the last lesson, a store sent the letter A to the device at
0xF000_0000. That device is a UART. Now follow the byte out of the
computer, along a wire.

A byte could travel over eight wires, one bit on each, all at the same
time. That is a parallel connection.

Or it can travel over one wire, one bit after another. That is a serial
connection.

```figure
(define ph (/ (modulo (seconds) 3) 3))
(define a '(0 1 0 0 0 0 0 1))
(still
  (sy1-box 20 90 80 50 "UART" 'grey)
  (text 60 160 "A = 0x41" 'centre 'small))
(if (>= (said) 1)
  (begin
    (for-range 0 8
      (lambda (k)
        (line 110 (+ 40 (* 9 k)) 290 (+ 40 (* 9 k)) 'grey 1)
        (if (= 1 (list-ref a k))
          (circle (+ 110 (* 180 ph)) (+ 40 (* 9 k)) 3.5 'ink)
          (ring (+ 110 (* 180 ph)) (+ 40 (* 9 k)) 3.5 'ink 1))))
    (text 200 33 "8 wires" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (line 110 180 290 180 'grey 1)
    (text 200 204 "1 wire" 'centre 'small)
    (for-range 0 8
      (lambda (i)
        (let ((x (- (+ 110 (* 340 ph)) (* 20 i))))
          (if (and (>= x 110) (<= x 290))
            (if (= 1 (list-ref a (- 7 i)))
              (circle x 180 3.5 'ink)
              (ring x 180 3.5 'ink 1))))))))
```

---

## Fewer wires

Parallel sounds faster: eight bits at a time. For many years, printers
and disk drives were joined to computers by wide parallel cables.

But at high speed, the eight bits do not quite arrive together. One
wire is a little longer, and its bit comes a little late. The faster
you go, the harder it is to keep them in step.

One wire has no such problem. So serial needs fewer wires, and it can
run fast. USB and HDMI are both serial.

```figure
(define ph (/ (modulo (seconds) 2.5) 2.5))
(if (< (said) 2)
  (begin
    (for-range 0 8
      (lambda (k)
        (let ((sk (if (>= (said) 1) (- (* 9 (modulo (* 3 k) 5)) 18) 0)))
          (line 60 (+ 50 (* 12 k)) 260 (+ 50 (* 12 k)) 'grey 1)
          (circle (clamp (+ 60 (* 200 ph) sk) 60 260) (+ 50 (* 12 k)) 4 'ink))))
    (text 160 36 "8 wires" 'centre 'small 'bold)))
(if (= (said) 1) (text 160 170 "out of step at high speed" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (line 60 100 260 100 'grey 1)
    (for-range 0 6
      (lambda (i)
        (let ((x (- (+ 60 (* 300 ph)) (* 18 i))))
          (if (and (>= x 60) (<= x 260)) (circle x 100 4 'ink)))))
    (text 160 70 "1 wire" 'centre 'small 'bold)
    (text 160 160 "USB and HDMI: serial" 'centre 'body 'bold)))
```

---

## No shared clock

A UART is a universal asynchronous receiver-transmitter. It sends
bytes over one wire in each direction.

Asynchronous means there is no shared clock wire. Each end keeps its
own time.

So both ends agree in advance on the speed, called the baud rate: how
many bit times there are each second. Two common rates are 9,600
and 115,200.

At 115,200 baud, each bit lasts about 8.7 millionths of a second.

```figure
(define a (* 2 pi (/ (modulo (seconds) 4) 4)))
(still
  (sy1-box 30 70 70 50 "UART" 'grey)
  (sy1-box 220 70 70 50 "UART" 'grey)
  (arrow 102 84 218 84 'ink 1.5)
  (arrow 218 106 102 106 'ink 1.5))
(if (>= (said) 1)
  (begin
    (ring 65 150 14 'ink 1.5)
    (line 65 150 (+ 65 (* 11 (sin a))) (- 150 (* 11 (cos a))) 'ink 1.5)
    (ring 255 150 14 'ink 1.5)
    (line 255 150 (+ 255 (* 11 (sin (* 1.02 a)))) (- 150 (* 11 (cos (* 1.02 a)))) 'ink 1.5)
    (text 160 155 "own clocks" 'centre 'small)))
(if (>= (said) 2) (text 160 50 "agreed: the baud rate" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 205 "115,200 baud: 8.7 microseconds" 'centre 'small))
```

---

## Idle, then start

Between bytes, the wire is idle, and idle means high.

To begin a byte, the sender pulls the wire low for one bit time. This
is the start bit.

The drop from high to low is the signal. The receiver sees it, and
starts timing the bits that follow.

```figure
(define bits '(1 0 0 1 0 1 1 0 1 0 1 1))
(define (yy v) (if (= v 1) 80 120))
(define (wave n)
  (let loop ((i 0) (acc '()))
    (if (>= i n) (path (reverse acc) 'ink 2)
        (let ((x (+ 28 (* 22 i))) (y (yy (list-ref bits i))))
          (loop (+ i 1) (cons y (cons (+ x 22) (cons y (cons x acc)))))))))
(still
  (text 290 84 "high" 'right 'small)
  (text 290 124 "low" 'right 'small))
(wave (if (>= (said) 1) 2 1))
(text 39 160 "idle" 'centre 'small)
(if (>= (said) 1) (text 61 160 "st" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (arrow 90 50 52 76 'warm 2)
    (text 96 50 "the drop: start timing" 'left 'small 'bold)))
```

---

## Eight data bits

Then come the eight data bits. Take the letter Z, which is 0x5A in
hex, or 0101 1010 in binary.

The UART sends the least significant bit first: b0, the rightmost bit.
For Z, that is a 0.

Then b1, which is a 1, and so on, ending with b7, the leftmost bit. So
the wire carries the byte backwards from the way we write it: 0, 1, 0,
1, 1, 0, 1, 0.

```figure
(define bits '(1 0 0 1 0 1 1 0 1 0 1 1))
(define (yy v) (if (= v 1) 80 120))
(define (wave n)
  (let loop ((i 0) (acc '()))
    (if (>= i n) (path (reverse acc) 'ink 2)
        (let ((x (+ 28 (* 22 i))) (y (yy (list-ref bits i))))
          (loop (+ i 1) (cons y (cons (+ x 22) (cons y (cons x acc)))))))))
(define n (cond ((>= (said) 2) (+ 3 (min 7 (floor (* 1.5 (seconds)))))) ((= (said) 1) 3) (else 2)))
(still
  (text 160 40 "Z = 0x5A = 0101 1010" 'centre 'body 'bold)
  (text 39 160 "idle" 'centre 'small)
  (text 61 160 "st" 'centre 'small))
(wave n)
(for-range 2 n
  (lambda (i)
    (text (+ 39 (* 22 i)) 160 (string-append "b" (fmt (- i 2) 0)) 'centre 'small)
    (text (+ 39 (* 22 i)) 70 (fmt (list-ref bits i) 0) 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 200 "least significant bit first" 'centre 'small))
```

---

## The stop bit

Last comes the stop bit: the wire goes high for one bit time.

That puts the wire back to idle. So the next start bit will be a clear
drop from high to low, even if the next byte follows straight away.

Count them up: one start bit, eight data bits and one stop bit. Every
byte takes ten bit times on the wire.

```figure
(define bits '(1 0 0 1 0 1 1 0 1 0 1 1))
(define (yy v) (if (= v 1) 80 120))
(define (wave n)
  (let loop ((i 0) (acc '()))
    (if (>= i n) (path (reverse acc) 'ink 2)
        (let ((x (+ 28 (* 22 i))) (y (yy (list-ref bits i))))
          (loop (+ i 1) (cons y (cons (+ x 22) (cons y (cons x acc)))))))))
(still
  (text 160 40 "Z = 0x5A" 'centre 'body 'bold)
  (for-range 2 10
    (lambda (i) (text (+ 39 (* 22 i)) 160 (string-append "b" (fmt (- i 2) 0)) 'centre 'small)))
  (text 61 160 "st" 'centre 'small))
(wave (if (>= (said) 1) 12 11))
(text 259 160 "sp" 'centre 'small 'bold)
(if (>= (said) 1) (text 281 184 "idle" 'right 'small))
(if (>= (said) 2)
  (begin
    (line 50 196 270 196 'ink 1.5)
    (line 50 190 50 202 'ink 1.5)
    (line 270 190 270 202 'ink 1.5)
    (text 160 214 "10 bit times" 'centre 'body 'bold)))
```

---

## Reading in the middle

How does the receiver read the bits with no shared clock? It times
each bit from the drop of the start bit, and reads it near the middle
of its bit time, well away from the edges.

The two clocks are never exactly the same, so the reading point slowly
drifts. But timing starts again at every new start bit, so the drift
never gets far. Over ten bit times, a small difference does no harm.

That is the real job of the start bit: it is the moment when both ends
line up.

```figure
(define bits '(1 0 0 1 0 1 1 0 1 0 1 1))
(define (yy v) (if (= v 1) 80 120))
(define (wave n)
  (let loop ((i 0) (acc '()))
    (if (>= i n) (path (reverse acc) 'ink 2)
        (let ((x (+ 28 (* 22 i))) (y (yy (list-ref bits i))))
          (loop (+ i 1) (cons y (cons (+ x 22) (cons y (cons x acc)))))))))
(still (wave 12))
(define dr (if (>= (said) 1) 0.8 0))
(define k (+ 2 (modulo (floor (* 2 (seconds))) 8)))
(for-range 2 10
  (lambda (i)
    (let ((x (+ 39 (* 22 i) (* dr (- i 1)))))
      (line x 60 x 140 'grey 1)
      (if (= i k) (circle x (yy (list-ref bits i)) 4 'warm)))))
(text 160 170 "read near the middle" 'centre 'small)
(if (>= (said) 1) (text 160 192 "a little drift: no harm" 'centre 'small))
(if (>= (said) 2)
  (begin
    (arrow 50 44 50 76 'warm 2)
    (text 60 44 "both ends line up here" 'left 'small 'bold)))
```

---

## How fast?

At 115,200 baud, the wire carries 115,200 bit times every second.

Each byte takes ten of them. So at most 11,520 bytes go through each
second.

The usual slip is to divide by eight, because a byte has eight bits.
That gives 14,400, which is too many. The start and stop bits take
time on the wire too.

```figure
(text 160 50 "115,200 bit times a second" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 160 90 "115,200 / 10" 'centre 'body)
    (text 160 120 "= 11,520 bytes a second" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 165 "115,200 / 8 = 14,400" 'centre 'small)
    (line 82 161 238 161 'bad 2)
    (text 160 195 "start and stop count too" 'centre 'small 'bold)))
```

---

## The Zeitlos console

The Zeitlos console runs much faster. Its UART divides the 48 megahertz
system clock by 16 times 3, which is 48. That gives one million baud.

So each bit lasts one microsecond: a millionth of a second.

A line of 80 characters is 800 bit times: less than a millisecond.
Text reaches the console far faster than anyone can read it.

```figure
(still (text 160 44 "the Zeitlos console" 'centre 'small 'bold))
(text 160 76 "48,000,000 / (16 x 3)" 'centre 'body)
(text 160 102 "= 1,000,000 baud" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 140 "1 bit = 1 microsecond" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 178 "80 characters = 800 bit times" 'centre 'small)
    (text 160 202 "= 0.8 milliseconds" 'centre 'small 'bold)))
```

```sources
(source "docs/uart.md, Registers (baud is sys_clk / (16 * divisor))")
(source "Zeitlos source, sw/bios/bios.c: uart_init() (divisor 3)")
```

---

## In short

A UART sends bytes one bit at a time, over one wire, with no shared
clock.

Each byte is a start bit, eight data bits from the least significant,
and a stop bit: ten bit times.

Both ends agree on the baud rate, and each start bit lines them up.

Next, the practice: bits on the wire, and bytes each second.

```figure
(define bits '(1 0 0 1 0 1 1 0 1 0 1 1))
(define (yy v) (if (= v 1) 80 120))
(define (wave n)
  (let loop ((i 0) (acc '()))
    (if (>= i n) (path (reverse acc) 'ink 2)
        (let ((x (+ 28 (* 22 i))) (y (yy (list-ref bits i))))
          (loop (+ i 1) (cons y (cons (+ x 22) (cons y (cons x acc)))))))))
(still
  (wave 12)
  (text 61 146 "st" 'centre 'small)
  (text 259 146 "sp" 'centre 'small)
  (text 160 146 "b0 ... b7" 'centre 'small))
(if (>= (said) 1) (text 160 176 "1 + 8 + 1 = 10 bit times" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 204 "agreed baud rate" 'centre 'small))
```
