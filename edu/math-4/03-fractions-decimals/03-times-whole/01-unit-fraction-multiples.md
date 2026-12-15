# Multiples of a unit fraction

```lesson
(objective "Write a fraction as a multiple of a unit fraction, such as 5/4 = 5 x 1/4.")
(standards "4.NF.B.4a")
(minutes 20)
```

You can write any fraction as a number times a unit fraction.

You know that $5/4 = 1/4 + 1/4 + 1/4 + 1/4 + 1/4$. Adding the same
number 5 times is the same as multiplying it by 5. So:

$$ 5/4 = 5 * (1/4) $$

$5/4$ is a multiple of $1/4$, as 15 is a multiple of 3.

```figure
(m4p3-line 30 290 110 2 4 'whole)
(m4p3-jumps 0 5 4 'warm)
(nl-mark (/ 5 4) 'warm)
(math (nl-x (/ 5 4)) 160 "5/4" 16)
(caption "5 jumps of 1/4 land on 5/4.")
```

```check
(number
  (ask "7/8 = ? × 1/8")
  (answer 7) (true "7/8 = 7 * 1/8")
  (wrong-if 8 "8 × 1/8 = 8/8, one whole. 7/8 is 7 eighths.")
  (wrong-if 1 "1 × 1/8 is just 1/8. 7/8 has 7 of them.")
  (hint "How many eighths are in 7/8?"))
```

---

## The numerator is the multiplier

In $a/b$, the numerator $a$ says how many times $1/b$ is taken. Move
the slider.

```figure
(define n (slider 'n 1 10 3 "Thirds" 1))
(m4p3-line 30 290 110 4 3 'whole)
(m4p3-jumps 0 n 3 'warm)
(math 160 200 (string-append (m4p3-s n 3) " = " (fmt n 0) " * (1/3)") 22)
```

```check
(choice
  (ask "Which is the same as" (math "4/3") "?")
  (right "4 × 1/3" (true "4/3 = 4 * 1/3"))
  (wrong "3 × 1/4" (false "4/3 = 3 * 1/4")
    "That is 3 fourths. 4/3 is 4 thirds: the unit fraction is 1/3.")
  (wrong "4 × 1/4" (false "4/3 = 4 * 1/4")
    "4 × 1/4 = 4/4. The parts of 4/3 are thirds, not fourths.")
  (hint "The denominator tells the unit fraction. The numerator tells how many."))
```

---

## Worked example

```example
(example
  (problem "Write 6/5 as a whole number times a unit fraction.")
  (step "The unit fraction is 1/5.")
  (step "There are 6 of them.")
  (answer "6/5 = 6 × 1/5."))
```

```example
(example
  (problem "Write 9/10 as a whole number times a unit fraction.")
  (step "The unit fraction is 1/10.")
  (step (number (ask "9/10 = ? × 1/10")
    (answer 9) (true "9/10 = 9 * 1/10")
    (wrong-if 10 "10 × 1/10 = 1. 9/10 has 9 tenths.")))
  (answer "9/10 = 9 × 1/10."))
```

---

## Practice

```check
(fraction
  (ask "Write" (math "3 * (1/5)") "as one fraction.")
  (answer 3 5) (equivalent) (true "3 * 1/5 = 3/5")
  (wrong-if (3 15) "You multiplied the denominator too. 3 fifths is 3/5.")
  (wrong-if (1 15) "Taking 1/5 three times makes more, not less.")
  (hint "3 fifths."))
```

```check
(fraction
  (ask "Write" (math "11 * (1/6)") "as one fraction.")
  (answer 11 6) (equivalent) (true "11 * 1/6 = 11/6")
  (wrong-if (11 66) "Only the number of parts grows. Each part is still 1/6.")
  (hint "11 sixths."))
```

---

```check
(number
  (ask "12/5 = ? × 1/5")
  (answer 12) (true "12/5 = 12 * 1/5")
  (wrong-if 5 "5 × 1/5 = 1 whole. 12/5 has 12 fifths.")
  (hint "Count the fifths in 12/5."))
```

```check
(choice
  (ask "Which fraction is a multiple of" (math "1/8") "?")
  (right "5/8" (true "5/8 = 5 * 1/8"))
  (wrong "5/6" (false "5/6 = 5 * 1/8")
    "5/6 is made of sixths. Multiples of 1/8 are eighths.")
  (wrong "1/5" (false "1/5 = 5 * 1/8")
    "1/5 is a fifth. 5 × 1/8 is 5/8.")
  (hint "Which one is made of eighths?"))
```

So: a fraction $a/b$ is $a$ times the unit fraction $1/b$.

# Lecture

## The same thing again and again

Here are some groups of 3 dots. Count the groups: there are 5.

You could add them: 3 plus 3 plus 3 plus 3 plus 3.

But adding the same number again and again is just multiplying. 5
times 3 is 15.

Today you will do the same thing with fractions.

```figure
(for-range 0 5
  (lambda (i) (dot-array (+ 44 (* i 58)) 60 1 3 12 'warm)))
(for-range 0 5
  (lambda (i) (frame (+ 34 (* i 58)) 48 44 24 'ink 1)))
(if (>= (said) 1) (math 160 120 "3 + 3 + 3 + 3 + 3" 22))
(if (>= (said) 2) (math 160 170 "5 * 3 = 15" 26))
```

---

## A unit fraction

Cut a whole into 4 equal parts. One part is 1 fourth.

A fraction with 1 on top is called a unit fraction. It is just one
part.

1 half, 1 third and 1 tenth are unit fractions too. Each is one piece
of a whole.

