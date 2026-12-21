# The size of a product

```lesson
(objective "Compare a product with one factor without multiplying, from the size of the other factor, such as 5 x (3/4) < 5 and 5 x (3/4) < 7 x (3/4).")
(standards "5.NF.B.5a")
(minutes 20)
```

You can tell how big a product is without working it out. Look at the
other factor.

$5 * (3/4)$: think of it as 5 scaled by $3/4$. $3/4$ is less than 1,
so 5 shrinks:

$$ 5 * (3/4) < 5 $$

```figure
(m5p3-scale 190 6 0.25 1 5 0.75 "5" "5 x (3/4): less than 5")
```

```check
(choice
  (ask "Without multiplying: is" (math "8 * (2/3)") "more or less than 8?")
  (right "Less than 8" (true "8 * (2/3) < 8"))
  (wrong "More than 8"
    "Multiplying does not always make bigger. 2/3 is less than 1, so 8 is shrunk to 2/3 of its size.")
  (wrong "Equal to 8"
    "Only scaling by 1 keeps 8 the same. 2/3 is less than 1.")
  (hint "Is 2/3 more or less than 1?"))
```

---

## A factor greater than 1

$5 * 3$: 5 scaled by 3 is bigger than 5. And $5 * (3/2)$: $3/2$ is
more than 1, so the product is bigger than 5 too.

$$ 5 * (3/2) > 5 $$

```check
(choice
  (ask "Without multiplying: compare" (math "6 * (5/4)") "with 6.")
  (right "It is more than 6" (true "6 * (5/4) > 6"))
  (wrong "It is less than 6"
    "5/4 is more than 1 (5 fourths, and 4 fourths make 1). So 6 is stretched.")
  (wrong "It is equal to 6"
    "5/4 is not 1. It is 1 1/4, so the product is more than 6.")
  (hint "Is 5/4 more than 1?"))
```

---

## Same fraction, different numbers

Compare $5 * (3/4)$ and $7 * (3/4)$. Both scale by $3/4$. The bigger
number gives the bigger product:

$$ 5 * (3/4) < 7 * (3/4) $$

You do not need to work out $15/4$ and $21/4$.

```check
(choice
  (ask "Without multiplying: which is greater?")
  (right "9 x (2/5)" (true "9 * (2/5) > 4 * (2/5)"))
  (wrong "4 x (2/5)"
    "Both are scaled by 2/5. 9 is bigger than 4, so 2/5 of 9 is bigger than 2/5 of 4.")
  (wrong "They are equal"
    "The fraction is the same, but 9 and 4 are not. 2/5 of 9 is more.")
  (hint "Both use 2/5. Which number is bigger?"))
```

---

## Worked example

```example
(example
  (problem "Without multiplying, put in order: 10 x (1/2), 10, 10 x (3/2).")
  (step "1/2 is less than 1: 10 x (1/2) < 10.")
  (step "3/2 is more than 1: 10 x (3/2) > 10.")
  (answer "10 x (1/2) < 10 < 10 x (3/2)."))
```

```example
(example
  (problem "Without multiplying, compare 12 x (7/8) with 12.")
  (step "7/8 is less than 1.")
  (step (choice (ask "So 12 x (7/8) is ...") (right "less than 12" (true "12 * (7/8) < 12"))
    (wrong "more than 12" "7/8 is less than 1, so it shrinks 12.")))
  (answer "12 x (7/8) < 12."))
```

---

## Practice

```check
(choice
  (ask "Without multiplying: compare" (math "3 * (9/10)") "with 3.")
  (right "Less than 3" (true "3 * (9/10) < 3"))
  (wrong "More than 3"
    "9/10 is a little less than 1. So 3 shrinks a little.")
  (wrong "Equal to 3"
    "9/10 is close to 1, but not equal to it.")
  (hint "9/10 or 1: which is bigger?"))
```

```check
(choice
  (ask "Which product is greater than 4?")
  (right "4 x (7/6)" (true "4 * (7/6) > 4"))
  (wrong "4 x (6/7)"
    "6/7 is less than 1, so it shrinks 4.")
  (wrong "4 x (1/2)"
    "1/2 is less than 1. Half of 4 is 2.")
  (hint "Which fraction is more than 1?"))
```

---

