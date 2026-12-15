# Multiplying as resizing

```lesson
(objective "Explain multiplying as scaling: 3 x 4 stretches 4 to 3 times its size, and (1/2) x 4 shrinks 4 to half its size.")
(standards "5.NF.B.5a")
(minutes 20)
(keywords "scaling")
```

Multiplying can resize a number. $3 * 4$ is 4 stretched to 3 times its
size: 12.

$(1/2) * 4$ is 4 shrunk to half its size: 2.

Seeing a product as resizing is called **scaling**: one factor is
resized by the other factor.

```figure
(define i (choice 'f '("1/2" "1" "2" "3") "Factor"))
(define f (list-ref '(0.5 1 2 3) i))
(m5p3-scale 190 12 1 1 4 f "4"
  (string-append (list-ref '("1/2" "1" "2" "3") i) " x 4 = " (fmt (* f 4) 0)))
```

```check
(number
  (ask "Scaling 5 by 3 stretches it to 3 times its size. What is" (math "3 * 5") "?")
  (answer 15) (from "3 * 5")
  (wrong-if 8 "Stretching to 3 times the size is 5 + 5 + 5, not 5 + 3.")
  (hint "3 times 5."))
```

---

## Shrinking

A fraction less than 1 shrinks a number greater than 0.

- $(1/2) * 4 = 2$: half the size.
- $(1/4) * 8 = 2$: a fourth of the size.
- $(3/4) * 8 = 6$: three fourths of the size.

```check
(number
  (ask "Scaling 10 by" (math "1/2") "shrinks it to half its size. What is" (math "(1/2) * 10") "?")
  (answer 5) (from "(1/2) * 10")
  (wrong-if 20 "That stretches 10 to 2 times its size. Half of 10 is smaller: 5.")
  (wrong-if 9.5 "Scaling by 1/2 is not taking away 1/2. It is half the size.")
  (hint "Half of 10."))
```

---

## The scaling factor

In a scaling, one factor does the resizing. It tells how big the
product is next to the other factor.

- 2: twice as big.
- $1/3$: a third as big.
- 1: the same size.

```check
(choice
  (ask "A photo is 6 inches wide. It is scaled by" (math "2/3") ". How does the new width compare with 6 inches?")
  (right "It is smaller: 2/3 of 6 inches, which is 4 inches" (true "(2/3) * 6 = 4"))
  (wrong "It is bigger, since multiplying makes numbers bigger"
    "Multiplying by a number less than 1 shrinks. 2/3 of 6 is 4, less than 6.")
  (wrong "It is 6 + 2/3 inches"
    "Scaling multiplies, it does not add. (2/3) x 6 = 4.")
  (hint "Is 2/3 more or less than 1?"))
```

---

## Worked example

```example
(example
  (problem "Describe 4 x 3 and (1/3) x 3 as scaling.")
  (step "4 x 3 stretches 3 to 4 times its size: 12.")
  (step "(1/3) x 3 shrinks 3 to a third of its size: 1.")
  (answer "4 stretches, 1/3 shrinks."))
```

```example
(example
  (problem "A ribbon is 8 feet long. It is scaled by 3/4. How long is it now?")
  (step "3/4 is less than 1, so the ribbon shrinks.")
  (step (number (ask "(3/4) x 8 = ? feet") (answer 6) (from "(3/4) * 8")
    (wrong-if 10.6666666667 "That is 8 x 4/3, which stretches. 3/4 of 8 is 6.")))
  (answer "The ribbon is 6 feet long."))
```

---

## Practice

```check
(choice
  (ask "Which product shrinks 9?")
  (right "(1/3) x 9" (true "(1/3) * 9 < 9"))
  (wrong "3 x 9"
    "3 stretches 9 to 3 times its size: 27.")
  (wrong "1 x 9"
    "1 keeps 9 the same size.")
  (hint "Which factor is less than 1?"))
```

```check
(number
  (ask "A drawing is 5 centimeters tall. It is scaled by 4. How tall is it now, in centimeters?")
  (answer 20) (unit "centimeters") (from "4 * 5")
  (wrong-if 9 "Scaling by 4 means 4 times as tall, not 4 more.")
  (hint "4 times 5."))
```

---

