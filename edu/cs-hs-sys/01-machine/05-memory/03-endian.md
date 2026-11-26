# Bytes in a word

```lesson
(objective "Place the 4 bytes of a word in memory, little-endian.")
(standards "3A-DA-10")
(minutes 20)
(keywords "little-endian" "big-endian")
```

A 32-bit word takes 4 bytes, at 4 addresses in a row. Which byte goes
first? RISC-V puts the least significant byte at the lowest address.
This order is **little-endian**: the little end comes first.

So the word 0x1234_5678 stored at address 100 puts 0x78 at 100, 0x56
at 101, 0x34 at 102 and 0x12 at 103.

```figure
(define big (toggle 'big "Big-endian"))
(define bs (if big '("12" "34" "56" "78") '("78" "56" "34" "12")))
(text 160 40 "the word 0x1234_5678" 'centre 'body 'bold)
(for-range 0 4 (lambda (i)
  (let ((x (+ 60 (* 52 i))))
    (frame x 80 48 36 'ink 1.5)
    (text (+ x 24) 104 (list-ref bs i) 'centre 'body 'bold)
    (text (+ x 24) 134 (fmt (+ 100 i) 0) 'centre 'small))))
(text 160 160 "address" 'centre 'small)
(text 160 190 (if big "big-endian: the big end first" "little-endian: the little end first (RISC-V)") 'centre 'small 'bold)
(caption "Tick the box to see the other order.")
```

```sources
(source "Timeless Computing (docs/tc.md), The Computer: Memory and Addresses")
(source "The RISC-V Instruction Set Manual, Volume I: Unprivileged ISA (RISC-V International), RV32I: Load and Store Instructions (little-endian)")
```

```check
(text
  (ask "RISC-V stores the word 0xAABB_CCDD at address 200. Which byte is at address 200? Answer in hex.")
  (accept "DD") (accept "0xDD")
  (wrong-if "AA" "AA is the most significant byte. Little-endian puts the least significant byte first.")
  (hint "The little end, the last two hex digits, comes first."))
```

---

## The other order

Some processors use the other order, **big-endian**: the most
significant byte at the lowest address, the way you write the number.
Data moved between the two kinds must have its bytes swapped, or the
numbers come out wrong.

```check
(choice
  (ask "A big-endian machine sends the 4 bytes of 0x0000_0001 in address order to a RISC-V computer, which reads them as one word. What does RISC-V read?")
  (right "0x0100_0000, a very large number")
  (wrong "0x0000_0001, the same number"
    "The big-endian machine sent 00 00 00 01. RISC-V takes the first byte as the least significant, so it reads 0x0100_0000.")
  (wrong "0x1000_0000"
    "The bytes stay whole when they are swapped: 01 becomes the top byte, giving 0x0100_0000.")
  (hint "The bytes arrive as 00, 00, 00, 01. Which is least significant for RISC-V?"))
```

---

## Reading a word from bytes

```example
(example
  (problem "Memory holds 0x41 at 300, 0x42 at 301, 0x43 at 302 and 0x44 at 303. What word does lw read from 300?")
  (step "The byte at the lowest address, 300, is the least significant: 0x41.")
  (step "The byte at 303 is the most significant: 0x44.")
  (step "Written most significant first: 44 43 42 41.")
  (answer "0x4443_4241."))
```

```check
(text
  (ask "Memory holds 0x01 at 40, 0x02 at 41, 0x00 at 42 and 0x00 at 43. What word does a RISC-V lw read from 40? Answer in hex.")
  (accept "0x00000201") (accept "0x0000_0201") (accept "0x201") (accept "201") (accept "00000201")
  (wrong-if "0x01020000" "That reads the bytes in address order, big-endian. RISC-V takes the byte at 40 as the least significant.")
  (hint "The byte at 43 is the top, the byte at 40 the bottom."))
```

---

## Same bytes, same text

Text in memory is a row of bytes, one character each, so it reads the
same on both kinds of machine. Endianness matters only when several
bytes together make one number.

```check
(choice
  (ask "The text ABCD is stored as 4 bytes from address 500. In what order are the characters in memory on a RISC-V computer?")
  (right "A at 500, B at 501, C at 502, D at 503")
  (wrong "D at 500, C at 501, B at 502, A at 503"
    "Little-endian only reorders the bytes of one number. Each character is a byte of its own, so the text stays in order.")
  (hint "Is a character one byte or several?"))
```

So: RISC-V is little-endian, with the least significant byte of a word
at the lowest address.
