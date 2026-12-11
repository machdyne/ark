# Bits

```lesson
(objective "Say what a bit is and how many patterns n bits make.")
(standards "3A-DA-09")
(minutes 15)
(keywords "bit")
```

Everything inside a computer is stored as patterns of two states. A
wire in a computer is either high or low: it carries a high voltage or
a low one, and nothing in between counts.

A single high-or-low value is a **bit**. You write it as 1 or 0. One bit can answer one yes-or-no question: is the
key pressed, is this dot on the screen lit?

Computers use two states rather than ten because two are the easiest
to tell apart reliably, even when the voltage wobbles a little.

```sources
(source "Timeless Computing (docs/tc.md), Information: Bits")
```

```check
(choice
  (ask "How many different values can one bit hold?")
  (right "2: a 0 or a 1")
  (wrong "10: the digits 0 to 9"
    "A bit is not an ordinary digit. It has only two states, high and low, written 1 and 0.")
  (wrong "1"
    "A bit always holds one value at a time, but there are two values it can hold: 0 and 1.")
  (hint "Think of a wire: it is either high or low."))
```

---

## Two bits, three bits

With 2 bits you can make 4 patterns: 00, 01, 10 and 11. Add a third
bit and each of those 4 patterns can end in 0 or in 1, so you get 8.

Each extra bit doubles the count. So n bits make $2^n$ patterns.

Move the slider to change the number of bits.

```figure
(define n (slider 'n 1 4 2 "Bits" 1))
(define c (expt 2 n))
(for-range 0 c
  (lambda (k)
    (let ((col (modulo k 4)) (row (floor (/ k 4))))
      (text (+ 40 (* 76 col)) (+ 40 (* 28 row)) (sy1-bin k n) 'left 'body))))
(text 160 190 (string-append (fmt n 0) (if (= n 1) " bit makes " " bits make ") (fmt c 0) " patterns") 'centre 'body 'bold)
(caption "Each extra bit doubles the number of patterns.")
```

```check
(number
  (ask "How many different patterns can 3 bits make?")
  (answer 8) (from "2^3")
  (wrong-if 6 "That is 3 + 3 or 3 x 2. Each bit doubles the count: 2 x 2 x 2.")
  (wrong-if 3 "3 is the number of bits. Each one doubles the number of patterns, starting from 1.")
  (hint "Start with 1 and double it once for each bit."))
```

---

## Doubling

Each new bit doubles the patterns, so the counts grow fast:

| Bits | Patterns |
|---|---|
| 1 | 2 |
| 4 | 16 |
| 8 | 256 |
| 16 | 65,536 |

```check
(number
  (ask "How many different patterns can 5 bits make?")
  (answer 32) (from "2^5")
  (wrong-if 25 "That is 5 x 5. The rule is doubling once per bit: 2 x 2 x 2 x 2 x 2.")
  (wrong-if 10 "That is 5 x 2, which adds 2 for each bit. Each bit doubles the count instead.")
  (hint "4 bits make 16. One more bit doubles that."))
```

---

## How many bits do you need?

To give every one of a set of things its own pattern, you need enough
bits for at least that many patterns.

```example
(example
  (problem "How many bits do you need to give each of 26 letters its own pattern?")
  (step "4 bits make 16 patterns. That is too few for 26.")
  (step "5 bits make 32 patterns. That is enough.")
  (answer "5 bits."))
```

```check
(number
  (ask "A traffic light shows one of 3 states: red, yellow or green. What is the smallest number of bits that can store which state it is in?")
  (answer 2)
  (wrong-if 3 "3 bits make 8 patterns, more than you need. 2 bits make 4 patterns, which is enough for 3 states.")
  (wrong-if 1 "1 bit makes only 2 patterns, so it cannot tell 3 states apart.")
  (hint "How many patterns do 1 bit and 2 bits make?"))
```

---

```check
(choice
  (ask "A program needs a different pattern for each of 100 students. Which is the fewest bits that works?")
  (right "7 bits" (true "2^7 >= 100"))
  (wrong "6 bits" (false "2^6 >= 100")
    "6 bits make only 64 patterns, so some students would have to share one.")
  (wrong "100 bits"
    "One bit per student would work, but it wastes bits. 7 bits already make 128 patterns.")
  (wrong "10 bits"
    "10 bits make 1,024 patterns, far more than needed. Fewer bits are enough.")
  (hint "Double from 2 until you pass 100: 2, 4, 8, 16, 32, 64, 128."))
```