```check
(number
  (ask "A drawing is 12 centimeters tall. It is scaled by" (math "1/4") ". How tall is it now, in centimeters?")
  (answer 3) (unit "centimeters") (from "(1/4) * 12")
  (wrong-if 48 "That stretches to 4 times. Scaling by 1/4 shrinks to a fourth: 12 ÷ 4.")
  (hint "A fourth of 12."))
```

```check
(choice
  (ask "What does scaling 7 by 1 do?")
  (right "It keeps 7 the same size" (true "1 * 7 = 7"))
  (wrong "It stretches 7 a little"
    "1 x 7 = 7. Scaling by 1 leaves the size as it is.")
  (wrong "It shrinks 7 a little"
    "1 x 7 = 7. Neither bigger nor smaller.")
  (hint "1 x 7 = ?"))
```

Scaling sees multiplying as resizing: for a number greater than 0, a
factor greater than 1 stretches it, and a fraction less than 1 shrinks
it.

# Lecture

## Bigger and smaller

On a phone, you can make a photo bigger or smaller.

Spread two fingers apart, and it stretches. Pinch them together, and it
shrinks.

The photo keeps its shape. Only its size changes. Multiplying can do
the same thing to a number.

```figure
(define s (+ 1 (* 0.4 (sin (/ (* 2 pi (seconds)) 4)))))
(define (px u) (+ 160 (* s u)))
(define (py v) (+ 110 (* s v)))
(frame (px -50) (py -35) (* 100 s) (* 70 s) 'ink 2)
(poly (list (px -40) (py 30) (px -10) (py -10) (px 20) (py 30)) 'grey)
(circle (px 25) (py -15) (* 9 s) 'warm)
(if (>= (said) 1) (text 160 205 "stretch: bigger   pinch: smaller" 'centre 'small))
(if (>= (said) 2) (text 160 226 "the same shape, a new size" 'centre 'small 'bold))
```

---

## Stretching

Here is the number four, as a bar on a number line.

Three times four stretches the four to three times its size.

The new bar reaches twelve. Three times four is twelve.

```figure
(number-line 30 290 190 0 12 1 1)
(rect 30 156 (- (nl-x 4) 30) 16 'cool)
(frame 30 156 (- (nl-x 4) 30) 16 'ink 1)
(text 30 151 "4" 'left 'small)
(define v (if (>= (said) 2) 12 (lerp 4 12 (clamp (/ (modulo (seconds) 3) 1.5) 0 1))))
(if (>= (said) 1)
  (begin
    (rect 30 110 (- (nl-x v) 30) 16 'warm)
    (frame 30 110 (- (nl-x v) 30) 16 'ink 1)
    (text 30 105 "3 x 4" 'left 'small)))
(if (>= (said) 2) (text 160 50 "3 x 4 = 12" 'centre 'big 'bold))
```

---

## Shrinking

Now multiply four by one half.

One half times four shrinks the four to half its size.

The new bar reaches two. Half of four is two. This time, multiplying
made the number smaller!

```figure
(number-line 30 290 190 0 8 1 1)
(rect 30 156 (- (nl-x 4) 30) 16 'cool)
(frame 30 156 (- (nl-x 4) 30) 16 'ink 1)
(text 30 151 "4" 'left 'small)
(define v (if (>= (said) 2) 2 (lerp 4 2 (clamp (/ (modulo (seconds) 3) 1.5) 0 1))))
(if (>= (said) 1)
  (begin
    (rect 30 110 (- (nl-x v) 30) 16 'warm)
    (frame 30 110 (- (nl-x v) 30) 16 'ink 1)
    (text 30 105 "1/2 x 4" 'left 'small)))
(if (>= (said) 2) (text 160 50 "1/2 x 4 = 2" 'centre 'big 'bold))
```

---

## The scaling factor

When you see a product as resizing, it is called scaling. One factor
does the resizing. We call it the scaling factor.

A factor more than one stretches. A factor less than one shrinks.

A factor of exactly one keeps the size the same.

Watch the four change as the factor changes.

```figure
(define names '("1/2" "1" "2" "3"))
(define k (floor (/ (seconds) 1.5)))
(define i
  (cond ((>= (said) 3) (modulo k 4))
        ((= (said) 2) 1)
        ((= (said) 1) (if (even? k) 3 0))
        (else 2)))
(define f (list-ref '(0.5 1 2 3) i))
(m5p3-scale 190 12 1 1 4 f "4"
  (string-append (list-ref names i) " x 4 = " (fmt (* f 4) 0)))
(text 160 44 (cond ((> f 1) "stretches") ((< f 1) "shrinks") (else "same size")) 'centre 'big 'bold)
```

