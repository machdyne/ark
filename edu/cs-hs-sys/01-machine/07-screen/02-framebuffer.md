# The framebuffer

```lesson
(objective "Say where the Zeitlos framebuffer is and how its rows are laid out.")
(standards "3A-DA-09")
(minutes 20)
(keywords "framebuffer" "VRAM")
```

A computer keeps the picture on its screen in memory: one number for
each pixel. That area of memory is the **framebuffer**. A program draws
by writing to it, and a video circuit reads it to make the picture.

In Zeitlos the framebuffer is in **VRAM**, video memory, at address
0x2000_0000 in the memory map. In the basic mode the screen is 640 by
480 pixels at 1 bit per pixel.

```sources
(source "Timeless Computing (docs/tc.md), Talking to the World: Video")
(source "docs/game_mode.md (one 640x480x1bpp surface at 0x2000_0000); docs/gpu_blitter.md, Screen Specifications")
```

```check
(choice
  (ask "A program stores a byte at 0x2000_0000. What changes?")
  (right "8 pixels at the top left of the screen")
  (wrong "Nothing on screen: it is ordinary memory"
    "This address is VRAM, the framebuffer. The video circuit shows whatever is stored there.")
  (wrong "One pixel, which gets one of 256 colors"
    "At 1 bit per pixel, a byte holds 8 pixels, each on or off.")
  (hint "1 bit per pixel: how many pixels in a byte?"))
```

---

## Lit or dark

In the Zeitlos framebuffer, a 1 bit is a lit pixel and a 0 bit a dark
one. Writing all 1s to a byte lights 8 pixels in a row.

```check
(text
  (ask "Which byte, written in hex, makes 8 pixels in a row all dark?")
  (accept "0x00") (accept "00") (accept "0")
  (wrong-if "0xFF" "0xFF is all 1s, which lights the pixels. Dark pixels are 0 bits.")
  (hint "Dark is 0."))
```

```sources
(source "docs/zcanvas.md (a 1 bit is white and a 0 bit black)")
```

---

## Rows

The framebuffer holds the rows one after another, from the top of the
screen down. Each row of 640 pixels is 640 / 8 = 80 bytes, so row 1
starts 80 bytes after row 0.

Move the slider to pick a row. The bands are the first 4 rows of the
framebuffer, 80 bytes each.

```figure
(define y (slider 'y 0 479 2 "Row" 1))
(define off (* y 80))
(for-range 0 4 (lambda (r)
  (let ((yy (+ 30 (* 30 r))))
    (if (= r y) (rect 40 yy 240 22 'warm))
    (frame 40 yy 240 22 'ink 1)
    (rect 120 (+ yy 4) 80 14 'paper)
    (text 160 (+ yy 16) (string-append "row " (fmt r 0)) 'centre 'small)
    (text 34 (+ yy 16) (string-append "+" (fmt (* r 80) 0)) 'right 'tiny))))
(text 160 165 "..." 'centre 'body)
(text 160 195 (string-append "row " (fmt y 0) " starts at 0x2000_0000 + " (fmt off 0)) 'centre 'small 'bold)
(caption "80 bytes to a row, top row first.")
```

```sources
(source "docs/gpu_blitter.md, Screen Specifications (stride: 80 bytes per line)")
```

```check
(number
  (ask "Row 10 starts how many bytes after the start of the framebuffer?")
  (answer 800) (from "10 * 80")
  (wrong-if 6400 "That counts pixels: 10 x 640. Each row is 80 bytes, because 8 pixels fit in a byte.")
  (wrong-if 880 "That is where row 11 starts, just after row 10 ends. Only rows 0 to 9 come before row 10: 10 x 80.")
  (hint "Rows 0 to 9 come first, 80 bytes each."))
```

---

## Where the framebuffer ends

The whole picture is 480 rows x 80 bytes = 38,400 bytes. So the last
byte of the framebuffer is at 0x2000_0000 + 38,399.

