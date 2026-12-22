# Powers of fractions and decimals

```lesson
(objective "Evaluate powers of fractions and decimals, such as (2/3)^2 = 4/9 and 0.5^3 = 0.125.")
(standards "6.EE.A.1")
(minutes 25)
```

You can find a power of a fraction or a decimal the same way as for a
whole number: multiply the base by itself.

The base can be a fraction. Put it in parentheses, so the exponent
belongs to the whole fraction:

$$ (2/3)^2 = (2/3) * (2/3) = 4/9 $$

A square with side length 2/3 unit covers 2 rows of 2 small parts of
a unit square cut into 9: so $4/9$ of it.

```figure
(rect 85 30 100 100 'cool)
(grid 85 30 3 3 50)
(frame 85 30 150 150 'ink 2)
(label 110 22 "1/3" 'small)
(label 160 22 "1/3" 'small)
(label 160 202 "Shaded: (2/3) squared = 4/9" 'body 'bold)
(caption "A unit square cut into 9 equal parts")
```

```check
(fraction
  (ask "Find" (math "(1/2)^2") ".")
  (answer 1 4) (equivalent) (true "(1/2)^2 = 1/4")
  (wrong-if (1 1) "1/2 + 1/2 = 1, but squared multiplies: (1/2) · (1/2).")
  (wrong-if (2 4) "Multiply both parts: the numerator 1 · 1 = 1 and the denominator 2 · 2 = 4.")
  (hint "(1/2) · (1/2): multiply the numerators, then the denominators."))
```

---

## Smaller than the base

When the base is between 0 and 1, each factor takes a part of a part.
So the power is less than the base: $4/9$ is less than $2/3$.

```check
(choice
  (ask "Which is the value of" (math "(3/4)^2") "?")
  (right "9/16" (true "(3/4)^2 = 9/16"))
  (wrong "6/8" (false "(3/4)^2 = 6/8")
    "6/8 multiplies the numerator and the denominator by 2, so it still equals 3/4. Squared multiplies 3/4 by itself: (3 · 3)/(4 · 4).")
  (wrong "9/4" (false "(3/4)^2 = 9/4")
    "Square the denominator too: 4 · 4 = 16. A fraction less than 1, squared, stays less than 1.")
  (hint "(3/4) · (3/4): numerators 3 · 3, denominators 4 · 4."))
```

---

## Decimal bases

Multiply decimals as in grade 5, factor by factor:

$$ 0.5^3 = 0.5 * 0.5 * 0.5 $$

$0.5 * 0.5 = 0.25$, then $0.25 * 0.5 = 0.125$.

```check
(text
  (ask "Find" (math "0.3^2") ".")
  (accept "0.09") (accept ".09")
  (true "0.3^2 = 0.09")
  (wrong-if "0.9" "3 tenths times 3 tenths is 9 hundredths, 0.09, not 9 tenths.")
  (wrong-if "0.6" "0.6 is 0.3 · 2. Squared multiplies 0.3 by itself.")
  (hint "3 · 3 = 9. Tenths times tenths make hundredths."))
```

---

## Worked example

```example
(example
  (problem "Find $1.2^2$.")
  (step "$1.2^2 = 1.2 * 1.2$.")
  (step "Multiply as whole numbers: $12 * 12 = 144$.")
  (step "Tenths times tenths make hundredths: 1.44.")
  (step "Check with an estimate: 1.2 is a bit more than 1, so its square is a bit more than 1.")
  (answer "$1.2^2 = 1.44$"))
```

Now you finish one: $(2/5)^3 = (2/5) * (2/5) * (2/5)$. The numerators
give $2 * 2 * 2 = 8$.

```check
(fraction
  (ask "The denominators give 5 · 5 · 5. So what is" (math "(2/5)^3") "?")
  (answer 8 125) (equivalent) (true "(2/5)^3 = 8/125")
  (wrong-if (6 15) "6/15 multiplies the numerator and the denominator by 3, so it still equals 2/5. Cubed multiplies three factors of 2/5.")
  (wrong-if (8 15) "The denominator is cubed too: 5 · 5 · 5 = 125.")
  (hint "5 · 5 = 25, and 25 · 5 = 125."))
```

---

## Practice

```check
(text
  (ask "Find" (math "0.5^3") ".")
  (accept "0.125") (accept ".125")
  (true "0.5^3 = 0.125")
  (wrong-if "1.5" "1.5 is 0.5 · 3. Cubed multiplies three 0.5s.")
  (wrong-if "0.25" "0.25 is 0.5 · 0.5, only two factors. Multiply by 0.5 once more.")
  (hint "0.5 · 0.5 = 0.25.")
  (hint "0.25 · 0.5 = ?"))
```

