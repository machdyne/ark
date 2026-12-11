# Addresses

```lesson
(objective "Say what an address is and how many bytes 32-bit addresses can name.")
(standards "3A-CS-02")
(minutes 20)
(keywords "address space")
```

Memory is a long row of bytes, and each byte has its own address, a
number from 0 upward. To read or write memory, the CPU puts an address
on the bus and says whether it wants to read or write.

Move the slider along a small piece of memory. Each box is one byte,
shown in hex.

```figure
(define a (slider 'a 0 7 2 "Address" 1))
(define bytes '("48" "69" "21" "00" "7A" "0F" "FF" "41"))
(for-range 0 8 (lambda (i)
  (let ((x (+ 20 (* 35 i))))
    (if (= i a) (rect x 70 33 33 'warm))
    (frame x 70 33 33 'ink 1)
    (rect (+ x 6) 79 21 15 'paper)
    (text (+ x 16) 91 (list-ref bytes i) 'centre 'small)
    (text (+ x 16) 120 (string-append "0x" (sy1-hex (+ 256 i) 3)) 'centre 'tiny))))
(text 160 165 (string-append "address 0x" (sy1-hex (+ 256 a) 3) " holds 0x" (list-ref bytes a)) 'centre 'body 'bold)
(caption "One address, one byte.")
```

```sources
(source "Timeless Computing (docs/tc.md), The Computer: Memory and Addresses")
```

```check
(choice
  (ask "What is the difference between an address and the value stored there?")
  (right "The address says where; the value is what is stored at that place")
  (wrong "They are the same number"
    "The address 0x102 holds the value 0x21 in the figure. One is the place, the other the contents.")
  (wrong "The address is the value in hex"
    "Hex is only a way to write numbers. Both the address and the value can be written in hex or in decimal.")
  (hint "Think of a street number and the person who lives there."))
```

---

## How many addresses?

The set of all addresses a CPU can name is its **address space**. A
RISC-V RV32I CPU has 32-bit addresses, so it can name $2^32$ bytes:
4,294,967,296 bytes, which is 4 GB (each GB here is 1,024 MB).

```check
(number
  (ask "A small CPU has 16-bit addresses. How many bytes can it name?")
  (answer 65536) (from "2^16")
  (wrong-if 16 "16 is the number of address bits. Each bit doubles the number of addresses.")
  (wrong-if 65535 "65,535 is the highest address. Counting address 0, there are 65,536.")
  (hint "16 bits make 2 to the power 16 patterns."))
```

---

## More addresses than memory

A Zeitlos computer has far less memory than 4 GB: its main memory is
1 MB on the smallest board and 32 MB on many others. The other
addresses are not wasted. Some of them belong to devices instead of
memory, as a later lesson shows.

```sources
(source "docs/screen_modes.md (Obst: a 1 MB machine)")
(source "docs/boards.md (32MB SDRAM boards)")
```

```check
(choice
  (ask "A board has 32 MB of main memory. What fraction of the 4 GB address space is that?")
  (right "1/128" (true "32 / 4096 = 1/128"))
  (wrong "1/8" (false "32 / 4096 = 1/8")
    "4 GB is 4,096 MB, not 256 MB. 32 out of 4,096 is 1 in 128.")
  (wrong "All of it" (false "32 / 4096 = 1")
    "32 MB is far less than 4 GB. Most addresses are left for other uses.")
  (hint "4 GB is 4 x 1,024 MB = 4,096 MB."))
```

---

## Practice

```check
(text
  (ask "Main memory starts at address 0x4000_0000. Its 16th byte is at which address? Answer in hex.")
  (accept "0x4000000F") (accept "0x4000_000F") (accept "4000000F") (accept "4000_000F")
  (wrong-if "0x40000010" "The 1st byte is at 0x4000_0000 itself, so the 16th is 15 bytes on: 0x...0F.")
  (wrong-if "0x40000016" "Count in hex: 15 is F. The 16th byte is 15 bytes on from the start.")
  (hint "The 1st byte is at +0, so the 16th is at +15, which is F in hex."))
```

So: every byte of memory has an address, and 32-bit addresses can name
4 GB, far more than a small computer's memory.

# Lecture

## A long street

Picture a very long street. Every house has a number on its door,
starting from 0 and counting up.

Memory is like that street. It is a long row of bytes, and each byte
has its own number, called its address.

With the address, the CPU can go straight to any byte it wants, without
looking through the others.

