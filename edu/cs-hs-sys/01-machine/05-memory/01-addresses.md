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
