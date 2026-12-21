# Finding common denominators

```lesson
(objective "Find a common denominator for two fractions from a common multiple of their denominators, such as the product or a smaller common multiple.")
(standards "5.NF.A.1")
(minutes 20)
```

To add $1/4$ and $1/6$, you need parts of one size. A common
denominator is a common multiple of 4 and 6.

List the multiples of each denominator. Look for numbers in both lists.

```figure
(text 20 50 "Multiples of 4:" 'left 'body)
(text 20 120 "Multiples of 6:" 'left 'body)
(for-range 1 7 (lambda (i)
  (let ((x (+ 20 (* i 42))) (m4 (* 4 i)) (m6 (* 6 i)))
    (text x 80 (fmt m4 0) 'centre 'body 'bold)
    (text x 150 (fmt m6 0) 'centre 'body 'bold)
    (if (= 0 (modulo m4 6)) (ring x 75 15 'ink 1.5))
    (if (and (= 0 (modulo m6 4)) (<= m6 24)) (ring x 145 15 'ink 1.5)))))
(caption "12 and 24 are in both lists.")
```

```check
(number
  (ask "Multiples of 3: 3, 6, 9, 12, 15 ... Multiples of 4: 4, 8, 12, 16 ... Which number less than 20 is in both lists?")
  (answer 12) (from "3 * 4")
  (wrong-if 7 "7 is 3 + 4, not a multiple of both. 7 is not in either list.")
  (wrong-if 6 "6 is a multiple of 3, but not of 4.")
  (hint "Count by 3s and by 4s.")
  (hint "Which number do you say both times?"))
```

---

## The product always works

Multiply the denominators. The product is a multiple of each one, so it
is always a common denominator.

For $1/4$ and $1/6$: $4 * 6 = 24$. So 24 works.

But 12 works too, and it is smaller. Smaller numbers are easier to work
with. Either one gives the right answer.

```check
(number
  (ask "Multiply the denominators to find a common denominator for" (math "1/5") "and" (math "1/2") ".")
  (answer 10) (from "5 * 2")
  (wrong-if 7 "Adding the denominators does not give a multiple of both. Multiply them: 5 x 2.")
  (hint "5 x 2 = ?"))
```

---

## Write the equivalent fractions

Now write each fraction with the common denominator. Multiply the top
and the bottom by the same number.

For 12: $4 * 3 = 12$, so $1/4 = (1 * 3)/(4 * 3) = 3/12$. And
$6 * 2 = 12$, so $1/6 = 2/12$.

```figure
(frac-bar 0 4 1 'cool "1/4")
(frac-bar 1 12 3 'cool "3/12")
(frac-bar 2 6 1 'warm "1/6")
(frac-bar 3 12 2 'warm "2/12")
```

```check
(fraction
  (ask "Write" (math "5/6") "with the denominator 12.")
  (answer 10 12) (true "5/6 = 10/12")
  (wrong-if (5 12) "The bottom was multiplied by 2, so multiply the top by 2 too: 5 x 2 = 10.")
  (wrong-if (11 12) "Adding 6 to the top and the bottom changes the size. Multiply both by 2.")
  (hint "6 x 2 = 12.")
  (hint "So multiply 5 by 2 too."))
```

---

## When one denominator is a multiple of the other

For $1/3$ and $5/9$: 9 is a multiple of 3. So 9 is a common
denominator. Change only $1/3$:

$$ 1/3 = 3/9 $$

The product $3 * 9 = 27$ works too, but 9 is easier.

```check
(choice
  (ask "Which is the easiest common denominator for" (math "1/2") "and" (math "3/8") "?")
  (right "8")
  (wrong "16"
    "16 = 2 x 8 works, but 8 is already a multiple of 2. You only need to change 1/2.")
  (wrong "10"
    "10 = 2 + 8. 10 is not a multiple of 8, so eighths cannot be written as tenths with whole numbers on top.")
  (hint "Is 8 a multiple of 2?"))
```

---

## Worked example

```example
(example
  (problem "Write 3/4 and 1/6 with a common denominator.")
  (step "Multiples of 6: 6, 12. 12 is also a multiple of 4.")
  (step "3/4 = 9/12, because 4 x 3 = 12 and 3 x 3 = 9.")
  (step "1/6 = 2/12, because 6 x 2 = 12 and 1 x 2 = 2.")
  (answer "3/4 = 9/12 and 1/6 = 2/12."))
```

```example
(example
  (problem "Write 2/3 and 1/5 with a common denominator.")
  (step "No smaller common multiple: use the product, 3 x 5 = 15.")
  (step "1/5 = 3/15.")
  (step (fraction (ask "2/3 = ?/15") (answer 10 15) (true "2/3 = 10/15")
    (wrong-if (2 15) "The bottom was multiplied by 5. Multiply the top by 5 too.")))
  (answer "2/3 = 10/15 and 1/5 = 3/15."))
```

---

## Practice