```check
(text
  (ask "38,399 is 0x95FF. What is the address of the framebuffer's last byte? Answer in hex.")
  (accept "0x200095FF") (accept "0x2000_95FF") (accept "200095FF") (accept "2000_95FF")
  (wrong-if "0x20009600" "That is one past the end. The first byte is at +0, so the last is at +38,399.")
  (hint "0x2000_0000 + 0x95FF."))
```

---

## Practice

```check
(number
  (ask "How many bytes of the framebuffer hold the top half of the screen, rows 0 to 239?")
  (answer 19200) (from "240 * 80")
  (wrong-if 153600 "That counts pixels in the top half. Each row is 80 bytes.")
  (hint "240 rows x 80 bytes."))
```

So: the framebuffer at 0x2000_0000 holds the screen row by row, 80
bytes to a row, a 1 bit for each lit pixel.

# Lecture

## The picture is memory

In the last lesson, a picture was a grid of pixels, with one number for
each. Those numbers have to live somewhere.

They live in memory. The area of memory that holds the picture on the
screen is called the framebuffer.

A program draws by writing numbers into it. A video circuit reads it,
over and over, and turns it into the picture you see.

```figure
(define rows '("0100010000100000" "0100010000000000" "0100010000100000" "0111110000100000"
               "0100010000100000" "0100010000100000" "0100010000100000" "0000000000000000"))
(define sy (+ 30 (* 96 (/ (modulo (seconds) 2) 2))))
(still
  (frame 64 30 192 96 'ink 1.5)
  (for-range 0 8
    (lambda (j)
      (for-range 0 16
        (lambda (i)
          (if (string=? "1" (substring (list-ref rows j) i (+ i 1)))
            (rect (+ 64 (* 12 i)) (+ 30 (* 12 j)) 12 12 'ink)))))))
(if (>= (said) 1)
  (begin
    (frame 90 150 140 30 'ink 1.5)
    (text 160 170 "framebuffer" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (line 60 sy 260 sy 'warm 2)
    (text 40 170 "write" 'centre 'small)
    (arrow 58 166 88 166 'ink 1.5)
    (text 268 210 "read by video" 'right 'small)
    (arrow 232 160 262 130 'ink 1.5)))
```

---

## Where it lives

In Zeitlos, the framebuffer is in VRAM, which means video memory. It
sits at address 0x2000_0000 in the memory map.

You have met the memory map already. Main memory starts at
0x4000_0000, and the console's device answers at 0xF000_0000. The
framebuffer has its own place too.

So drawing needs no special instruction. A store to an address in VRAM
changes the screen. In the basic mode, the screen is 640 by 480 pixels,
at 1 bit per pixel.

```figure
(define (row y addr name hi)
  (if hi (rect 150 y 140 24 'warm))
  (frame 150 y 140 24 'ink 1)
  (rect 160 (+ y 5) 120 14 'paper)
  (text 220 (+ y 17) name 'centre 'small 'bold)
  (text 144 (+ y 17) addr 'right 'small))
(row 50 "0x2000_0000" "VRAM" #t)
(if (>= (said) 1)
  (begin
    (row 90 "0x4000_0000" "main memory" #f)
    (row 130 "0xF000_0000" "devices" #f)))
(if (>= (said) 2) (text 160 200 "640 x 480, 1 bit per pixel" 'centre 'body 'bold))
```

---

## One bit, one pixel

At 1 bit per pixel, each bit is one pixel. In Zeitlos, a 1 bit is a lit
pixel and a 0 bit is a dark one.

So one byte is eight pixels side by side. Store 0xFF, eight 1s, and
eight pixels in a row light up. Store 0x00, and all eight go dark.

Any other byte gives a mix. 0xF0 has four 1s and four 0s, so four of
its pixels are lit and four are dark.

