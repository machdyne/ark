# Sectors

```lesson
(objective "Explain that storage is a row of fixed-size sectors and that a file system keeps track of which sectors hold which file.")
(standards "3A-DA-10" "3A-CS-01")
(minutes 20)
(keywords "sector")
```

To a program, a file is a row of bytes with a name. To the card, there
are no names at all; this lesson is about the gap between the two.

A storage device, such as an SD card or a USB stick, keeps data when
the power is off. It is a long row of numbered pieces, all the same
size, and it can read or write only whole pieces. On an SD card each
piece is a **sector** of 512 bytes.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Memory and Storage: Filesystems")
(source "Zeitlos docs: filesystem.md, The problem; Performance")
```

```check
(choice
  (ask "A program changes one byte of a file on an SD card. What must the card write?")
  (right "The whole 512-byte sector that holds that byte")
  (wrong "Just that one byte"
    "The card reads and writes only whole sectors. To change one byte, the whole sector is written again.")
  (wrong "The whole card"
    "Only the sector with that byte needs writing.")
  (hint "What is the smallest piece the card writes?"))
```

---

## Whole sectors only

Because space comes in whole sectors, a file uses a whole number of
them, and the last one is usually only partly full.

```example
(example
  (problem "A file is 1,300 bytes. How many 512-byte sectors does it take?")
  (step "1,300 / 512 is about 2.5.")
  (step "Part of a sector still takes a whole one, so round up: 3 sectors.")
  (step "3 x 512 = 1,536 bytes, so 236 bytes of the last sector are unused.")
  (answer "3 sectors."))
```

```check
(number
  (ask "A file is 2,000 bytes. How many 512-byte sectors does it take?")
  (answer 4)
  (true "3 * 512 < 2000") (true "4 * 512 >= 2000")
  (wrong-if 3 "3 sectors hold only 1,536 bytes. The rest of the file needs a fourth.")
  (hint "2,000 / 512 is about 3.9: round up."))
```

---

## What the file system keeps

The card knows only numbered sectors. The file system is what turns
them into named files. It records:

- which sectors belong to which file, and in what order;
- which sectors are free;
- each file's name, size and date, and the folders.

A program then asks for "the bytes of /sys/zeitlos.cfg" and never sees
a sector number: the file system hides them.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Memory and Storage: Filesystems")
```

```check
(choice
  (several)
  (ask "Which of these does the file system keep track of?")
  (right "Which sectors belong to which file")
  (right "Which sectors are free")
  (right "Each file's name and size")
  (wrong "What the program will do with the file"
    "The file system only stores and finds bytes. What a program does with them is the program's business.")
  (hint "Three are about the card's sectors and names."))
```

---

## Slow and far

Reading a sector from the SD card is slow next to reading memory. The
Zeitlos docs estimate about half a millisecond for a 512-byte sector,
at roughly 48 clock cycles a byte on the 48 MHz CPU. That is why programs read big pieces at a time,
and why a program's zeros are not stored in its file.

```sources
(source "Zeitlos docs: filesystem.md, The cap; Performance")
```

```check
(number
  (ask "At 48 clock cycles a byte, how many cycles does one 512-byte sector take?")
  (answer 24576) (from "48 * 512")
  (wrong-if 560 "That is 48 + 512. Every one of the 512 bytes takes 48 cycles: multiply.")
  (hint "48 x 512."))
```

---

## Practice

```check
(choice
  (ask "Why does a program never need to know sector numbers?")
  (right "The file system hides them behind names and paths")
  (wrong "Because files are not stored in sectors"
    "They are: the card has nothing else. The file system keeps the sector numbers so programs need not.")
  (wrong "Because every file is exactly one sector"
    "Files can be any size, from a few bytes to many megabytes, so many sectors.")
  (hint "Abstraction, again."))
```

```check
(number
  (ask "A file of exactly 1,024 bytes: how many 512-byte sectors?")
  (answer 2) (from "1024 / 512")
  (wrong-if 3 "1,024 is exactly 2 x 512: no partial sector is left over.")
  (hint "1,024 / 512."))
```

So: a storage device reads and writes whole sectors of 512 bytes, and
the file system records which sectors make up each named file.

# Lecture