```check
(fraction
  (ask "Find" (math "(1/3)^3") ".")
  (answer 1 27) (equivalent) (true "(1/3)^3 = 1/27")
  (wrong-if (1 9) "1/9 is (1/3) squared. Cubed has three factors.")
  (wrong-if (3 9) "Multiply, do not add: 1 · 1 · 1 = 1 and 3 · 3 · 3 = 27.")
  (hint "3 · 3 · 3 = 27."))
```

---

```check
(text
  (ask "Find" (math "0.1^3") ".")
  (accept "0.001") (accept ".001")
  (true "0.1^3 = 0.001")
  (wrong-if "0.3" "0.3 is 0.1 · 3. Cubed: a tenth of a tenth of a tenth.")
  (wrong-if "0.01" "0.01 is 0.1 · 0.1. One more factor of 0.1 gives thousandths.")
  (hint "Each factor of 0.1 moves the digit 1 place to the right."))
```

```check
(choice
  (ask "Which is greater?")
  (right "0.9" (true "0.9 > 0.9^2"))
  (wrong "0.9 squared" (true "0.9^2 = 0.81")
    "0.9 squared is 0.81, which is less than 0.9. A number between 0 and 1 gets smaller when you square it.")
  (wrong "They are equal" (false "0.9^2 = 0.9")
    "0.9 · 0.9 is 9 tenths of 0.9, so it is less than 0.9.")
  (hint "Find 0.9 · 0.9."))
```

So: a power of a fraction or a decimal multiplies the base by itself, and for a base between 0 and 1 the power is smaller than the base.

# Lecture

## A smaller square

Last time, a square with side length 5 had an area of 5 squared. Now
make the side length a fraction: two thirds of a unit.

Cut a unit square into 3 rows and 3 columns. That makes 9 small
squares. The square with side two thirds covers 2 rows of 2: 4 of
the 9.

So two thirds squared is four ninths.

```figure
(still
  (text 160 30 "a unit square, cut into 9" 'centre 'small 'bold)
  (frame 92 38 135 135 'ink 2))
(if (>= (said) 1)
  (begin
    (rect 92 38 90 90 'cool)
    (text 84 88 "2/3" 'right 'small 'bold)))
(grid 92 38 3 3 45)
(frame 92 38 135 135 'ink 2)
(if (>= (said) 2) (math 160 204 "(2/3)^2 = 4/9" 22))
```

---

## Multiply across

You can also just multiply. Two thirds squared is two thirds times two
thirds.

To multiply fractions, multiply the numerators and multiply the
denominators. 2 times 2 is 4, and 3 times 3 is 9. So the answer is
four ninths again.

Notice the parentheses around two thirds. They show that the whole
fraction is the base. So the 2 and the 3 both get squared.

```figure
(math 160 54 "(2/3)^2 = (2/3) * (2/3)" 22)
(if (>= (said) 1)
  (begin
    (text 120 106 "numerators:" 'right 'small)
    (math 170 110 "2 * 2 = 4" 20)
    (text 120 140 "denominators:" 'right 'small)
    (math 170 144 "3 * 3 = 9" 20)))
(if (>= (said) 2)
  (begin
    (text 160 182 "parentheses: the whole fraction" 'centre 'small 'bold)
    (text 160 202 "is the base" 'centre 'small 'bold)))
```

---

## Smaller than the base

Four ninths is less than two thirds. Two thirds is six ninths, so
squaring made the number smaller.

That seems odd at first. 5 squared is 25, which is much more than 5.

But two thirds of two thirds is a part of a part. Any base between 0
and 1 gets smaller when you square it.

```figure
(number-line 30 290 110 0 1 (/ 1 9) 1)
(nl-mark (/ 2 3) 'cool)
(nl-mark (/ 4 9) 'warm)
(math (nl-x (/ 4 9)) 156 "4/9" 18)
(math (nl-x (/ 2 3)) 156 "2/3" 18)
(if (>= (said) 1) (text 160 200 "but 5 squared = 25, more than 5" 'centre 'small))
(if (>= (said) 2) (text 160 60 "a part of a part: smaller" 'centre 'body 'bold))
```

---

## A fraction cubed

Cubes work the same way. Take a cube with edge length one half of a
unit.

Cut a unit cube in half every way. You get 2 layers of 2 rows of 2: 8
small cubes. Each one has edge one half.

So one half cubed is one eighth. The numerators give 1. The
denominators give 2 times 2 times 2, which is 8.

```figure
(still (m6p3-cube 70 205 2 50))
(if (>= (said) 1)
  (begin
    (rect 70 155 50 50 'warm)
    (frame 70 155 50 50 'ink 1.5)
    (text 265 140 "1 of 8" 'centre 'small 'bold)))
(if (>= (said) 2) (math 160 50 "(1/2)^3 = 1/8" 20))
```

