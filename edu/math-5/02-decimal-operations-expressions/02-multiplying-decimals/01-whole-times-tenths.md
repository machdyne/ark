# A whole number times tenths

```lesson
(objective "Multiply a whole number by a decimal in tenths as equal groups, such as 3 x 0.4 = 12 tenths = 1.2.")
(standards "5.NBT.B.7")
(minutes 20)
```

You can multiply a whole number by tenths by counting equal groups of
tenths.

$3 * 0.4$ means 3 groups of 0.4. Each group is 4 tenths. 3 groups of 4
tenths are 12 tenths.

12 tenths are 10 tenths and 2 tenths: 1 whole and 2 tenths.

$$ 3 * 0.4 = 1.2 $$

Move the slider to change the number of groups.

```figure
(define n (slider 'n 1 5 3 "Groups of 0.4" 1))
(m5p2-line 20 300 150 0 2 20 10)
(for-range 0 n (lambda (i) (nl-jump (* i 0.4) (* (+ i 1) 0.4) (if (even? i) 'warm 'cool) "0.4")))
(nl-mark (* n 0.4) 'ink)
(text 160 210 (string-append (fmt n 0) " × 0.4 = " (m5p2-n (* n 0.4))) 'centre 'body 'bold)
```

```check
(text
  (ask "What is 2 × 0.3?")
  (accept "0.6") (accept ".6") (accept "0.60")
  (true "2 * 0.3 = 0.6")
  (wrong-if "6" "2 groups of 3 tenths are 6 tenths, not 6 wholes. 6 tenths is 0.6.")
  (wrong-if "2.3" "That just writes the numbers together. 2 groups of 0.3 are 0.3 + 0.3.")
  (hint "2 groups of 3 tenths.")
  (hint "3 tenths + 3 tenths = ? tenths"))
```

---

## Count the tenths

To find $4 * 0.7$, think: 4 groups of 7 tenths. $4 * 7 = 28$, so the
product is 28 tenths.

28 tenths are 2 wholes and 8 tenths: 2.8.

```figure
(for-range 0 4 (lambda (i) (frac-bar-at 20 (+ 20 (* i 34)) 200 24 10 7 'warm)))
(for-range 0 4 (lambda (i) (text 230 (+ 38 (* i 34)) "0.7" 'left 'body)))
(caption "4 groups of 7 tenths: 28 tenths = 2.8")
```

```check
(text
  (ask "What is 5 × 0.6?")
  (accept "3") (accept "3.0") (accept "3.00")
  (true "5 * 0.6 = 3")
  (wrong-if "30" "5 × 6 = 30, but these are tenths: 30 tenths. 30 tenths are 3 wholes.")
  (wrong-if "0.30" "30 tenths are more than 1 whole. 10 tenths make 1, so 30 tenths make 3.")
  (hint "5 groups of 6 tenths = 30 tenths.")
  (hint "10 tenths = 1 whole."))
```

---

## Numbers greater than 1

$3 * 2.4$ is 3 groups of 2 and 4 tenths. Multiply each part:

- 3 × 2 = 6 wholes.
- 3 × 4 tenths = 12 tenths = 1.2.

6 + 1.2 = 7.2.

```check
(text
  (ask "What is 2 × 3.6?")
  (accept "7.2") (accept "7.20")
  (true "2 * 3.6 = 7.2")
  (wrong-if "6.12" "2 × 6 tenths = 12 tenths, which is 1.2, not 0.12. Then 6 + 1.2 = 7.2.")
  (wrong-if "6.2" "12 tenths are 1 whole and 2 tenths. Add that whole: 6 + 1.2 = 7.2.")
  (hint "2 × 3 = 6. 2 × 0.6 = 12 tenths = 1.2."))
```

---

## Worked example

```example
(example
  (problem "Find 6 × 0.8.")
  (step "6 groups of 8 tenths.")
  (step "6 × 8 = 48, so 48 tenths.")
  (step "48 tenths are 4 wholes and 8 tenths.")
  (answer "6 × 0.8 = 4.8"))
```

```example
(example
  (problem "Find 4 × 1.5.")
  (step "4 × 1 = 4.")
  (step "4 × 5 tenths = 20 tenths = 2.")
  (step (text (ask "4 + 2 = ? So 4 × 1.5 = ?")
    (accept "6") (accept "6.0")
    (true "4 * 1.5 = 6")
    (wrong-if "4.20" "20 tenths are 2 wholes, not 20 hundredths. 4 + 2 = 6.")))
  (answer "4 × 1.5 = 6"))
```

---

## Practice