## Two views of a file

To a program, a file is a row of bytes with a name, such as
zeitlos.cfg.

To the card it is stored on, there are no names at all. There are only
numbered pieces.

This lecture is about the gap between those two views, and the
software that fills it.

```figure
(still
  (text 160 40 "a program sees" 'centre 'small 'bold)
  (frame 60 50 200 26 'ink 1.5)
  (text 160 68 "zeitlos.cfg" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 116 "the card sees" 'centre 'small 'bold)
    (for-range 0 8
      (lambda (i)
        (frame (+ 40 (* 30 i)) 126 30 26 'ink 1)
        (text (+ 55 (* 30 i)) 144 (fmt (+ 20 i) 0) 'centre 'small)))))
(if (>= (said) 2) (text 160 200 "what fills the gap?" 'centre 'body 'bold))
```

---

## Numbered pieces

A storage device, such as an SD card or a USB stick, keeps its data
when the power is off. Main memory does not.

Inside, it is a long row of numbered pieces, all the same size. It can
read or write only whole pieces, never part of one.

On an SD card, each piece is a sector of 512 bytes.

```figure
(still
  (for-range 0 8
    (lambda (i)
      (frame (+ 40 (* 30 i)) 80 30 30 'ink 1)
      (text (+ 55 (* 30 i)) 100 (fmt i 0) 'centre 'small)))
  (text 290 100 "..." 'right 'small))
(define k (modulo (floor (seconds)) 8))
(text 160 50 "power off: still there" 'centre 'small)
(if (>= (said) 1)
  (begin
    (rect (+ 41 (* 30 k)) 81 28 28 'grey)
    (text 160 150 "whole pieces only" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 190 "one sector = 512 bytes" 'centre 'body 'bold))
```

---

## Changing one byte

So what happens when a program changes just one byte of a file?

The card cannot write one byte. So the whole sector that holds it is
read into memory first.

The one byte is changed there, in memory.

Then the whole sector, all 512 bytes, is written back to the card.

```figure
(still
  (text 70 44 "card" 'centre 'small 'bold)
  (frame 30 54 80 40 'ink 1.5)
  (text 70 80 "sector" 'centre 'small)
  (text 250 44 "memory" 'centre 'small 'bold)
  (frame 210 54 80 40 'ink 1.5))
(if (>= (said) 1)
  (begin
    (arrow 112 66 208 66 'ink (if (= (said) 1) 3 1))
    (text 160 60 "read" 'centre 'small)
    (text 250 80 "512 bytes" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (rect 274 58 10 10 'warm)
    (frame 274 58 10 10 'ink 1)
    (text 250 130 "1 byte changed" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (arrow 208 84 112 84 'ink 3)
    (text 160 100 "write" 'centre 'small)
    (text 160 180 "read 512, write 512" 'centre 'body 'bold)))
```

---

## Whole sectors only

Because space comes in whole sectors, a file uses a whole number of
them. The last one is usually only partly full.

Take a file of 1,800 bytes. Divide by 512, and you get about 3.5.

Half a sector still takes a whole one, so round up: 4 sectors. That is
2,048 bytes of space, and 248 bytes of the last sector go unused.

```figure
(still
  (for-range 0 4
    (lambda (i) (frame (+ 36 (* 61.44 i)) 90 61.44 30 'ink 1.5)))
  (text 160 76 "4 sectors" 'centre 'small))
(if (>= (said) 1)
  (begin
    (rect 37 91 214 28 'grey)
    (text 160 150 "1,800 / 512 = about 3.5" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (frame 252 86 32 38 'warm 2)
    (text 268 140 "248" 'centre 'small 'bold)
    (text 160 180 "round up: 4 sectors" 'centre 'body 'bold)
    (text 160 204 "2,048 bytes of space" 'centre 'small)))
```

---

## The usual slip

The usual slip is to divide and round down. 1,800 divided by 512 is
about 3.5, so people answer 3.

But 3 sectors hold only 1,536 bytes. The last 264 bytes of the file
would have nowhere to go.

Only when a size is an exact number of sectors is nothing left over.
A file of exactly 1,536 bytes fills 3 sectors to the brim.

