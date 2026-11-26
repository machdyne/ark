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
