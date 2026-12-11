# Thousandths

```lesson
(objective "Show a thousandth as 1/10 of a hundredth, and write a fraction with the denominator 1,000 as a decimal, such as 7/1000 = 0.007 and 45/1000 = 0.045.")
(standards "5.NBT.A.1" "5.NBT.A.3a")
(minutes 25)
(keywords "thousandth (of a whole)")
```

You can show a thousandth and write it as a decimal.

The big square is 1 whole, cut into 100 hundredths. Now cut one
hundredth into 10 equal strips. Each strip is 1/10 of a hundredth.

It takes 1,000 strips to fill the whole. So each strip is a
**thousandth**: one of 1,000 equal parts of a whole.

```figure
(define n (slider 'n 0 10 1 "Strips" 1))
(m5p1-hund 10 40 12 0 'warm)
(rect 10 40 12 12 'grey)
(line 22 40 170 40 'grey 1)
(line 22 52 170 160 'grey 1)
(frac-bar-at 170 40 120 120 10 n 'warm)
(label 70 180 "1 whole" 'small)
(label 230 180 "1 hundredth, cut in 10" 'small)
(label 160 210 (string-append (fmt n 0) " of 10 strips = " (fmt n 0) "/1000") 'body 'bold)
```

```check
(number
  (ask "How many thousandths make 1 hundredth?")
  (answer 10) (from "(1/100) ÷ (1/1000)")
  (wrong-if 100 "100 thousandths make 1 tenth. A hundredth is smaller: it is cut into only 10 strips.")
  (wrong-if 1000 "1,000 thousandths make the whole square. One hundredth holds only 10 of them.")
  (hint "Look at the small square on the right. How many strips is it cut into?"))
```

---

## The third place

Thousandths go in the 3rd place after the decimal point. One thousandth
is written 0.001.

$$ 1/1000 = 0.001 $$

The places after the decimal point are tenths, hundredths, thousandths.
Each is 1/10 of the place to its left.

```figure
(m5p1-chart 40 0.001 0 -3 -3 -3)
(label 160 150 "0.001 is 1 thousandth" 'body 'bold)
```

```check
(text
  (ask "Write" (math "7/1000") "as a decimal.")
  (accept "0.007") (accept ".007")
  (true "7/1000 = 0.007")
  (wrong-if "0.7" "0.7 is 7 tenths. Thousandths go in the 3rd place after the decimal point: 0.007.")
  (wrong-if "0.07" "0.07 is 7 hundredths. You need two zeros before the 7: 0.007.")
  (wrong-if "0.0007" "That puts the 7 in the 4th place. Thousandths are the 3rd place: 0.007.")
  (hint "Thousandths are the 3rd place after the decimal point.")
  (hint "The tenths and hundredths places are empty: write 0s there."))
```

---

## Two-digit thousandths

45/1000 is 45 thousandths. 45 thousandths is 4 hundredths and 5
thousandths, because 40 thousandths make 4 hundredths.

$$ 45/1000 = 0.045 $$

The last digit, 5, is in the thousandths place.

```check
(text
  (ask "Write" (math "45/1000") "as a decimal.")
  (accept "0.045") (accept ".045")
  (true "45/1000 = 0.045")
  (wrong-if "0.45" "0.45 is 45 hundredths. Thousandths end in the 3rd place: 0.045.")
  (wrong-if "0.0045" "That ends in the 4th place. The 5 goes in the thousandths, the 3rd place.")
  (hint "The last digit goes in the 3rd place after the decimal point.")
  (hint "0. _ _ 5"))
```

---

## Three-digit thousandths

When the numerator has 3 digits, they fill all 3 places.

$$ 382/1000 = 0.382 $$

That is 3 tenths, 8 hundredths and 2 thousandths.

```check
(fraction
  (ask "Write 0.209 as a fraction with the denominator 1,000.")
  (answer 209 1000)
  (true "209/1000 = 0.209")
  (wrong-if (29 1000) "The 0 in the hundredths place counts. 0.209 is 209 thousandths.")
  (wrong-if (209 100) "209/100 is more than 2. 0.209 ends in the thousandths place, so the denominator is 1,000.")
  (hint "Read the digits after the decimal point as one number."))
```

---

## Worked example

```example
(example
  (problem "Write 60/1000 as a decimal.")
  (step "The last digit goes in the 3rd place after the decimal point.")
  (step "60 thousandths: 0 in the thousandths, 6 in the hundredths.")
  (answer "60/1000 = 0.060, which is the same as 0.06."))
```

```example
(example
  (problem "Write 3/1000 as a decimal.")
  (step "3 thousandths: the 3 goes in the 3rd place.")
  (step (text (ask "So 3/1000 = ?") (accept "0.003") (accept ".003") (true "3/1000 = 0.003")
    (wrong-if "0.03" "0.03 is 3 hundredths. You need the 3 in the 3rd place: 0.003.")))
  (answer "3/1000 = 0.003"))
```

---

## Practice