```check
(text
  (ask "What is 7 × 0.2?")
  (accept "1.4") (accept "1.40")
  (true "7 * 0.2 = 1.4")
  (wrong-if "14" "7 × 2 tenths = 14 tenths. 14 tenths are 1.4, not 14.")
  (wrong-if "0.14" "14 tenths are more than 10 tenths, so the product is more than 1: 1.4.")
  (hint "14 tenths = 10 tenths + 4 tenths."))
```

```check
(text
  (ask "What is 3 × 1.7?")
  (accept "5.1") (accept "5.10")
  (true "3 * 1.7 = 5.1")
  (wrong-if "3.21" "3 × 7 tenths = 21 tenths = 2.1. Then 3 + 2.1 = 5.1.")
  (hint "3 × 1 = 3. 3 × 0.7 = 2.1."))
```

---

```check
(text
  (ask "A bottle holds 0.5 liter. How many liters do 9 bottles hold?")
  (accept "4.5") (accept "4.50")
  (unit "liters")
  (true "9 * 0.5 = 4.5")
  (wrong-if "45" "9 × 5 tenths = 45 tenths. That is 4 wholes and 5 tenths: 4.5.")
  (wrong-if "9.5" "That adds 0.5 once. 9 bottles hold 9 groups of 0.5.")
  (hint "9 × 5 = 45 tenths."))
```

```check
(choice
  (ask "Which is 8 × 0.4?")
  (right "3.2" (true "8 * 0.4 = 3.2"))
  (wrong "32" (false "8 * 0.4 = 32")
    "8 × 4 = 32 counts tenths. 32 tenths are 3.2, since 10 tenths make 1.")
  (wrong "0.32" (false "8 * 0.4 = 0.32")
    "32 tenths are more than 1. 0.32 is 32 hundredths, too small.")
  (hint "8 groups of 4 tenths = 32 tenths."))
```

So: a whole number times tenths is a count of tenths; every 10 tenths make 1 whole.

# Lecture

## Three cups

Each cup holds zero point four of a liter. You fill 3 cups. How much
water is that?

You could add zero point four three times. But there is a quicker way
to think about it.

```figure
(still
  (for-range 0 3 (lambda (i)
    (frame (+ 50 (* 80 i)) 50 60 80 'ink 1.5)
    (rect (+ 52 (* 80 i)) 82 56 46 'grey)
    (text (+ 80 (* 80 i)) 150 "0.4 L" 'centre 'small))))
(if (>= (said) 1) (text 160 200 "0.4 + 0.4 + 0.4 = ?" 'centre 'big 'bold))
```

---

## Equal groups

Think about 3 times 4 first. It means 3 groups of 4.

In the same way, 3 times zero point four means 3 groups of zero point
four.

On a number line, make one hop of zero point four. Then another, and
another.

Three hops land at one point two.

```figure
(still
  (m5p2-line 20 300 150 0 2 20 10)
  (text 160 40 "3 groups of 0.4" 'centre 'body 'bold))
(define h (cond ((>= (said) 3) 3) ((= (said) 2) (min 3 (+ 1 (floor (modulo (seconds) 4))))) (else 0)))
(for-range 0 h (lambda (i)
  (let ((xa (+ 20 (* 56 i))))
    (arc (+ xa 28) 150 28 0 180 (if (even? i) 'warm 'cool) 1.5)
    (text (+ xa 28) 114 "0.4" 'centre 'tiny))))
(if (>= (said) 3)
  (begin
    (dot 188 150 'ink)
    (text 160 205 "3 × 0.4 = 1.2" 'centre 'big 'bold)))
```

---

## Count the tenths

Here is another way to see it. Each group is 4 tenths.

Three groups of 4 tenths make 12 tenths, because 3 times 4 is 12.

Ten tenths make one whole. So 12 tenths is 1 whole and 2 tenths.

So $3 * 0.4 = 1.2$.

```say
(say "So three times zero point four equals one point two.")
```

```figure
(still
  (for-range 0 3 (lambda (i) (frac-bar-at 20 (+ 20 (* i 30)) 200 22 10 4 'warm)))
  (for-range 0 3 (lambda (i) (text 230 (+ 36 (* i 30)) "0.4" 'left 'body))))
(if (>= (said) 1) (text 160 125 "3 × 4 tenths = 12 tenths" 'centre 'body))
(if (>= (said) 2)
  (begin
    (frac-bar-at 20 140 200 22 10 10 'warm)
    (frac-bar-at 20 170 200 22 10 2 'warm)
    (text 230 156 "1" 'left 'body 'bold)
    (text 230 186 "0.2" 'left 'body 'bold)))
(if (>= (said) 3) (text 160 225 "3 × 0.4 = 1.2" 'centre 'big 'bold))
```