```check
(text
  (ask "Find a common denominator for" (math "1/6") "and" (math "3/8") "that is less than 48.")
  (accept "24")
  (wrong-if "48" "48 = 6 x 8 works, but the question asks for one less than 48. Look for a smaller common multiple.")
  (wrong-if "14" "14 = 6 + 8. It is not a multiple of 6 or of 8.")
  (hint "Count by 8s: 8, 16, 24 ...")
  (hint "Which of those is a multiple of 6?"))
```

```check
(fraction
  (ask "Write" (math "3/5") "in tenths.")
  (answer 6 10) (true "3/5 = 6/10")
  (wrong-if (3 10) "The bottom is multiplied by 2. Multiply the top by 2 as well.")
  (hint "5 x 2 = 10."))
```

---

```check
(choice
  (ask "Which of these is NOT a common denominator for" (math "1/4") "and" (math "1/10") "?")
  (right "14" (false "14 = 4 * 10"))
  (wrong "20"
    "20 is 4 x 5 and 10 x 2, so it is a common multiple. It works.")
  (wrong "40"
    "40 is the product 4 x 10. The product always works.")
  (hint "A common denominator must be a multiple of 4 and of 10."))
```

```check
(fraction
  (ask "Write" (math "7/12") "with the denominator 24.")
  (answer 14 24) (true "7/12 = 14/24")
  (wrong-if (7 24) "Multiply the top by 2 as well as the bottom.")
  (hint "12 x 2 = 24."))
```

A common denominator is a common multiple of the denominators: the
product always works, and a smaller one is often easier.

# Lecture

## One size for both

To add one fourth and one sixth, the parts must be the same size. You
saw why last time.

But which size? You need a part that fourths and sixths can both be cut
into.

That size gives a common denominator. Today you will learn how to find
one.

```figure
(still
  (frac-bar 0 4 1 'cool "1/4")
  (frac-bar 1 6 1 'warm "1/6"))
(if (>= (said) 1) (text 160 150 "one size for both?" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 185 "a common denominator" 'centre 'body))
```

---

## Count by 4s and by 6s

Count by 4s: 4, 8, 12, 16, 20 and 24. These are multiples of 4.

Now count by 6s: 6, 12, 18, 24, 30 and 36.

Some numbers are in both lists: 12 and 24. They are common multiples of
4 and 6.

Any common multiple of the denominators can be a common denominator.

```figure
(still (text 30 50 "multiples of 4:" 'left 'body))
(for-range 1 7 (lambda (i) (text (+ 20 (* i 42)) 80 (fmt (* 4 i) 0) 'centre 'body 'bold)))
(if (>= (said) 1)
  (begin
    (text 30 120 "multiples of 6:" 'left 'body)
    (for-range 1 7 (lambda (i) (text (+ 20 (* i 42)) 150 (fmt (* 6 i) 0) 'centre 'body 'bold)))))
(if (>= (said) 2)
  (begin
    (ring 146 75 15 'ink 1.5)
    (ring 272 75 15 'ink 1.5)
    (ring 104 145 15 'ink 1.5)
    (ring 188 145 15 'ink 1.5)))
(if (>= (said) 3) (text 160 200 "12 and 24: common multiples" 'centre 'body))
```

---

## Why a common multiple works

Why does a common multiple work? Take 12. It is 4 times 3.

So cut each fourth into 3 equal parts. Now the whole bar has 12 parts.
They are twelfths.

And 12 is also 6 times 2. So cut each sixth into 2 parts. That bar has
12 parts too.

Now both bars are cut into twelfths. The parts are the same size.

```figure
(frac-bar 0 (if (>= (said) 1) 12 4) (if (>= (said) 1) 3 1) 'cool (if (>= (said) 1) "3/12" "1/4"))
(frac-bar 1 (if (>= (said) 2) 12 6) (if (>= (said) 2) 2 1) 'warm (if (>= (said) 2) "2/12" "1/6"))
(text 160 150 "4 × 3 = 12" 'centre 'body)
(if (>= (said) 2) (text 160 174 "6 × 2 = 12" 'centre 'body))
(if (>= (said) 3) (text 160 208 "all twelfths: the same size" 'centre 'body 'bold))
```

---

## New names, same amounts

Now write each fraction in twelfths. Each fourth was cut into 3 parts,
so multiply the top and the bottom by 3.

That makes one fourth into 3 twelfths: $1/4 = (1 * 3)/(4 * 3) = 3/12$.

```say
(say "That makes one fourth into 3 twelfths: one fourth equals 1 times 3 over 4 times 3, which is 3 twelfths.")
```

Each sixth was cut into 2 parts. So multiply the top and the bottom
by 2. One sixth becomes 2 twelfths.

The shaded amounts did not change. These are equivalent fractions.

```figure
(still
  (frac-bar 0 12 3 'cool "3/12")
  (frac-bar 1 12 2 'warm "2/12"))
(if (>= (said) 1) (math 90 180 "1/4 = 3/12" 22))
(if (>= (said) 2) (math 230 180 "1/6 = 2/12" 22))
(if (>= (said) 3) (text 160 214 "the same amounts" 'centre 'small 'bold))
```

---

## The product always works

