# Ordering decimals

```lesson
(objective "Put three or four decimals to thousandths in order from least to greatest, by place value and on a number line.")
(standards "5.NBT.A.3b")
(minutes 20)
```

You can put three or four decimals in order from least to greatest.

Order 0.52, 0.5 and 0.517.

1. Write them with the same number of places: 0.520, 0.500, 0.517.
2. Compare the thousandths as whole numbers: 500, 517, 520.
3. Least to greatest: 0.5, 0.517, 0.52.

```figure
(m5p1-nl 30 290 110 0.5 0.52 0.001 0.01 2)
(nl-mark 0.5 'warm "0.5")
(nl-mark 0.517 'warm "0.517")
(nl-mark 0.52 'warm "0.52")
(caption "Least on the left, greatest on the right")
```

```check
(choice
  (ask "Which is the least: 0.42, 0.4 or 0.418?")
  (right "0.4" (true "0.4 < 0.418 < 0.42"))
  (wrong "0.418" (false "0.418 < 0.4")
    "0.418 has the most digits, but 0.4 = 0.400. 400 thousandths is less than 418.")
  (wrong "0.42" (false "0.42 < 0.4")
    "0.42 = 0.420. That is the greatest of the three.")
  (hint "Write each with 3 places."))
```

---

## On a number line

On a number line, numbers grow from left to right. So least to greatest
is the order from left to right.

```check
(choice
  (ask "Which list is from least to greatest?")
  (right "1.09, 1.1, 1.19" (true "1.09 < 1.1 < 1.19"))
  (wrong "1.1, 1.09, 1.19" (false "1.1 < 1.09")
    "1.1 = 1.10, which is more than 1.09. 1.09 comes first.")
  (wrong "1.19, 1.1, 1.09" "That is from greatest to least. The question asks for least first.")
  (hint "Write them all with 2 places."))
```

---

## Whole numbers first

If the numbers have different whole number parts, those decide first.
2.05 < 2.5 < 10.01, because 2 < 10.

```check
(choice
  (ask "Which list is from least to greatest?")
  (right "3.999, 4.01, 4.1, 4.109" (true "3.999 < 4.01 < 4.1 < 4.109"))
  (wrong "4.01, 4.1, 4.109, 3.999" (false "4.109 < 3.999")
    "3.999 has 3 ones. The others have 4 ones, so 3.999 is the least.")
  (wrong "3.999, 4.1, 4.01, 4.109" (false "4.1 < 4.01")
    "4.1 = 4.10 and 4.01 has 0 tenths. 4.01 < 4.1.")
  (hint "Compare the ones first."))
```

---

## Worked example

```example
(example
  (problem "Order 0.7, 0.077, 0.707 and 0.77 from least to greatest.")
  (step "Write with 3 places: 0.700, 0.077, 0.707, 0.770.")
  (step "As thousandths: 700, 77, 707, 770.")
  (step "Order: 77, 700, 707, 770.")
  (answer "0.077, 0.7, 0.707, 0.77"))
```

```example
(example
  (problem "Order 5.3, 5.03 and 5.33 from least to greatest.")
  (step "Write with 2 places: 5.30, 5.03, 5.33.")
  (step (choice (ask "Which is the least?")
    (right "5.03" (true "5.03 < 5.3"))
    (wrong "5.3" "5.3 = 5.30. 5.03 has 0 tenths, so it is less.")))
  (answer "5.03, 5.3, 5.33"))
```

---

## Practice

```check
(choice
  (ask "Which is the greatest: 0.65, 0.605, 0.6 or 0.656?")
  (right "0.656" (true "0.656 > 0.65"))
  (wrong "0.605" (false "0.605 > 0.656")
    "0.605 has 0 hundredths. 0.656 has 5 hundredths.")
  (wrong "0.65" (false "0.65 > 0.656")
    "0.65 = 0.650, which is 6 thousandths less than 0.656.")
  (wrong "0.6" (false "0.6 > 0.656")
    "0.6 = 0.600, the least of the four.")
  (hint "Write all four with 3 places."))
```

```check
(choice
  (ask "Which list is from least to greatest?")
  (right "0.08, 0.8, 0.88" (true "0.08 < 0.8 < 0.88"))
  (wrong "0.8, 0.08, 0.88" (false "0.8 < 0.08")
    "0.08 has 0 tenths and 0.8 has 8. 0.08 is less.")
  (wrong "0.8, 0.88, 0.08" (false "0.88 < 0.08")
    "0.08 is the least: 0 tenths.")
  (hint "Compare the tenths first."))
```

---

```check
(choice
  (ask "Which number goes between 2.4 and 2.5?")
  (right "2.45" (true "2.4 < 2.45 < 2.5"))
  (wrong "2.04" (false "2.4 < 2.04")
    "2.04 has 0 tenths, so it is less than 2.4.")
  (wrong "2.54" (false "2.54 < 2.5")
    "2.54 has 5 tenths and 4 hundredths: more than 2.5.")
  (hint "The number must have 4 tenths and something more."))
```

