# Pixels

```lesson
(objective "Work out how many bytes a picture needs from its size and bits per pixel.")
(standards "3A-DA-09")
(minutes 20)
(keywords "pixel" "resolution (of a screen)" "bits per pixel")
```

A picture on a screen is a grid of tiny dots, each one a **pixel**.
Each pixel is a number that gives its color. The number of pixels
across and down is the screen's **resolution**: 640 by 480 means 640
pixels in each row and 480 rows.

Move the slider to change how many pixels this little grid uses. Fewer
pixels give a coarser picture.

```figure
(define n (slider 'n 4 16 8 "Pixels across" 4))
(define s (/ 160 n))
(for-range 0 n (lambda (j)
  (for-range 0 n (lambda (i)
    (let* ((cx (- (+ i 0.5) (/ n 2))) (cy (- (+ j 0.5) (/ n 2)))
           (on (< (+ (* cx cx) (* cy cy)) (* 0.16 n n))))
      (if on (rect (+ 80 (* i s)) (+ 20 (* j s)) s s 'ink)))))))
(frame 80 20 160 160 'ink 1)
(text 160 205 (string-append (fmt n 0) " x " (fmt n 0) " pixels: a disc") 'centre 'small 'bold)
(caption "Each square is one pixel, on or off.")
```

```sources
(source "Timeless Computing (docs/tc.md), Information: Pictures and Sound")
```

```check
(number
  (ask "How many pixels does a 640 by 480 screen have?")
  (answer 307200) (from "640 * 480")
  (wrong-if 1120 "That adds 640 and 480. The pixels form a grid: 480 rows of 640.")
  (hint "Rows times pixels in each row."))
```

---

## Bits per pixel

How many colors a pixel can show depends on its **bits per pixel**:

| Bits per pixel | Colors |
|---|---|
| 1 | 2: black and white |
| 4 | 16 |
| 8 | 256 |
| 24 | about 16.7 million: 8 bits each of red, green and blue |

```check
(number
  (ask "How many colors can a pixel with 8 bits show?")
  (answer 256) (from "2^8")
  (wrong-if 8 "8 is the number of bits. They make 2 to the power 8 patterns, one color each.")
  (hint "8 bits make how many patterns?"))
```

---

## Memory for a picture

The memory a picture needs is width x height x bits per pixel, in
bits. Divide by 8 for bytes.

```example
(example
  (problem "How many bytes does a 640 by 480 picture need at 1 bit per pixel?")
  (step "640 x 480 = 307,200 pixels.")
  (step "At 1 bit each: 307,200 bits.")
  (step "307,200 / 8 = 38,400 bytes.")
  (answer "38,400 bytes, about 37.5 KB."))
```

```check
(number
  (ask "How many bytes does a 640 by 480 picture need at 24 bits per pixel?")
  (answer 921600) (from "640 * 480 * 24 / 8")
  (wrong-if 7372800 "That is the number of bits. Divide by 8 for bytes.")
  (wrong-if 38400 "That is the size at 1 bit per pixel. At 24 bits it is 24 times as much.")
  (hint "307,200 pixels x 3 bytes each."))
```

---

## Why small machines use few colors

The 24-bit picture needs 24 times the memory of the 1-bit one, and the
video circuit must read 24 times as much each time it shows it. On a small
computer that decides what is possible. Zeitlos's desktop uses 1 bit
per pixel, and some boards add color on top.

```sources
(source "Timeless Computing (docs/tc.md), Information: Pictures and Sound")
(source "docs/game_mode.md (one 640x480x1bpp surface at 0x2000_0000); docs/color.md")
```

```check
(number
  (ask "A board shows 800 by 600 at 1 bit per pixel. How many bytes is the picture?")
  (answer 60000) (from "800 * 600 / 8")
  (wrong-if 480000 "That is the number of pixels, and so of bits. Divide by 8.")
  (hint "800 x 600 bits, then divide by 8."))
```

---

## Practice

```check
(number
  (ask "A picture of 1280 by 720 at 1 bit per pixel: how many bytes?")
  (answer 115200) (from "1280 * 720 / 8")
  (wrong-if 921600 "That is the number of pixels, which is the number of bits here. Divide by 8.")
  (hint "1280 x 720 / 8."))
```

So: a picture is a grid of pixels, and it needs width x height x bits
per pixel, divided by 8, bytes.