```check
(choice
  (ask "Without multiplying: which is greater," (math "3/4") "of 20 or" (math "3/4") "of 12?")
  (right "3/4 of 20" (true "(3/4) * 20 > (3/4) * 12"))
  (wrong "3/4 of 12"
    "The same fraction of a bigger number is bigger. 20 is more than 12.")
  (wrong "They are equal"
    "The fraction is the same, but 20 and 12 are not.")
  (hint "The fraction is the same. Compare 20 and 12."))
```

```check
(choice
  (ask "Lin says" (math "15 * (2/3)") "must be more than 15, because multiplying makes things bigger. Is she right?")
  (right "No: 2/3 is less than 1, so the product is less than 15" (true "15 * (2/3) < 15"))
  (wrong "Yes: multiplying always makes things bigger"
    "Not when the factor is less than 1. 2/3 of 15 is 10, less than 15.")
  (wrong "Yes, because 15 is big"
    "The size of 15 does not matter. Scaling by 2/3 shrinks it.")
  (hint "Is 2/3 more or less than 1?"))
```

Look at the factor: when the other factor is greater than 0, a factor
more than 1 makes the product bigger than it, and a factor less than 1
makes the product smaller than it.

# Lecture

## Without working it out

Is five times three fourths more than five, or less? You can answer
without multiplying.

Think of it as scaling. Five is the number, and three fourths is the
scaling factor.

Three fourths is less than one. So it shrinks the five. The product is
less than five.

```figure
(if (< (said) 2)
  (begin
    (math 160 100 "5 * (3/4)" 32)
    (if (= (said) 1)
      (begin
        (text 100 160 "number: 5" 'centre 'body)
        (text 220 160 "factor: 3/4" 'centre 'body))))
  (begin
    (m5p3-scale 190 6 0.25 1 5 0.75 "5" "5 x (3/4)")
    (text 160 50 "less than 5" 'centre 'big 'bold)))
```

---

## Three cases

There are three cases. It all depends on the factor.

Five times three halves: three halves is more than one. So the product
is more than five.

Five times one: the factor is exactly one. The product is five, the
same size.

Five times three fourths: the factor is less than one. So the product
is less than five.

```figure
(define f (if (>= (said) 3) 0.75 (if (= (said) 2) 1 1.5)))
(define lab (if (>= (said) 3) "5 x (3/4) < 5" (if (= (said) 2) "5 x 1 = 5" "5 x (3/2) > 5")))
(if (>= (said) 1)
  (begin
    (m5p3-scale 190 8 0.5 1 5 f "5" lab)
    (text 160 50 (if (>= (said) 3) "less than 1: shrinks" (if (= (said) 2) "exactly 1: the same" "more than 1: stretches")) 'centre 'body 'bold))
  (begin
    (number-line 30 290 190 0 8 0.5 1)
    (rect 30 156 (- (nl-x 5) 30) 16 'cool)
    (frame 30 156 (- (nl-x 5) 30) 16 'ink 1)
    (text 30 151 "5" 'left 'small)))
```

---

## Why it works

Why does this work? Look at the bar for five.

Three halves is one whole and one half more. So three halves of five is
all of five, and then half of five more.

Three fourths is less than one whole. So three fourths of five is only
some of the parts of five.

```figure
(still
  (text 40 38 "5" 'left 'small)
  (rect 40 44 160 22 'cool)
  (frame 40 44 160 22 'ink 1))
(if (>= (said) 1)
  (begin
    (text 40 94 "3/2 of 5" 'left 'small)
    (rect 40 100 160 22 'cool)
    (rect 200 100 80 22 'warm)
    (frame 40 100 240 22 'ink 1)
    (line 200 100 200 122 'ink 1)
    (text 240 94 "half of 5" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 40 156 "3/4 of 5" 'left 'small)
    (frac-bar-at 40 162 160 22 4 3 'cool)
    (text 160 208 "only some of the parts of 5" 'centre 'small 'bold)))
```

---

## The same factor

Now compare five times three fourths with seven times three fourths.

Both use the same factor, three fourths. Each number shrinks to three
fourths of its size.

Three fourths of a bigger number is bigger. So seven times three
fourths is greater.

You do not need to work out fifteen fourths and twenty-one fourths.

