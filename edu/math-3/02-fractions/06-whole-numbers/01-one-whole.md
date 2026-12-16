# One whole

```lesson
(objective "Write 1 as a fraction whose numerator and denominator are the same, such as 4/4.")
(standards "3.NF.A.3c")
(minutes 15)
```

You can write 1 whole as a fraction: $4/4 = 1$.

When every part of a whole is shaded, the whole is shaded. A bar in 4
equal parts with all 4 shaded shows $4/4$. That is 1 whole.

```figure
(define c (choice 'b '("2" "3" "4" "6" "8") "Parts"))
(define b (list-ref '(2 3 4 6 8) c))
(frac-bar-at 40 40 240 44 b b 'warm)
(fr-line 40 280 140 1 b 'whole)
(fr-point b b 'warm)
(math 160 200 (string-append (fr-s b b) " = 1") 24)
```

```check
(fraction
  (ask "A bar is cut into 6 equal parts. All 6 are shaded. Write the fraction that is shaded.")
  (answer 6 6) (true "6/6 = 1")
  (wrong-if (1 6) "1/6 is just 1 part. All 6 parts are shaded.")
  (wrong-if (6 1) "The denominator counts the equal parts in the whole: 6. The 6 shaded parts go on top.")
  (hint "Count the shaded parts and all the parts."))
```

---

## Same top and bottom

When the numerator and the denominator are the same, the fraction is
1 whole. $2/2$, $3/3$, $6/6$ and $8/8$ all equal 1.

On a number line, they are all at the point 1.

```check
(choice
  (ask "Which fraction is equal to 1?")
  (right "8/8" (true "8/8 = 1"))
  (wrong "1/8" (false "1/8 = 1")
    "1/8 is just 1 of 8 parts. You need all 8 parts to make 1 whole.")
  (wrong "8/1" (false "8/1 = 1")
    "8/1 means 8 wholes, each not cut. 1 whole is 8 parts out of 8.")
  (hint "Which fraction has all of its parts?"))
```

---

## Worked example

```example
(example
(problem "Write 1 whole as a fraction in thirds.")
(step "Thirds: the whole is cut into 3 equal parts. The denominator is 3.")
(step "The whole is all 3 parts. The numerator is 3.")
(answer "1 = 3/3."))
```

```example
(example
(problem "Write 1 whole as a fraction in eighths.")
(step "Eighths: the denominator is 8.")
(step (choice (ask "How many eighths make the whole?")
  (right "8")
  (wrong "1"
    "1 eighth is just 1 part. The whole is all 8 parts.")))
(answer "1 = 8/8."))
```

---

## Practice

```check
(fraction
  (ask "Write 1 as a fraction with denominator 4.")
  (answer 4 4) (true "4/4 = 1")
  (wrong-if (1 4) "1/4 is 1 part. 1 whole is all 4 fourths.")
  (hint "How many fourths fill the whole?"))
```

```check
(choice
  (ask "Is" (math "6/6") "less than 1, equal to 1, or greater than 1?")
  (right "Equal to 1" (true "6/6 = 1"))
  (wrong "Greater than 1" (false "6/6 > 1")
    "6/6 has big numbers, but it is 6 of 6 parts: exactly 1 whole.")
  (wrong "Less than 1" (false "6/6 < 1")
    "6/6 is all 6 sixths. Nothing is missing, so it is the whole.")
  (hint "6 parts out of 6."))
```

---

```check
(fraction
  (ask "Jo eats a whole pizza cut into 8 equal slices. Write the fraction of the pizza she eats, in eighths.")
  (answer 8 8) (true "8/8 = 1")
  (wrong-if (1 8) "1/8 is 1 slice. Jo eats all 8 slices.")
  (hint "A whole pizza is all of its slices."))
```

So: a fraction with the same numerator and denominator, like $4/4$, is
1 whole.

# Lecture

## Fill every part

Here is a bar in 4 equal parts. Watch the parts fill up.

1 fourth. 2 fourths. 3 fourths. 4 fourths.

When all 4 parts are shaded, the whole bar is shaded. So 4 fourths is 1 whole.

```figure
(define k (if (>= (said) 2) 4 (+ 1 (modulo (floor (/ (seconds) 1.2)) 4))))
(frac-bar-at 40 50 240 50 4 k 'warm)
(math 160 150 (fr-s k 4) 30)
(if (>= (said) 2) (text 160 210 "4/4 = 1 whole" 'centre 'big 'bold))
```

---

