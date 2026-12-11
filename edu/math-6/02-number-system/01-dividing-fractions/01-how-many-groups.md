# How many groups fit?

```lesson
(objective "Divide a fraction by a fraction as \"how many groups\", with fraction bars and a number line, such as (3/4) ÷ (1/8) = 6 because six 1/8s fit in 3/4.")
(standards "6.NS.A.1")
(minutes 25)
```

You can divide a fraction by a fraction by asking how many groups of one fit in the other.

$12 ÷ 3$ asks: how many 3s fit in 12? In the same way, $(3/4) ÷ (1/8)$ asks: how many 1/8s fit in 3/4?

The top bar shows 3/4. The bar under it is the same whole, cut into eighths. 3/4 is the same as 6/8, so six 1/8s fit.

$$ (3/4) ÷ (1/8) = 6 $$

```figure
(frac-bar-at 40 30 240 26 4 3 'warm)
(text 290 48 "3/4" 'left 'small)
(m6p2-fit 40 90 240 1 8 6 1)
(text 290 108 "1/8s" 'left 'small)
(caption "six groups of 1/8 fit in 3/4")
```

```check
(number
  (ask "How many 1/4s fit in 3/4? That is" (math "(3/4) ÷ (1/4)") ".")
  (answer 3) (from "(3/4) ÷ (1/4)")
  (wrong-if 0.1875 "That is (3/4) x (1/4), a part of 3/4. The question asks how many 1/4s fit in 3/4.")
  (wrong-if 1 "1 is the whole. Count the fourths in 3/4: there are 3 of them.")
  (hint "3/4 is 3 fourths."))
```

---

## Jumps on a number line

A number line shows the same idea. Start at 0 and jump by 1/6 until you reach 1/2.

$(1/2) ÷ (1/6)$: 3 jumps of 1/6 reach 1/2, so the quotient is 3.

```figure
(m6p2-line 30 290 150 1 6 'frac)
(nl-jump 0 (/ 1 6) 'cool "1")
(nl-jump (/ 1 6) (/ 2 6) 'cool "2")
(nl-jump (/ 2 6) (/ 3 6) 'cool "3")
(caption "3 jumps of 1/6 from 0 to 1/2 (that is, 3/6)")
```

```check
(number
  (ask "How many jumps of 1/6 reach 2/3? That is" (math "(2/3) ÷ (1/6)") ".")
  (answer 4) (from "(2/3) ÷ (1/6)")
  (wrong-if 0.1111111111 "That is (2/3) x (1/6). Count jumps instead: 2/3 is the same as 4/6.")
  (wrong-if 2 "2 is the numerator of 2/3. In sixths, 2/3 is 4/6, so 4 jumps of 1/6 fit.")
  (hint "Write 2/3 in sixths.")
  (hint "2/3 = 4/6."))
```

---

## Groups bigger than one part

The groups do not have to be unit fractions. How many 3/8s fit in 3/4?

3/4 is 6 eighths. A group of 3/8 is 3 eighths. Two groups of 3 eighths make 6 eighths.

$$ (3/4) ÷ (3/8) = 2 $$

```figure
(frac-bar-at 40 30 240 26 4 3 'warm)
(text 290 48 "3/4" 'left 'small)
(m6p2-fit 40 90 240 1 8 6 3)
(text 290 108 "3/8s" 'left 'small)
(caption "two groups of 3/8 fit in 3/4")
```

```check
(number
  (ask "How many 2/9s fit in 2/3? That is" (math "(2/3) ÷ (2/9)") ".")
  (answer 3) (from "(2/3) ÷ (2/9)")
  (wrong-if 6 "6 is the number of ninths in 2/3. Each group is 2 ninths, so count groups of 2: 6 ÷ 2.")
  (wrong-if 1 "The two numerators are both 2, but the parts are not the same size. In ninths, 2/3 is 6/9.")
  (hint "Write 2/3 in ninths.")
  (hint "6 ninths in groups of 2 ninths."))
```