```figure
(define on (if (>= (said) 1) (= 0 (modulo (floor (/ (seconds) 1.5)) 2)) #t))
(still (text 160 40 "1 bit = 1 pixel" 'centre 'body 'bold))
(if (= (said) 0)
  (begin
    (sy1-bits 100 70 1 1 36 #f)
    (rect 103 125 30 30 'ink)
    (text 118 178 "lit" 'centre 'small)
    (sy1-bits 184 70 1 0 36 #f)
    (frame 187 125 30 30 'ink 1)
    (text 202 178 "dark" 'centre 'small)))
(if (>= (said) 1)
  (begin
    (text 160 84 (if on "0xFF" "0x00") 'centre 'big 'bold)
    (for-range 0 8
      (lambda (i)
        (if on (rect (+ 64 (* 24 i)) 110 24 24 'ink))
        (frame (+ 64 (* 24 i)) 110 24 24 'ink 1)))
    (text 160 158 (if on "8 pixels lit" "8 pixels dark") 'centre 'small)))
(if (>= (said) 2) (text 160 200 "0xF0: 4 lit, 4 dark" 'centre 'body 'bold))
```

---

## Row after row

The framebuffer holds the rows one after another, starting with the
top row of the screen.

Each row is 640 pixels. At 8 pixels a byte, that is 640 divided by 8:
80 bytes.

So row 0 starts at the very beginning. Row 1 starts 80 bytes later,
row 2 at 160, and row 3 at 240. Each row starts 80 bytes after the one
above it.

```figure
(define h (modulo (floor (/ (seconds) 1.2)) 4))
(still
  (text 160 40 "memory: one long line" 'centre 'small)
  (for-range 0 4
    (lambda (k)
      (frame (+ 30 (* 60 k)) 50 60 22 'ink 1)
      (text (+ 60 (* 60 k)) 66 (string-append "row " (fmt k 0)) 'centre 'small)
      (frame 80 (+ 100 (* 20 k)) 160 20 'ink 1)
      (text 160 (+ 115 (* 20 k)) (string-append "row " (fmt k 0)) 'centre 'small)))
  (text 284 66 "..." 'centre 'small)
  (text 160 92 "the screen: rows stacked" 'centre 'small))
(frame (+ 28 (* 60 h)) 48 64 26 'warm 2.5)
(frame 78 (+ 98 (* 20 h)) 164 24 'warm 2.5)
(if (>= (said) 1) (text 160 200 "640 / 8 = 80 bytes a row" 'centre 'body 'bold))
(if (>= (said) 2)
  (text 160 214 (string-append "row " (fmt h 0) " starts at +" (fmt (* 80 h) 0)) 'centre 'small))
```

---

## Finding a pixel

Now find the byte that holds one pixel: 100 pixels across, in row 3.

Rows 0, 1 and 2 come first, 80 bytes each. That is 240 bytes.

Along row 3, each byte holds 8 pixels. 100 divided by 8 is 12, with 4
left over. So the pixel is in byte 12 of the row.

Add them: 240 plus 12 is 252. The pixel is in the byte at 0x2000_0000
plus 252, which is 0x2000_00FC in hex.

```figure
(still (text 160 40 "pixel 100 across, row 3" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 80 "rows before it: 3 x 80 = 240" 'centre 'small))
(if (>= (said) 2) (text 160 112 "100 / 8 = 12, 4 left over" 'centre 'small))
(if (>= (said) 3)
  (begin
    (text 160 150 "240 + 12 = 252" 'centre 'body)
    (text 160 185 "0x2000_00FC" 'centre 'big 'bold)))
```

---

## The usual slips

The first slip is to count pixels instead of bytes. Row 3 does not
start 3 times 640 bytes in. A row is 640 pixels, but only 80 bytes.

The second slip is an extra row. Row 3 is the fourth row, so only three
rows come before it: rows 0, 1 and 2.

Counting from 0 makes this easy. A row's number is exactly how many
rows come before it.

