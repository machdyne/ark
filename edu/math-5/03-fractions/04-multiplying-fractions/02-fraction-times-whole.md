# A fraction times a whole number

```lesson
(objective "Multiply a fraction by a whole number as a x q ÷ b, such as (3/4) x 10 = 30/4 = 7 1/2, and see it equals 10 x (3/4).")
(standards "5.NF.B.4a")
(minutes 25)
```

$3/4$ of 10: 10 does not cut evenly into 4 parts. There is another way.
Multiply by the numerator first, then divide by the denominator:

$$ (3/4) * 10 = (3 * 10)/4 = 30/4 $$

And $30/4 = 30 ÷ 4 = 7 2/4 = 7 1/2$.

```figure
(m5p3-line 30 290 110 10 1 'whole)
(nl-mark 7.5 'warm)
(math (nl-x 7.5) 80 "7 1/2" 18)
(text 160 170 "3 of the 4 equal parts of 10" 'centre 'small)
(text 160 190 "each part is 10/4 = 2 1/2" 'centre 'small)
```

```check
(fraction
  (ask "Find" (math "(2/3) * 5") ". You may write a fraction or a mixed number.")
  (answer 10 3) (equivalent) (true "(2/3) * 5 = 10/3")
  (wrong-if (10 15) "Multiply only the numerator by 5. The denominator stays 3: (2 x 5)/3.")
  (wrong-if (7 3) "That adds 5 to the 2. Multiply: 2 x 5 = 10, so 10/3.")
  (hint "(2 x 5)/3")
  (hint "10/3 = 3 1/3."))
```

---

## Why it works

$3/4$ of 10 is 3 parts, each $1/4$ of 10.

- $1/4$ of 10 is $10/4$.
- 3 of those parts: $3 * (10/4) = 30/4$.

So $(a/b) * q = (a * q)/b$: multiply by $a$, divide by $b$.

```check
(choice
  (ask "Which is equal to" (math "(5/6) * 4") "?")
  (right "(5 x 4)/6 = 20/6" (true "(5/6) * 4 = 20/6"))
  (wrong "5/(6 x 4) = 5/24"
    "5/24 is less than 1/4. But 5/6 of 4 is almost 4. Multiply the numerator, not the denominator.")
  (wrong "(5 x 4)/(6 x 4) = 20/24"
    "20/24 = 5/6. Multiplying top and bottom by 4 does not change 5/6. Multiply only the top.")
  (hint "5/6 of 4 should be close to 4."))
```

---

## The order does not matter

You know $10 * (3/4)$ from grade 4: 10 groups of $3/4$ is $30/4$. And
$(3/4) * 10 = 30/4$ too. The commutative property holds for fractions:

$$ (3/4) * 10 = 10 * (3/4) = 30/4 $$

```check
(fraction
  (ask "Find" (math "6 * (3/8)") ".")
  (answer 18 8) (equivalent) (true "6 * (3/8) = 18/8")
  (wrong-if (18 48) "Multiply only the numerator: 6 x 3 = 18. The parts are still eighths.")
  (wrong-if (9 8) "That adds 6 and 3. Multiply: 6 x 3 = 18.")
  (hint "6 x 3/8 = (6 x 3)/8."))
```

---

## Worked example

```example
(example
  (problem "Find (4/5) x 7.")
  (step "Multiply by the numerator: 4 x 7 = 28.")
  (step "Divide by the denominator: 28/5 = 28 ÷ 5.")
  (step "28 ÷ 5 = 5 R 3, so 28/5 = 5 3/5.")
  (answer "(4/5) x 7 = 28/5 = 5 3/5."))
```

```example
(example
  (problem "Find (3/10) x 4.")
  (step "Multiply by the numerator: 3 x 4 = 12, so 12/10.")
  (step (fraction (ask "Write 12/10 as a mixed number, or leave it.") (answer 12 10) (equivalent) (true "12/10 = 1 2/10")
    (wrong-if (12 40) "The denominator stays 10. Only the numerator was multiplied.")))
  (answer "(3/10) x 4 = 12/10 = 1 2/10 = 1 1/5."))
```

---

## Practice

```check
(fraction
  (ask "Find" (math "(5/8) * 3") ".")
  (answer 15 8) (equivalent) (true "(5/8) * 3 = 15/8")
  (wrong-if (15 24) "The denominator stays 8. Multiply only the top: 5 x 3 = 15.")
  (hint "(5 x 3)/8"))
```