```figure
(still
  (text 40 54 "3/4 of 5" 'left 'small)
  (frac-bar-at 40 60 150 26 4 3 'cool)
  (text 40 124 "3/4 of 7" 'left 'small)
  (frac-bar-at 40 130 210 26 4 3 'cool))
(if (>= (said) 2) (line 152.5 52 152.5 164 'bad 1.5))
(if (>= (said) 2) (text 160 200 "5 x (3/4) < 7 x (3/4)" 'centre 'body 'bold))
```

---

## Putting products in order

You can put products in order this way too. Take nine times two thirds,
nine, and nine times four thirds.

Two thirds is less than one. So nine times two thirds is less than
nine.

Four thirds is more than one. So nine times four thirds is more than
nine.

The order is: nine times two thirds, then nine, then nine times four
thirds.

```figure
(still
  (text 160 50 "put in order" 'centre 'body)
  (number-line 30 290 160 0 15 1 3)
  (dot 186 160 'ink)
  (text 186 148 "9" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (dot 134 160 'warm)
    (line 134 120 134 154 'ink 1)
    (text 134 114 "9 x (2/3)" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (dot 238 160 'warm)
    (line 238 120 238 154 'ink 1)
    (text 238 114 "9 x (4/3)" 'centre 'small)))
(if (>= (said) 3) (text 160 212 "9 x (2/3) < 9 < 9 x (4/3)" 'centre 'body 'bold))
```

---

## Close to one

Watch out for fractions close to one. Nine tenths is very close to one.

But it is still less than one. So three times nine tenths is a little
less than three.

A fraction just over one, like eleven tenths, stretches a little.

Only a factor of exactly one keeps the size the same.

```figure
(define f (if (>= (said) 3) 1 (if (= (said) 2) 1.1 0.9)))
(define lab (if (>= (said) 3) "3 x 1 = 3" (if (= (said) 2) "3 x (11/10): a little more" "3 x (9/10): a little less")))
(m5p3-scale 190 4 0.5 1 3 f "3" lab)
(text 160 50 (if (>= (said) 3) "only 1 keeps the size" (if (= (said) 2) "11/10 > 1" "9/10 < 1")) 'centre 'body 'bold)
```

---

## One example, slowly

Teo has a recipe for twelve muffins. Teo makes it two thirds as big,
and says that makes more than twelve.

Do not multiply yet. Look at the factor: two thirds.

Two thirds is less than one. So the recipe shrinks, and there will be
fewer than twelve.

Now work it out. Cut twelve into three parts of four. Take two parts:
that is eight.

Eight is less than twelve. The quick look was right, and Teo was not.

```figure
(math 160 60 "12 * (2/3)" 26)
(if (= (said) 1) (text 160 100 "the factor: 2/3" 'centre 'body))
(if (>= (said) 2) (text 160 100 "2/3 < 1: fewer than 12" 'centre 'body 'bold))
(if (>= (said) 3) (m5p3-tape 40 140 240 34 3 2 'cool "12" "4"))
(if (>= (said) 4) (text 160 212 "2 parts: 8 muffins" 'centre 'body 'bold))
```

---

## A quick check

This quick look is also a good check. Say you work out twenty times
three fourths, and get twenty-six and two thirds.

Three fourths is less than one. So the answer must be less than twenty.
Something went wrong.

The right answer is fifteen. Three fourths of twenty is three parts of
five. Fifteen is less than twenty, as it should be.

```figure
(still (math 160 60 "20 * (3/4)" 26))
(text 160 118 "= 26 2/3 ?" 'centre 'body)
(if (>= (said) 1)
  (begin
    (line 112 88 208 124 'bad 2)
    (text 160 155 "3/4 < 1: less than 20" 'centre 'body)))
(if (>= (said) 2) (math 160 205 "20 * (3/4) = 15" 22))
```

---

## In short

You can tell the size of a product without working it out. Look at the
factor.

More than one, and the product is bigger than the number. Less than
one, and it is smaller. Exactly one, and it is the same.

This is true for any number greater than zero. And the same fraction of
a bigger number is bigger. Next, compare some yourself.

```figure
(still (text 160 50 "look at the factor" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 100 "more than 1: bigger" 'centre 'body)
    (text 160 126 "less than 1: smaller" 'centre 'body)
    (text 160 152 "exactly 1: the same" 'centre 'body)))
(if (>= (said) 2) (text 160 200 "for numbers greater than 0" 'centre 'small 'bold))
```