```check
(choice
  (ask "Which list is from greatest to least?")
  (right "1.3, 1.25, 1.205" (true "1.3 > 1.25 > 1.205"))
  (wrong "1.205, 1.25, 1.3" "That is from least to greatest. The question asks for greatest first.")
  (wrong "1.25, 1.3, 1.205" (false "1.25 > 1.3")
    "1.3 = 1.30, which is more than 1.25.")
  (hint "Write them with 3 places."))
```

So: write the decimals with the same number of places, then order them
place by place or on a number line.

# Lecture

## A jumping contest

Three paper frogs have a jumping contest. Ada's frog jumps 0.52 meters.
Bram's jumps 0.5 meters. Cleo's jumps 0.517 meters.

Who came last, and who won? You need to put all three numbers in order,
from least to greatest.

You already know how to compare two decimals. Ordering uses the same
idea on more numbers at once.

```figure
(still
  (text 160 30 "paper frog jumps" 'centre 'body 'bold)
  (for-range 0 3 (lambda (i)
    (text 90 (+ 70 (* 35 i)) (list-ref '("Ada" "Bram" "Cleo") i) 'right 'body)
    (text 110 (+ 70 (* 35 i)) (list-ref '("0.52 m" "0.5 m" "0.517 m") i) 'left 'big 'bold))))
(if (>= (said) 1) (text 160 185 "least to greatest?" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 210 "compare, then order" 'centre 'small))
```

---

## Same number of places

Start by giving every number the same number of places. The longest,
Cleo's 0.517, has three places after the decimal point.

So write zeros at the end of the others. Then 0.52 becomes 0.520,
and 0.5 becomes 0.500. End zeros change nothing.

Now all three count thousandths: 520, 500 and 517 thousandths.

```figure
(define (row s n y)
  (for-range 0 5 (lambda (i)
    (if (or (< i n) (>= (said) 1))
      (label (+ 110 (* 20 i)) y (substring s i (+ i 1)) 'big 'bold)))))
(still
  (text 40 70 "Ada" 'left 'body)
  (text 40 110 "Bram" 'left 'body)
  (text 40 150 "Cleo" 'left 'body))
(row "0.520" 4 70)
(row "0.500" 3 110)
(row "0.517" 5 150)
(if (= (said) 0) (frame 100 128 100 30 'ink 2))
(if (>= (said) 1) (text 160 190 "end zeros change nothing" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 250 40 "thousandths" 'centre 'small)
    (text 250 70 "520" 'centre 'body 'bold)
    (text 250 110 "500" 'centre 'body 'bold)
    (text 250 150 "517" 'centre 'body 'bold)))
```

---

## Order them

Now order 500, 517 and 520 as whole numbers. That is easy: 500 is
least, then 517, then 520.

Give each one back its own name. Bram's 0.5 is the least. Then comes
Cleo's 0.517. Ada's 0.52 is the greatest.

So Ada's frog won, and Bram's came last. Cleo's number has the most
digits, but it came second.

```figure
(still (text 160 60 "500 < 517 < 520" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 110 "0.5 < 0.517 < 0.52" 'centre 'big 'bold)
    (text 85 134 "Bram" 'centre 'small)
    (text 155 134 "Cleo" 'centre 'small)
    (text 230 134 "Ada" 'centre 'small)))
(if (>= (said) 2) (text 160 190 "Ada's frog won" 'centre 'body 'bold))
```

---

## On a number line

A number line shows the same order. This one runs from 0.5 to 0.52,
with a tick for every thousandth.

Bram's 0.5 sits at the left end. Cleo's 0.517 is near the right.
Ada's 0.52 is at the right end.

Numbers grow from left to right. So reading the marks from left to
right gives least to greatest.

```figure
(m5p1-nl 40 280 110 0.5 0.52 0.001 0.01 2)
(if (>= (said) 1)
  (begin
    (nl-mark 0.5 'warm)
    (nl-mark 0.517 'warm)
    (nl-mark 0.52 'warm)
    (text 40 66 "Bram" 'centre 'small)
    (text 40 84 "0.5" 'centre 'small)
    (text 280 66 "Ada" 'centre 'small)
    (text 280 84 "0.52" 'centre 'small)
    (line (nl-x 0.517) 118 (nl-x 0.517) 140 'ink 1)
    (text (nl-x 0.517) 155 "Cleo 0.517" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (arrow 60 185 260 185 'ink 1.5)
    (text 160 210 "least to greatest" 'centre 'body 'bold)))
```

---

## Whole numbers first

When the whole number parts differ, look at them first. Take 2.5, 10.01
and 2.05.

The number 10.01 has 10 ones. That is the most, so it is the greatest.
No digit after the decimal point can change that.

That leaves 2.5 and 2.05. Both have 2 ones. Tenths: 5 and 0. So 2.05 is
less.

The order is 2.05, then 2.5, then 10.01.

```figure
(still (text 160 40 "2.5     10.01     2.05" 'centre 'big))
(if (>= (said) 1) (text 160 85 "10.01: 10 ones, the greatest" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 120 "2.5 and 2.05: 2 ones each" 'centre 'small)
    (text 160 145 "tenths: 0 < 5, so 2.05 < 2.5" 'centre 'body)))
(if (>= (said) 3) (math 160 200 "2.05 < 2.5 < 10.01" 22))
```