So: a bit is a 0 or a 1, and n bits make $2^n$ different patterns.

# Lecture

## On or off

Look at a light switch. It is on or it is off. There is no halfway
that the lamp cares about.

A computer is built from huge numbers of tiny switches, far too small
to see. Each one is on or off, just like the light.

Every word, picture and song a computer stores is made of patterns of
these two states. This lecture is about the smallest piece: the bit.

```figure
(define t (seconds))
(define on (= 1 (modulo (floor (/ t 1.5)) 2)))
(frame 40 50 40 70 'ink 1.5)
(rect 52 (if on 62 88) 16 20 'ink)
(text 60 140 (if on "on" "off") 'centre 'small 'bold)
(line 80 85 112 82 'ink 1)
(if on (circle 130 80 14 'warm))
(ring 130 80 18 'ink 1.5)
(if (>= (said) 1)
  (begin
    (for-range 0 24
      (lambda (k)
        (let ((x (+ 180 (* 20 (modulo k 6)))) (y (+ 50 (* 20 (floor (/ k 6))))))
          (if (= 0 (modulo (+ (* k 5) (floor (* 2 t))) 3))
              (rect x y 12 12 'ink)
              (frame x y 12 12 'ink 1)))))
    (text 240 145 "many tiny switches" 'centre 'tiny)))
(if (>= (said) 2) (text 160 200 "on or off: 1 or 0" 'centre 'body 'bold))
```

---

## High and low

Inside a computer, information travels along wires. At any moment, a
wire carries either a high voltage or a low one.

The voltage is never perfectly steady. It wobbles a little. So the
circuits ask only one question: is it above the middle, or below?

Above means 1. Below means 0. Nothing in between counts. That single
high-or-low value is a bit.

```figure
(define bits '(1 0 1 1 0 1))
(define t (seconds))
(define (lvl x) (if (= 1 (list-ref bits (min 5 (floor (/ (- x 40) 40))))) 80 140))
(define (pts x acc)
  (if (< x 40) acc
      (pts (- x 4) (cons x (cons (+ (lvl x) (* 5 (sin (+ (* 6 t) (/ x 7))))) acc)))))
(still
  (line 34 60 34 160 'ink 1)
  (text 30 84 "high" 'right 'tiny)
  (text 30 144 "low" 'right 'tiny))
(path (pts 280 '()) 'ink 1.5)
(if (>= (said) 1)
  (begin
    (line 40 110 280 110 'grey 1)
    (text 286 113 "mid" 'left 'tiny)))
(if (>= (said) 2)
  (for-range 0 6
    (lambda (k)
      (text (+ 60 (* 40 k)) 190 (fmt (list-ref bits k) 0) 'centre 'body 'bold))))
(if (>= (said) 2) (text 160 222 "above: 1   below: 0" 'centre 'small))
```

---

## Why only two?

Why only two states? People count in tens. Why not let a wire carry
ten different levels?

Squeeze ten levels onto one wire and they sit close together. A small
wobble can push a 4 up until it looks like a 5, and the computer reads
the wrong number.

With two levels, they sit far apart. The same wobble is nowhere near
enough to turn a 0 into a 1.

That is the trade. Each wire says less, but it says it reliably, with
almost no chance of a mistake.

```figure
(define w (* 9 (sin (* 4 (seconds)))))
(still
  (text 85 30 "ten levels" 'centre 'small 'bold)
  (text 235 30 "two levels" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (for-range 0 10
      (lambda (k)
        (line 50 (+ 50 (* 14 k)) 120 (+ 50 (* 14 k)) 'grey 1)
        (text 44 (+ 53 (* 14 k)) (fmt (- 9 k) 0) 'right 'tiny)))
    (circle 85 (+ 120 w) 4 'warm)
    (text 85 200 (string-append "reads: " (fmt (- 9 (floor (+ 0.5 (/ (+ 70 w) 14)))) 0)) 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (line 200 70 270 70 'grey 1)
    (line 200 170 270 170 'grey 1)
    (text 194 73 "1" 'right 'tiny)
    (text 194 173 "0" 'right 'tiny)
    (circle 235 (+ 170 w) 4 'warm)
    (text 235 200 "reads: 0" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 228 "less per wire, but reliable" 'centre 'small))
```