```check
(text
  (ask "Write" (math "128/1000") "as a decimal.")
  (accept "0.128") (accept ".128")
  (true "128/1000 = 0.128")
  (wrong-if "1.28" "1.28 is more than 1. 128 thousandths is less than 1 whole.")
  (wrong-if "0.0128" "The last digit goes in the 3rd place: 0.128.")
  (hint "3 digits fill the 3 places."))
```

```check
(fraction
  (ask "Write 0.017 as a fraction with the denominator 1,000.")
  (answer 17 1000)
  (true "17/1000 = 0.017")
  (wrong-if (17 100) "17/100 is 0.17. Here the 7 is in the 3rd place, the thousandths.")
  (hint "0.017 ends in the thousandths place."))
```

---

```check
(choice
  (ask "Which is 1/10 of a hundredth?")
  (right "0.001" (true "(1/10) * 0.01 = 0.001"))
  (wrong "0.1" (false "(1/10) * 0.01 = 0.1")
    "0.1 is a tenth, which is 10 times a hundredth. You need a smaller place.")
  (wrong "0.010" (false "(1/10) * 0.01 = 0.010")
    "0.010 is the same as 0.01, a hundredth. A 0 at the end does not change the value.")
  (hint "One place to the right of the hundredths."))
```

```check
(text
  (ask "Write 9 thousandths as a decimal.")
  (accept "0.009") (accept ".009")
  (true "9/1000 = 0.009")
  (wrong-if "0.9" "0.9 is 9 tenths. Thousandths go in the 3rd place.")
  (wrong-if "9000" "9,000 is 9 thousands, a whole number. A thousandth is a tiny part of 1.")
  (hint "0. _ _ 9"))
```

So: a thousandth is 1/10 of a hundredth, and it is the 3rd place after
the decimal point.

# Lecture

## Smaller than a hundredth

You already know tenths and hundredths. A dime is one tenth of a
dollar. A penny is one hundredth.

Here is one whole, cut into 100 equal squares. One square is one
hundredth. You write it zero point zero one.

But some things need even smaller parts. How can we cut a whole into
finer pieces?

```figure
(still (m5p1-hund 100 30 12 1 'warm))
(if (>= (said) 1) (text 160 180 "1 hundredth = 0.01" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 210 "smaller still?" 'centre 'body))
```

---

## Cut a hundredth

Here is the whole again. Look at the one small square in its corner.

Now make that hundredth big, and cut it into 10 equal strips.

Each strip is one tenth of a hundredth. That is a new, smaller part.

```figure
(still
  (m5p1-hund 10 40 12 0 'warm)
  (rect 10 40 12 12 'grey)
  (label 70 180 "1 whole" 'small))
(if (>= (said) 1)
  (begin
    (line 22 40 170 40 'grey 1)
    (line 22 52 170 160 'grey 1)
    (frac-bar-at 170 40 120 120 10 (if (>= (said) 2) 1 0) 'warm)
    (label 230 180 "1 hundredth, cut in 10" 'small)))
(if (>= (said) 2) (label 160 215 "1 strip = 1/10 of a hundredth" 'body 'bold))
```

---

## A thousand strips

How many strips would fill the whole? The whole has 100 hundredths.

Each hundredth holds 10 strips. And 100 times 10 is 1,000.

So it takes 1,000 strips to fill the whole. Each strip is one
thousandth: one of 1,000 equal parts.

```figure
(still (m5p1-hund 110 20 10 0 'warm))
(text 160 145 "100 hundredths" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 160 168 "10 strips in each" 'centre 'body)
    (text 160 193 "100 × 10 = 1,000" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 224 "1 strip = 1/1000 of the whole" 'centre 'small 'bold))
```

---

## The third place

Thousandths get a place of their own. It is the third place after the
decimal point.

The places after the point are tenths, then hundredths, then
thousandths.

Each place is one tenth of the place to its left, just as it is with
whole numbers.

One thousandth is written zero point zero zero one.

```figure
(still (m5p1-chart 40 0 0 -3 99 99))
(if (>= (said) 1) (frame (- (m5p1-cx -3 0 -3) 28) 40 56 64 'ink 3))
(if (>= (said) 2)
  (for-range 0 3 (lambda (i)
    (arrow (+ (m5p1-cx (- 0 i) 0 -3) 6) 122 (- (m5p1-cx (- -1 i) 0 -3) 6) 122 'ink 1)
    (text (+ (m5p1-cx (- 0 i) 0 -3) 28) 138 "1/10" 'centre 'tiny))))
(if (>= (said) 3)
  (begin
    (for-range 0 4 (lambda (i) (label (m5p1-cx (- 0 i) 0 -3) 94 (if (= i 3) "1" "0") 'big 'bold)))
    (math 160 185 "0.001 = 1/1000" 24)))
```

---

## Seven thousandths

Now write seven thousandths as a decimal. The 7 must land in the
thousandths place.

The tenths and the hundredths are empty. We write a 0 in each one to
hold its place.

So $7/1000 = 0.007$.

```say
(say "So seven thousandths equals zero point zero zero seven.")
```

Say it aloud. The last place gives the name: seven thousandths.

