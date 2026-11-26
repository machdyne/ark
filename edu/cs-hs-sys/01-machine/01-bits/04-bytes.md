# Bytes and words

```lesson
(objective "Say what a byte, a nibble and a word hold, and read sizes in KB and MB.")
(standards "3A-DA-09")
(minutes 20)
(keywords "byte" "nibble" "word (of bits)" "kilobyte" "megabyte")
```

Computers handle bits in groups of fixed sizes. A group of 8 bits is a
**byte**. Its 8 bits make 256 patterns, so a byte holds a number from
0 to 255. Half a byte, 4 bits, is a **nibble**.

```sources
(source "Timeless Computing (docs/tc.md), Information: Bytes and Words")
```

```check
(number
  (ask "What is the largest number a byte can hold?")
  (answer 255) (from "2^8 - 1")
  (wrong-if 256 "A byte has 256 patterns, but the first one is 0. So they are the numbers 0 to 255.")
  (wrong-if 8 "8 is the number of bits in a byte. The largest number has all 8 bits set to 1.")
  (hint "All 8 bits are 1: 128 + 64 + 32 + 16 + 8 + 4 + 2 + 1."))
```

---

## Words

A processor works best with one size of group, its **word**. The
processors in Zeitlos computers have 32-bit words. Small, simple
processors use 8 or 16 bits.

| Bits | Patterns | Numbers |
|---|---|---|
| 8 | 256 | 0 to 255 |
| 16 | 65,536 | 0 to 65,535 |
| 32 | 4,294,967,296 | 0 to about 4.29 billion |

```sources
(source "Timeless Computing (docs/tc.md), Information: Bytes and Words")
```

```check
(number
  (ask "How many bytes are there in one 32-bit word?")
  (answer 4) (from "32 / 8")
  (wrong-if 32 "32 is the number of bits. Each byte is 8 of them.")
  (wrong-if 8 "8 is the number of bits in one byte. Divide the 32 bits into groups of 8.")
  (hint "A byte is 8 bits."))
```

---

## Kilobytes and megabytes

Sizes are counted in bytes with prefixes. Memory comes in powers of 2,
so a **kilobyte** (KB) of memory means 1,024 bytes, which is $2^10$. A
**megabyte** (MB) of memory means 1,024 KB, which is 1,048,576 bytes.

Makers of storage and the international standards use 1,000 and
1,000,000 instead; the standards call 1,024 bytes a KiB (kibibyte).
The two meanings differ by only about 2% for KB, so people often mix
them up. In this course, KB and MB mean the powers of 2.

```sources
(source "Timeless Computing (docs/tc.md), Information: Units of Size")
```

```check
(number
  (ask "How many bytes are in 8 KB of memory?")
  (answer 8192) (from "8 * 1024")
  (wrong-if 8000 "That uses 1,000 bytes for each KB. For memory, a KB is 1,024 bytes.")
  (hint "8 x 1,024."))
```

---

## Bits or bytes?

A lowercase b means bits and a capital B means bytes. A link of 8
Mbit/s, 8 million bits each second, moves at most 1 million bytes each
second, because each byte is 8 bits.

```check
(choice
  (ask "A memory chip holds 64 Kbit. How much is that in bytes?")
  (right "8 KB" (true "64 / 8 = 8"))
  (wrong "64 KB"
    "Kbit means kilobits, not kilobytes. Each byte is 8 bits, so divide by 8.")
  (wrong "512 KB" (false "64 / 8 = 512")
    "That multiplies by 8. Bytes are bigger than bits, so there are fewer of them: divide by 8.")
  (hint "8 bits make 1 byte."))
```

---

## Practice

```check
(number
  (ask "How many different numbers can a 16-bit word hold?")
  (answer 65536) (from "2^16")
  (wrong-if 65535 "65,535 is the largest of them. Counting 0, there are 65,536.")
  (wrong-if 32 "That is 16 x 2. Each bit doubles the count: 2 to the power 16.")
  (hint "16 bits make 2 to the power 16 patterns."))
```

---

```check
(number
  (ask "Many Zeitlos boards have 32 MB of main memory. How many KB is that?")
  (answer 32768) (from "32 * 1024")
  (wrong-if 32000 "That uses 1,000 KB for each MB. For memory, 1 MB is 1,024 KB.")
  (hint "32 x 1,024."))
```

So: a byte is 8 bits, a word is the size the processor works in (32
bits here), and a KB of memory is 1,024 bytes.