```figure
(text 160 50 "3 x 640 = 1,920" 'centre 'body)
(line 90 45 230 45 'bad 2)
(text 160 74 "pixels, not bytes" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 114 "4 x 80 = 320" 'centre 'body)
    (line 100 109 220 109 'bad 2)
    (text 160 138 "one row too many" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 180 "3 x 80 = 240" 'centre 'big 'bold)
    (text 160 206 "row number = rows before it" 'centre 'small)))
```

---

## The whole screen

The whole picture is 480 rows of 80 bytes: 38,400 bytes, as the last
lesson found.

The first byte is at 0x2000_0000 plus 0. So the last one is at plus
38,399, not plus 38,400.

To clear the screen, a program could store zero in every one of those
bytes. With sw, four bytes at a time, that takes 9,600 stores.

```figure
(define f (if (>= (said) 2) (min 1 (/ (seconds) 6)) 0))
(still
  (frame 80 50 160 110 'ink 1.5))
(if (< f 1) (rect 81 (+ 51 (* 108 f)) 158 (* 108 (- 1 f)) 'grey))
(text 160 38 "480 rows x 80 bytes = 38,400" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 76 62 "+0" 'right 'small)
    (text 244 158 "+38,399" 'left 'small)))
(if (>= (said) 2)
  (text 160 195 (string-append "stores: " (fmt (floor (* 9600 f)) 0) " of 9,600") 'centre 'body 'bold))
```

---

## A helper: the blitter

While programs write the framebuffer, the video circuit keeps reading
it, from the first byte to the last, again and again. A change shows up
the next time it passes.

Writing every byte is slow work for the CPU. So Zeitlos has a helper,
the blitter: a circuit that fills and copies rectangles of the
framebuffer.

The CPU tells it where, how big, and which pattern, with a few stores
to the blitter's own device registers. The blitter does the rest.
Clearing the whole screen becomes one fill.

```figure
(define sy (+ 42 (* 76 (/ (modulo (seconds) 2) 2))))
(still
  (frame 200 40 90 80 'ink 1.5)
  (text 245 140 "screen" 'centre 'small))
(line 202 sy 288 sy 'warm 2)
(if (= (said) 0) (text 245 170 "read again and again" 'centre 'small))
(if (>= (said) 1)
  (begin
    (sy1-box 30 40 80 36 "CPU" 'grey)
    (sy1-box 30 120 80 36 "blitter" 'grey)
    (arrow 70 78 70 118 'ink 1.5)
    (arrow 112 138 198 100 'ink 1.5)))
(if (>= (said) 2)
  (begin
    (text 76 100 "a few stores" 'left 'small)
    (text 160 205 "the whole screen: one fill" 'centre 'small 'bold)))
```

```sources
(source "docs/gpu_blitter.md, Overview; Basic Usage (Clear Screen)")
```

---

## In short

The framebuffer is the memory that holds the screen. In Zeitlos it is
VRAM, at 0x2000_0000.

At 1 bit per pixel, a 1 is lit and a 0 is dark, and each byte is 8
pixels.

The rows come one after another, 80 bytes each, top row first.

Next, the practice: rows, bytes and addresses.

```figure
(define h (modulo (floor (/ (seconds) 1.2)) 4))
(still
  (text 160 40 "0x2000_0000" 'centre 'body 'bold)
  (for-range 0 4
    (lambda (k)
      (frame 80 (+ 60 (* 20 k)) 160 20 'ink 1)
      (text 160 (+ 75 (* 20 k)) (string-append "row " (fmt k 0) ": +" (fmt (* 80 k) 0)) 'centre 'small))))
(frame 78 (+ 58 (* 20 h)) 164 24 'warm 2.5)
(if (>= (said) 1) (text 160 170 "1: lit   0: dark   8 pixels a byte" 'centre 'small))
(if (>= (said) 2) (text 160 200 "80 bytes a row" 'centre 'body 'bold))
```
