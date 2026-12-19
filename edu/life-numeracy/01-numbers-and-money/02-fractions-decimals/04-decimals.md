# Decimals

```lesson
(objective "Read decimals as tenths and hundredths, as in prices.")
(minutes 20)
(keywords "decimal" "decimal point" "tenth" "hundredth")
```

Prices, measurements and calculator answers use decimals, which carry
place value past the ones.

A **decimal** is a number written with a **decimal point**, a dot
that separates the whole part from the part less than one: 3.75. The
digits after the point are parts of one.

The first place after the point is **tenths**: a **tenth** is $1/10$,
one of 10 equal parts. The second place is **hundredths**: a
**hundredth** is $1/100$.

| ones | . | tenths | hundredths |
|---|---|---|---|
| 3 | . | 7 | 5 |

```check
(choice
  (ask "In 3.75, what is the 7 worth?")
  (right "7 tenths" (true "0.7 = 7/10"))
  (wrong "7 ones" "The 7 is after the decimal point, so it is a part of one: the first place after the point is tenths.")
  (wrong "7 hundredths" "Hundredths are the second place after the point. The 7 is first: tenths.")
  (hint "Count places after the point: tenths, then hundredths."))
```

---

## Money is in hundredths

A cent is one hundredth of a dollar: 100 cents make 1 dollar. So
\$3.75 is 3 dollars and 75 cents, and the 75 is $75/100$ of a dollar.

On the square, the whole is one dollar cut into 100 equal parts.

```figure
(define c (slider 'c 0 100 35 "Cents" 1))
(nu1-hundred 60 20 15 c 'warm)
(text 160 195 (if (= c 100) "1.00" (string-append "0." (if (< c 10) "0" "") (fmt c 0))) 'centre 'body 'bold)
(caption "Each small square is 1 cent, a hundredth of a dollar.")
```

```check
(choice
  (ask "How do you write 5 dollars and 8 cents?")
  (right "\\$5.08")
  (wrong "\\$5.8" "\\$5.8 is 5 dollars and 8 tenths of a dollar, which is 80 cents. 8 cents is 8 hundredths, so it needs a 0 first: 5.08.")
  (wrong "\\$58" "The decimal point separates dollars from cents. Without it, the 8 cents become dollars.")
  (hint "Cents are hundredths: two places after the point."))
```

---

## A zero after the last digit changes nothing

0.5 and 0.50 are the same: 5 tenths is 50 hundredths. Prices show two
places, so 2.5 dollars is written \$2.50. But a zero right after the
point does change the value: 0.05 is 5 hundredths, much less than 0.5.

```check
(choice
  (ask "Which two are the same amount?")
  (right "0.4 and 0.40" (true "0.4 = 0.40"))
  (wrong "0.4 and 0.04" (false "0.4 = 0.04") "0.04 is 4 hundredths. 0.4 is 4 tenths, which is 40 hundredths: ten times as much.")
  (wrong "0.4 and 4.0" (false "0.4 = 4.0") "4.0 is 4 whole ones. 0.4 is less than one.")
  (hint "Write each as hundredths."))
```

---

## Comparing decimals

Line up the decimal points and compare place by place from the left,
as with whole numbers. More digits do not make it bigger: 0.6 is more
than 0.45, because 6 tenths beat 4 tenths.

```example
(example
  (problem "Which is more: 2.3 or 2.25?")
  (step "Ones: both 2.")
  (step "Tenths: 3 against 2. 3 is more.")
  (answer "2.3 is more."))
```

```example
(example
  (problem "Which is more: 0.7 or 0.65?")
  (step "Ones: both 0.")
  (step (choice (ask "Compare the tenths. Which is more?") (right "0.7" (true "0.7 > 0.65"))
    (wrong "0.65" (false "0.65 > 0.7") "65 looks bigger than 7, but compare tenths: 7 tenths against 6 tenths.")))
  (answer "0.7 is more."))
```

---

## Practice

```check
(number
  (ask "Write 4 dollars and 30 cents as a decimal number of dollars.")
  (answer 4.3) (unit "dollars") (from "4 + 30/100")
  (wrong-if 4.03 "30 cents is 30 hundredths, or 3 tenths: 4.30 or 4.3. 4.03 would be 3 cents.")
  (wrong-if 430 "430 is the number of cents. In dollars, put the point after the 4: 4.30.")
  (hint "30 cents is 30 hundredths of a dollar."))
```

