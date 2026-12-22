# Finding a pixel

```lesson
(objective "Find the byte and the bit of a pixel in the framebuffer.")
(standards "3A-DA-09")
(minutes 25)
```

To light the pixel at column x and row y, a program must find its byte
in the framebuffer and the bit inside that byte. Columns and rows both
count from 0 at the top left.

- The row starts y x 80 bytes into the framebuffer.
- Within the row, 8 pixels share each byte, so the pixel is in byte
  x / 8 of the row, dropping any remainder.
- The remainder, x mod 8 (what is left over after dividing by 8), is
  the bit within that byte.

```sources
(source "Zeitlos source, sw/common/zgfx.c: z_fb_set_pixel() (bit index y * 640 + x)")
```

```check
(number
  (ask "Pixel x = 20 is in which byte of its row, counting from 0?")
  (answer 2) (from "(20 - 4) / 8")
  (wrong-if 20 "That is the pixel's column. 8 pixels share a byte, so divide by 8.")
  (wrong-if 3 "20 / 8 is 2.5, and the remainder is dropped: byte 2 holds pixels 16 to 23.")
  (hint "Bytes hold pixels 0-7, 8-15, 16-23 ..."))
```

---

## Which bit?

In Zeitlos, the leftmost of a byte's 8 pixels is its least significant
bit, bit 0. That is the opposite of how the bits are written, so take
care: the pixel at x mod 8 = 0 is bit 0, worth 1.

Move the sliders to pick a pixel.

```figure
(define x (slider 'x 0 639 100 "x" 1))
(define y (slider 'y 0 479 50 "y" 1))
(define b (modulo x 8))
(define off (+ (* y 80) (floor (/ x 8))))
(text 160 30 (string-append "pixel (" (fmt x 0) ", " (fmt y 0) ")") 'centre 'body 'bold)
(for-range 0 8 (lambda (i)
  (let ((bx (+ 40 (* 30 i))))
    (if (= i b) (rect bx 60 30 30 'ink))
    (frame bx 60 30 30 'ink 1)
    (text (+ bx 15) 106 (string-append "bit " (fmt i 0)) 'centre 'tiny))))
(text 40 52 "left" 'left 'tiny)
(text 280 52 "right" 'right 'tiny)
(text 160 140 (string-append "bytes in: " (fmt (* y 80) 0) " + " (fmt (floor (/ x 8)) 0) " = " (fmt off 0)) 'centre 'small)
(text 160 160 (string-append "address 0x" (sy1-hex (+ 536870912 off) 8)) 'centre 'small 'bold)
(text 160 185 (string-append "bit " (fmt b 0) ", worth " (fmt (expt 2 b) 0)) 'centre 'small 'bold)
(caption "8 pixels of one byte, left to right.")
```

```sources
(source "docs/gpu_blitter.md (framebuffer words put the leftmost pixel in the least significant bit)")
```

```check
(number
  (ask "Pixel x = 13 is in byte 1 of its row. Which bit is it?")
  (answer 5) (from "13 - 8")
  (wrong-if 2 "That counts from the left the other way round. In Zeitlos the leftmost pixel of the byte is bit 0, so x = 13 is bit 13 mod 8 = 5.")
  (hint "13 mod 8."))
```

---

## A worked example

```example
(example
  (problem "Find the byte and bit of the pixel at x = 100, y = 50.")
  (step "The row starts 50 x 80 = 4,000 bytes in.")
  (step "100 / 8 = 12, remainder 4: byte 12 of the row, bit 4.")
  (step "4,000 + 12 = 4,012, which is 0xFAC.")
  (answer "The byte at 0x2000_0FAC, bit 4."))
```

```check
(number
  (ask "The pixel at x = 17, y = 2 is how many bytes after the start of the framebuffer?")
  (answer 162) (from "2 * 80 + (17 - 1) / 8")
  (wrong-if 1297 "That counts pixels, 2 x 640 + 17. Count bytes: 80 to a row, 8 pixels to a byte.")
  (wrong-if 177 "That adds x itself, 160 + 17. Within the row, 17 / 8 = 2 bytes, with the remainder dropped.")
  (hint "2 x 80, plus 17 / 8 with the remainder dropped."))
```

---

## Lighting one pixel

