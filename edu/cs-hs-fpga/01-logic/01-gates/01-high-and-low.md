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
