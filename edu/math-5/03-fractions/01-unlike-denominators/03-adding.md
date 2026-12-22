# Adding with unlike denominators

```lesson
(objective "Add two fractions with unlike denominators by writing equivalent fractions with a common denominator, such as 2/3 + 5/4 = 8/12 + 15/12 = 23/12.")
(standards "5.NF.A.1")
(minutes 25)
```

You can add any two fractions. Write them with a common denominator,
then add the numerators.

Find $1/3 + 1/2$. A common denominator is 6.

$$ 1/3 + 1/2 = 2/6 + 3/6 = 5/6 $$

```figure
(frac-bar 0 3 1 'cool "1/3")
(frac-bar 1 2 1 'warm "1/2")
(m5p3-sum 80 132 216 30 6 2 3)
(math 40 153 "5/6" 22)
(caption "In sixths: 2/6 + 3/6 = 5/6")
```

```check
(fraction
  (ask "Find" (math "1/4 + 2/3") ".")
  (answer 11 12) (equivalent) (true "1/4 + 2/3 = 11/12")
  (wrong-if (3 7) "Adding the tops and the bottoms changes the size of the parts. Use twelfths: 3/12 + 8/12.")
  (wrong-if (3 12) "Write both in twelfths first: 1/4 = 3/12 and 2/3 = 8/12.")
  (hint "Use the denominator 12.")
  (hint "1/4 = 3/12 and 2/3 = 8/12."))
```

---

## Sums greater than 1

$$ 2/3 + 5/4 $$

The product $3 * 4 = 12$ is a common denominator.

- $2/3 = 8/12$, because $2 * 4 = 8$ and $3 * 4 = 12$.
- $5/4 = 15/12$, because $5 * 3 = 15$ and $4 * 3 = 12$.

So $2/3 + 5/4 = 8/12 + 15/12 = 23/12$, which is $1 11/12$.

```check
(fraction
  (ask "Find" (math "3/4 + 1/2") ". You may write it as a fraction or a mixed number.")
  (answer 5 4) (equivalent) (true "3/4 + 1/2 = 5/4")
  (wrong-if (4 6) "Do not add the denominators. Write 1/2 as 2/4, then 3/4 + 2/4.")
  (wrong-if (4 4) "1/2 is 2 fourths, not 1. So 3/4 + 2/4 = 5/4.")
  (hint "1/2 = 2/4.")
  (hint "3/4 + 2/4 = ?"))
```

---

## On a number line

A sum is one jump after another. Here $1/2 + 1/3$: a jump of $3/6$,
then a jump of $2/6$. The line is cut into sixths, so both jumps fit
its marks.

```figure
(m5p3-line 30 290 130 1 6 'frac)
(nl-jump 0 0.5 'cool "1/2 = 3/6")
(nl-jump 0.5 (/ 5 6) 'warm "1/3 = 2/6")
(nl-mark (/ 5 6) 'warm)
(caption "1/2 + 1/3 = 5/6")
```

```check
(choice
  (ask "On a number line cut into sixths, where does" (math "1/2 + 1/6") "land?")
  (right "At 4/6" (true "1/2 + 1/6 = 4/6"))
  (wrong "At 2/8"
    "That adds the denominators. On the line, 1/2 is 3/6. One more sixth is 4/6.")
  (wrong "At 2/6"
    "1/2 is at 3/6, not 1/6. Start there and jump 1 sixth.")
  (hint "Where is 1/2 on a line cut into sixths?"))
```

---

## Worked example

```example
(example
  (problem "Find 2/5 + 1/3.")
  (step "Common denominator: 5 x 3 = 15.")
  (step "2/5 = 6/15 and 1/3 = 5/15.")
  (step "6/15 + 5/15 = 11/15.")
  (answer "2/5 + 1/3 = 11/15."))
```

```example
(example
  (problem "Find 5/6 + 3/4.")
  (step "12 is a multiple of 6 and of 4.")
  (step "5/6 = 10/12 and 3/4 = 9/12.")
  (step (fraction (ask "10/12 + 9/12 = ?") (answer 19 12) (equivalent) (true "10/12 + 9/12 = 19/12")
    (wrong-if (19 24) "The parts are twelfths. Keep the 12 and add the numerators.")))
  (answer "5/6 + 3/4 = 19/12 = 1 7/12."))
```

---

## Practice

```check
(fraction
  (ask "Find" (math "1/2 + 2/5") ".")
  (answer 9 10) (equivalent) (true "1/2 + 2/5 = 9/10")
  (wrong-if (3 7) "Halves and fifths are different sizes. Use tenths: 5/10 + 4/10.")
  (hint "Use the denominator 10."))
```

