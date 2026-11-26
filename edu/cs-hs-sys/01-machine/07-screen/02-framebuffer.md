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