```figure
(text 160 50 "3.5: round down to 3?" 'centre 'body)
(line 70 45 250 45 'bad 2)
(if (>= (said) 1)
  (begin
    (text 160 92 "3 x 512 = 1,536" 'centre 'body)
    (text 160 116 "264 bytes left without a home" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (for-range 0 3
      (lambda (i)
        (rect (+ 70 (* 60 i)) 150 60 26 'grey)
        (frame (+ 70 (* 60 i)) 150 60 26 'ink 1.5)))
    (text 160 204 "1,536 bytes: exactly 3" 'centre 'small 'bold)))
```

---

## What the file system keeps

The card knows only numbered sectors. The file system is the software
that turns them into named files.

It records which sectors belong to each file, and in what order. A
file's sectors need not even sit side by side.

It records which sectors are free, so a new file knows where it can
go.

And it keeps each file's name, size and date, and the folders they are
in.

```figure
(still (text 160 40 "the file system's records" 'centre 'small 'bold))
(if (>= (said) 1) (text 50 76 "notes.txt: 20, 21, 25" 'left 'body))
(if (>= (said) 2) (text 50 106 "free: 22, 23, 24" 'left 'body))
(if (>= (said) 3) (text 50 136 "names, sizes, dates" 'left 'body))
(define hi (cond ((>= (said) 2) '(22 23 24)) ((>= (said) 1) '(20 21 25)) (else '())))
(define (has l x) (if (pair? l) (if (= (car l) x) #t (has (cdr l) x)) #f))
(for-range 0 8
  (lambda (i)
    (if (has hi (+ 20 i)) (rect (+ 41 (* 30 i)) 161 28 24 'grey))
    (frame (+ 40 (* 30 i)) 160 30 26 'ink 1)
    (text (+ 55 (* 30 i)) 204 (fmt (+ 20 i) 0) 'centre 'small)))
```

---

## Hidden numbers

So a program asks for the bytes of a file by its name, such as
/sys/zeitlos.cfg. It never sees a sector number.

The file system looks up which sectors hold that file, reads them, and
hands back the bytes in order.

This is abstraction again: each level hides the details of the one
below. You saw the same idea with drivers.

```figure
(still (sy2-stack 80 40 160 36 '("program" "file system" "SD card") -1))
(text 160 172 "asks for /sys/zeitlos.cfg" 'centre 'small)
(if (>= (said) 1) (sy2-box 80 76 160 36 "file system" #t))
(if (>= (said) 2) (text 160 205 "each level hides the one below" 'centre 'small 'bold))
```

---

## Slow and far

Reading a sector from the SD card is slow next to reading memory. The
Zeitlos docs estimate about half a millisecond for one 512-byte sector.

That is roughly 48 clock cycles for every byte, on a CPU running at 48
megahertz.

So programs read big pieces at a time, not one byte at a time. And the
parts of a program that start as zeros are not stored in its file:
there is no sense reading zeros slowly from a card.

```figure
(define ph (/ (modulo (seconds) 3) 3))
(still
  (text 160 44 "one sector from the card" 'centre 'small 'bold)
  (frame 40 56 240 16 'ink 1))
(rect 41 57 (* 238 ph) 14 'grey)
(text 160 96 "about 0.5 milliseconds" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 130 "about 48 cycles a byte, at 48 MHz" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 170 "read big pieces" 'centre 'body 'bold)
    (text 160 196 "do not store zeros" 'centre 'small)))
```

```sources
(source "Zeitlos docs: filesystem.md, The cap; Performance")
```

---

## In short

A storage device is a row of numbered sectors. On an SD card each is
512 bytes, and only whole sectors are read or written.

A file takes a whole number of sectors, rounded up.

The file system records which sectors make up each named file, and
which are free, so programs never see sector numbers.

Next, the practice: counting sectors.

```figure
(still
  (for-range 0 8
    (lambda (i)
      (frame (+ 40 (* 30 i)) 60 30 30 'ink 1)
      (text (+ 55 (* 30 i)) 80 (fmt i 0) 'centre 'small))))
(text 160 44 "512 bytes each" 'centre 'small)
(if (>= (said) 1) (text 160 130 "round up" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 170 "names are the file system's job" 'centre 'small))
```