```check
(fraction
  (ask "Find" (math "3/8 + 1/4") ".")
  (answer 5 8) (equivalent) (true "3/8 + 1/4 = 5/8")
  (wrong-if (4 12) "Do not add the denominators. 1/4 = 2/8.")
  (wrong-if (4 8) "1/4 is 2 eighths, not 1. So 3/8 + 2/8 = 5/8.")
  (hint "8 is a multiple of 4."))
```

---

```check
(fraction
  (ask "Find" (math "2/3 + 4/5") ". You may write it as a fraction or a mixed number.")
  (answer 22 15) (equivalent) (true "2/3 + 4/5 = 22/15")
  (wrong-if (6 8) "Adding tops and bottoms gives 6/8, which is less than 1. But 4/5 alone is almost 1. Use fifteenths.")
  (wrong-if (6 15) "Write both in fifteenths first: 2/3 = 10/15 and 4/5 = 12/15.")
  (hint "Use 15.")
  (hint "10/15 + 12/15 = ?"))
```

```check
(fraction
  (ask "Find" (math "7/10 + 1/2") ".")
  (answer 12 10) (equivalent) (true "7/10 + 1/2 = 12/10")
  (wrong-if (8 12) "Do not add the denominators. 1/2 = 5/10.")
  (wrong-if (8 10) "1/2 is 5 tenths, not 1. 7/10 + 5/10 = 12/10.")
  (hint "1/2 = 5/10."))
```

To add with unlike denominators, write equivalent fractions with a
common denominator, then add the numerators.

# Lecture

## To the park and on

Lena walks two thirds of a mile to the park. Then Lena walks one fourth
of a mile more, to the shop. How far is that in all?

Thirds and fourths are unlike denominators. You already know the two
ideas you need: parts of the same size, and a common denominator.

Now you put them together, in three steps.

```figure
(still
  (math 160 70 "2/3 + 1/4" 26)
  (line 40 150 280 150 'ink 2)
  (dot 40 150 'ink)
  (dot 200 150 'ink)
  (dot 260 150 'ink)
  (text 120 140 "2/3 mile" 'centre 'small)
  (text 230 140 "1/4" 'centre 'small)
  (text 40 170 "home" 'centre 'small)
  (text 200 170 "park" 'centre 'small)
  (text 260 170 "shop" 'centre 'small))
(if (>= (said) 1) (text 160 195 "unlike denominators" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 215 "three steps" 'centre 'small))
```

---

## Step one: a common denominator

First, find a common denominator. Count by 4s: 4, 8, 12. Is 12 a
multiple of 3? Yes, since 3 times 4 is 12.

So 12 works. Here it is also the product of the denominators. Twelfths
fit both thirds and fourths.

```figure
(still (text 160 40 "step 1: a common denominator" 'centre 'body 'bold))
(text 160 80 "multiples of 4: 4, 8, 12" 'centre 'body)
(ring 259 75 13 'ink 1.5)
(text 160 110 "3 × 4 = 12" 'centre 'body)
(if (>= (said) 1) (text 160 160 "use twelfths" 'centre 'big 'bold))
```

---

## Step two: equivalent fractions

Next, write each fraction in twelfths. For thirds, 3 times 4 is 12. So
multiply the top by 4 as well: 2 times 4 is 8. Two thirds is 8 twelfths.

For fourths, 4 times 3 is 12. So multiply the top by 3: 1 times 3 is 3.
One fourth is 3 twelfths.

The bars show it. The shaded amounts stay the same. Only the cuts
change.

```figure
(frac-bar 0 12 8 'cool "8/12")
(if (>= (said) 1)
  (frac-bar 1 12 3 'warm "3/12")
  (frac-bar 1 4 1 'warm "1/4"))
(text 160 140 "step 2: equivalent fractions" 'centre 'body 'bold)
(math 90 180 "2/3 = 8/12" 22)
(if (>= (said) 1) (math 230 180 "1/4 = 3/12" 22))
(if (>= (said) 2) (text 160 214 "the same amounts, new cuts" 'centre 'small 'bold))
```

---

## Step three: add the numerators

Now both fractions are twelfths, so you can count them. 8 twelfths plus
3 twelfths is 11 twelfths.

Keep the denominator, 12. The parts are still twelfths.

So Lena walks eleven twelfths of a mile. That is a little less than 1
mile.

