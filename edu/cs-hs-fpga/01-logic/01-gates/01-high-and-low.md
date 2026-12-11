# High and low

```lesson
(objective "Read a wire's voltage as a bit: high is 1 and low is 0.")
(minutes 15)
(keywords "voltage" "bit" "digital (signal)" "logic level")
```

Inside a computer, every wire is read as one of just two values: high
or low.

**Voltage** is a measure of electric push on a wire, in volts (V). A chip is fed from a power supply, often
3.3 V, and every other wire in it sits somewhere between 0 V and that
supply.

A wire near 0 V is **low**. A wire near the supply is **high**. Each of
these two values is a **logic level**.

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), chapter 1, logic levels")
```

```check
(choice
  (ask "A chip runs from a 3.3 V supply. One of its wires is at 3.2 V. Which logic level is it?")
  (right "High")
  (wrong "Low"
    "Low means near 0 V. 3.2 V is close to the 3.3 V supply, so the wire is high.")
  (wrong "Neither: only exactly 3.3 V is high"
    "No wire sits at exactly one voltage: it wobbles a little. A whole band of voltages near the supply counts as high.")
  (hint "Is 3.2 V closer to 0 V or to 3.3 V?"))
```

---

## A bit

We write high as 1 and low as 0. One such value, 1 or 0, is a
**bit**, short for binary digit.

A signal that only ever means 0 or 1 is **digital**. The signal on a
microphone's wire, which can take any voltage, is not.

```check
(choice
  (ask "A wire is low. Which bit does it stand for?")
  (right "0")
  (wrong "1"
    "1 stands for high, near the supply. A low wire, near 0 V, stands for 0.")
  (hint "Low is near 0 V."))