To light one pixel without changing the other 7 in its byte, a program
reads the byte, sets just that bit with OR, and stores it back. For bit
1, it ORs with 0000 0010, which is 0x02.

```check
(text
  (ask "To light pixel x = 9, y = 0, a program ORs the byte at 0x2000_0001 with which number? Answer in hex.")
  (accept "0x02") (accept "02") (accept "2") (accept "0x2")
  (wrong-if "0x40" "That would be bit 6 counted from the left. In Zeitlos the leftmost pixel is bit 0, so x = 9 is bit 1, worth 2.")
  (wrong-if "0x09" "9 is the column. 9 mod 8 = 1, so it is bit 1, worth 2.")
  (hint "9 mod 8 = 1. Bit 1 is worth 2."))
```

---

## Practice

```check
(number
  (ask "Which bit of its byte is the pixel at x = 639, the rightmost column?")
  (answer 7) (from "639 - 79 * 8")
  (wrong-if 0 "The rightmost of a byte's 8 pixels is bit 7. Bit 0 is the leftmost.")
  (hint "639 mod 8."))
```

So: a pixel's byte is y x 80 + x / 8 into the framebuffer, and its bit
is x mod 8, with bit 0 the leftmost.

# Lecture

## Down to one bit

In the last lesson, you found the byte that holds a pixel: the start of
its row, plus the byte along the row.

But at 1 bit per pixel, that byte holds eight pixels side by side. To
light just one of them, you need to know which bit is yours.

```figure
(still
  (frame 40 40 240 60 'ink 1.5)
  (text 160 30 "a row of the screen" 'centre 'tiny))
(define k (modulo (floor (/ (seconds) 1.2)) 8))
(frame 120 50 80 40 'warm 2.5)
(if (= (said) 0) (text 160 130 "its byte: found" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (for-range 0 8
      (lambda (i)
        (if (= i k) (rect (+ 40 (* 30 i)) 120 30 30 'ink))
        (frame (+ 40 (* 30 i)) 120 30 30 'ink 1)))
    (line 120 90 40 120 'grey 1)
    (line 200 90 280 120 'grey 1)
    (text 160 185 "8 pixels: which bit?" 'centre 'body 'bold)))
```

---

## The leftmost pixel is bit 0

In Zeitlos, the leftmost of a byte's eight pixels is bit 0, the least
significant bit. The next pixel to the right is bit 1, and the
rightmost is bit 7.

That is the opposite of how you write a byte, with bit 0 on the right.
So the byte 0x01 lights the leftmost pixel, not the rightmost.

And 0x0F, with its four low bits set, lights the left four pixels.

```figure
(define v (cond ((>= (said) 2) 15) ((>= (said) 1) 1) (else 0)))
(still
  (text 40 50 "left" 'left 'tiny)
  (text 280 50 "right" 'right 'tiny)
  (for-range 0 8
    (lambda (i)
      (text (+ 55 (* 30 i)) 106 (string-append "bit " (fmt i 0)) 'centre 'tiny))))
(for-range 0 8
  (lambda (i)
    (if (= 1 (sy1-bit v i)) (rect (+ 40 (* 30 i)) 60 30 30 'ink))
    (frame (+ 40 (* 30 i)) 60 30 30 'ink 1)))
(if (>= (said) 1)
  (begin
    (text 160 150 (string-append "0x0" (sy1-hex v 1) " = " (sy1-bin v 8)) 'centre 'body 'bold)
    (text 160 172 "written with bit 7 first" 'centre 'small)))
(if (>= (said) 2) (text 160 205 "low bits: left pixels" 'centre 'small 'bold))
```

---

## Byte and bit from x

Here is the rule for column x. Divide x by 8 and drop the remainder:
that is the byte along the row. The remainder, x mod 8, is the bit.

Take x equal to 13. 13 divided by 8 is 1, with 5 left over. So the
pixel is in byte 1 of the row, at bit 5.

Check it by counting. Byte 0 holds pixels 0 to 7. Byte 1 holds 8 to
15, and 13 is the sixth of those: bit 5.