Here is a sure way to find a common denominator. Multiply the
denominators.

For fourths and sixths, that gives 4 times 6, which is 24. It is 6
fours, and also 4 sixes. So it is a multiple of both.

So 24 works here. One fourth is 6 twenty-fourths. One sixth is 4
twenty-fourths.

```figure
(define p (>= (said) 2))
(frac-bar 0 (if p 24 4) (if p 6 1) 'cool (if p "6/24" "1/4"))
(frac-bar 1 (if p 24 6) (if p 4 1) 'warm (if p "4/24" "1/6"))
(text 160 150 "multiply the denominators" 'centre 'body)
(if (>= (said) 1) (text 160 185 "4 × 6 = 24" 'centre 'big 'bold))
```

---

## Smaller is easier

So which is better, 12 or 24? Both work, and both give the right
answer.

With 12, one fourth plus one sixth is 3 twelfths plus 2 twelfths. That
is 5 twelfths.

With 24, it is 6 plus 4, or 10 twenty-fourths. That is the same amount
as 5 twelfths.

But 12 means smaller numbers and fewer parts. Smaller numbers are
easier to work with.

```figure
(if (>= (said) 1)
  (begin
    (m5p3-sum 80 40 216 30 12 3 2)
    (math 40 62 "5/12" 20)))
(if (>= (said) 2)
  (begin
    (m5p3-sum 80 110 216 30 24 6 4)
    (math 40 132 "10/24" 20)
    (line 170 32 170 148 'bad 2)))
(if (= (said) 0) (text 160 100 "12 or 24?" 'centre 'big 'bold))
(if (>= (said) 3) (text 160 195 "smaller numbers: easier" 'centre 'body 'bold))
```

---

## One is a multiple of the other

Sometimes it is even easier. Look at one third and five ninths.

Since 3 times 3 is 9, the 9 is a multiple of 3. So ninths already work
for both.

Change only the one third. Cut each third into 3 parts. Then one third
is 3 ninths.

The product, 27, would work too. But 9 is much easier.

```figure
(define c (>= (said) 2))
(frac-bar 0 (if c 9 3) (if c 3 1) 'cool (if c "3/9" "1/3"))
(frac-bar 1 9 5 'warm "5/9")
(if (>= (said) 1) (text 160 150 "3 × 3 = 9" 'centre 'body))
(if (>= (said) 3) (text 160 190 "27 works too, but 9 is easier" 'centre 'small 'bold))
```

---

## A common slip

Here is a common slip. For one fourth and one tenth, some people add 4
and 10, and get 14.

But 14 is not a multiple of 4 or of 10. Fourths cannot be cut evenly
into fourteenths.

Count by 10s instead: 10, then 20. And 20 is a multiple of 4, since 4
times 5 is 20.

So use 20. Use multiples of the denominators. Never just add them.

```figure
(still
  (math 115 55 "1/4" 22)
  (text 160 50 "and" 'centre 'body)
  (math 205 55 "1/10" 22))
(text 160 95 "4 + 10 = 14 ?" 'centre 'body)
(if (>= (said) 1)
  (begin
    (line 100 90 220 90 'ink 2)
    (text 160 118 "14 is not a multiple of 4 or 10" 'centre 'small)))
(if (>= (said) 2) (text 160 160 "10, 20: and 20 = 4 × 5" 'centre 'body))
(if (>= (said) 3) (text 160 200 "use 20" 'centre 'big 'bold))
```

---

## An example, slowly

Let us find a common denominator for two thirds and one fifth.

Count by the bigger denominator, 5. You get 5, 10, 15. Is each one a
multiple of 3?

Not 5, and not 10. But 15 is, since 3 times 5 is 15. Here that is just
the product.

Now write both. One fifth is 3 fifteenths. Two thirds is 10 fifteenths,
since 2 times 5 is 10.

```figure
(still
  (math 115 52 "2/3" 22)
  (text 160 47 "and" 'centre 'body)
  (math 205 52 "1/5" 22))
(if (>= (said) 1)
  (begin
    (text 110 90 "5" 'centre 'body 'bold)
    (text 160 90 "10" 'centre 'body 'bold)
    (text 210 90 "15" 'centre 'body 'bold)))
(if (>= (said) 2) (ring 210 85 15 'ink 1.5))
(if (>= (said) 3)
  (begin
    (frac-bar-at 80 125 216 26 15 10 'cool)
    (math 40 146 "10/15" 20)
    (frac-bar-at 80 170 216 26 15 3 'warm)
    (math 40 191 "3/15" 20)))
```

---

## In short

A common denominator is a common multiple of the denominators.

The product always works. A smaller common multiple is often easier.

Then multiply the top and the bottom by the same number. Next, you will
find some yourself.

```figure
(still (text 160 50 "common denominator" 'centre 'big 'bold))
(text 160 80 "= a common multiple" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 160 120 "the product always works" 'centre 'body)
    (text 160 145 "a smaller one is often easier" 'centre 'body)))
(if (>= (said) 2) (text 160 190 "top and bottom × the same number" 'centre 'small 'bold))
```