```figure
(define bytes '("48" "69" "21" "00" "7A" "0F" "FF" "41"))
(define a (modulo (floor (/ (seconds) 1.2)) 8))
(for-range 0 8
  (lambda (i)
    (let ((x (+ 20 (* 35 i))))
      (if (and (>= (said) 2) (= i a)) (rect x 70 33 33 'warm))
      (frame x 70 33 33 'ink 1)
      (if (>= (said) 1)
        (begin
          (rect (+ x 6) 79 21 15 'paper)
          (text (+ x 16) 91 (list-ref bytes i) 'centre 'small)
          (text (+ x 16) 120 (fmt i 0) 'centre 'small))))))
(if (= (said) 0)
  (for-range 0 8 (lambda (i) (text (+ 36 (* 35 i)) 120 (fmt i 0) 'centre 'small))))
(if (>= (said) 1) (text 160 170 "one address, one byte" 'centre 'body 'bold))
```

---

## Where, and what

There are two numbers here, and people mix them up. The address says
where. The value is what is stored there.

Address 2 holds the value 0x21. Address 3 holds 0, but address 3 is
still there. A street number and the person who lives there are not
the same thing.

Both are usually written in hex, which makes them look alike. Always
ask: is this a place, or the contents?

```figure
(define bytes '("48" "69" "21" "00" "7A" "0F" "FF" "41"))
(define a (if (>= (said) 1) (if (>= (seconds) 4) 3 2) 2))
(for-range 0 8
  (lambda (i)
    (let ((x (+ 20 (* 35 i))))
      (if (= i a) (rect x 70 33 33 'warm))
      (frame x 70 33 33 'ink 1)
      (rect (+ x 6) 79 21 15 'paper)
      (text (+ x 16) 91 (list-ref bytes i) 'centre 'small)
      (text (+ x 16) 120 (fmt i 0) 'centre 'small))))
(text 160 40 "address: where     value: what" 'centre 'small 'bold)
(if (>= (said) 1)
  (text 160 165 (string-append "address " (fmt a 0) " holds 0x" (list-ref bytes a)) 'centre 'body 'bold))
(if (>= (said) 2) (text 160 210 "a place, or the contents?" 'centre 'small))
```

---

## Reading

To read, the CPU puts an address on the bus, and says "read".

Memory finds that byte and sends its value back over the bus.

The CPU never searches. It names the address, and the answer comes
back. That is why memory is called random access: any address is
about as quick to reach as any other.

```figure
(define ph (/ (modulo (seconds) 2) 2))
(still
  (sy1-box 20 40 80 60 "CPU" 'cool)
  (frame 200 30 100 120 'ink 1.5)
  (text 250 24 "memory" 'centre 'small 'bold)
  (line 100 70 200 70 'ink 1)
  (line 100 90 200 90 'ink 1))
(for-range 0 5
  (lambda (i)
    (frame 220 (+ 40 (* 20 i)) 60 18 'ink 1)
    (text 250 (+ 53 (* 20 i)) (list-ref '("48" "69" "21" "00" "7A") i) 'centre 'small)))
(rect 220 80 60 18 'warm)
(rect 236 83 28 12 'paper)
(text 250 93 "21" 'centre 'small)
(text 150 64 "address 2, read" 'centre 'tiny)
(circle (lerp 104 196 ph) 70 4 'ink)
(if (>= (said) 1)
  (begin
    (text 150 106 "value 0x21" 'centre 'tiny)
    (circle (lerp 196 104 ph) 90 4 'warm)))
(if (>= (said) 2) (text 160 200 "named, not searched" 'centre 'body 'bold))
```

---

## How many addresses?

How many bytes can a CPU name? That depends on how many bits its
addresses have. The set of all of them is its address space.

You know the rule from bits: each bit doubles the count. A small CPU
with 16-bit addresses can name two to the sixteen bytes: 65,536.

Careful here. The highest address is 65,535, because counting starts
at 0. But there are 65,536 of them.

```figure
(define n (if (>= (said) 1) 16 (+ 1 (modulo (floor (seconds)) 16))))
(text 160 50 (string-append (fmt n 0) "-bit addresses") 'centre 'body 'bold)
(text 160 80 (string-append (fmt (expt 2 n) 0) " bytes") 'centre 'big)
(if (>= (said) 2)
  (begin
    (text 160 130 "first: 0" 'centre 'body)
    (text 160 155 "last: 65,535" 'centre 'body)
    (text 160 190 "how many: 65,536" 'centre 'body 'bold)))
```