```figure
(still
  (text 160 28 "7 thousandths" 'centre 'body 'bold)
  (m5p1-chart 44 0 0 -3 99 99))
(label (m5p1-cx -3 0 -3) 98 "7" 'big 'bold)
(if (>= (said) 1)
  (begin
    (for-range 0 3 (lambda (i) (label (m5p1-cx (- 0 i) 0 -3) 98 "0" 'big 'bold)))
    (text 160 135 "the 0s hold the places" 'centre 'body)))
(if (>= (said) 2) (math 160 180 "7/1000 = 0.007" 24))
```

---

## Forty-five thousandths

Next, try 45 thousandths. This time there are two digits to place.

Ten thousandths make one hundredth. So 40 thousandths make 4
hundredths.

That leaves 5 thousandths. The 4 goes in the hundredths place. The 5
goes in the thousandths place.

So $45/1000 = 0.045$.

```say
(say "So forty-five thousandths equals zero point zero four five.")
```

```figure
(still
  (text 160 28 "45 thousandths" 'centre 'body 'bold)
  (m5p1-chart 44 0 0 -3 99 99))
(if (>= (said) 1) (text 160 135 "40 thousandths = 4 hundredths" 'centre 'body))
(if (>= (said) 2)
  (for-range 0 4 (lambda (i) (label (m5p1-cx (- 0 i) 0 -3) 98 (list-ref '("0" "0" "4" "5") i) 'big 'bold))))
(if (>= (said) 3) (math 160 185 "45/1000 = 0.045" 24))
```

---

## Three digits

When there are three digits, they fill all three places. Take 382
thousandths.

The 3 is in the tenths. The 8 is in the hundredths. The 2 is in the
thousandths.

So it is 3 tenths, 8 hundredths and 2 thousandths. Together that is
zero point three eight two.

Going back is easy too. Read the digits after the point as one number,
and put it over 1,000.

```figure
(still
  (text 160 28 "382 thousandths" 'centre 'body 'bold)
  (m5p1-chart 44 0 0 -3 99 99))
(if (>= (said) 1)
  (for-range 0 4 (lambda (i) (label (m5p1-cx (- 0 i) 0 -3) 98 (list-ref '("0" "3" "8" "2") i) 'big 'bold))))
(if (>= (said) 2) (text 160 140 "3 tenths, 8 hundredths, 2 thousandths" 'centre 'small))
(if (>= (said) 3) (math 160 185 "0.382 = 382/1000" 24))
```

---

## A common slip

It is easy to write seven thousandths as zero point zero seven. But look
at where the 7 is.

In zero point seven, the 7 is in the first place: tenths. In zero
point zero seven, it is in the second place: hundredths.

Only in zero point zero zero seven is it in the third place. Count the
places after the point before you stop.

```figure
(still (text 160 30 "where is the 7?" 'centre 'body 'bold))
(text 80 120 "0.07" 'left 'big)
(if (>= (said) 1)
  (begin
    (text 80 80 "0.7" 'left 'big)
    (text 170 80 "7 tenths" 'left 'body)
    (text 170 120 "7 hundredths" 'left 'body)))
(if (>= (said) 2)
  (begin
    (text 80 160 "0.007" 'left 'big 'bold)
    (text 170 160 "7 thousandths" 'left 'body 'bold)
    (frame 70 140 225 30 'ink 2)))
```

---

## Millimeters

Where do you see thousandths? A meter stick is cut into 1,000 equal
millimeters.

So one millimeter is one thousandth of a meter. That is zero point zero
zero one meters.

A line 45 millimeters long is 45 thousandths of a meter: zero point
zero four five meters.

```figure
(still
  (text 160 60 "1 meter = 1,000 millimeters" 'centre 'body)
  (frame 20 85 280 24 'ink 1.5)
  (for-range 1 10 (lambda (i) (line (+ 20 (* 28 i)) 85 (+ 20 (* 28 i)) 97 'ink 1)))
  (text 160 126 "each part is 100 mm" 'centre 'tiny))
(if (>= (said) 1) (text 160 170 "1 mm = 0.001 m" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 200 "45 mm = 0.045 m" 'centre 'body 'bold))
```

---

## In short

A thousandth is one tenth of a hundredth.

It takes 1,000 thousandths to make one whole.

Thousandths are the third place after the decimal point. So seven
thousandths is zero point zero zero seven.

```figure
(still (m5p1-chart 30 0 0 -3 99 99))
(text 160 130 "1/1000 = 1/10 of 1/100" 'centre 'body)
(if (>= (said) 1) (text 160 160 "1,000 of them make 1" 'centre 'body))
(if (>= (said) 2)
  (begin
    (for-range 0 4 (lambda (i) (label (m5p1-cx (- 0 i) 0 -3) 84 (if (= i 3) "7" "0") 'big 'bold)))
    (text 160 195 "0.007 = 7/1000" 'centre 'body 'bold)))
```

```sources
(source "NIST, SI prefixes: milli means one thousandth (a millimeter is 0.001 meter)")
```