---

## A common slip

A common slip is to order by length. Some people think the shortest
decimal must be the least.

Look at 0.8, 0.08 and 0.88. The shortest is 0.8, but it is not the
least. With 2 places each, they are 0.80, 0.08 and 0.88.

So the order is 0.08, then 0.8, then 0.88.

And read the question. Greatest to least is the same list, turned
around: 0.88, 0.8, 0.08.

```figure
(text 160 50 "0.8   0.08   0.88" 'centre 'big)
(if (= (said) 0) (text 160 75 "shortest is least?" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 110 "0.80   0.08   0.88" 'centre 'big 'bold)
    (text 160 132 "with 2 places" 'centre 'small)))
(if (>= (said) 2) (text 160 170 "0.08 < 0.8 < 0.88" 'centre 'big 'bold))
(if (>= (said) 3) (text 160 205 "greatest to least: 0.88, 0.8, 0.08" 'centre 'small))
```

---

## An example, slowly

Order 0.7, 0.077, 0.707 and 0.77 from least to greatest. They are all
made of 7s, which makes them tricky.

Write each with 3 places: 0.700, 0.077, 0.707 and 0.770.

As thousandths, that is 700, 77, 707 and 770.

In order, those are 77, 700, 707 and 770. So the list is 0.077,
then 0.7, then 0.707, then 0.77.

```figure
(still
  (text 70 35 "number" 'centre 'small)
  (text 160 35 "3 places" 'centre 'small)
  (text 250 35 "thousandths" 'centre 'small)
  (for-range 0 4 (lambda (i)
    (text 70 (+ 65 (* 28 i)) (list-ref '("0.7" "0.077" "0.707" "0.77") i) 'centre 'body 'bold))))
(if (>= (said) 1)
  (for-range 0 4 (lambda (i)
    (text 160 (+ 65 (* 28 i)) (list-ref '("0.700" "0.077" "0.707" "0.770") i) 'centre 'body))))
(if (>= (said) 2)
  (for-range 0 4 (lambda (i)
    (text 250 (+ 65 (* 28 i)) (list-ref '("700" "77" "707" "770") i) 'centre 'body 'bold))))
(if (>= (said) 3) (text 160 205 "0.077 < 0.7 < 0.707 < 0.77" 'centre 'body 'bold))
```

---

## Room in between

Is there a decimal between 2.4 and 2.5? On a line of tenths, they sit
right next to each other.

But zoom in. Write them as 2.40 and 2.50. Now there are hundredths
between them: 2.41, 2.42, and on up to 2.49.

So 2.45 fits between them. The order is 2.4, then 2.45, then 2.5.

```figure
(rect 136 66 24 8 'grey)
(m5p1-nl 40 280 70 2 3 0.1 0.5 1)
(text 136 56 "2.4" 'centre 'small)
(if (>= (said) 1)
  (begin
    (line 136 78 40 142 'grey 1)
    (line 160 78 280 142 'grey 1)
    (m5p1-nl 40 280 150 2.4 2.5 0.01 0.1 2)))
(if (>= (said) 2)
  (begin
    (nl-mark 2.45 'warm)
    (text (nl-x 2.45) 134 "2.45" 'centre 'small 'bold)
    (text 160 205 "2.4 < 2.45 < 2.5" 'centre 'body 'bold)))
```

---

## Race results

Ordering decimals is how race results are made. Say three swimmers
finish in 31.42, 31.4 and 31.405 seconds.

With 3 places, those are 31.420, 31.400 and 31.405. Here the least time
is the fastest.

So first place is 31.4 seconds, then 31.405, then 31.42. Next, you
will put some decimals in order yourself.

```figure
(still
  (text 160 35 "swim times, in seconds" 'centre 'small)
  (for-range 0 3 (lambda (i)
    (text 70 (+ 70 (* 30 i)) (list-ref '("31.42" "31.4" "31.405") i) 'left 'body))))
(if (>= (said) 1)
  (for-range 0 3 (lambda (i)
    (text 190 (+ 70 (* 30 i)) (list-ref '("31.420" "31.400" "31.405") i) 'left 'body 'bold))))
(if (>= (said) 2) (text 160 180 "1st: 31.4   2nd: 31.405   3rd: 31.42" 'centre 'small 'bold))
```

---

## In short

To order decimals, first give them all the same number of places.

Then compare them as whole numbers, or place by place from the greatest
place.

On a number line, least to greatest is left to right.

```figure
(text 160 50 "0.52   0.5   0.517" 'centre 'body)
(text 160 75 "0.520   0.500   0.517" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 105 "500 < 517 < 520" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (m5p1-nl 40 280 160 0.5 0.52 0.001 0.01 2)
    (nl-mark 0.5 'warm)
    (nl-mark 0.517 'warm)
    (nl-mark 0.52 'warm)
    (arrow 80 205 240 205 'ink 1.5)))
```
