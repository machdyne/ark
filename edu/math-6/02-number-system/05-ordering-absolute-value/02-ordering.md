# Putting numbers in order

```lesson
(objective "Order three to five rational numbers, including negative fractions and decimals, from least to greatest, such as -2.5 < -1 3/4 < 0 < 0.6.")
(standards "6.NS.C.7a" "6.NS.C.7")
(minutes 25)
```

To put rational numbers in order, place them on a number line and read them from left to right.

Order -1 3/4, 0.6, -2.5 and 0. On the number line, -2.5 is farthest left, then -1 3/4, then 0, then 0.6. From least to greatest: -2.5 < -1 3/4 < 0 < 0.6.

```figure
(number-line 20 300 140 -3 1 0.25 1)
(nl-mark -2.5 'warm "-2.5")
(nl-mark -1.75 'warm "-1 3/4")
(nl-mark 0.6 'cool "0.6")
(caption "least on the left, greatest on the right")
```

```check
(choice
  (ask "Which list is in order from least to greatest?")
  (right "-3, -1 1/2, 0, 2" (true "-3 < (-3/2)") (true "-3/2 < 0"))
  (wrong "0, -1 1/2, 2, -3"
    "0 is not the least: every negative number is less than 0. Start with the number farthest left, -3.")
  (wrong "-1 1/2, -3, 0, 2" (false "-3/2 < (-3)")
    "-1 1/2 is to the right of -3, so it is greater. -3 comes first.")
  (hint "Start with the number farthest to the left."))
```

---

## Negative decimals

Two negative numbers: the one farther from 0 is less. -2.5 is 2.5 steps from 0 and -1.75 is 1.75 steps, so -2.5 is less.

With decimals, compare place by place, as you know: 2.5 > 1.75. For negative numbers the order turns around: -2.5 < -1.75.

```check
(choice
  (ask "Which is the least?")
  (right "-0.8" (true "-0.8 < (-0.75)") (true "-0.8 < (-0.08)"))
  (wrong "-0.75" (false "-0.75 < (-0.8)")
    "0.75 has more digits, but 0.80 > 0.75. So -0.8 is farther left than -0.75.")
  (wrong "-0.08" (false "-0.08 < (-0.8)")
    "-0.08 is only 8 hundredths from 0, so it is the greatest of the three, not the least.")
  (hint "Which is farthest from 0? It is farthest left."))
```

---

## Negative fractions

Write fractions with a common denominator, or as decimals, to see which is farther from 0.

-1/2 and -2/3: $1/2 = 3/6$ and $2/3 = 4/6$. -2/3 is farther left, so -2/3 < -1/2.

```check
(choice
  (ask "Which is true?")
  (right "-3/4 < -2/3" (true "-3/4 < (-2/3)"))
  (wrong "-2/3 < -3/4" (false "-2/3 < (-3/4)")
    "3/4 = 9/12 and 2/3 = 8/12. -3/4 is farther from 0, so it is the less one.")
  (wrong "They are equal" (false "-3/4 = (-2/3)")
    "With twelfths, 3/4 = 9/12 and 2/3 = 8/12. They are not equal.")
  (hint "Write both in twelfths."))
```

---

## Worked example

```example
(example
  (problem "Order 1.2, -0.5, -1 1/4 and -3/4 from least to greatest.")
  (step "Negative numbers first: -0.5, -1 1/4 and -3/4.")
  (step "As decimals: -0.5, -1.25 and -0.75.")
  (step "Farthest from 0 is least: -1.25, then -0.75, then -0.5.")
  (step "Then the positive number, 1.2.")
  (answer "-1 1/4 < -3/4 < -0.5 < 1.2"))
```