---

## A quotient can be bigger

$(3/4) ÷ (1/8) = 6$, and 6 is much bigger than 3/4. That is right: the groups are small, so many of them fit.

Dividing does not always give a smaller number. When you divide by a fraction less than 1, the quotient is bigger than the number you started with (if that number is greater than 0).

```check
(choice
  (ask "Without working it out: is" (math "(1/2) ÷ (1/10)") "more or less than 1/2?")
  (right "More: many tenths fit in 1/2" (true "(1/2) ÷ (1/10) > 1/2"))
  (wrong "Less: dividing makes numbers smaller"
    "That is true when you divide by a number greater than 1. Here the groups are tenths, and 5 of them fit in 1/2.")
  (wrong "Equal to 1/2"
    "Only dividing by 1 keeps a number the same. 1/10 is less than 1.")
  (hint "How many tenths are in 1/2?"))
```

---

## Check by multiplying

A quotient can be checked by multiplying. If six 1/8s fit in 3/4, then 6 groups of 1/8 make 3/4:

$$ 6 * (1/8) = 6/8 = 3/4 $$

```check
(choice
  (ask "Which multiplication checks" (math "(2/3) ÷ (1/6) = 4") "?")
  (right "4 x (1/6) = 2/3" (true "4 * (1/6) = 2/3"))
  (wrong "4 x (2/3) = 8/3" (false "4 * (2/3) = 2/3")
    "That multiplies by the number you divided. Check the groups: 4 groups of 1/6 should make 2/3.")
  (wrong "(2/3) x (1/6) = 1/9" (false "(2/3) * (1/6) = 4")
    "That multiplies the two fractions you started with. The check is the quotient times the group size.")
  (hint "Quotient x group size = the number you divided."))
```

---

## Worked example

```example
(example
  (problem "Find (5/6) ÷ (1/12).")
  (step "The question: how many 1/12s fit in 5/6?")
  (step "Write 5/6 in twelfths: 5/6 = 10/12.")
  (step "10/12 is 10 twelfths, so ten 1/12s fit.")
  (step "Check: 10 x (1/12) = 10/12 = 5/6.")
  (answer "(5/6) ÷ (1/12) = 10"))
```

```check
(number
  (ask "Now you: how many 1/10s fit in 3/5? Find" (math "(3/5) ÷ (1/10)") ".")
  (answer 6) (from "(3/5) ÷ (1/10)")
  (wrong-if 3 "3 is the numerator of 3/5. In tenths, 3/5 is 6/10, so six 1/10s fit.")
  (wrong-if 0.06 "That is (3/5) x (1/10). Count how many tenths are in 3/5 instead.")
  (hint "3/5 = ?/10"))
```

---

## Practice

```check
(number
  (ask "Find" (math "(1/2) ÷ (1/8)") ".")
  (answer 4) (from "(1/2) ÷ (1/8)")
  (wrong-if 0.0625 "That is (1/2) x (1/8). How many eighths fit in 1/2? 1/2 = 4/8.")
  (hint "1/2 = 4/8."))
```

```check
(number
  (ask "Find" (math "(4/5) ÷ (2/5)") ".")
  (answer 2) (from "(4/5) ÷ (2/5)")
  (wrong-if 0.32 "That is (4/5) x (2/5). Count groups: 4 fifths in groups of 2 fifths.")
  (hint "4 fifths in groups of 2 fifths."))
```

---

```check
(number
  (ask "A lesson is 1/4 hour long. How many lessons fit in 3/4 hour?")
  (answer 3) (from "(3/4) ÷ (1/4)")
  (wrong-if 4 "4 is the denominator. 3/4 hour is 3 quarter hours, so 3 lessons fit.")
  (hint "How many 1/4s are in 3/4?"))
```