## Two numbers

A fraction has 2 numbers. The top number is the numerator. The bottom number is the denominator.

The denominator tells how many equal parts make the whole.

The numerator tells how many of those parts you have.

In 4 fourths, the 2 numbers are the same. You have all the parts. So it is 1 whole.

```figure
(still (math 90 120 "4/4" 44))
(if (>= (said) 0)
  (begin
    (text 145 92 "numerator" 'left 'small 'bold)
    (text 145 160 "denominator" 'left 'small 'bold)))
(if (>= (said) 1) (text 145 178 "parts in the whole" 'left 'small))
(if (>= (said) 2) (text 145 110 "parts you have" 'left 'small))
(if (>= (said) 3) (text 160 216 "the same: 1 whole" 'centre 'body 'bold))
```

---

## Many names for 1

Any number of parts works.

Here are 2 halves, 3 thirds, 6 sixths and 8 eighths.

Each bar is all shaded. Each one is 1 whole. When the top and bottom numbers are the same, the fraction is 1.

```figure
(frac-bar 0 2 2 'warm "2/2")
(if (>= (said) 1)
  (begin
    (frac-bar 1 3 3 'warm "3/3")
    (frac-bar 2 6 6 'warm "6/6")
    (frac-bar 3 8 8 'warm "8/8")))
```

---

## On the number line

Now use a number line. Cut the interval from 0 to 1 into 4 equal parts.

Count the parts from 0. 1 fourth, 2 fourths, 3 fourths, 4 fourths.

4 fourths lands right on 1. They are the same point.

```figure
(still (fr-line 40 280 130 1 4 'whole))
(if (= (said) 1)
  (for-range 0 4 (lambda (i) (nl-jump (/ i 4) (/ (+ i 1) 4) 'warm))))
(if (>= (said) 2)
  (begin
    (fr-point 4 4 'warm)
    (text 160 200 "4/4 is at 1" 'centre 'body 'bold)))
```

---

## A slip to watch for

Here is a slip people make. Which one is 1: 1 eighth, or 8 eighths?

1 eighth is just 1 small part. It is much less than 1.

8 eighths is all 8 parts. That is the whole.

And 8 over 1 is something else again. It means 8 wholes, not 1.

```figure
(if (>= (said) 1) (frac-bar 0 8 1 'warm "1/8"))
(if (>= (said) 2) (frac-bar 1 8 8 'warm "8/8"))
(if (>= (said) 1) (text 188 150 "1/8: less than 1" 'centre 'small))
(if (>= (said) 2) (text 188 172 "8/8: 1 whole" 'centre 'small 'bold))
(if (>= (said) 3) (text 188 206 "8/1: 8 wholes" 'centre 'small))
```

---

## An example, slowly

Let's write 1 whole in thirds.

Thirds means the whole is cut into 3 equal parts. So the denominator is 3.

The whole is all 3 parts. So the numerator is 3 too.

So 1 whole equals 3 thirds.

```figure
(frac-bar-at 40 50 240 50 3 (if (>= (said) 2) 3 0) 'warm)
(if (= (said) 1)
  (begin
    (text 160 150 "?" 'centre 'big 'bold)
    (line 148 157 172 157 'ink 2)
    (text 160 180 "3" 'centre 'big 'bold)))
(if (= (said) 2) (math 160 160 "3/3" 30))
(if (>= (said) 3) (math 160 160 "3/3 = 1" 30))
```

---

## A whole pizza

Jo has a pizza. It is cut into 8 equal slices.

She eats the slices one by one.

When she has eaten all 8, she ate 8 eighths. That is the whole pizza.

```figure
(define k (cond ((= (said) 0) 0) ((= (said) 1) (min 8 (floor (seconds)))) (else 8)))
(frac-circle 110 115 75 8 k 'warm)
(if (>= (said) 1) (text 250 100 (string-append (fmt k 0) " eaten") 'centre 'body))
(if (>= (said) 2) (math 250 150 "8/8 = 1" 22))
```

---

## In short

A fraction with the same top and bottom number is 1 whole.

The bottom number says how many parts make the whole. The top says how many you have.

When you have them all, you have 1 whole: 2 halves, 4 fourths, 8 eighths.

```figure
(still (frac-bar-at 40 40 240 44 4 4 'warm))
(math 160 130 "4/4 = 1" 30)
(if (>= (said) 2) (text 160 200 "2/2 = 4/4 = 8/8 = 1" 'centre 'body 'bold))
```