---

## Decimal bases

Decimal bases work the same way. Find 0.4 squared: 0.4 times 0.4.

Multiply as whole numbers: 4 times 4 is 16. Tenths times tenths make
hundredths, so the answer is 0.16.

You can see it on a hundred square. 4 tenths across and 4 tenths down
cover 16 of the 100 small squares.

```figure
(if (>= (said) 2) (rect 90 38 56 56 'cool))
(grid 90 38 10 10 14)
(frame 90 38 140 140 'ink 2)
(text 118 32 "0.4" 'centre 'small 'bold)
(text 84 70 "0.4" 'right 'small 'bold)
(if (>= (said) 1) (math 160 206 "0.4^2 = 0.4 * 0.4 = 0.16" 20))
(if (>= (said) 2) (text 236 70 "16 of 100" 'left 'small))
```

---

## Zeros in front

Now try 0.2 cubed. That is 0.2 times 0.2 times 0.2.

As whole numbers, 2 times 2 times 2 is 8. Each factor has 1 decimal
place, so the answer needs 3 places.

8 has only 1 digit, so write zeros in front: 0.008. That is 8
thousandths.

A common slip is 0.6, which is 0.2 times 3. The exponent counts the
factors. It is not a factor itself.

```figure
(math 160 46 "0.2^3 = 0.2 * 0.2 * 0.2" 22)
(if (>= (said) 1)
  (begin
    (math 160 92 "2 * 2 * 2 = 8" 20)
    (text 160 122 "1 + 1 + 1 = 3 decimal places" 'centre 'small)))
(if (>= (said) 2) (math 160 164 "0.2^3 = 0.008" 22))
(if (>= (said) 3) (text 160 206 "not 0.6: the 3 counts factors" 'centre 'small 'bold))
```

---

## Bases greater than 1

What if the base is greater than 1? Take 1.5 squared.

15 times 15 is 225, and two decimal places give 2.25. In the picture,
1 whole, two strips of 0.5 and a corner of 0.25 make 2.25.

This time the power is bigger than the base: 2.25 is more than 1.5.
Bases greater than 1 grow when you square them. Bases between 0 and 1
shrink.

```figure
(still
  (frame 50 40 120 120 'ink 2)
  (line 130 40 130 160 'ink 1)
  (line 50 120 170 120 'ink 1)
  (text 110 32 "1.5" 'centre 'small 'bold)
  (text 42 104 "1.5" 'right 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 90 85 "1" 'centre 'body 'bold)
    (text 150 85 "0.5" 'centre 'small)
    (text 90 145 "0.5" 'centre 'small)
    (text 150 145 "0.25" 'centre 'small)
    (text 240 80 "1 + 0.5 + 0.5" 'centre 'small)
    (text 240 100 "+ 0.25 = 2.25" 'centre 'small 'bold)
    (math 160 200 "1.5^2 = 2.25" 22)))
(if (>= (said) 2) (text 240 140 "bigger than 1.5" 'centre 'small))
```

---

## One more, slowly

Here is one slowly: three fourths cubed.

Write the three factors: three fourths times three fourths times three
fourths.

Multiply the numerators: 3 times 3 times 3 is 27.

Multiply the denominators: 4 times 4 times 4 is 64. So the answer is
27 sixty-fourths.

Check: three fourths is between 0 and 1, so its cube should be
smaller. 27 sixty-fourths is less than half, much less than three
fourths. It fits.

```figure
(math 160 54 "(3/4)^3" 22)
(if (>= (said) 1) (math 160 96 "(3/4) * (3/4) * (3/4)" 20))
(if (>= (said) 2) (math 160 136 "3 * 3 * 3 = 27" 20))
(if (>= (said) 3) (math 160 172 "4 * 4 * 4 = 64" 20))
(if (>= (said) 4) (text 160 208 "27/64: less than 1/2, less than 3/4" 'centre 'small 'bold))
```

---

## In short

A power of a fraction or a decimal works like any power: multiply the
base by itself.

For a fraction, multiply the numerators and the denominators. For a
decimal, count the places, and write zeros in front if you need them.

A base between 0 and 1 gets smaller. A base greater than 1 gets
bigger.

```figure
(still (math 160 56 "(2/3)^2 = 4/9" 22))
(if (>= (said) 1) (math 160 110 "0.2^3 = 0.008" 22))
(if (>= (said) 2)
  (begin
    (text 160 160 "between 0 and 1: smaller" 'centre 'body)
    (text 160 186 "greater than 1: bigger" 'centre 'body)))
```
