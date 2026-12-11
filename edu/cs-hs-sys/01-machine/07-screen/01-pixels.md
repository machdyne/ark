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

# Lecture

## A grid of dots

Look very closely at a screen, with a magnifying glass if you have
one. The picture is not smooth. It is a grid of tiny dots.

Each dot is a pixel. To show a curve or a face, the screen cannot draw
it smoothly. The computer keeps the grid, one number for each pixel.

With few pixels, a disc looks like a blocky staircase. With more, the
steps get smaller, and the eye sees a smooth circle.

```figure
(define n (if (>= (said) 2) (* 4 (+ 1 (modulo (floor (/ (seconds) 1.5)) 4))) 16))
(define s (/ 160 n))
(for-range 0 n (lambda (j)
  (for-range 0 n (lambda (i)
    (let* ((cx (- (+ i 0.5) (/ n 2))) (cy (- (+ j 0.5) (/ n 2)))
           (on (< (+ (* cx cx) (* cy cy)) (* 0.16 n n))))
      (if on (rect (+ 80 (* i s)) (+ 20 (* j s)) s s 'ink)))))))
(frame 80 20 160 160 'ink 1)
(if (>= (said) 1)
  (for-range 0 n (lambda (i) (line (+ 80 (* i s)) 20 (+ 80 (* i s)) 180 'grey 1))))
(text 160 205 (string-append (fmt n 0) " x " (fmt n 0) " pixels") 'centre 'small 'bold)
```

---

## Resolution

The number of pixels across and down is the screen's resolution.

640 by 480 means 640 pixels in each row, and 480 rows.

To count them all, multiply, do not add. 480 rows of 640 is 307,200
pixels. Adding the two, 1,120, counts only one row and one column.

```figure
(still
  (frame 40 40 240 180 'ink 1.5))
(if (>= (said) 1)
  (begin
    (arrow 40 30 280 30 'ink 1)
    (text 160 24 "640 across" 'centre 'small)
    (arrow 30 40 30 220 'ink 1)
    (text 26 134 "480" 'right 'tiny)))
(define r (floor (* 12 (modulo (seconds) 15))))
(if (>= (said) 2)
  (begin
    (rect 41 41 238 (min 178 r) 'grey)
    (text 160 135 "640 x 480 = 307,200" 'centre 'body 'bold)))
```

---

## Bits per pixel

Each pixel is a number, and the number gives its color. How many
colors it can show depends on its bits per pixel.

You know the rule. With 1 bit, a pixel is one of 2 colors: black or
white. With 4 bits, 16 colors. With 8 bits, 256.

With 24 bits, about 16.7 million. Those 24 bits are 8 for red, 8 for
green and 8 for blue, each from 0 to 255, mixed like light.

```figure
(text 70 40 "bits" 'centre 'small 'bold)
(text 210 40 "colors" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 70 70 "1" 'centre 'body) (text 210 70 "2" 'centre 'body)
    (rect 260 58 14 14 'ink) (frame 278 58 14 14 'ink 1)
    (text 70 100 "4" 'centre 'body) (text 210 100 "16" 'centre 'body)
    (text 70 130 "8" 'centre 'body) (text 210 130 "256" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (text 70 160 "24" 'centre 'body 'bold)
    (text 210 160 "16.7 million" 'centre 'body 'bold)
    (sy1-bits 130 190 3 7 20 '("R" "G" "B"))
    (text 160 232 "8 bits each: 0 to 255" 'centre 'small)))
```

---

## How much memory

Now put the two together. The memory a picture needs is the width,
times the height, times the bits per pixel. That is in bits.

Divide by 8, because there are 8 bits in a byte, and you have bytes.

Here is the first example. 640 by 480 at 1 bit per pixel is 307,200
bits. Divided by 8, that is 38,400 bytes, about 37 and a half
kilobytes.

```figure
(text 160 50 "width x height x bits per pixel" 'centre 'small 'bold)
(text 160 72 "= bits" 'centre 'small)
(if (>= (said) 1) (text 160 100 "bits / 8 = bytes" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 160 145 "640 x 480 x 1 = 307,200 bits" 'centre 'small)
    (text 160 170 "307,200 / 8 = 38,400 bytes" 'centre 'body 'bold)
    (text 160 195 "about 37.5 KB" 'centre 'small)))
```