---

## A rule that breaks

You may have learned that multiplying makes numbers bigger. With whole
numbers bigger than one, it does.

But it is not always true. Multiply by a number less than one, and the
answer is smaller.

So before you multiply, look at the factor. Is it more than one, or
less?

```figure
(still
  (math 120 70 "3 * 8 = 24" 24)
  (text 240 76 "bigger" 'small))
(if (>= (said) 1)
  (begin
    (math 120 130 "(1/2) * 8 = 4" 24)
    (text 240 136 "smaller" 'small 'bold)))
(if (>= (said) 2) (text 160 196 "more than 1, or less?" 'centre 'body 'bold))
```

---

## Not adding

Scaling is not adding, and it is not taking away.

A drawing is five centimeters tall. Scaled by four, it is not nine
centimeters. It is four times as tall: twenty.

And ten scaled by one half is not nine and a half. It is half of ten,
which is five.

```figure
(still
  (line 40 180 300 180 'ink 1.5)
  (rect 60 150 30 30 'cool)
  (frame 60 150 30 30 'ink 1)
  (text 75 196 "5 cm" 'centre 'small))
(if (>= (said) 1)
  (begin
    (frame 120 126 30 54 'ink 1)
    (line 116 122 154 184 'bad 2)
    (text 135 196 "9 cm" 'centre 'small)
    (rect 180 60 30 120 'warm)
    (frame 180 60 30 120 'ink 1)
    (text 195 196 "20 cm" 'centre 'small)
    (text 250 120 "4 times" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 226 "1/2 x 10 = 5, not 9 1/2" 'centre 'small 'bold))
```

---

## One more, slowly

A ribbon is eight feet long. It is scaled by three fourths. How long is
it now?

First, look at the factor. Three fourths is less than one, so the ribbon
will shrink.

Three fourths of eight: cut eight into four parts of two. Take three
parts. That is six.

The ribbon is now six feet long. Six is less than eight, so it did
shrink.

```figure
(if (>= (said) 2)
  (m5p3-scale 190 8 1 1 8 0.75 "8 feet" "3/4 x 8 = 6")
  (begin
    (number-line 30 290 190 0 8 1 1)
    (rect 30 156 260 16 'cool)
    (frame 30 156 260 16 'ink 1)
    (text 30 151 "8 feet" 'left 'small)))
(if (= (said) 1) (text 160 60 "3/4 is less than 1: it shrinks" 'centre 'body))
(if (>= (said) 3) (text 160 50 "6 feet: shorter" 'centre 'big 'bold))
```

---

## Scaling around you

A toy car is a small copy of a real car. Every length is scaled by the
same small factor, so it keeps its shape.

A map shrinks a whole town to fit on one page.

And a picture of an ant in a science book may be scaled up, so you can
see its legs.

```figure
(define (car x y s)
  (rect x (- y (* 20 s)) (* 90 s) (* 20 s) 'grey)
  (rect (+ x (* 20 s)) (- y (* 36 s)) (* 45 s) (* 16 s) 'grey)
  (circle (+ x (* 20 s)) y (* 9 s) 'ink)
  (circle (+ x (* 70 s)) y (* 9 s) 'ink))
(still
  (car 30 110 1.3)
  (car 220 110 0.4)
  (text 88 140 "a real car" 'centre 'small)
  (text 238 140 "a toy" 'centre 'small))
(if (>= (said) 1) (text 160 182 "a map: shrinks" 'centre 'body))
(if (>= (said) 2) (text 160 210 "an ant's picture: stretches" 'centre 'body))
```

---

## In short

Multiplying can resize a number. This is called scaling.

A factor more than one stretches. A factor less than one shrinks. A
factor of one keeps the size.

Look at the factor first, and you know what will happen. Next, you will
try some yourself.

```figure
(still (text 160 50 "scaling" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 100 "more than 1: stretches" 'centre 'body)
    (text 160 126 "less than 1: shrinks" 'centre 'body)
    (text 160 152 "exactly 1: the same" 'centre 'body)))
(if (>= (said) 2) (text 160 200 "look at the factor first" 'centre 'body 'bold))
```
