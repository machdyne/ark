# Mixed numbers as fractions

```lesson
(objective "Add and subtract mixed numbers with unlike denominators by first writing each one as a fraction greater than 1.")
(standards "5.NF.A.1")
(minutes 25)
```

There is a second way to add and subtract mixed numbers: write each
one as a fraction greater than 1 first. Then there is nothing to
regroup.

Remember: $2 1/3$ is 2 wholes and 1 third. Each whole is $3/3$, so

$$ 2 1/3 = 3/3 + 3/3 + 1/3 = 7/3 $$

```figure
(frac-bar-at 30 60 80 30 3 3 'cool)
(frac-bar-at 120 60 80 30 3 3 'cool)
(frac-bar-at 210 60 80 30 3 1 'cool)
(math 160 140 "2 1/3 = 7/3" 24)
(caption "7 thirds are shaded.")
```

```check
(fraction
  (ask "Write" (math "3 2/5") "as a fraction greater than 1.")
  (answer 17 5) (true "3 2/5 = 17/5")
  (wrong-if (6 5) "That multiplies 3 by the numerator, 2. Each whole is 5 fifths, so 3 wholes are 3 x 5 = 15 fifths. 15 + 2 = 17.")
  (wrong-if (32 5) "Do not put the 3 and the 2 side by side. 3 x 5 = 15, then 15 + 2 = 17.")
  (hint "Each whole is 5/5.")
  (hint "3 x 5 + 2 = ?"))
```

---

## Adding this way

$$ 2 1/3 + 1 3/4 = 7/3 + 7/4 $$

A common denominator is 12:

$$ 7/3 + 7/4 = 28/12 + 21/12 = 49/12 $$

$49 ÷ 12 = 4 R 1$, so $49/12 = 4 1/12$.

```check
(fraction
  (ask "Find" (math "1 1/2 + 1 2/3") "by writing each as a fraction first.")
  (answer 19 6) (equivalent) (true "3/2 + 5/3 = 19/6")
  (wrong-if (8 5) "Do not add the tops and the bottoms. Use sixths: 9/6 + 10/6.")
  (hint "1 1/2 = 3/2 and 1 2/3 = 5/3.")
  (hint "3/2 = 9/6 and 5/3 = 10/6."))
```

---

## Subtracting this way

$$ 3 1/4 - 1 2/3 = 13/4 - 5/3 $$

$$ 13/4 - 5/3 = 39/12 - 20/12 = 19/12 = 1 7/12 $$

You do not need to regroup: $39/12$ is already more than $20/12$.

```check
(fraction
  (ask "Find" (math "2 1/2 - 1 3/4") "by writing each as a fraction first.")
  (answer 3 4) (equivalent) (true "5/2 - 7/4 = 3/4")
  (wrong-if (5 4) "That takes 2/4 from 3/4, the wrong way round. As fractions: 10/4 - 7/4 = 3/4.")
  (hint "2 1/2 = 5/2 = 10/4.")
  (hint "1 3/4 = 7/4."))
```

---

## Worked example

```example
(example
  (problem "Find 1 5/6 + 2 1/4.")
  (step "As fractions: 11/6 + 9/4.")
  (step "In twelfths: 22/12 + 27/12 = 49/12.")
  (step "49 ÷ 12 = 4 R 1, so 49/12 = 4 1/12.")
  (answer "1 5/6 + 2 1/4 = 4 1/12."))
```

```example
(example
  (problem "Find 4 1/3 - 2 1/2.")
  (step "As fractions: 13/3 - 5/2.")
  (step (fraction (ask "In sixths: 26/6 - 15/6 = ?") (answer 11 6) (equivalent) (true "26/6 - 15/6 = 11/6")
    (wrong-if (11 12) "The parts are sixths. Keep the denominator 6 and subtract only the numerators.")))
  (answer "4 1/3 - 2 1/2 = 11/6 = 1 5/6."))
```

---

## Practice

```check
(fraction
  (ask "Write" (math "4 3/8") "as a fraction greater than 1.")
  (answer 35 8) (true "4 3/8 = 35/8")
  (wrong-if (7 8) "4 wholes are 32 eighths, not 4. 32 + 3 = 35.")
  (hint "4 x 8 + 3 = ?"))
```

```check
(fraction
  (ask "Find" (math "2 1/5 + 1 1/2") ". Write it any way you like.")
  (answer 37 10) (equivalent) (true "2 1/5 + 1 1/2 = 37/10")
  (wrong-if (23 7) "Do not add the denominators. In tenths: 22/10 + 15/10.")
  (hint "11/5 + 3/2.")
  (hint "22/10 + 15/10 = ?"))
```

---