```check
(number
  (ask "Find" (math "(2/3) ÷ (1/9)") ".")
  (answer 6) (from "(2/3) ÷ (1/9)")
  (wrong-if 3 "3 is the denominator of 2/3. In ninths, 2/3 is 6/9, so six 1/9s fit.")
  (hint "2/3 = ?/9"))
```

To divide a fraction by a fraction, ask how many groups of the divisor fit in the dividend.

# Lecture

## Slices of a cake

There are three fourths of a cake left. You cut it into slices. Each
slice is one eighth of the whole cake.

How many slices do you get?

That is a division question. You are asking how many eighths fit in
three fourths.

```figure
(still (text 160 26 "3/4 of a cake, in slices of 1/8" 'centre 'small 'bold))
(frac-circle 160 120 70 4 3 'warm)
(if (>= (said) 1)
  (for-range 0 8 (lambda (i)
    (line 160 120 (+ 160 (* 70 (sin (* i (/ pi 4))))) (- 120 (* 70 (cos (* i (/ pi 4))))) 'ink 1))))
(if (>= (said) 2) (text 160 222 "how many 1/8s fit in 3/4?" 'centre 'small 'bold))
```

---

## What division asks

Start with whole numbers. 12 divided by 3 asks: how many 3s fit in 12?

Make groups of 3 from 12 dots. You get 4 groups. So 12 divided by 3 is
4.

Fractions work the same way. Three fourths divided by one eighth asks:
how many eighths fit in three fourths?

```figure
(define (grp g)
  (frame (+ 30 (* g 66)) 50 60 30 'grey 1)
  (for-range 0 3 (lambda (i) (circle (+ 44 (* g 66) (* 16 i)) 65 5 'ink))))
(if (>= (said) 1)
  (begin
    (for-range 0 4 grp)
    (text 160 115 "12 / 3 = 4 groups" 'centre 'body 'bold))
  (for-range 0 12 (lambda (i) (circle (+ 44 (* 22 i)) 65 5 'ink))))
(text 160 30 "how many 3s fit in 12?" 'centre 'small)
(if (>= (said) 2) (math 160 180 "(3/4) ÷ (1/8) = ?" 22))
```

---

## Fitting eighths

The top bar shows three fourths. The bar below is the same whole, cut
into eighths.

Three fourths is the same as six eighths. Line them up and see.

So six eighths fit. Three fourths divided by one eighth is 6.

```figure
(frac-bar-at 40 40 240 26 4 3 'warm)
(text 290 58 "3/4" 'left 'small)
(if (>= (said) 1)
  (begin
    (m6p2-fit 40 100 240 1 8 6 1)
    (text 290 118 "1/8s" 'left 'small)
    (line 220 70 220 96 'ink 1)))
(if (>= (said) 2) (math 160 210 "(3/4) ÷ (1/8) = 6" 22))
```

---

## Jumps on a line

A number line shows the same idea. Start at 0 and jump by one sixth.

How many jumps reach one half? One, two, three.

So one half divided by one sixth is 3. One half is the same as three
sixths.

```figure
(m6p2-line 30 290 150 1 6 'frac)
(define j (if (>= (said) 1) (min 3 (floor (/ (seconds) 0.8))) 0))
(if (>= j 1) (nl-jump 0 (/ 1 6) 'cool "1"))
(if (>= j 2) (nl-jump (/ 1 6) (/ 2 6) 'cool "2"))
(if (>= j 3) (nl-jump (/ 2 6) (/ 3 6) 'cool "3"))
(text 160 40 "jumps of 1/6 to reach 1/2" 'centre 'small 'bold)
(if (>= (said) 2) (math 160 220 "(1/2) ÷ (1/6) = 3" 20))
```

---

## Bigger groups

The groups do not have to be one part. How many three eighths fit in
three fourths?

Three fourths is 6 eighths. One group is 3 eighths.

Two groups of 3 eighths make 6 eighths. So the answer is 2.