---

## One question

One bit can answer exactly one yes-or-no question.

Is this key pressed? A 1 means yes, and a 0 means no.

Is this dot on the screen lit? Again, one bit is enough.

But most questions have more than two answers. For those, you put bits
side by side.

```figure
(define p (modulo (floor (seconds)) 2))
(define q (modulo (floor (/ (seconds) 1.3)) 2))
(if (>= (said) 1)
  (begin
    (frame 50 (+ 40 (* 5 p)) 50 36 'ink 1.5)
    (text 75 (+ 63 (* 5 p)) "A" 'centre 'body 'bold)
    (text 75 100 "key pressed?" 'centre 'tiny)
    (sy1-bits 200 44 1 p 28 #f)))
(if (>= (said) 2)
  (begin
    (if (= q 1) (rect 61 136 28 28 'ink))
    (frame 60 135 30 30 'ink 1)
    (text 75 182 "dot lit?" 'centre 'tiny)
    (sy1-bits 200 136 1 q 28 #f)))
(if (= (said) 0) (text 160 120 "one bit: yes or no" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 222 "more answers: more bits" 'centre 'small 'bold))
```

---

## Two bits

Take two bits. The first can be 0 or 1. So can the second.

That gives four patterns: 0 0, 0 1, 1 0 and 1 1. No more, and no fewer.

Four patterns can name four things: north, east, south and west, for
example.

```figure
(define names '("north" "east" "south" "west"))
(if (= (said) 0)
  (begin
    (sy1-bits 120 90 2 2 30 #f)
    (text 150 150 "0 or 1, and 0 or 1" 'centre 'small)))
(if (>= (said) 1)
  (for-range 0 4
    (lambda (k)
      (sy1-bits 100 (+ 36 (* 40 k)) 2 k 30 #f)
      (if (>= (said) 2)
        (text 180 (+ 56 (* 40 k)) (list-ref names k) 'left 'body)))))
```

---

## Each bit doubles

Now add a third bit. Here is the trick. Write the four two-bit
patterns down twice.

Put a 0 in front of the first copy, and a 1 in front of the second.
Every pattern is new, and none is missed. That makes eight.

Add a fourth bit and the same trick turns eight into sixteen. Each
extra bit doubles the count.

```figure
(text 60 30 "2 bits" 'centre 'small 'bold)
(for-range 0 4
  (lambda (k) (text 60 (+ 60 (* 20 k)) (sy1-bin k 2) 'centre 'body)))
(arrow 100 100 150 100 'ink 1.5)
(text 210 30 (if (>= (said) 1) "3 bits" "two copies") 'centre 'small 'bold)
(for-range 0 8
  (lambda (k)
    (text 210 (+ 50 (* 18 k) (if (> k 3) 8 0))
          (if (>= (said) 1) (sy1-bin k 3) (sy1-bin (modulo k 4) 2))
          'centre 'body)))
(if (>= (said) 2) (text 160 220 "4 bits: 16 patterns" 'centre 'body 'bold))
```

---

## Two to the n

So the rule is: start at 1, and double once for each bit. n bits make
$2^n$ patterns.

```say
(say "So the rule is: start at one, and double once for each bit. n bits make two to the power n patterns.")
```

Doubling grows fast. 4 bits make 16 patterns. 8 bits make 256. 16
bits make 65,536.

32 bits make more than four billion. A few more wires buy an enormous
number of patterns.

```figure
(define rows '(("1" "2") ("4" "16") ("8" "256") ("16" "65,536") ("32" "over 4 billion")))
(still
  (math 160 40 "2^n" 26))
(if (>= (said) 1)
  (begin
    (text 100 80 "bits" 'centre 'small 'bold)
    (text 210 80 "patterns" 'centre 'small 'bold)
    (for-range 0 (if (>= (said) 2) 5 4)
      (lambda (k)
        (text 100 (+ 104 (* 22 k)) (car (list-ref rows k)) 'centre 'body)
        (text 210 (+ 104 (* 22 k)) (cadr (list-ref rows k)) 'centre 'body)))))
```

---

## The usual slip

Here is the slip people make. They think each bit adds two patterns,
so five bits would make ten.