```

---

## Bands, not points

A chip's maker promises how it reads its inputs. For one common
standard for 3.3 V chips, called LVTTL, anything up to 0.8 V reads as
low and anything from 2.0 V up reads as high. In between, nothing is
promised.

Move the slider.

```figure
(define v (slider 'v 0 3.3 0.4 "Volts on the wire" 0.1))
(define (vy u) (- 210 (* u 50)))
(rect 70 (vy 0.8) 40 40 'cool)
(rect 70 (vy 3.3) 40 65 'warm)
(frame 70 (vy 3.3) 40 165 'ink 1)
(for-each (lambda (u) (text 114 (+ (vy u) 4) (fmt u 1) 'small)) '(0 0.8 2 3.3))
(text 142 (vy 0.3) "low: 0" 'small)
(text 142 (vy 2.8) "high: 1" 'small)
(text 142 (vy 1.45) "no promise" 'small)
(arrow 20 (vy v) 68 (vy v) 'ink 2)
(text 265 80 (string-append (fmt v 1) " V") 'centre 'big)
(text 265 120 (if (<= v 0.85) "reads as 0" (if (>= v 1.95) "reads as 1" "could be")) 'centre 'body 'bold)
(if (and (> v 0.85) (< v 1.95)) (text 265 138 "0 or 1" 'centre 'body 'bold))
(caption "Input levels for one 3.3 V standard, LVTTL")
```

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 1.6, logic levels of 3.3 V logic (LVTTL)")
```

```check
(choice
  (ask "On such a chip, an input is at 1.4 V. What does the chip read?")
  (right "Nothing is promised: it could read 0 or 1")
  (wrong "0, because 1.4 V is less than half the supply"
    "There is no rule of \"less than half\". Only the bands up to 0.8 V and from 2.0 V up are promised; 1.4 V is between them.")
  (wrong "1, because it is above 0.8 V"
    "Above 0.8 V is no longer promised low, but high is only promised from 2.0 V. 1.4 V is in the gap.")
  (hint "Find 1.4 V on the slider. Which band is it in?"))
```

---

## Why only two levels

Every wire picks up a little noise: small, random changes in its
voltage. With only two levels, far apart, a little noise cannot turn a
1 into a 0. That is the main reason digital circuits use just two
levels on a wire.

```check
(choice
  (ask "Why do digital circuits use two levels on a wire, and not ten?")
  (right "Two levels far apart are easy to tell apart, even with noise")
  (wrong "A wire can only be at two voltages"
    "A wire can be at any voltage between 0 V and the supply. Two levels are used because they are far apart, so noise cannot mix them up.")
  (wrong "Ten levels would need ten wires"
    "Ten levels could share one wire. The trouble is that they would be close together, so a little noise could turn one into another.")
  (hint "What does noise do to a voltage?"))
```

---

## Practice

```check
(text
  (ask "A row of 4 wires reads high, low, high, high. Write the 4 bits, the first wire first.")
  (accept "1011") (accept "1 0 1 1")
  (wrong-if "0100" "That swaps every bit. High is 1 and low is 0.")
  (hint "Write 1 for each high wire and 0 for each low one."))
```

```check
(choice
  (ask "A wire on that 3.3 V chip is at 0.3 V. What does the chip read?")
  (right "0")
  (wrong "1"
    "0.3 V is near 0 V, in the low band, which reads as 0.")
  (wrong "Nothing is promised"
    "The gap is only between 0.8 V and 2.0 V. 0.3 V is well inside the low band.")
  (hint "Is 0.3 V below 0.8 V?"))
```

So: a wire near 0 V is low, a 0; a wire near the supply is high, a 1;
and each 0 or 1 is a bit.

# Lecture

## Two values

Every computer, from a phone to a games console, is built from wires.
There are millions of them inside each chip, far too small to see.

Each wire carries a voltage. But the chip does not care about the exact
voltage. It asks only one question: is this wire high, or is it low?

In this lecture you will see what high and low mean, why there are only
two of them, and how they become the ones and zeros of a computer.

```figure
(still (fp1-box 40 60 90 120 "chip"))
(define lv '(1 0 1 1))
(for-range 0 4
  (lambda (i)
    (let ((y (+ 80 (* i 25))) (v (list-ref lv i)))
      (fp1-wire 130 y 220 y (if (>= (said) 1) v 0))
      (if (>= (said) 1) (text 236 (+ y 4) (if (= v 1) "high" "low") 'small))
      (if (>= (said) 2) (text 286 (+ y 5) (fmt v 0) 'body 'bold)))))
(if (>= (said) 1) (text 160 222 "only two values" 'centre 'body 'bold))
```

---

## Voltage

Voltage is the electric push on a wire. It is measured in volts,
written with a capital V.

A chip is fed by a power supply. A common one gives 3.3 volts. Every
wire inside the chip sits somewhere between 0 volts and that supply.

So a wire could be at 0.2 volts, or 1.7, or 3.2. The voltage itself can
take any value in between.

```figure
(define (vy u) (- 210 (* u 50)))
(define v (+ 1.65 (* 1.5 (sin (* 0.9 (seconds))))))
(still
  (frame 70 (vy 3.3) 40 165 'ink 1)
  (text 114 (+ (vy 0) 4) "0 V" 'small)
  (text 114 (+ (vy 3.3) 4) "3.3 V" 'small))
(if (>= (said) 1) (text 160 (+ (vy 3.3) 4) "the supply" 'small))
(arrow 20 (vy v) 68 (vy v) 'ink 2)
(if (>= (said) 2)
  (begin
    (text 250 120 (string-append (fmt v 1) " V") 'centre 'big)
    (text 250 145 "any value" 'centre 'small)))
```

---

## High and low

A wire near 0 volts is called low.

A wire near the supply is called high.

High and low are the two logic levels. Every wire in the chip is read
as one or the other, and nothing else.

```figure
(define (vy u) (- 210 (* u 50)))
(still
  (frame 70 (vy 3.3) 40 165 'ink 1)
  (text 114 (+ (vy 0) 4) "0 V" 'small)
  (text 114 (+ (vy 3.3) 4) "3.3 V" 'small))
(rect 70 (vy 0.6) 40 30 'cool)
(text 150 (vy 0.2) "low" 'body 'bold)
(if (>= (said) 1)
  (begin
    (rect 70 (vy 3.3) 40 30 'warm)
    (text 150 (vy 2.8) "high" 'body 'bold)))
(if (>= (said) 2) (text 240 130 "logic levels" 'centre 'body 'bold))
```

---

## A bit

We write high as 1, and low as 0.

One such value is called a bit. The word is short for binary digit.
Binary means two: a binary digit can only be 0 or 1.

A row of wires gives a row of bits. Four wires that read high, low,
high, high give the bits 1, 0, 1, 1.

```figure
(define lv '(1 0 1 1))
(text 160 30 "high = 1     low = 0" 'centre 'body 'bold)
(for-range 0 4
  (lambda (i)
    (let ((y (+ 70 (* i 30))) (v (list-ref lv i)))
      (fp1-wire 40 y 180 y v)
      (fp1-lamp 200 y v)
      (if (>= (said) 2) (text 250 (+ y 7) (fmt v 0) 'big 'bold)))))
(if (>= (said) 1) (text 160 222 "bit: binary digit" 'centre 'small))
```

---

## Digital

A signal that only ever means 0 or 1 is called digital.

Compare the wire from a microphone. Its voltage follows the sound,
rising and falling smoothly, and it can take any value. That signal is
not digital.

A digital wire jumps between its two levels and stays there. Only which
level it is at carries meaning.

```figure
(define t (seconds))
(define (mic k pts)
  (if (> k 52) pts
      (mic (+ k 1)
           (cons (+ 40 (* 5 k))
                 (cons (+ 70 (* 18 (sin (+ (* k 0.35) (* 2 t)))) (* 8 (sin (* k 1.1)))) pts)))))
(fp1-wave 40 150 20 30 '(0 1 1 0 1 0 0 1 1 1 0 1 0) "")
(text 160 210 "digital: 0 or 1" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (path (mic 0 '()) 'ink 1.5)
    (text 160 30 "microphone: any voltage" 'centre 'small)))
(if (>= (said) 2) (text 160 228 "only the level matters" 'centre 'small))
```

---

## Bands, not points

But near is a loose word. How near is near enough? The chip's maker
answers with a promise.

For one common standard for 3.3 volt chips, called LVTTL, any input up
to 0.8 volts reads as low: a 0.

Any input from 2.0 volts up reads as high: a 1.

Between 0.8 and 2.0, nothing is promised. The chip might read either.

```figure
(define (vy u) (- 210 (* u 50)))
(define v (+ 1.65 (* 1.6 (sin (* 0.8 (seconds))))))
(if (>= (said) 1) (begin (rect 70 (vy 0.8) 40 40 'cool) (text 142 (vy 0.3) "low: 0" 'small)))
(if (>= (said) 2) (begin (rect 70 (vy 3.3) 40 65 'warm) (text 142 (vy 2.8) "high: 1" 'small)))
(if (>= (said) 3) (text 142 (vy 1.45) "no promise" 'small))
(frame 70 (vy 3.3) 40 165 'ink 1)
(for-each (lambda (u) (text 114 (+ (vy u) 4) (fmt u 1) 'small)) '(0 0.8 2 3.3))
(arrow 20 (vy v) 68 (vy v) 'ink 2)
(text 265 80 (string-append (fmt v 1) " V") 'centre 'big)
(if (>= (said) 1)
  (text 265 120 (if (<= v 0.8) "reads as 0" (if (>= v 2.0) "reads as 1" "could be")) 'centre 'body 'bold))
(if (and (>= (said) 1) (> v 0.8) (< v 2.0)) (text 265 138 "0 or 1" 'centre 'body 'bold))
(caption "Input levels for one 3.3 V standard, LVTTL")
```

---

## The gap

Why leave a gap? The exact voltage where an input flips from 0 to 1 is
not the same in every chip. It shifts a little from one chip to the
next, and as a chip warms up.

So the maker promises only what is safe for every chip, and leaves the
middle alone.

Here is the common mistake. People guess that anything below half the
supply is a 0. Half of 3.3 is 1.65, so 1.4 volts would be a 0. But no
such rule is promised. 1.4 volts is in the gap, and the chip could read
either.

A well designed circuit drives every wire firmly high or firmly low. It
passes through the gap only for a moment, while it switches.

```figure
(define (vy u) (- 210 (* u 50)))
(still
  (rect 70 (vy 0.8) 40 40 'cool)
  (rect 70 (vy 3.3) 40 65 'warm)
  (frame 70 (vy 3.3) 40 165 'ink 1)
  (text 114 (+ (vy 0.8) 4) "0.8" 'small)
  (text 114 (+ (vy 2) 4) "2.0" 'small))
(if (<= (said) 1)
  (begin
    (for-each
      (lambda (p)
        (line 70 (vy (cadr p)) 110 (vy (cadr p)) 'ink 1)
        (text 150 (+ (vy (cadr p)) 3) (car p) 'tiny))
      '(("chip A flips here" 1.2) ("chip B" 1.45) ("chip C, warm" 1.7)))
    (text 250 40 "for example" 'centre 'tiny)))
(if (= (said) 1) (text 215 230 "promise only what is safe" 'centre 'small))
(if (>= (said) 2)
  (begin
    (arrow 20 (vy 1.4) 68 (vy 1.4) 'ink 2)
    (text 150 (+ (vy 1.4) 4) "1.4 V: in the gap" 'small 'bold)
    (text 230 40 "half of 3.3 = 1.65" 'centre 'small)
    (text 230 58 "not a rule!" 'centre 'small 'bold)))
(if (>= (said) 3) (text 215 230 "drive wires firmly high or low" 'centre 'tiny))
```

---

## Why only two

Why only two levels? Every wire picks up noise: small, random wobbles
in its voltage, from nearby wires switching and from many other small
causes.

Here a wire should be high, at about 3 volts, and it wobbles by a few
tenths of a volt. It never falls below 2.0, so it still reads as 1,
every time.

Now imagine ten levels on the same wire, a third of a volt apart. The
same wobble would turn one level into its neighbour. With two levels
far apart, noise has a long way to go.

```figure
(define (vy u) (- 210 (* u 50)))
(define t (seconds))
(define (nz k) (+ 3.0 (* 0.12 (sin (+ (* k 1.7) (* 5 t)))) (* 0.1 (sin (+ (* k 2.9) (* 3 t))))))
(define (pts k acc)
  (if (> k 52) acc (pts (+ k 1) (cons (+ 40 (* 5 k)) (cons (vy (nz k)) acc)))))
(still
  (line 40 (vy 2) 300 (vy 2) 'grey 1)
  (text 36 (+ (vy 2) 4) "2.0" 'right 'tiny)
  (line 40 (vy 0) 300 (vy 0) 'ink 1)
  (text 36 (+ (vy 0) 4) "0 V" 'right 'tiny))
(if (>= (said) 2)
  (for-range 1 10 (lambda (i) (line 40 (vy (* i 0.33)) 300 (vy (* i 0.33)) 'grey 1))))
(path (pts 0 '()) 'ink 1.5)
(if (= (said) 1) (text 160 160 "still reads 1" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 228 "ten levels: the wobble crosses them" 'centre 'small))
```

---

## An example, slowly

Four wires come out of a 3.3 volt chip. A meter reads them: 3.2 volts,
0.1 volts, 2.9 volts, and 3.3 volts.

The first, 3.2 volts, is above 2.0. It is high: a 1.

The second, 0.1 volts, is below 0.8. It is low: a 0.

The third and fourth, 2.9 and 3.3, are both high. Two more ones.

So the four bits, first wire first, are 1, 0, 1, 1. If a wire had read
1.4 volts instead, there would be no answer to give: that wire would
be in the gap.

```figure
(define vs '("3.2 V" "0.1 V" "2.9 V" "3.3 V"))
(define rs '("high: 1" "low: 0" "high: 1" "high: 1"))
(define at '(1 2 3 3))
(for-range 0 4
  (lambda (i)
    (let ((y (+ 50 (* i 30))))
      (text 30 y (string-append "wire " (number->string (+ i 1)) "   " (list-ref vs i)) 'body)
      (if (>= (said) (list-ref at i)) (text 200 y (list-ref rs i) 'body 'bold)))))
(if (>= (said) 4)
  (begin
    (text 160 195 "bits: 1011" 'centre 'big 'bold)
    (text 160 222 "1.4 V would be in the gap" 'centre 'small)))
```

---

## In short

Every wire in a chip is read as one of two logic levels. Near 0 volts
is low, a 0. Near the supply is high, a 1.

Each 0 or 1 is a bit. The maker promises bands, not single voltages,
with a gap between them.

There are only two levels so that noise cannot mix them up. Next, the
practice.

```figure
(define (vy u) (- 210 (* u 50)))
(still
  (rect 40 (vy 0.8) 30 40 'cool)
  (rect 40 (vy 3.3) 30 65 'warm)
  (frame 40 (vy 3.3) 30 165 'ink 1))
(text 100 60 "near the supply: high, 1" 'small)
(text 100 190 "near 0 V: low, 0" 'small)
(if (>= (said) 1) (text 100 128 "a gap: nothing promised" 'small))
(if (>= (said) 2) (text 190 228 "two levels beat noise" 'centre 'body 'bold))
```

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 1.6, logic levels and noise margins")
```