```check
(fraction
  (ask "Find" (math "3 1/6 - 1 2/3") ".")
  (answer 3 2) (equivalent) (true "3 1/6 - 1 2/3 = 3/2")
  (wrong-if (5 2) "That takes 1/6 from 4/6, the wrong way round. As fractions: 19/6 - 10/6 = 9/6.")
  (hint "19/6 - 5/3.")
  (hint "5/3 = 10/6."))
```

```check
(choice
  (ask "Which way gives the right answer for" (math "2 3/4 + 1 2/3") "?")
  (right "Both: wholes and parts, or fractions greater than 1" (true "11/4 + 5/3 = 4 5/12"))
  (wrong "Only adding the wholes and the parts"
    "Writing each as a fraction greater than 1 also works: 11/4 + 5/3 = 33/12 + 20/12 = 53/12 = 4 5/12.")
  (wrong "Only fractions greater than 1"
    "Wholes and parts also works: 3 + 9/12 + 8/12 = 3 + 17/12 = 4 5/12.")
  (hint "Try both ways. Do you get the same answer?"))
```

Writing mixed numbers as fractions greater than 1 means you never need
to regroup in the middle.

# Lecture

## A second way

You can already add and subtract mixed numbers. You work the wholes and
the parts in two piles, and sometimes you regroup.

Regrouping is the tricky part. It is easy to forget, or to do the wrong
way round.

Here is a second way. Write each mixed number as a fraction greater
than 1 first. Then there is nothing to regroup.

```figure
(still (math 160 55 "3 1/4 - 1 2/3" 24))
(if (>= (said) 1)
  (begin
    (math 160 105 "3 3/12 = 2 15/12" 20)
    (text 160 135 "regroup: easy to forget" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (math 160 180 "13/4 - 5/3" 24)
    (text 160 212 "nothing to regroup" 'centre 'small 'bold)))
```

---

## Wholes into parts

Take two and one third. That is 2 wholes and 1 third.

Cut each whole into thirds. Each whole is 3 thirds, so 2 wholes are 6
thirds.

Add the 1 third: 6 plus 1 is 7. So two and one third is seven thirds.

```figure
(define c (>= (said) 1))
(frac-bar-at 30 60 80 30 (if c 3 1) (if c 3 1) 'cool)
(frac-bar-at 120 60 80 30 (if c 3 1) (if c 3 1) 'cool)
(frac-bar-at 210 60 80 30 3 1 'cool)
(text 70 110 (if c "3 thirds" "1 whole") 'centre 'small)
(text 160 110 (if c "3 thirds" "1 whole") 'centre 'small)
(text 250 110 "1 third" 'centre 'small)
(if c (text 160 145 "2 wholes = 6 thirds" 'centre 'body))
(math 160 190 (if (>= (said) 2) "2 1/3 = 7/3" "2 1/3") 24)
```

---

## A quick count

There is a quick way to count the parts. Multiply the whole number by
the denominator. That counts the parts in the wholes.

Then add the numerator. For three and two fifths: 3 times 5 is 15, and
15 plus 2 is 17. So it is seventeen fifths.

The denominator stays the same. The parts are still fifths.

```figure
(still (math 160 55 "3 2/5" 26))
(text 160 95 "wholes × denominator" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 160 125 "3 × 5 = 15 fifths" 'centre 'body)
    (text 160 150 "15 + 2 = 17" 'centre 'body 'bold)))
(if (>= (said) 2) (math 160 195 "3 2/5 = 17/5" 24))
```

---

## Adding this way

Now add two and one third plus one and three fourths.

Write both as fractions. Two and one third is seven thirds. One and
three fourths is seven fourths, since 4 plus 3 is 7.

Use twelfths. Seven thirds is 28 twelfths. Seven fourths is 21
twelfths.

Add the numerators: 28 plus 21 is 49. The sum is 49 twelfths.

```figure
(define s (min 3 (said)))
(math 160 52 "2 1/3 + 1 3/4" 22)
(if (>= s 1) (math 160 95 "7/3 + 7/4" 22))
(if (>= s 2) (math 160 138 "28/12 + 21/12" 22))
(if (>= s 3) (math 160 181 "49/12" 22))
```

---

## Back to a mixed number

Forty-nine twelfths is a right answer. But how many wholes is it?

Each whole is 12 twelfths. And 49 divided by 12 is 4, with 1 left over.

So 49 twelfths is 4 wholes and 1 twelfth: four and one twelfth.