Or they multiply five by five, and get twenty-five.

But bits do not add. They double. Two times two times two times two
times two is thirty-two.

To check a rule, try a case small enough to list. Three bits: you
counted eight patterns, not six. So adding two each time is wrong.

```figure
(if (>= (said) 0)
  (begin
    (text 160 50 "5 bits: 2 + 2 + 2 + 2 + 2 = 10" 'centre 'small)
    (line 60 46 260 46 'bad 2)))
(if (>= (said) 1)
  (begin
    (text 160 90 "5 bits: 5 x 5 = 25" 'centre 'small)
    (line 90 86 230 86 'bad 2)))
(if (>= (said) 2) (text 160 135 "2 x 2 x 2 x 2 x 2 = 32" 'centre 'body 'bold))
(if (>= (said) 3)
  (begin
    (text 160 180 "3 bits: 000 001 010 011" 'centre 'small)
    (text 160 198 "100 101 110 111" 'centre 'small)
    (text 160 224 "8 patterns, not 6" 'centre 'small 'bold)))
```

---

## How many bits for 26 letters?

Now the question the other way round. You want a different pattern
for each of the 26 letters of the alphabet. How many bits do you need?

Count up by doubling. 1 bit makes 2. 2 bits make 4. 3 bits make 8. 4
bits make 16.

Sixteen is too few. Ten letters would have nothing left.

5 bits make 32. That is enough, with 6 patterns to spare. So the
answer is 5 bits.

Spare patterns are normal. You cannot have half a bit, so you round
up.

```figure
(define (bar k)
  (let ((y (+ 40 (* 30 k))) (p (expt 2 (+ k 1))))
    (text 50 (+ y 14) (string-append (fmt (+ k 1) 0) " bits") 'right 'small)
    (rect 60 y (* 5 p) 18 (if (>= p 26) 'good 'grey))
    (frame 60 y (* 5 p) 18 'ink 1)
    (text (+ 66 (* 5 p)) (+ y 14) (fmt p 0) 'left 'small)))
(still
  (line 190 30 190 196 'ink 1)
  (text 190 24 "26 letters" 'centre 'tiny))
(if (>= (said) 1) (for-range 0 4 (lambda (k) (bar k))))
(if (>= (said) 2) (text 260 120 "too few" 'centre 'small 'bold))
(if (>= (said) 3) (bar 4))
(if (>= (said) 4) (text 160 226 "round up: 5 bits" 'centre 'body 'bold))
```

---

## Everywhere

This sum is everywhere in computing. A traffic light has three states:
red, yellow and green. One bit makes only two patterns, so the light
needs 2 bits, and one pattern goes unused.

A school with 100 students needs 7 bits to give each one a number. 6
bits make only 64. 7 bits make 128.

And when designers choose how many bits a number gets, they fix how
many values it can ever hold. You will see what happens at the edge in
the next lessons.

```figure
(define s (modulo (floor (/ (seconds) 1.5)) 3))
(still
  (frame 50 30 40 110 'ink 1.5)
  (ring 70 52 12 'ink 1)
  (ring 70 85 12 'ink 1)
  (ring 70 118 12 'ink 1))
(circle 70 (+ 52 (* 33 s)) 10 'warm)
(text 70 160 (list-ref '("red" "yellow" "green") s) 'centre 'small)
(sy1-bits 120 70 2 s 26 #f)
(text 200 40 "11: unused" 'left 'tiny)
(if (>= (said) 1)
  (begin
    (text 160 196 "100 students: 64 too few" 'centre 'small)
    (text 160 214 "7 bits = 128 patterns" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 234 "the bits fix the limit" 'centre 'tiny))
```

---

## In short

A bit is one high-or-low value, written 1 or 0.

Computers use two states because two are the easiest to tell apart,
even when the voltage wobbles.

Each extra bit doubles the number of patterns. So n bits make two to
the power n.

Next, the practice: counting patterns, and finding the bits you need.

```figure
(sy1-bits 64 40 8 (floor (* 7 (seconds))) 24 #t)
(if (>= (said) 1) (text 160 110 "two states: easy to tell apart" 'centre 'small))
(if (>= (said) 2) (text 160 160 "n bits: 2 to the n patterns" 'centre 'body 'bold))
```