```figure
(still (frac-bar-at 52 40 216 36 4 0 'warm))
(frac-bar-at 52 40 216 36 4 1 'warm)
(math 160 120 "1/4" 30)
(if (>= (said) 1) (text 160 165 "1 on top: one part" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (math 90 205 "1/2" 20)
    (math 160 205 "1/3" 20)
    (math 230 205 "1/10" 20)))
```

---

## Five fourths

Now take 1 fourth again and again. Count them as they come: 1, 2, 3,
4, 5.

You took 1 fourth 5 times. That is 5 fourths.

5 fourths is more than a whole. The first 4 fill one bar, and the
fifth one starts a new bar.

```figure
(define k (min 5 (floor (modulo (seconds) 8))))
(frac-bar-at 52 40 216 34 4 (min 4 k) 'warm)
(frac-bar-at 52 100 216 34 4 (max 0 (- k 4)) 'warm)
(for-range 0 k
  (lambda (i)
    (text (+ 79 (* 54 (modulo i 4))) (+ 32 (* 60 (quotient i 4))) (fmt (+ i 1) 0) 'centre 'small 'bold)))
(if (>= (said) 1) (math 160 170 "1/4 + 1/4 + 1/4 + 1/4 + 1/4 = 5/4" 18))
(if (>= (said) 2) (text 160 205 "4 fourths fill 1 whole" 'centre 'small))
```

---

## Times a unit fraction

Adding 1 fourth 5 times is the same as 5 times 1 fourth.

So $5/4 = 5 * (1/4)$.

```say
(say "So 5 fourths equals 5 times 1 fourth.")
```

On a number line, that is 5 jumps of 1 fourth from 0. Watch where
they land.

5 fourths is a multiple of 1 fourth, just as 15 is a multiple of 3.

```figure
(still (m4p3-line 30 290 110 2 4 'whole))
(set! %nl (list 30 290 110 0 2))
(define k (if (>= (said) 2) (min 5 (floor (modulo (seconds) 8))) 5))
(m4p3-jumps 0 k 4 'warm)
(if (= k 5) (nl-mark (/ 5 4) 'warm))
(if (>= (said) 1) (math 160 180 "5/4 = 5 * (1/4)" 24))
(if (>= (said) 3) (text 160 220 "like 15 = 5 * 3" 'centre 'small))
```

---

## The top number says how many

In any fraction, the top number says how many unit fractions you take.

Watch the thirds. 1 third, 2 thirds, 3 thirds, and on and on.

Each time, the top number goes up by 1. The bottom stays 3, because
each jump is still 1 third.

```figure
(define n (+ 1 (floor (modulo (seconds) 10))))
(still (m4p3-line 30 290 110 4 3 'whole))
(set! %nl (list 30 290 110 0 4))
(m4p3-jumps 0 n 3 'warm)
(math 160 180 (string-append (m4p3-s n 3) " = " (fmt n 0) " * (1/3)") 22)
(if (>= (said) 2) (text 160 220 "only the top grows" 'centre 'small 'bold))
```

---

## A mistake to watch for

Some people write 3 times 1 fifth as 3 fifteenths. They multiply the
bottom too.

But look: 3 fifteenths is the same size as just 1 fifth!

Taking 1 fifth 3 times must give more than 1 fifth. So 3 fifteenths
is wrong.

The right answer is 3 fifths. Each part is still 1 fifth. Only the
number of parts grows.

```figure
(still (frac-bar 0 5 1 'cool "1/5"))
(frac-bar 1 15 (if (>= (said) 1) 3 0) 'bad "3/15")
(if (>= (said) 1) (text 188 128 "the same as 1/5" 'centre 'small 'bold))
(if (>= (said) 3) (frac-bar 2 5 3 'warm "3/5"))
```

---

## An example, slowly

Let's write 6 fifths as a whole number times a unit fraction.

The bottom number is 5. So the unit fraction is 1 fifth.

The top number is 6. So you take 6 of them.

That gives 6 fifths equals 6 times 1 fifth.

```figure
(still (math 160 40 "6/5" 30))
(if (>= (said) 1) (text 160 90 "unit fraction: 1/5" 'centre 'body))
(if (>= (said) 2)
  (begin
    (m4p3-wholes 52 110 216 26 6 5 'warm)
    (text 160 182 "6 of them" 'centre 'small)))
(if (>= (said) 3) (math 160 218 "6/5 = 6 * (1/5)" 24))
```

---

## Quarter hours

You meet this on a clock. An hour is cut into 4 quarter hours. Each
one is 15 minutes.

Now count quarter hours: 1, 2, 3, 4, and 5.

5 quarter hours is 5 times 1 fourth of an hour. That is 5 fourths of
an hour: 1 hour and 15 minutes.

```figure
(still (clock-dial 100 115 80))
(define k (if (>= (said) 1) (min 5 (floor (modulo (seconds) 8))) 1))
(clock-hands 100 115 80 (+ 12 (floor (/ (* 15 k) 60))) (modulo (* 15 k) 60))
(text 250 60 (string-append (fmt k 0) " quarter") 'centre 'small)
(text 250 76 (if (= k 1) "hour" "hours") 'centre 'small)
(text 250 100 (string-append (fmt (* 15 k) 0) " minutes") 'centre 'small)
(if (>= (said) 2) (math 250 160 "5 * (1/4) = 5/4" 16))
```

---

## In short

A unit fraction is one part of a whole, with 1 on top.

Any fraction is a number of unit fractions. The top number says how
many.

So 5 fourths is 5 times 1 fourth, and 7 eighths is 7 times 1 eighth.

```figure
(still (math 160 60 "1/4" 30))
(if (>= (said) 1) (text 160 110 "top: how many" 'centre 'body))
(if (>= (said) 2)
  (begin
    (math 160 160 "5/4 = 5 * (1/4)" 22)
    (math 160 205 "7/8 = 7 * (1/8)" 22)))
```