---

## Four groups of seven tenths

Try 4 times zero point seven. That is 4 groups of 7 tenths.

Four times 7 is 28. So the product is 28 tenths.

Twenty tenths make 2 wholes. So 28 tenths is 2 wholes and 8 tenths:
two point eight.

```figure
(still
  (for-range 0 4 (lambda (i) (frac-bar-at 20 (+ 20 (* i 34)) 200 24 10 7 'warm)))
  (for-range 0 4 (lambda (i) (text 230 (+ 38 (* i 34)) "0.7" 'left 'body))))
(if (>= (said) 1) (text 160 175 "4 × 7 tenths = 28 tenths" 'centre 'body))
(if (>= (said) 2) (text 160 210 "28 tenths = 2.8" 'centre 'big 'bold))
```

---

## A common slip

Now try 5 times zero point six. Five times 6 is 30. Some people stop
there and write 30.

But these are tenths. It is 30 tenths, and 30 tenths make just 3
wholes.

Does 3 make sense? Zero point six is a bit more than one half. Five
halves are two and a half. So an answer near 3 is right, and 30 is far
too big.

```figure
(still (text 160 40 "5 × 0.6" 'centre 'big 'bold))
(text 160 85 "30?" 'centre 'big)
(if (>= (said) 1)
  (begin
    (line 140 79 180 79 'ink 2)
    (text 160 125 "30 tenths = 3" 'centre 'big 'bold)))
(if (>= (said) 2)
  (begin
    (m5p2-line 30 290 190 0 4 8 2)
    (dot (+ 30 (* 65 2.5)) 190 'grey)
    (text (+ 30 (* 65 2.5)) 175 "2.5" 'centre 'small)
    (dot (+ 30 (* 65 3)) 190 'ink)))
```

---

## Bigger than one

What about 3 times two point four? Split two point four into 2 wholes
and 4 tenths.

Three times 2 wholes is 6 wholes.

Three times 4 tenths is 12 tenths, which is one point two.

Put them together: 6 and one point two make seven point two.

```figure
(m5p2-area 70 40 220 90 '(2 0.4) '(3) (>= (said) 2))
(if (>= (said) 1) (text 160 158 "3 × 2 = 6" 'centre 'body))
(if (>= (said) 2) (text 160 180 "3 × 0.4 = 1.2" 'centre 'body))
(if (>= (said) 3) (text 160 208 "6 + 1.2 = 7.2" 'centre 'big 'bold))
```

---

## An example, slowly

Let us find 6 times zero point eight.

That is 6 groups of 8 tenths.

Six times 8 is 48. So it is 48 tenths.

Forty tenths make 4 wholes. So 48 tenths is 4 wholes and 8 tenths: four
point eight.

```figure
(still (text 160 40 "6 × 0.8" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 85 "6 groups of 8 tenths" 'centre 'body))
(if (>= (said) 2) (text 160 120 "6 × 8 = 48 tenths" 'centre 'body))
(if (>= (said) 3)
  (begin
    (text 160 155 "40 tenths = 4" 'centre 'body)
    (text 160 200 "6 × 0.8 = 4.8" 'centre 'big 'bold)))
```

---

## Bottles

A bottle holds half a liter, or zero point five. How much do 9 bottles
hold?

Nine groups of 5 tenths make 45 tenths.

That is 4 wholes and 5 tenths. The 9 bottles hold four point five
liters.

```figure
(still
  (for-range 0 9 (lambda (i)
    (frame (+ 22 (* 31 i)) 50 22 60 'ink 1.5)
    (rect (+ 24 (* 31 i)) 80 18 28 'grey)))
  (text 160 130 "9 bottles of 0.5 L" 'centre 'small))
(if (>= (said) 1) (text 160 170 "9 × 5 tenths = 45 tenths" 'centre 'body))
(if (>= (said) 2) (text 160 205 "9 × 0.5 = 4.5 L" 'centre 'big 'bold))
```

---

## In short

A whole number times tenths means equal groups of tenths.

Multiply to count the tenths.

Then every 10 tenths make 1 whole.

```figure
(still (text 160 40 "3 × 0.4" 'centre 'big 'bold))
(text 160 90 "3 groups of 4 tenths" 'centre 'body)
(if (>= (said) 1) (text 160 125 "12 tenths" 'centre 'body))
(if (>= (said) 2) (text 160 175 "10 tenths + 2 tenths = 1.2" 'centre 'body 'bold))
```
