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

# Lecture

## Which byte first?

In the last lesson, lw and sw moved whole words between registers and
memory. A word is 32 bits: four bytes.

But each address names just one byte. So a word takes four addresses in
a row.

That raises a question nobody can answer by thinking alone. Which of
the four bytes goes at the first address? The answer is a rule, and
every machine has to pick one.

```figure
(still
  (for-range 0 4
    (lambda (i)
      (let ((x (+ 60 (* 52 i))))
        (frame x 110 48 36 'ink 1.5)
        (text (+ x 24) 166 (fmt (+ 100 i) 0) 'centre 'small)))))
(text 160 50 "a word: 32 bits = 4 bytes" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 190 "one address, one byte" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 84 134 "?" 'centre 'big 'bold)
    (text 160 90 "which byte goes here first?" 'centre 'small)
    (arrow 84 94 84 106 'ink 1.5)))
```

---

## Little end first

RISC-V's rule: the least significant byte goes at the lowest address.
This order is called little-endian: the little end comes first.

Take the word 0x1234_5678. Split it into bytes: 12, 34, 56 and 78. The
least significant byte is 78, the last two hex digits.

Store it at address 100. Then 78 goes at 100, 56 at 101, 34 at 102,
and 12, the most significant byte, at 103.

In address order, the bytes look backwards: 78 56 34 12. Nothing is
lost. It is only a rule about where each byte goes.

```figure
(define wb '("12" "34" "56" "78"))
(still
  (text 160 36 "0x1234_5678" 'centre 'big 'bold)
  (for-range 0 4
    (lambda (i)
      (let ((x (+ 60 (* 52 i))))
        (frame x 130 48 36 'ink 1.5)
        (text (+ x 24) 184 (fmt (+ 100 i) 0) 'centre 'small)))))
(if (>= (said) 1)
  (begin
    (for-range 0 4
      (lambda (i)
        (frame (+ 80 (* 40 i)) 50 36 26 'ink 1)
        (text (+ 98 (* 40 i)) 68 (list-ref wb i) 'centre 'body)))
    (text 98 90 "most" 'centre 'tiny)
    (text 218 90 "least" 'centre 'tiny)))
(if (>= (said) 2)
  (for-range 0 4
    (lambda (i)
      (arrow (+ 98 (* 40 i)) 94 (+ 84 (* 52 (- 3 i))) 128 'ink 1)
      (text (+ 84 (* 52 (- 3 i))) 154 (list-ref wb i) 'centre 'body 'bold))))
(if (>= (said) 3) (text 160 210 "in address order: 78 56 34 12" 'centre 'small 'bold))
```

---

## Reading a word back

Now go the other way. Memory holds 41 at address 300, 42 at 301, 43
at 302 and 44 at 303. What word does lw read from 300?

The byte at the lowest address, 300, is the least significant one. It
is 41.

The byte at the highest address, 303, is the most significant one. It
is 44.

Write the word the usual way, most significant first: 0x4443_4241.

```figure
(define mb '("41" "42" "43" "44"))
(still
  (for-range 0 4
    (lambda (i)
      (let ((x (+ 60 (* 52 i))))
        (frame x 50 48 36 'ink 1.5)
        (text (+ x 24) 74 (list-ref mb i) 'centre 'body 'bold)
        (text (+ x 24) 104 (fmt (+ 300 i) 0) 'centre 'small)))))
(if (>= (said) 1)
  (begin
    (frame 58 48 52 40 'warm 2)
    (text 84 126 "least" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (frame 214 48 52 40 'warm 2)
    (text 240 126 "most" 'centre 'small)))
(if (>= (said) 3) (text 160 175 "0x4443_4241" 'centre 'big 'bold))
```

---

## Big end first

Some processors use the other order. Big-endian puts the most
significant byte at the lowest address.

That is the order you write the number in: 12, 34, 56, 78. It looks
more natural on paper.

Both orders work. What matters is that everyone who handles the data
agrees on one.

```figure
(define (row y bs)
  (for-range 0 4
    (lambda (i)
      (let ((x (+ 90 (* 52 i))))
        (frame x y 48 32 'ink 1.5)
        (text (+ x 24) (+ y 22) (list-ref bs i) 'centre 'body 'bold)))))
(still
  (for-range 0 4
    (lambda (i) (text (+ 114 (* 52 i)) 36 (fmt (+ 100 i) 0) 'centre 'small)))
  (text 80 70 "little" 'right 'small)
  (row 50 '("78" "56" "34" "12")))
(if (>= (said) 0)
  (begin
    (text 80 140 "big" 'right 'small)
    (row 120 '("12" "34" "56" "78"))))
(if (>= (said) 1) (text 160 185 "big-endian: as you write it" 'centre 'small))
(if (>= (said) 2) (text 160 208 "either works, if all agree" 'centre 'small 'bold))
```

---

## A story about eggs

The names come from a story. In Gulliver's Travels, written by
Jonathan Swift in 1726, two peoples quarrel, and even go to war, over
which end of a boiled egg to break: the big end or the little end.

In 1980, the computer scientist Danny Cohen borrowed the names for
byte order. His point was the same as Swift's: either end will do, but
people must agree.

```figure
(define (egg cx cy)
  (let loop ((k 16) (acc '()))
    (if (< k 0) acc
        (let ((a (/ (* 2 pi k) 16)))
          (loop (- k 1)
                (cons (+ cx (* 24 (sin a) (- 1 (* 0.12 (cos a)))))
                      (cons (- cy (* 32 (cos a))) acc)))))))
(still
  (path (egg 90 100) 'ink 1.5)
  (path (egg 230 100) 'ink 1.5)
  (path '(78 78 84 72 90 78 96 72 102 78) 'ink 1.5)
  (path '(212 122 219 128 226 122 233 128 240 122 247 128) 'ink 1.5)
  (text 90 156 "little end" 'centre 'small)
  (text 230 156 "big end" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 186 "Danny Cohen, 1980" 'centre 'small 'bold)
    (text 160 206 "either end, if all agree" 'centre 'small)))
```

