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