---

## The usual slips

Two slips are common. The first is forgetting to divide by 8. Then the
answer is in bits, and eight times too big.

The second is forgetting the bits per pixel. At 1 bit per pixel it
makes no difference, which is why people forget it. At 24 bits, it
makes the picture twenty-four times as big.

A quick check: the bytes should be the pixels, times the bits per
pixel, over 8. At 8 bits per pixel, bytes and pixels are equal.

```figure
(text 160 50 "bits, not bytes: 8 times too big" 'centre 'small)
(line 40 46 280 46 'bad 1)
(if (>= (said) 1)
  (begin
    (text 160 90 "forgot bits per pixel" 'centre 'small)
    (line 80 86 240 86 'bad 1)
    (rect 40 110 10 20 'ink)
    (rect 60 110 240 20 'grey)
    (frame 60 110 240 20 'ink 1)
    (text 45 146 "1" 'centre 'tiny)
    (text 180 146 "24 bits per pixel" 'centre 'tiny)))
(if (>= (said) 2) (text 160 200 "8 bits per pixel: 1 byte each" 'centre 'body 'bold))
```

---

## An example, slowly

Take a small picture, 320 by 240, at 8 bits per pixel. How many bytes?

First the pixels: 320 times 240 is 76,800.

Then the bits: 76,800 times 8 is 614,400 bits.

Divide by 8: 76,800 bytes. One byte for each pixel, just as the quick
check said.

```figure
(text 160 40 "320 x 240, 8 bits per pixel" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 80 "320 x 240 = 76,800 pixels" 'centre 'body))
(if (>= (said) 2) (text 160 115 "x 8 = 614,400 bits" 'centre 'body))
(if (>= (said) 3)
  (begin
    (text 160 150 "/ 8 = 76,800 bytes" 'centre 'big 'bold)
    (text 160 185 "one byte per pixel" 'centre 'small)))
```

---

## Why small machines use few colors

Color costs. A 24-bit picture needs 24 times the memory of a 1-bit
picture of the same size.

And the cost repeats. The video circuit reads the whole picture from
memory each time it shows it on the screen, many times every second.
Twenty-four times the bytes means twenty-four times the reading.

On a small computer, that decides what is possible. So Zeitlos's
desktop uses 1 bit per pixel, and some boards add color on top.

```figure
(define (bar y label w)
  (text 20 (- y 4) label 'left 'small)
  (rect 20 y w 16 'grey)
  (frame 20 y w 16 'ink 1))
(bar 50 "1 bit per pixel" 11)
(if (>= (said) 0) (bar 100 "24 bits per pixel: 24 times" 264))
(define ph (/ (modulo (seconds) 1) 1))
(if (>= (said) 1)
  (begin
    (rect (+ 20 (* 254 ph)) 103 8 10 'warm)
    (text 160 150 "read again and again" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "Zeitlos desktop: 1 bit per pixel" 'centre 'body 'bold))
```

---

## In short

A picture is a grid of pixels. The resolution says how many across and
down.

Each pixel is a number. With n bits per pixel, it can show two to the
n colors.

A picture needs width times height times bits per pixel, divided by 8,
bytes.

Next, the practice: working out pictures' sizes.

```figure
(define n 12)
(define s (/ 120 n))
(for-range 0 n (lambda (j)
  (for-range 0 n (lambda (i)
    (let* ((cx (- (+ i 0.5) (/ n 2))) (cy (- (+ j 0.5) (/ n 2)))
           (on (< (+ (* cx cx) (* cy cy)) (* 0.16 n n))))
      (if on (rect (+ 100 (* i s)) (+ 10 (* j s)) s s 'ink)))))))
(frame 100 10 120 120 'ink 1)
(if (>= (said) 1) (text 160 160 "n bits: 2 to the n colors" 'centre 'small))
(if (>= (said) 2) (text 160 195 "w x h x bits per pixel / 8" 'centre 'body 'bold))
```