```check
(number
  (ask "Find" (math "(3/4) * 6") ". Type it like 2 1/4.")
  (answer 4.5) (from "(3/4) * 6")
  (wrong-if 8 "That is 6 x 4/3. Multiply by 3 and divide by 4: 18/4.")
  (wrong-if 18 "18 is 3 x 6. Then divide by 4: 18/4 = 4 1/2.")
  (hint "3 x 6 = 18.")
  (hint "18 ÷ 4 = 4 R 2."))
```

---

```check
(number
  (ask "A bag of flour weighs 5 pounds. Ty uses" (math "2/3") "of it. How many pounds does he use? Type it like 2 1/4.")
  (answer 3.3333333333) (within 0.0001) (unit "pounds") (from "(2/3) * 5")
  (wrong-if 7.5 "That is 5 x 3/2. 2/3 of the flour is less than all 5 pounds: (2 x 5)/3.")
  (hint "(2 x 5)/3 = 10/3."))
```

```check
(choice
  (ask "Is" (math "(3/4) * 10") "the same as" (math "10 * (3/4)") "?")
  (right "Yes: both are 30/4" (true "(3/4) * 10 = 10 * (3/4)"))
  (wrong "No: 3/4 of 10 is smaller"
    "3/4 of 10 is 30/4, and 10 groups of 3/4 is also 30/4. The order of the factors does not change the product.")
  (wrong "No: 10 x 3/4 is 30/40"
    "10 x 3/4 = (10 x 3)/4 = 30/4. The denominator does not change.")
  (hint "Work out each one."))
```

To multiply a fraction by a whole number, multiply by the numerator
and divide by the denominator: $(a/b) * q = (a * q)/b$.

# Lecture

## It does not cut evenly

Two thirds of six is easy. Six cuts evenly into three parts of two,
and two of those parts make four.

Now find three fourths of ten. Can you cut ten into four equal whole
numbers?

Four parts of two make only eight. Four parts of three make twelve.
Ten falls in between.

```figure
(still (m5p3-tape 40 70 240 40 4 0 'cool "10" "?"))
(if (>= (said) 1) (text 160 165 "10 in 4 equal parts?" 'centre 'body))
(if (>= (said) 2) (text 160 200 "4 x 2 = 8      4 x 3 = 12" 'centre 'body 'bold))
```

---

## Each part is a fraction

But you know that a fraction is a division. Ten divided by four is ten
fourths.

So each part is ten fourths. That is two and two fourths, or two and a
half.

Three fourths of ten is three of these parts. Three times ten fourths
is thirty fourths.

```figure
(m5p3-tape 40 70 240 40 4 (if (>= (said) 2) 3 0) 'cool "10" "10/4")
(if (>= (said) 1) (text 160 160 "each part: 10/4 = 2 1/2" 'centre 'body))
(if (>= (said) 2) (math 160 205 "3 * (10/4) = 30/4" 20))
```

---

## Multiply, then divide

So here is a shorter way: $(3/4) * 10 = (3 * 10)/4$.

```say
(say "So here is a shorter way: three fourths times ten equals three times ten, over four.")
```

First multiply ten by the numerator, three. That makes thirty.

Then divide by the denominator, four. The answer is thirty fourths.

This works for any fraction and whole number. Multiply by the top, and
divide by the bottom.

```figure
(still (math 160 70 "(3/4) * 10 = (3 * 10)/4" 24))
(if (>= (said) 1) (text 160 118 "3 x 10 = 30" 'centre 'body))
(if (>= (said) 2) (math 160 172 "30/4" 26))
(if (>= (said) 3) (text 160 210 "times the top, then divide by the bottom" 'centre 'small 'bold))
```

---

## A mixed number

Thirty fourths is thirty divided by four. Four goes into thirty seven
times, with two left over.

So thirty fourths is seven and two fourths. Two fourths is one half,
so that is seven and a half.

On the number line, seven and a half is halfway between seven and
eight.

```figure
(still
  (m5p3-line 30 290 130 10 1 'whole)
  (text 160 205 "30 ÷ 4 = 7 R 2" 'centre 'body))
(math 160 60 (if (>= (said) 1) "30/4 = 7 2/4 = 7 1/2" "30/4 = 30 ÷ 4") 20)
(if (>= (said) 2)
  (begin
    (dot 225 130 'warm)
    (math 225 108 "7 1/2" 16)))
```