```check
(choice
  (ask "Which is the smallest?")
  (right "0.09" (true "0.09 < 0.1"))
  (wrong "0.1" (false "0.1 < 0.09") "0.1 is 1 tenth, which is 10 hundredths. 0.09 is 9 hundredths, a little less.")
  (wrong "0.15" "0.15 has 1 tenth, more than 0.09, which has 0 tenths.")
  (hint "Compare the tenths first."))
```

```check
(number
  (ask "A price is \\$12.99. How many cents is the part after the point?")
  (answer 99)
  (wrong-if 9 "The two places after the point are tenths and hundredths together: 99 hundredths, which is 99 cents.")
  (hint "Two places after the point are hundredths of a dollar, which are cents."))
```

After the decimal point come tenths, then hundredths; in money, the
two places after the point are cents.

# Lecture

## Past the ones

Prices, measurements and calculator answers are full of decimals. A
loaf at 3.75. A shelf 1.2 metres long. A screen that shows 0.5.

A decimal is a number written with a decimal point. The point is a dot
that splits the number in two. On its left is the whole part. On its
right is a part less than one.

So in 3.75, the 3 is three whole ones. The 75 after the point is a
part of one more.

```figure
(still (text 160 80 "3.75" 'centre 'big))
(if (>= (said) 1)
  (begin
    (arrow 155 120 155 90 'ink 1.5)
    (text 160 138 "the decimal point" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 90 180 "3: whole ones" 'centre 'small 'bold)
    (text 230 180 "75: part of one" 'centre 'small 'bold)))
```

---

## Tenths and hundredths

Place value does not stop at the ones. Each place to the left is worth
ten times more. So each place to the right is worth ten times less.

The first place after the point is the tenths. A tenth is one of ten
equal parts of one.

The second place is the hundredths. A hundredth is one of a hundred
equal parts. Cut each tenth into ten, and you get hundredths.

```figure
(still
  (for-range 0 3 (lambda (i) (frame (+ 40 (* 90 i)) 70 70 44 'ink 1)))
  (text 75 60 "ones" 'centre 'small)
  (text 165 60 "tenths" 'centre 'small)
  (text 255 60 "hundredths" 'centre 'small)
  (circle 120 108 3 'ink)
  (text 75 100 "3" 'centre 'big))
(if (>= (said) 1) (text 165 100 "7" 'centre 'big))
(if (>= (said) 2) (text 255 100 "5" 'centre 'big))
(if (= (said) 0) (text 160 160 "each place: ten times the next" 'centre 'small))
(if (>= (said) 1) (text 160 160 "a tenth: 1 of 10 parts" 'centre 'small))
(if (>= (said) 2) (text 160 184 "a hundredth: 1 of 100 parts" 'centre 'small))
```

---

## Reading 3.75

So 3.75 is 3 ones, 7 tenths and 5 hundredths.

The 7 is worth 7 tenths, not 7 ones, because it stands after the
point. The 5 is worth 5 hundredths, because it is second after the
point.

People say it as three point seven five. With money, they say three
dollars seventy-five.

```figure
(still
  (text 160 60 "3.75" 'centre 'big 'bold)
  (text 70 110 "3 ones" 'left 'body)
  (text 70 134 "7 tenths" 'left 'body)
  (text 70 158 "5 hundredths" 'left 'body))
(if (>= (said) 1) (frame 64 118 100 22 'warm 2))
(if (>= (said) 2) (text 160 200 "three point seven five" 'centre 'small))
```

---

## Money is in hundredths

Money fits this neatly. A cent is one hundredth of a dollar. A hundred
cents make one dollar.

So 3.75 dollars is 3 dollars and 75 cents. The 75 is 75 hundredths of
a dollar.

Picture one dollar as a square cut into 100 small squares. Each small
square is one cent. Seventy-five cents is 75 of them shaded.

```figure
(still (nu1-hundred 40 40 14 75 'warm))
(if (>= (said) 0) (text 200 60 "1 dollar" 'left 'body 'bold))
(if (>= (said) 0) (text 200 82 "= 100 cents" 'left 'small))
(if (>= (said) 1) (text 200 130 "75 cents" 'left 'body))
(if (>= (said) 1) (text 200 152 "= 0.75" 'left 'body 'bold))
(if (>= (said) 2) (text 110 204 "each square: 1 cent" 'centre 'small))
```