```figure
(still (math 160 55 "49/12" 24))
(if (>= (said) 1)
  (begin
    (for-range 0 4 (lambda (i)
      (frac-bar-at (+ 25 (* 55 i)) 85 48 30 1 1 'cool)
      (text (+ 49 (* 55 i)) 132 "12/12" 'centre 'small)))
    (m5p3-thin 245 85 48 30 12 1 'warm)
    (text 269 132 "1/12" 'centre 'small)
    (text 160 160 "49 ÷ 12 = 4, 1 left" 'centre 'body)))
(if (>= (said) 2) (math 160 205 "49/12 = 4 1/12" 22))
```

---

## Subtracting this way

Now subtract: three and one fourth minus one and two thirds. In the
last lesson, you had to regroup a whole for this one.

As fractions: 3 times 4, plus 1, is 13 fourths. And 1 times 3, plus 2,
is 5 thirds.

In twelfths, that is 39 twelfths minus 20 twelfths. The difference is
19 twelfths.

39 is already more than 20, so there is nothing to regroup. And 19
twelfths is 1 and 7 twelfths, the same answer as before.

```figure
(define s (min 3 (said)))
(math 160 52 "3 1/4 - 1 2/3" 22)
(if (>= s 1) (math 160 95 "13/4 - 5/3" 22))
(if (>= s 2) (math 160 138 "39/12 - 20/12 = 19/12" 22))
(if (>= s 3)
  (begin
    (math 160 181 "19/12 = 1 7/12" 22)
    (text 160 212 "39 > 20: nothing to regroup" 'centre 'small 'bold)))
```

---

## Why nothing to regroup

Why is there nothing to regroup? Writing 13 fourths breaks every whole
into fourths at the start.

Regrouping breaks just one whole, when you need it. This way breaks
them all at once.

So there are always enough parts to take away.

```figure
(still
  (for-range 0 3 (lambda (i) (frac-bar-at (+ 25 (* 70 i)) 60 60 30 4 4 'cool)))
  (frac-bar-at 235 60 60 30 4 1 'cool)
  (text 160 120 "13/4: every whole in fourths" 'centre 'body))
(if (>= (said) 1) (text 160 160 "regrouping: one whole, when needed" 'centre 'small))
(if (>= (said) 2) (text 160 200 "always enough parts" 'centre 'body 'bold))
```

---

## A common slip

Here is a slip to watch for. To write three and two fifths as a
fraction, some people multiply 3 by 2. They get six fifths.

But six fifths is only a bit more than 1. Three and two fifths is more
than 3.

Each whole is 5 fifths. So 3 times 5 is 15, and 15 plus 2 is 17. The
right answer is seventeen fifths.

```figure
(still (math 160 55 "3 2/5" 26))
(math 120 105 "6/5" 22)
(text 220 100 "from 3 × 2 ?" 'centre 'small)
(if (>= (said) 1)
  (begin
    (line 100 85 140 115 'ink 2)
    (text 160 140 "6/5 is a bit more than 1" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 170 "3 × 5 + 2 = 17" 'centre 'body 'bold)
    (math 160 208 "3 2/5 = 17/5" 22)))
```

---

## An example, slowly

Let us find four and one third minus two and one half.

As fractions: 4 times 3, plus 1, is 13 thirds. And 2 times 2, plus 1,
is 5 halves.

Use sixths. Thirteen thirds is 26 sixths. Five halves is 15 sixths.

Subtract: 26 minus 15 is 11. The difference is 11 sixths.

And 11 divided by 6 is 1, with 5 left over. So the answer is 1 and 5
sixths.

```figure
(define s (min 4 (said)))
(math 160 52 "4 1/3 - 2 1/2" 22)
(if (>= s 1) (math 160 92 "13/3 - 5/2" 22))
(if (>= s 2) (math 160 132 "26/6 - 15/6" 22))
(if (>= s 3) (math 160 172 (if (>= s 4) "11/6 = 1 5/6" "11/6") 22))
(if (>= s 4) (text 160 210 "11 ÷ 6 = 1, 5 left" 'centre 'body))
```

---

## In short

Both ways give the same answer. Choose the one that is easier for you.

With fractions greater than 1, you never regroup in the middle. But the
numbers get bigger.

So write each mixed number as a fraction, and use a common denominator.
Add or subtract, then turn the answer back into a mixed number. Next,
you will try it yourself.

```figure
(still (text 160 40 "two ways, one answer" 'centre 'body 'bold))
(math 160 85 "3 1/4 - 1 2/3 = 1 7/12" 20)
(if (>= (said) 1)
  (begin
    (text 160 125 "as fractions: no regrouping" 'centre 'small)
    (text 160 145 "but bigger numbers" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 180 "fraction, common denominator," 'centre 'small 'bold)
    (text 160 198 "add or subtract, then a mixed number" 'centre 'small 'bold)))
```
