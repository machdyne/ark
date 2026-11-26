# From memory to the screen

```lesson
(objective "Explain how a video circuit reads the framebuffer in step with the raster.")
(standards "3A-CS-02")
(minutes 25)
(keywords "raster" "frame (of video)" "pixel clock" "blitter")
```

A screen draws its picture as a **raster**: it sweeps along each row
of pixels from left to right, steps down row by row from top to bottom,
then goes back to the top and starts again. Each full picture is one
**frame**. The common 640 by 480 mode shows about 60 frames a second.

Watch the sweep, slowed right down.

```figure
(still
  (for-range 0 12 (lambda (j)
    (for-range 0 16 (lambda (i)
      (if (or (= i j) (= i (- 15 j)) (= j 0) (= j 11))
          (rect (+ 40 (* 15 i)) (+ 20 (* 15 j)) 15 15 'grey))
      (frame (+ 40 (* 15 i)) (+ 20 (* 15 j)) 15 15 'ink 0.5))))))
(define k (modulo (floor (* 24 (seconds))) 192))
(define i (modulo k 16))
(define j (floor (/ k 16)))
(rect (+ 40 (* 15 i)) (+ 20 (* 15 j)) 15 15 'ink)
(text 160 215 (string-append "row " (fmt j 0) ", pixel " (fmt i 0)) 'centre 'small 'bold)
(caption "One pixel at a time, row by row.")
```

```sources
(source "Timeless Computing (docs/tc.md), Talking to the World: Video")
```

```check
(choice
  (ask "In a raster, which pixel is sent right after the last pixel of row 5?")
  (right "The first pixel of row 6")
  (wrong "The first pixel of row 5 again"
    "Each row is sent once in each frame. After a row ends, the sweep steps down to the next row.")
  (wrong "The last pixel of row 6"
    "Every row is swept from left to right, so row 6 starts at its leftmost pixel.")
  (hint "Left to right, then down."))
```

---

## The pixel clock

The video signal carries one pixel per tick of the **pixel clock**.
Each line also has margins and a sync pulse that marks its end, and
each frame has extra lines with a sync pulse that marks its end. So a
640 by 480 frame takes 800 x 525 pixel times in all.

```example
(example
  (problem "How fast must the pixel clock run for 640 by 480 at 60 frames a second?")
  (step "One frame is 800 x 525 = 420,000 pixel times.")
  (step "60 frames a second: 420,000 x 60 = 25,200,000.")
  (answer "25.2 million pixels a second: about 25 MHz."))
```

```check
(number
  (ask "How many milliseconds does one frame last at 60 frames a second? Round to the nearest tenth.")
  (answer 16.7) (within 0.05) (from "1000 / 60")
  (wrong-if 60 "60 is the number of frames each second. One frame is 1/60 of a second.")
  (hint "1,000 milliseconds / 60."))
```

---

## The video circuit

In a Zeitlos computer, the video circuit is part of the FPGA's design.
It reads the framebuffer in VRAM a row at a time, into a buffer one row
long. Then it sends that row out pixel by
pixel, turning each bit into a dark or lit pixel on the signal.

The same framebuffer can go out as VGA, which sends colors as voltages
on separate wires, or as DVI and HDMI, which send the picture as fast
serial streams.

```sources
(source "docs/game_mode.md (gpu_video.v's scanline buffer holds a full 640-pixel framebuffer row)")
(source "Timeless Computing (docs/tc.md), Talking to the World: Video")
```

```check
(choice
  (ask "A program changes a byte in the framebuffer. When does the change show on the screen?")
  (right "The next time the raster reaches that row, within one frame")
  (wrong "Only after the program tells the screen to redraw"
    "The video circuit reads the framebuffer every frame by itself. The new byte is sent the next time its row comes round.")
  (wrong "At once, in the middle of the frame being drawn, no matter where the raster is"
    "The screen shows pixels only as the raster reaches them. A row the raster has passed waits for the next frame.")
  (hint "The video circuit reads the framebuffer 60 times a second."))
```

---

## The blitter

Drawing means copying many pixels: a window moved, a letter drawn from
a font. The CPU can do it a word at a time, but Zeitlos has a
**blitter**, a circuit that copies and fills rectangles of pixels by
itself, reading and writing memory without the CPU. The CPU sets it up
with a few stores to its registers at 0xD000_0000, then goes on with
other work.

```sources
(source "docs/gpu_blitter.md (BLITTER_BASE 0xD0000000)")
(source "Timeless Computing (docs/tc.md), The Computer: Direct Memory Access")
```

```check
(choice
  (ask "Why does a blitter help the CPU?")
  (right "It copies the pixels itself, so the CPU can do other work meanwhile")
  (wrong "It makes the screen show more colors"
    "The blitter only copies and fills pixels in the framebuffer. The number of colors stays the same.")
  (wrong "It replaces the framebuffer"
    "The blitter writes into the framebuffer, which the video circuit still reads.")
  (hint "Who does the copying?"))
```

---

## Practice

```check
(number
  (ask "Of the 800 x 525 pixel times in a frame, how many carry visible pixels?")
  (answer 307200) (from "640 * 480")
  (wrong-if 420000 "That is every pixel time, including the margins and sync pulses, which show nothing.")
  (hint "The visible part is 640 x 480."))
```

So: the video circuit reads the framebuffer in step with the raster, a
row at a time, one pixel per tick of the pixel clock, every frame.