---

## When the orders meet

The trouble starts when data moves between the two kinds. Say a
big-endian machine sends the number 1 as four bytes, in address
order: 00, 00, 00, 01.

A RISC-V computer stores them in the same order, and reads them as one
word. It takes the first byte as the least significant.

So it reads 0x0100_0000: more than sixteen million, instead of 1.
Before using such data, a program must swap the bytes.

```figure
(define bs '("00" "00" "00" "01"))
(still
  (text 160 36 "sent: the number 1, big-endian" 'centre 'small 'bold)
  (for-range 0 4
    (lambda (i)
      (let ((x (+ 60 (* 52 i))))
        (frame x 50 48 30 'ink 1.5)
        (text (+ x 24) 71 (list-ref bs i) 'centre 'body)
        (text (+ x 24) 96 (string-append "+" (fmt i 0)) 'centre 'tiny)))))
(if (>= (said) 1)
  (begin
    (frame 214 48 52 34 'warm 2)
    (text 240 120 "top byte" 'centre 'small)
    (text 84 120 "bottom byte" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 160 "0x0100_0000 = 16,777,216" 'centre 'body 'bold)
    (text 160 190 "swap the bytes first" 'centre 'small)))
```

---

## Text stays in order

Text is different. Each character is a byte of its own. So the text
ABCD sits in memory in order: A at 500, B at 501, and so on, on either
kind of machine.

Byte order matters only when several bytes together make one number.

```figure
(still
  (for-range 0 4
    (lambda (i)
      (let ((x (+ 60 (* 52 i))))
        (frame x 60 48 36 'ink 1.5)
        (text (+ x 24) 84 (substring "ABCD" i (+ i 1)) 'centre 'big 'bold)
        (text (+ x 24) 116 (fmt (+ 500 i) 0) 'centre 'small)))))
(text 160 150 "one character, one byte" 'centre 'small)
(if (>= (said) 1) (text 160 185 "order matters for numbers of 2 or 4 bytes" 'centre 'small 'bold))
```

---

## A small number, any size

Little-endian makes one thing easy. Store the number 65 as a word at
address 300. In hex, 65 is 0x41, so the bytes are 41, 00, 00 and 00,
and the 41 sits at 300 itself.

Now read just one byte from 300, with lb. You get 0x41: 65, the same
number.

So a word's address is also the address of its smallest byte. A small
number reads the same whether you take one byte, two bytes or a word.

```figure
(define mb '("41" "00" "00" "00"))
(still
  (for-range 0 4
    (lambda (i)
      (let ((x (+ 60 (* 52 i))))
        (frame x 50 48 36 'ink 1.5)
        (text (+ x 24) 74 (list-ref mb i) 'centre 'body 'bold)
        (text (+ x 24) 104 (fmt (+ 300 i) 0) 'centre 'small))))
  (text 160 34 "65 = 0x0000_0041 as a word" 'centre 'small))
(if (>= (said) 1)
  (begin
    (frame 56 46 56 44 'warm 3)
    (text 160 140 "lb from 300: 0x41 = 65" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 175 "1 byte, 2 bytes, 4 bytes: all 65" 'centre 'small)
    (text 160 200 "same address for all three" 'centre 'small)))
```

---

## The usual slips

A common slip is to reverse the hex digits instead of the bytes. The
word 0x1234_5678 is not stored as 87 65 43 21.

A byte is two hex digits, and it stays whole. Only the order of the
four bytes changes: 78, 56, 34, 12.

And when you look at memory one byte after another, remember that
every word there shows up little end first.

```figure
(still (text 160 40 "0x1234_5678 at 100" 'centre 'body 'bold))
(text 160 76 "87 65 43 21?" 'centre 'body)
(line 100 71 220 71 'bad 2)
(if (>= (said) 1)
  (begin
    (text 160 116 "78 56 34 12" 'centre 'big 'bold)
    (text 160 140 "each byte stays whole" 'centre 'small)))
(if (>= (said) 2) (text 160 190 "a memory list: each word little end first" 'centre 'small))
```

---

## In short

A word is four bytes at four addresses in a row.

RISC-V is little-endian: the least significant byte goes at the lowest
address. Big-endian machines do the opposite.

When data moves between the two, numbers must have their bytes
swapped. Text, a byte per character, stays as it is.

Next, the practice: placing and reading the bytes of a word.

```figure
(define big (= 1 (modulo (floor (/ (seconds) 2.5)) 2)))
(define bs (if big '("12" "34" "56" "78") '("78" "56" "34" "12")))
(text 160 40 "the word 0x1234_5678" 'centre 'body 'bold)
(for-range 0 4
  (lambda (i)
    (let ((x (+ 60 (* 52 i))))
      (frame x 70 48 36 'ink 1.5)
      (text (+ x 24) 94 (list-ref bs i) 'centre 'body 'bold)
      (text (+ x 24) 124 (fmt (+ 100 i) 0) 'centre 'small))))
(text 160 160 (if big "big-endian" "little-endian: RISC-V") 'centre 'body 'bold)
(if (>= (said) 2) (text 160 200 "numbers: swap; text: as is" 'centre 'small))
```

```sources
(source "Jonathan Swift, Gulliver's Travels (1726), part 1, chapter 4")
(source "Danny Cohen, On Holy Wars and a Plea for Peace, IEN 137 (1980)")
```