```check
(choice
  (ask "Now you: which list is in order from least to greatest?")
  (right "-2.1, -1.9, -1/2, 0.3" (true "-2.1 < (-1.9)") (true "-1.9 < (-1/2)"))
  (wrong "-1/2, -1.9, -2.1, 0.3" (false "-1/2 < (-1.9)")
    "That orders them by distance from 0. For negative numbers, farther from 0 is less: -2.1 first.")
  (wrong "0.3, -1/2, -1.9, -2.1"
    "That is from greatest to least. Least first: -2.1.")
  (hint "Which is farthest left?"))
```

---

## Practice

```check
(text
  (ask "Which number is the greatest: -4, -0.4, -4.4? Type it.")
  (accept "-0.4") (accept "-.4") (accept "- 0.4")
  (true "-0.4 > (-4)")
  (wrong-if "-4.4" "-4.4 is farthest from 0 on the left, so it is the least, not the greatest.")
  (hint "The greatest is farthest right. Here that is the one closest to 0."))
```

```check
(text
  (ask "Which number is the least: -2/5, -1/2, -3/10? Type it.")
  (accept "-1/2") (accept "-0.5") (accept "-.5") (accept "- 1/2")
  (true "-1/2 < (-2/5)") (true "-1/2 < (-3/10)")
  (wrong-if "-3/10" "In tenths: -4/10, -5/10, -3/10. -3/10 is closest to 0, so it is the greatest.")
  (hint "Write each in tenths."))
```

---

```check
(choice
  (ask "Which list is in order from least to greatest?")
  (right "-5, -2 1/2, 0, 1/4, 3" (true "-5 < (-5/2)"))
  (wrong "0, 1/4, -2 1/2, 3, -5" "Negative numbers come before 0 and the positive ones. Start at the left: -5.")
  (wrong "-2 1/2, -5, 0, 1/4, 3" (false "-5/2 < (-5)")
    "-5 is farther left than -2 1/2, so -5 is least.")
  (hint "Place them on a number line."))
```

```check
(choice
  (ask "At 6 a.m. it is -3.5 °C. At 8 a.m. it is -2 °C. At 7 a.m. it is between them. Which could the 7 a.m. temperature be?")
  (right "-2.8 °C" (true "-3.5 < (-2.8)") (true "-2.8 < (-2)"))
  (wrong "-4 °C" (false "-3.5 < (-4)")
    "-4 is less than -3.5, so it is not between -3.5 and -2.")
  (wrong "2.8 °C" (false "2.8 < (-2)")
    "2.8 is greater than 0, so it is not between two negative numbers.")
  (hint "Between -3.5 and -2 on the number line."))
```

To order rational numbers, place them on a number line and list them from left to right: among negative numbers, the one farther from 0 is less.

# Lecture

## Left to right

Last time, you compared two numbers. Now you will put three, four or
five numbers in order.

The idea is the same. Place them all on a number line. Then read them
from left to right, from least to greatest.

Here are negative 2.5, negative 1 and three fourths, 0, and 0.6. From
left to right: negative 2.5, then negative 1 and three fourths, then
0, then 0.6.

You can write the whole order with less-than signs in a row. Each sign
opens toward the greater number.

```figure
(still (text 160 40 "least on the left" 'centre 'body 'bold))
(number-line 30 290 140 -3 1 0.25 1)
(if (>= (said) 1) (text 160 180 "place them, read left to right" 'centre 'small))
(if (>= (said) 2)
  (begin
    (nl-mark -2.5 'warm "-2.5")
    (nl-mark -1.75 'warm "-1 3/4")
    (nl-mark 0 'ink "")
    (nl-mark 0.6 'cool "0.6")))
(if (>= (said) 3) (text 160 206 "-2.5 < -1 3/4 < 0 < 0.6" 'centre 'body 'bold))
```

---

## Two negatives

Most slips come with two negative numbers. Which is less: negative 2.5
or negative 1.75?

Negative 2.5 is 2.5 steps from 0. Negative 1.75 is only 1.75 steps
from 0.

Both are to the left of 0. The one farther from 0 is farther left, so
it is less. Negative 2.5 is less.

With positive numbers, 2.5 is greater than 1.75. With negative
numbers, the order turns around.