```figure
(still
  (for-range 0 16
    (lambda (i) (frame (+ 32 (* 16 i)) 70 16 24 'ink 1)))
  (frame 32 68 128 28 'ink 2.5)
  (frame 160 68 128 28 'ink 2.5)
  (text 96 60 "byte 0" 'centre 'small)
  (text 224 60 "byte 1" 'centre 'small)
  (text 40 112 "0" 'centre 'tiny)
  (text 168 112 "8" 'centre 'tiny)
  (text 280 112 "15" 'centre 'tiny))
(if (>= (said) 1)
  (begin
    (rect 241 71 14 22 'ink)
    (text 248 112 "13" 'centre 'tiny)
    (text 160 150 "13 / 8 = 1, 5 left over" 'centre 'body)
    (text 160 175 "byte 1, bit 5" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 205 "8, 9, 10, 11, 12, 13: the sixth" 'centre 'small))
```

---

## Dividing by 8 in binary

There is a neat shortcut, because 8 is two to the three. Write x in
binary. The lowest three bits are the remainder, and the bits above
them are the quotient.

Take x equal to 100, which is 0110 0100. The lowest three bits, one
zero zero, make 4: the bit. The bits above them make 12: the byte.

Dropping three bits is sliding right three places, halving three
times. So a program can find both numbers with a slide and an AND,
without dividing at all.

```figure
(still (text 160 40 "x = 100" 'centre 'body 'bold))
(sy1-bits 28 70 8 (if (>= (said) 1) 100 0) 32 #t)
(if (>= (said) 1)
  (begin
    (frame 25 66 167 40 'warm 2)
    (frame 193 66 99 40 'warm 2)
    (text 108 130 "01100 = 12: byte" 'centre 'small 'bold)
    (text 243 130 "100 = 4: bit" 'centre 'small 'bold)))
(if (= (said) 0) (text 160 130 "8 = 2 x 2 x 2" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 170 "slide right 3: the byte" 'centre 'small)
    (text 160 192 "AND with 0000 0111: the bit" 'centre 'small)))
```

---

## A pixel, slowly

Now a whole pixel: x equals 100, in row 50.

The rows before it are 50 rows of 80 bytes: 4,000 bytes.

Along the row, 100 divided by 8 is 12, with 4 left over. So it is
byte 12 of the row, and bit 4.

So the byte is 4,000 plus 12, which is 4,012 bytes in. In hex that is
0xFAC, so the address is 0x2000_0FAC. The pixel is its bit 4, which
is worth 16.

```figure
(still (text 160 40 "x = 100, y = 50" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 76 "rows before: 50 x 80 = 4,000" 'centre 'small))
(if (>= (said) 2) (text 160 102 "100 / 8 = 12, 4 left over" 'centre 'small))
(if (>= (said) 3)
  (begin
    (text 160 132 "4,000 + 12 = 4,012 = 0xFAC" 'centre 'small)
    (text 160 168 "0x2000_0FAC" 'centre 'big 'bold)
    (text 160 196 "bit 4, worth 16" 'centre 'body 'bold)))
```

---

## Every pixel in a line

There is another way to see all this. Number every pixel of the screen
in reading order: along row 0, then along row 1, and so on.

The pixel at column x of row y is number y times 640, plus x. Each
pixel is one bit, so its byte is that number divided by 8, and its bit
is the remainder.

For x equal to 100 and y equal to 50, the number is 32,100. Divided by
8, that is 4,012, with 4 left over: the same answer. Zeitlos's own
drawing code counts pixels this way.

```figure
(define n (modulo (floor (* 3 (seconds))) 24))
(still
  (frame 60 40 200 60 'ink 1.5)
  (for-range 1 3 (lambda (r) (line 60 (+ 40 (* 20 r)) 260 (+ 40 (* 20 r)) 'grey 1))))
(rect (+ 61 (* 25 (modulo n 8))) (+ 41 (* 20 (floor (/ n 8)))) 23 18 'grey)
(if (= (said) 0) (text 160 125 "reading order: row 0, row 1, ..." 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 125 "pixel number = y x 640 + x" 'centre 'body 'bold)
    (text 160 150 "byte = number / 8   bit = the rest" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 180 "50 x 640 + 100 = 32,100" 'centre 'small)
    (text 160 202 "32,100 / 8 = 4,012, 4 left over" 'centre 'small 'bold)))
```

---

## Lighting one pixel

Now light the pixel. Storing a whole byte would set all eight pixels,
and wipe out the other seven.