---

## Does it make sense?

Always check the size. Three fourths is less than one. So three fourths
of ten is less than ten.

Three fourths is more than one half. So the answer is more than half of
ten, which is five.

Seven and a half is between five and ten. It makes sense.

```figure
(still (m5p3-line 30 290 140 10 1 'whole))
(text 160 40 "3/4 < 1: less than 10" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 160 66 "3/4 > 1/2: more than 5" 'centre 'body)
    (rect 160 112 130 10 'cool)
    (frame 160 112 130 10 'ink 1)))
(if (>= (said) 2)
  (begin
    (dot 225 140 'warm)
    (math 225 200 "7 1/2" 18)))
```

---

## Turn it around

Now look at ten times three fourths. That is ten groups of three
fourths.

You know this from grade 4. Ten groups of three fourths is thirty
fourths.

That is the same as three fourths of ten. The order of the factors does
not change the product.

This is the commutative property. It works for fractions too.

```figure
(still
  (for-range 0 10
    (lambda (i)
      (frac-bar-at (+ 30 (* 52 (modulo i 5))) (+ 36 (* 34 (floor (/ i 5)))) 46 20 4 3 'cool))))
(if (>= (said) 1) (text 160 130 "10 groups of 3 fourths = 30 fourths" 'centre 'small))
(if (>= (said) 2) (math 160 180 "10 * (3/4) = (3/4) * 10 = 30/4" 18))
(if (>= (said) 3) (text 160 212 "the commutative property" 'centre 'small 'bold))
```

---

## The slip to avoid

A common slip is to multiply the denominator too. Then three fourths
times ten becomes thirty fortieths.

But thirty fortieths is just three fourths again. It is less than one,
far too small.

Multiply only the numerator. The parts are still fourths. You just have
more of them.

```figure
(still
  (math 90 90 "30/40" 30)
  (line 60 50 120 100 'bad 2)
  (line 60 100 120 50 'bad 2))
(if (>= (said) 1) (text 90 140 "= 3/4, too small" 'centre 'small))
(if (>= (said) 2)
  (begin
    (math 230 90 "30/4" 30)
    (text 230 140 "still fourths" 'centre 'small 'bold)
    (text 160 200 "multiply only the top" 'centre 'body 'bold)))
```

---

## One example, slowly

Lina has eight meters of ribbon, and uses two fifths of it. How many
meters is that?

Multiply by the numerator: two times eight is sixteen.

Divide by the denominator. That gives sixteen fifths.

Sixteen divided by five is three, with one left over. So it is three
and one fifth meters.

Check: two fifths is less than half. Half of eight is four, and three
and one fifth is less than four.

```figure
(still (m5p3-tape 40 50 240 34 5 2 'cool "8 meters" "8/5"))
(if (>= (said) 1)
  (text 160 128 (if (>= (said) 4) "3 1/5 < 4, half of 8" "2 x 8 = 16") 'centre 'body))
(if (>= (said) 2) (math 160 165 "(2/5) * 8 = 16/5" 18))
(if (>= (said) 3) (math 160 205 "16/5 = 3 1/5" 18))
```

---

## In the kitchen

A recipe needs three fourths of a cup of oats. You make three batches.

That is three times three fourths: nine fourths.

Nine divided by four is two, with one left over. You need two and one
fourth cups.

```figure
(still
  (for-range 0 3
    (lambda (i)
      (frac-bar-at 95 (+ 30 (* 30 i)) 180 20 4 3 'cool)
      (text 85 (+ 45 (* 30 i)) (string-append "batch " (fmt (+ i 1) 0)) 'right 'small))))
(if (>= (said) 1) (math 160 160 "3 * (3/4) = 9/4" 20))
(if (>= (said) 2)
  (begin
    (math 145 205 "9/4 = 2 1/4" 20)
    (text 215 205 "cups" 'left 'body)))
```

---

## In short

To multiply a fraction by a whole number, multiply by the numerator.
Then divide by the denominator.

The answer may be a fraction greater than one. You can write it as a
mixed number.

The order does not matter, and the parts keep their size. Next, try
some yourself.

```figure
(still (math 160 70 "(a/b) * q = (a * q)/b" 24))
(if (>= (said) 1) (math 160 140 "30/4 = 7 1/2" 20))
(if (>= (said) 2) (math 160 200 "(3/4) * 10 = 10 * (3/4)" 20))
```