```figure
(still (text 160 40 "two negatives" 'centre 'body 'bold))
(number-line 30 290 140 -3 3 0.25 1)
(nl-mark -2.5 'warm "")
(nl-mark -1.75 'warm "")
(text (- (nl-x -2.5) 3) 130 "-2.5" 'right 'small)
(text (+ (nl-x -1.75) 3) 130 "-1.75" 'left 'small)
(if (>= (said) 1)
  (begin
    (line (nl-x 0) 80 (nl-x -2.5) 80 'warm 3)
    (text (nl-x -2.5) 74 "2.5 from 0" 'left 'small)
    (line (nl-x 0) 100 (nl-x -1.75) 100 'cool 3)
    (text (nl-x -1.75) 94 "1.75 from 0" 'left 'small)))
(if (>= (said) 2) (text 160 194 "farther from 0: less" 'centre 'small 'bold))
(if (>= (said) 3)
  (begin
    (nl-mark 1.75 'cool "")
    (nl-mark 2.5 'cool "")
    (text (- (nl-x 1.75) 3) 130 "1.75" 'right 'small)
    (text (+ (nl-x 2.5) 3) 130 "2.5" 'left 'small)
    (text 160 213 "-2.5 < -1.75, but 2.5 > 1.75" 'centre 'small)))
```

---

## Decimals

Decimals can trick you. Which is less: negative 0.6 or negative 0.55?

The number 0.55 has more digits, but that does not make it bigger.
Write 0.6 as 0.60. Then 0.60 is greater than 0.55.

So negative 0.6 is farther from 0. It is the less of the two:
negative 0.6 is less than negative 0.55.

```figure
(still (text 160 40 "decimals" 'centre 'body 'bold))
(number-line 30 290 140 -1 0 0.05 2)
(text (nl-x -0.5) 157 "-0.5" 'centre 'small)
(text (nl-x 0) 157 "0" 'centre 'small)
(nl-mark -0.6 'warm "")
(nl-mark -0.55 'cool "")
(text (- (nl-x -0.6) 4) 112 "-0.6" 'right 'small)
(text (+ (nl-x -0.55) 4) 112 "-0.55" 'left 'small)
(if (>= (said) 1) (text 160 186 "0.6 = 0.60, and 0.60 > 0.55" 'centre 'small))
(if (>= (said) 2) (text 160 208 "-0.6 < -0.55" 'centre 'body 'bold))
```

---

## Fractions

For fractions, use a common denominator. Compare negative five sixths
and negative three fourths.

In twelfths, five sixths is ten twelfths, and three fourths is nine
twelfths.

Ten twelfths is farther from 0. So negative five sixths is less than
negative three fourths.

You could also use decimals: about 0.83 and 0.75. Either way works.

```figure
(still (text 160 40 "fractions" 'centre 'body 'bold))
(number-line 30 290 140 -1 0 (/ 1 12) 2)
(text (nl-x 0) 157 "0" 'centre 'small)
(nl-mark -0.8333333 'warm "")
(nl-mark -0.75 'cool "")
(text (- (nl-x -0.8333333) 4) 112 "-5/6" 'right 'small)
(text (+ (nl-x -0.75) 4) 112 "-3/4" 'left 'small)
(if (>= (said) 1) (text 160 72 "5/6 = 10/12     3/4 = 9/12" 'centre 'small))
(if (>= (said) 2) (text 160 186 "-5/6 < -3/4" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 208 "or: about 0.83 and 0.75" 'centre 'small))
```

---

## Sort first

With a longer list, sort the numbers into groups. Negative numbers
come first, then 0, then the positive numbers.

Every negative number is less than 0. And every positive number is
greater than 0.

Then put each group in order. Among the negatives, the one farthest
from 0 comes first.