```figure
(frac-bar-at 40 40 240 26 4 3 'warm)
(text 290 58 "3/4" 'left 'small)
(if (>= (said) 1) (m6p2-fit 40 100 240 1 8 6 3))
(if (>= (said) 1) (text 290 118 "3/8s" 'left 'small))
(if (>= (said) 2) (math 160 210 "(3/4) ÷ (3/8) = 2" 22))
```

---

## A bigger answer

Look back. Three fourths divided by one eighth is 6. And 6 is much
bigger than three fourths!

That is right. The groups are small, so many of them fit.

When you divide by a fraction less than 1, the answer is bigger than
the number you started with. (That is if you start with a number more
than 0.)

```figure
(math 160 50 "(3/4) ÷ (1/8) = 6" 22)
(if (>= (said) 0) (text 160 90 "6 is bigger than 3/4" 'centre 'small))
(if (>= (said) 1)
  (begin
    (frac-bar-at 40 120 240 22 8 0 'cool)
    (text 160 165 "small groups: many fit" 'centre 'small)))
(if (>= (said) 2) (text 160 205 "divide by less than 1: a bigger answer" 'centre 'small 'bold))
```

---

## Not the same as times

Here is a common slip. Some people multiply three fourths by one eighth.
That gives three thirty-seconds, a tiny piece.

But the question is how many fit. Six slices fit in the cake, not a tiny
piece of one.

So always ask: how many groups of this fit in that?

```figure
(math 160 50 "(3/4) * (1/8) = 3/32" 20)
(if (>= (said) 0) (text 160 86 "a tiny piece: not a count" 'centre 'small))
(if (>= (said) 1)
  (begin
    (math 160 130 "(3/4) ÷ (1/8) = 6" 20)
    (text 160 166 "six slices fit" 'centre 'small)))
(if (>= (said) 2) (text 160 210 "how many groups fit?" 'centre 'body 'bold))
```

---

## Check by multiplying

You can check a division by multiplying. If six eighths fit in three
fourths, then 6 groups of one eighth should make three fourths.

6 times one eighth is six eighths. And six eighths is three fourths. It
checks.

So: the answer times the group size gives back what you started with.

```figure
(text 160 40 "6 groups of 1/8" 'centre 'small 'bold)
(m6p2-fit 40 60 240 1 8 6 1)
(if (>= (said) 1) (math 160 160 "6 * (1/8) = 6/8 = 3/4" 22))
(if (>= (said) 2) (text 160 210 "answer x group size = start" 'centre 'small 'bold))
```

---

## An example, slowly

Find five sixths divided by one twelfth.

The question is: how many twelfths fit in five sixths?

Write five sixths in twelfths. Double the top and the bottom: ten
twelfths.

Ten twelfths is 10 pieces of one twelfth. So the answer is 10.

Check: 10 times one twelfth is ten twelfths, which is five sixths.

```figure
(math 160 34 "(5/6) ÷ (1/12) = ?" 20)
(if (>= (said) 1) (text 160 64 "how many 1/12s fit in 5/6?" 'centre 'small))
(if (>= (said) 2) (math 160 100 "5/6 = 10/12" 20))
(if (>= (said) 3)
  (begin
    (frac-bar-at 40 130 240 24 12 10 'warm)
    (math 160 190 "(5/6) ÷ (1/12) = 10" 20)))
(if (>= (said) 4) (math 160 226 "10 * (1/12) = 5/6" 16))
```

---

## In short

To divide by a fraction, ask how many groups of it fit.

Write both in the same parts, and count the groups. Check by
multiplying.

And when the groups are small, the answer can be bigger than what you
started with.

```figure
(text 160 50 "how many groups fit?" 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (text 160 100 "the same parts, then count" 'centre 'body)
    (text 160 130 "check: answer x group = start" 'centre 'small)))
(if (>= (said) 2) (text 160 180 "small groups: a big answer" 'centre 'body 'bold))
```
