# From a key to the screen

```lesson
(objective "Follow a key press through the whole machine to a letter on the screen.")
(standards "3A-CS-02")
(minutes 25)
(keywords "scan code")
```

This lesson puts the whole part together. You press the A key, and a
moment later an A appears on the screen. Every part of the machine
from this course takes part.

A keyboard does not send letters. It sends a **scan code**: a number
that says which key was pressed or released. The computer turns it
into a character using the keyboard layout, so the same key can give Z
with one layout and Y with another.

```sources
(source "Timeless Computing (docs/tc.md), Talking to the World: Keyboards and Mice")
```

```check
(choice
  (ask "Why does a keyboard send a scan code rather than the letter itself?")
  (right "The letter depends on the layout, which the computer applies")
  (wrong "Letters take more bits than scan codes"
    "Both are small numbers. The point is that the key's meaning depends on the layout and on keys such as Shift.")
  (wrong "Keyboards cannot send numbers"
    "A scan code is a number. What the keyboard does not know is which letter the computer's layout gives that key.")
  (hint "The same key can be Z or Y."))
```

---

## 1. The key calls for attention

Your keyboard is a USB device. When its report arrives, the USB
circuit raises its IRQ line. The CPU finishes the instruction it is
on, saves the PC, and jumps to address 0x10, where the interrupt
handling starts.

Then the scan code is read, with load instructions, from the USB
circuit's device registers in region C of the memory map.

```sources
(source "Zeitlos source, rtl/sysctl.v: cpu_irq[5], cpu_irq[6] (USB); PROGADDR_IRQ 0x0000_0010")
(source "docs/usb_host.md (0xc000_0000 register map)")
```

```check
(choice
  (ask "How does the CPU find out that a key was pressed, without polling?")
  (right "The USB circuit raises an interrupt")
  (wrong "It reads the framebuffer to see if anything changed"
    "The framebuffer holds the picture, not key presses. The keyboard's circuit calls the CPU with an interrupt.")
  (wrong "The keyboard writes the letter into main memory itself"
    "The keyboard sends a scan code to the USB circuit, which calls the CPU. The CPU then reads the code.")
  (hint "This is what IRQ lines are for."))
```

---

## 2. From scan code to character

A program uses the layout to turn the scan code into a character code:
for the A key with no Shift, the small letter a, ASCII 97, or with
Shift the capital A, 65.

```check
(number
  (ask "With Shift held, the A key gives the capital A. What is its ASCII code?")
  (answer 65)
  (wrong-if 97 "97 is the small a. The capital is 32 less.")
  (hint "Capital A is 0x41."))
```

---

## 3. Drawing the letter

To show the letter, its shape, a small grid of pixels from the font,
is copied into the framebuffer at the place where the text goes. The
blitter can do the copy, with the font in glyph memory at 0x3000_0000;
or the CPU can do it with stores.

Each row of the letter goes into a different row of the framebuffer,
80 bytes apart.

```sources
(source "docs/zsys.md (0x3000_0000: glyph memory, the font the blitter's glyph mode draws from)")
(source "docs/gpu_blitter.md")
```

```check
(number
  (ask "A letter 8 pixels wide and 16 rows tall is drawn at x = 0, y = 0. How many bytes of the framebuffer change?")
  (answer 16) (from "16 * 8 / 8")
  (wrong-if 128 "That counts pixels. At 1 bit per pixel, each row of 8 pixels is 1 byte.")
  (wrong-if 1 "Each of the 16 rows of the letter is in a different row of the framebuffer, so 16 bytes change.")
  (hint "One byte for each of the 16 rows."))
```

---

## 4. Onto the screen

The video circuit reads the framebuffer every frame. The next time the
raster reaches those rows, the letter's pixels go out on the video
signal, and you see A.

```figure
(define s (slider 's 0 4 0 "Stage" 1))
(define names '("keyboard" "USB circuit" "CPU and handler" "framebuffer" "video, screen"))
(define notes '("scan code" "IRQ" "loads, stores" "0x2000_0000" "every frame"))
(for-range 0 5 (lambda (i)
  (let ((y (+ 14 (* 42 i))))
    (if (= i s) (rect 30 y 170 30 'warm) (rect 30 y 170 30 'paper))
    (frame 30 y 170 30 'ink 1.5)
    (rect 42 (+ y 7) 146 16 'paper)
    (text 115 (+ y 20) (list-ref names i) 'centre 'small 'bold)
    (text 208 (+ y 20) (list-ref notes i) 'left 'tiny)
    (if (< i 4) (arrow 115 (+ y 30) 115 (+ y 42) 'ink 1.5)))))
(caption "From a key press to a lit letter.")
```

```check
(choice
  (ask "The letter's bytes are stored in the framebuffer just after the raster passed those rows. When does the A appear?")
  (right "On the next frame, within about 16.7 milliseconds")
  (wrong "Never, because it missed the raster"
    "The video circuit reads the framebuffer again every frame. The letter shows when the raster next reaches those rows.")
  (wrong "Only when the next key is pressed"
    "The screen is redrawn 60 times a second, whether keys are pressed or not.")
  (hint "How often is the framebuffer read?"))
```

---

## Practice

```check
(choice
  (ask "Which of these steps uses memory-mapped I/O?")
  (right "Loading the scan code from the USB circuit's registers")
  (wrong "The keyboard sending its report over the USB cable"
    "That happens outside the CPU, on a cable. Memory-mapped I/O is the CPU reaching a device through addresses.")
  (wrong "The raster sweeping across the screen"
    "The video circuit reads VRAM itself. Memory-mapped I/O is the CPU loading from or storing to a device's address.")
  (hint "Where does the CPU use an address to reach a device?"))
```

So: a key press becomes a scan code, an interrupt, a character, a
letter's pixels in the framebuffer, and finally lit pixels on the next
frame. Part 2 shows the programs that do each step.