```figure
(still (text 160 40 "sort first" 'centre 'body 'bold))
(number-line 30 290 140 -5 5 1 5)
(rect (nl-x -5) 100 (- (nl-x -0.2) (nl-x -5)) 12 'warm)
(text (nl-x -2.5) 90 "negatives" 'centre 'small 'bold)
(rect (nl-x 0.2) 100 (- (nl-x 5) (nl-x 0.2)) 12 'cool)
(text (nl-x 2.5) 90 "positives" 'centre 'small 'bold)
(if (>= (said) 1) (text 160 186 "negative < 0 < positive" 'centre 'body))
(if (>= (said) 2) (text 160 208 "negatives: farthest from 0 first" 'centre 'small 'bold))
```

---

## A vertical line

Order works on a vertical number line too. There, lower is less.

A diver is at negative 12 meters, and a fish is at negative 3.5
meters. A gull flies at 4 meters.

From lowest to highest: the diver, the fish, the gull. So negative 12
is less than negative 3.5, and negative 3.5 is less than 4.

```figure
(still (text 230 60 "lower is less" 'centre 'body 'bold))
(m6p2-vline 100 44 204 -14 6 1 2 "sea level")
(if (>= (said) 1)
  (begin
    (m6p2-vmark -12 'warm "diver")
    (m6p2-vmark -3.5 'cool "fish")
    (m6p2-vmark 4 'good "gull")))
(if (>= (said) 2) (text 230 150 "-12 < -3.5 < 4" 'centre 'body 'bold))
```

---

## The slip

The most common slip is to order negative numbers as if the negative
sign were not there.

Someone writes negative 1, negative 3, negative 5 as least to
greatest. But that list goes from greatest to least!

Check with the picture. The least is farthest left, so negative 5
comes first.

```figure
(still (text 160 40 "-1, -3, -5: least first?" 'centre 'body))
(number-line 30 290 140 -6 0 1 1)
(if (>= (said) 1)
  (begin
    (line 52 35 268 35 'bad 2)
    (nl-mark -5 'warm "")
    (nl-mark -3 'warm "")
    (nl-mark -1 'warm "")))
(if (>= (said) 2) (text 160 196 "least first: -5, -3, -1" 'centre 'body 'bold))
```

---

## An example, slowly

Here is one slowly. Order 0.4, negative 1 and a half, negative 0.9, one
fourth, and negative 2.

Sort first. The negatives are negative 1 and a half, negative 0.9 and
negative 2. The positives are 0.4 and one fourth.

Order the negatives by their distance from 0. Negative 2 is farthest,
then negative 1 and a half, then negative 0.9.

Order the positives. One fourth is 0.25, which is less than 0.4.

So the order is negative 2, negative 1 and a half, negative 0.9, one
fourth, 0.4. The number line agrees.

```figure
(text 160 34 "0.4, -1 1/2, -0.9, 1/4, -2" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 160 62 "negatives: -1 1/2, -0.9, -2" 'centre 'small)
    (text 160 80 "positives: 0.4, 1/4" 'centre 'small)))
(if (>= (said) 2) (text 160 104 "-2, then -1 1/2, then -0.9" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 124 "1/4 = 0.25, less than 0.4" 'centre 'small 'bold))
(if (>= (said) 4)
  (begin
    (number-line 30 290 160 -3 1 0.5 1)
    (for-each (lambda (v) (nl-mark v 'warm "")) '(-2 -1.5 -0.9 0.25 0.4))
    (text 160 206 "-2 < -1 1/2 < -0.9 < 1/4 < 0.4" 'centre 'small 'bold)))
```

---

## In short

To order numbers, place them on a number line and read from left to
right.

Sort them first: negatives, then 0, then positives.

Among negative numbers, the one farther from 0 is less. Use a common
denominator or decimals to see which is farther.

```figure
(still (text 160 40 "left to right" 'centre 'big 'bold))
(number-line 30 290 120 -5 5 1 5)
(if (>= (said) 1) (text 160 170 "negatives, 0, positives" 'centre 'body))
(if (>= (said) 2) (text 160 200 "farther from 0 on the left: less" 'centre 'small 'bold))
```