---

## Thirty-two bits

Zeitlos is built on RISC-V RV32I, a kind of CPU whose addresses are 32
bits long.

Two to the thirty-two is 4,294,967,296. That many bytes is 4
gigabytes, where each gigabyte is 1,024 megabytes.

So the CPU can name more than four billion different bytes, each with
its own address.

```figure
(text 160 75 (sy1-bin (floor (* 1000 (seconds))) 32) 'centre 'small)
(text 160 40 "32 address bits" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 160 120 "4,294,967,296 bytes" 'centre 'big 'bold)
    (text 160 150 "= 4 GB" 'centre 'body)))
(if (>= (said) 2) (text 160 200 "over four billion addresses" 'centre 'small))
```

---

## An example, slowly

Main memory on a Zeitlos computer starts at address 0x4000_0000. Where
is its tenth byte?

The first byte is at the start itself: plus 0.

So the second is at plus 1, the third at plus 2, and the tenth at plus
9.

That is 0x4000_0009. The usual slip is to add 10 instead of 9, and land
one byte too far.

```figure
(for-range 0 10
  (lambda (i)
    (let ((x (+ 20 (* 28 i))))
      (if (and (>= (said) 3) (= i 9)) (rect x 70 26 26 'warm))
      (frame x 70 26 26 'ink 1)
      (text (+ x 13) 88 (fmt (+ i 1) 0) 'centre 'tiny)
      (if (>= (said) 1) (text (+ x 13) 112 (string-append "+" (fmt i 0)) 'centre 'tiny)))))
(text 160 50 "starts at 0x4000_0000" 'centre 'small)
(if (>= (said) 2) (text 160 150 "tenth byte: +9" 'centre 'body))
(if (>= (said) 3) (text 160 180 "0x4000_0009" 'centre 'big 'bold))
```

---

## More addresses than memory

A Zeitlos computer has far less memory than 4 gigabytes. The smallest
board has 1 megabyte of main memory. Many others have 32.

So most addresses have no memory behind them at all. They are not
wasted, though. Some of them belong to devices instead of memory, as a
later lesson shows.

```figure
(define (row y label frac role)
  (text 20 (- y 6) label 'left 'small)
  (frame 20 y 280 16 'ink 1)
  (rect 20 y (max 2 (* 280 frac)) 16 role))
(row 50 "address space: 4 GB" 1 'grey)
(if (>= (said) 0)
  (begin
    (row 100 "32 MB of memory" (/ 32 4096) 'warm)
    (row 150 "1 MB of memory" (/ 1 4096) 'warm)))
(if (>= (said) 1) (text 160 210 "some of the rest: devices" 'centre 'small 'bold))
```

---

## Out in the world

The width of an address sets a limit. A 32-bit CPU cannot name more
than 4 gigabytes, however much memory you plug in.

When computers grew past that, their designers gave them longer
addresses. That is one reason most laptops and phones today use 64-bit
addresses.

For a small computer like Zeitlos, 32 bits leave plenty of room.

```figure
(text 160 50 "32 bits: 4 GB" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 160 90 "64 bits:" 'centre 'body)
    (text 160 112 "about 18 billion billion bytes" 'centre 'small)))
(if (>= (said) 2) (text 160 170 "Zeitlos: plenty of room" 'centre 'small 'bold))
```

---

## In short

Memory is a long row of bytes. Each byte has an address: a number from
0 upward.

The CPU reads or writes by putting an address on the bus.

With n address bits, it can name two to the n bytes. With 32 bits,
that is 4 gigabytes, far more than a small computer's memory.

Next, the practice: addresses and counting bytes.

```figure
(define bytes '("48" "69" "21" "00" "7A" "0F" "FF" "41"))
(define a (modulo (floor (/ (seconds) 1.2)) 8))
(for-range 0 8
  (lambda (i)
    (let ((x (+ 20 (* 35 i))))
      (if (= i a) (rect x 70 33 33 'warm))
      (frame x 70 33 33 'ink 1)
      (rect (+ x 6) 79 21 15 'paper)
      (text (+ x 16) 91 (list-ref bytes i) 'centre 'small)
      (text (+ x 16) 120 (fmt i 0) 'centre 'small))))
(if (>= (said) 1) (text 160 165 "address on the bus" 'centre 'body))
(if (>= (said) 2) (text 160 195 "n bits: 2 to the n bytes" 'centre 'body 'bold))
```