So the program reads the byte, ORs it with a number that has only its
bit set, and stores it back. OR turns that one bit on, and leaves the
rest as they were.

Say the pixel is at x equal to 9, in row 0. That is byte 1, bit 1, so
the number is 0000 0010: 0x02. If the byte held 0x81, then it holds
0x83 afterwards.

```figure
(still (text 160 34 "read, OR, store" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (sy1-bits 30 50 8 129 26 #f)
    (text 250 68 "0x81" 'left 'tiny)
    (sy1-bits 30 84 8 2 26 #f)
    (text 250 102 "OR 0x02" 'left 'tiny)
    (line 30 116 244 116 'ink 1.5)))
(if (>= (said) 2)
  (begin
    (sy1-bits 30 122 8 131 26 #f)
    (text 250 140 "0x83" 'left 'tiny 'bold)
    (text 160 175 "x = 9: byte 1, bit 1" 'centre 'small)
    (text 160 198 "the other 7 bits unchanged" 'centre 'small 'bold)))
```

---

## Darkening one pixel

To darken one pixel, do the opposite. AND the byte with a number that
has every bit set except yours.

For bit 1, that number is 1111 1101: 0xFD. And 0x83 AND 0xFD is 0x81.
Bit 1 is now 0, and the other seven pixels have not changed.

```figure
(still (text 160 34 "read, AND, store" 'centre 'body 'bold))
(sy1-bits 30 50 8 131 26 #f)
(text 250 68 "0x83" 'left 'tiny)
(if (>= (said) 1)
  (begin
    (sy1-bits 30 84 8 253 26 #f)
    (text 250 102 "AND 0xFD" 'left 'tiny)
    (line 30 116 244 116 'ink 1.5)
    (sy1-bits 30 122 8 129 26 #f)
    (text 250 140 "0x81" 'left 'tiny 'bold)
    (text 160 185 "bit 1 off, the rest kept" 'centre 'small 'bold)))
```

---

## The usual slips

A common slip is to count the bits from the left, the way they are
written. For x equal to 9, that gives bit 6 and the number 0x40: the
wrong pixel.

Another is the right edge. The rightmost column, x equal to 639, is
at 639 mod 8: bit 7, not bit 0.

And do not skip the read. A plain store of 0x02 would light your
pixel, but darken the other seven.

```figure
(text 160 44 "x = 9: 0x40?" 'centre 'body)
(line 100 40 220 40 'bad 2)
(text 160 68 "9 mod 8 = 1: bit 1, 0x02" 'centre 'small 'bold)
(if (>= (said) 1) (text 160 110 "x = 639: 639 mod 8 = 7, bit 7" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (text 160 150 "store 0x02 alone?" 'centre 'small)
    (line 100 146 220 146 'bad 2)
    (text 160 175 "read, OR, store" 'centre 'body 'bold)))
```

---

## In short

A pixel's byte is its row times 80, plus x divided by 8. Its bit is x
mod 8.

In Zeitlos, bit 0 is the leftmost pixel of the byte.

To light a pixel, OR its bit in. To darken it, AND with every other bit.
Either way, read the byte first and store it back.

Next, the practice: bytes, bits and masks.

```figure
(define x (list-ref '(13 100 9 639) (modulo (floor (/ (seconds) 2.5)) 4)))
(define b (modulo x 8))
(text 160 40 (string-append "x = " (fmt x 0)) 'centre 'body 'bold)
(for-range 0 8
  (lambda (i)
    (if (= i b) (rect (+ 40 (* 30 i)) 60 30 30 'ink))
    (frame (+ 40 (* 30 i)) 60 30 30 'ink 1)))
(text 160 120 (string-append "byte " (fmt (floor (/ x 8)) 0) " of the row, bit " (fmt b 0)) 'centre 'small 'bold)
(if (>= (said) 1) (text 160 155 "bit 0: the leftmost pixel" 'centre 'small))
(if (>= (said) 2) (text 160 185 "light: OR    darken: AND" 'centre 'body))
```

```sources
(source "docs/gpu_blitter.md (the leftmost pixel in the least significant bit)")
(source "Zeitlos source, sw/common/zgfx.c: z_fb_set_pixel() (bit index y * 640 + x)")
```