```figure
(still
  (frac-bar 0 12 8 'cool "8/12")
  (frac-bar 1 12 3 'warm "3/12"))
(m5p3-sum 80 132 216 30 12 8 3)
(math 40 153 "11/12" 22)
(text 160 190 "8 + 3 = 11 twelfths" 'centre 'body 'bold)
(if (= (said) 1) (text 160 212 "keep the denominator: 12" 'centre 'small))
(if (>= (said) 2) (text 160 212 "a little less than 1 mile" 'centre 'small))
```

---

## More than one whole

A sum can be more than 1. Try two thirds plus five fourths.

Use twelfths again. Two thirds is 8 twelfths. Five fourths is 15
twelfths, since 5 times 3 is 15.

Add the numerators: 8 plus 15 is 23. So the sum is 23 twelfths.

Twelve twelfths make 1 whole. So 23 twelfths is 1 whole and 11 more
twelfths: 1 and 11 twelfths.

```figure
(define s (min 3 (said)))
(math 160 50 (list-ref '("2/3 + 5/4" "8/12 + 15/12" "23/12" "23/12 = 1 11/12") s) 24)
(m5p3-line 30 290 180 2 12 'whole)
(if (>= s 1)
  (begin
    (nl-jump 0 (/ 8 12) 'cool "8/12")
    (nl-jump (/ 8 12) (/ 23 12) 'warm "15/12")))
(if (>= s 2) (nl-mark (/ 23 12) 'ink))
```

---

## A common slip

Here is a slip to watch for. Someone adds two thirds and four fifths.
They add the tops and the bottoms, and get six eighths.

Check it with sense. Four fifths alone is almost 1. Adding two thirds
must give more than 1. But six eighths is less than 1.

Use fifteenths instead. Two thirds is 10 fifteenths, and four fifths is
12 fifteenths. The sum is 22 fifteenths, which is more than 1.

```figure
(math 150 55 "2/3 + 4/5 = 6/8" 24)
(text 250 55 "?" 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (text 160 100 "4/5 is almost 1: the sum must pass 1" 'centre 'small)
    (text 160 122 "but 6/8 is less than 1" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (math 160 165 "10/15 + 12/15 = 22/15" 22)
    (text 160 205 "more than 1: it makes sense" 'centre 'small 'bold)))
```

---

## An example, slowly

Let us add five sixths and three fourths.

Count by 6s: 6, 12. And 12 is a multiple of 4. So use 12. It is
smaller than the product, 24.

Five sixths: 6 times 2 is 12, so 5 times 2 is 10. That is 10 twelfths.

Three fourths: 4 times 3 is 12, so 3 times 3 is 9. That is 9 twelfths.

Add: 10 plus 9 is 19 twelfths. That is 1 whole and 7 twelfths.

```figure
(frac-bar 0 (if (>= (said) 2) 12 6) (if (>= (said) 2) 10 5) 'cool (if (>= (said) 2) "10/12" "5/6"))
(frac-bar 1 (if (>= (said) 3) 12 4) (if (>= (said) 3) 9 3) 'warm (if (>= (said) 3) "9/12" "3/4"))
(if (= (said) 1)
  (begin
    (text 160 145 "6, 12: and 12 = 4 × 3" 'centre 'body)
    (text 160 170 "use 12, not 24" 'centre 'small)))
(if (>= (said) 4)
  (begin
    (math 160 160 "10/12 + 9/12 = 19/12" 22)
    (math 160 200 "19/12 = 1 7/12" 22)))
```

---

## Does it make sense?

Does 1 and 7 twelfths make sense? Here it is on a number line.

Five sixths is close to 1. Three fourths is a bit less than 1.

So the sum should be a bit less than 2. And 1 and 7 twelfths is a bit
less than 2. It fits.

```figure
(m5p3-line 30 290 150 2 12 'whole)
(nl-mark (/ 19 12) 'warm)
(text (nl-x (/ 19 12)) 130 "1 7/12" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 160 60 "5/6: close to 1" 'centre 'body)
    (text 160 85 "3/4: a bit less than 1" 'centre 'body)))
(if (>= (said) 2) (text 160 210 "a bit less than 2: it fits" 'centre 'body 'bold))
```

---

## In short

To add fractions with unlike denominators, first find a common
denominator.

Then write each fraction as an equivalent fraction with that
denominator.

Last, add the numerators and keep the denominator. Check that the sum
makes sense. Next, you will try it yourself.

```figure
(still (text 160 50 "2/3 + 1/4 = 8/12 + 3/12 = 11/12" 'centre 'small 'bold))
(text 160 100 "find a common denominator" 'centre 'body)
(if (>= (said) 1) (text 160 135 "write equivalent fractions" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 170 "add the numerators," 'centre 'body)
    (text 160 192 "keep the denominator" 'centre 'body)))
```