---

## Rows and squares

Look at the 75 shaded squares again. There are 7 full rows of ten, and
then 5 more.

Each full row is a tenth of the dollar: 10 cents. So 7 rows are 7
tenths, and the 5 extra squares are 5 hundredths.

That is why 0.75 has a 7 in the tenths place and a 5 in the
hundredths. The digits after the point read the rows, then the single
squares.

```figure
(still (nu1-hundred 40 40 14 75 'warm))
(if (>= (said) 0)
  (begin
    (frame 40 40 140 98 'ink 3)
    (frame 40 138 70 14 'cool 3)))
(if (>= (said) 1)
  (begin
    (text 200 90 "7 rows: 7 tenths" 'left 'small)
    (text 200 150 "5 squares:" 'left 'small)
    (text 200 168 "5 hundredths" 'left 'small)))
(if (>= (said) 2) (text 110 204 "0.75" 'centre 'body 'bold))
```

---

## Writing cents

How do you write 5 dollars and 8 cents? 8 cents is 8 hundredths, so
the 8 must be in the second place after the point. Put a 0 in the
tenths: 5.08.

A common slip is to write 5.8. But that 8 sits in the tenths, and 8
tenths of a dollar is 80 cents. That is a big difference.

And 4 dollars and 30 cents? 30 cents is 3 tenths, so it is 4.30, or
just 4.3. Prices are usually shown with two places, as 4.30.

```figure
(still (text 160 50 "5 dollars and 8 cents" 'centre 'body))
(if (>= (said) 0) (text 160 92 "5.08" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 132 "not 5.8: that is 5 dollars 80 cents" 'centre 'small)))
(if (>= (said) 2) (text 160 184 "4 dollars 30 cents: 4.30" 'centre 'body))
```

---

## Where zeros matter

A zero at the end, after the last digit, changes nothing. 5 tenths is
the same as 50 hundredths, so 0.5 and 0.50 are the same amount.

A zero just after the point is different. In 0.05, the 5 has moved to
the hundredths. That is 5 hundredths, ten times less than 0.5.

On the squares: half the square, or just five small squares.

```figure
(still
  (nu1-hundred 40 50 10 50 'warm)
  (nu1-hundred 180 50 10 5 'cool))
(if (>= (said) 0) (text 90 176 "0.5 = 0.50" 'centre 'body 'bold))
(if (>= (said) 1) (text 230 176 "0.05" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 206 "ten times less" 'centre 'small))
```

---

## Which is more?

To compare decimals, line up the points. Then compare place by place
from the left, as with whole numbers.

Which is more, 0.6 or 0.45? The ones are both 0. In the tenths, 6
beats 4. So 0.6 is more, even though 0.45 has more digits.

That is the trap. 45 looks bigger than 6, but these are not whole
numbers. In the same way, 2.3 is more than 2.25, and 0.7 is more
than 0.65.

```figure
(still
  (text 150 80 "0.6" 'left 'big)
  (text 150 110 "0.45" 'left 'big)
  (line 166 50 166 120 'grey 1))
(if (>= (said) 1)
  (begin
    (frame 166 60 14 54 'warm 2)
    (text 160 150 "6 tenths beat 4 tenths" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 182 "2.3 is more than 2.25" 'centre 'small)
    (text 160 202 "0.7 is more than 0.65" 'centre 'small)))
```

---

## In short

After the decimal point come the tenths, then the hundredths. Each
place is worth ten times less than the one on its left.

In money, the two places after the point are cents. A zero at the end
changes nothing; a zero right after the point does.

To compare, line up the points and start from the left. Next, the
practice.

```figure
(still
  (for-range 0 3 (lambda (i) (frame (+ 40 (* 90 i)) 70 70 44 'ink 1)))
  (text 75 60 "ones" 'centre 'small)
  (text 165 60 "tenths" 'centre 'small)
  (text 255 60 "hundredths" 'centre 'small)
  (circle 120 108 3 'ink)
  (text 75 100 "3" 'centre 'big)
  (text 165 100 "7" 'centre 'big)
  (text 255 100 "5" 'centre 'big))
(if (>= (said) 1) (text 160 160 "money: two places are cents" 'centre 'small))
(if (>= (said) 2) (text 160 190 "line up the points" 'centre 'small 'bold))
```
