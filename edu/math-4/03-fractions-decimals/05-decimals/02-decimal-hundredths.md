# Decimal hundredths

```lesson
(objective "Write a fraction in hundredths as a decimal, such as 62/100 = 0.62, and name the tenths and hundredths places.")
(standards "4.NF.C.6")
(minutes 20)
```

You can write hundredths as a decimal with two places after the
decimal point.

$62/100$ is 62 hundredths. That is 6 tenths and 2 hundredths, since
$62/100 = 60/100 + 2/100 = 6/10 + 2/100$. As a decimal it is 0.62.

```figure
(m4p3-hund 40 10 10 62 'warm)
(text 220 66 "0.62" 'centre 'big 'bold)
(m4p3-place 45 130 "0" "6" "2")
```

```check
(text
  (ask "Write" (math "45/100") "as a decimal.")
  (accept "0.45") (accept ".45")
  (wrong-if "45" "45 is 45 wholes. 45 hundredths go after the decimal point.")
  (wrong-if "4.5" "4.5 is more than 4 wholes. 45/100 is less than 1: 0.45.")
  (hint "0, the decimal point, then 4 tenths and 5 hundredths."))
```

---

## The places

The first place after the decimal point is the tenths place. The
second is the hundredths place. In 0.62, the 6 means 6 tenths and
the 2 means 2 hundredths.

You read 0.62 as "62 hundredths". Some people say "zero point six two".

```check
(number
  (ask "In 0.38, what digit is in the hundredths place?")
  (answer 8)
  (wrong-if 3 "3 is in the tenths place, the first after the decimal point.")
  (hint "The second place after the decimal point."))
```

---

## Fewer than 10 hundredths

$7/100$ is 0 tenths and 7 hundredths. The tenths place needs a 0:

$$ 7/100 = 0.07 $$

Move the slider.

```figure
(define n (slider 'n 0 99 7 "Hundredths" 1))
(define s (if (< n 10) (string-append "0.0" (fmt n 0)) (string-append "0." (fmt n 0))))
(m4p3-hund 10 20 14 n 'warm)
(math 240 70 (m4p3-s n 100) 22)
(text 240 140 s 'centre 'big 'bold)
```

```check
(text
  (ask "Write" (math "4/100") "as a decimal.")
  (accept "0.04") (accept ".04")
  (wrong-if "0.4" "0.4 is 4 tenths, 10 times as much. Put a 0 in the tenths place: 0.04.")
  (wrong-if "4" "4 is 4 wholes. 4 hundredths is a tiny part of 1.")
  (hint "0 tenths, 4 hundredths."))
```

---

## Worked example

```example
(example
  (problem "Write 0.91 as a fraction.")
  (step "There are 2 places after the decimal point: hundredths.")
  (step "The digits after the decimal point are 91.")
  (answer "0.91 = 91/100."))
```

```example
(example
  (problem "Write 30/100 as a decimal.")
  (step "30 hundredths is 3 tenths and 0 hundredths.")
  (step (text (ask "So 30/100 = ? as a decimal.")
    (accept "0.30") (accept ".30") (accept "0.3") (accept ".3")
    (wrong-if "0.03" "That is 3 hundredths. 30 hundredths fill 3 tenths.")))
  (answer "30/100 = 0.30, which is the same as 0.3."))
```

---

## Practice

```check
(fraction
  (ask "Write 0.29 as a fraction in hundredths.")
  (answer 29 100) (true "0.29 = 29/100")
  (wrong-if (29 10) "2 places after the decimal point means hundredths.")
  (hint "Hundredths: denominator 100."))
```

```check
(text
  (ask "Write" (math "80/100") "as a decimal.")
  (accept "0.80") (accept ".80") (accept "0.8") (accept ".8")
  (wrong-if "0.08" "0.08 is 8 hundredths. 80 hundredths are 8 tenths.")
  (hint "80/100 = 8/10."))
```

---

```check
(choice
  (ask "In 0.53, what does the 5 mean?")
  (right "5 tenths" (true "0.5 = 5/10"))
  (wrong "5 hundredths" "The 5 is in the first place after the decimal point. That is tenths.")
  (wrong "5 ones" "The ones are before the decimal point. There is a 0 there.")
  (hint "Count the places after the decimal point."))
```

```check
(text
  (ask "Write" (math "6/10 + 9/100") "as a decimal.")
  (accept "0.69") (accept ".69")
  (wrong-if "0.15" "6 tenths and 9 hundredths are not added as 6 + 9. Write 6 in the tenths place and 9 in the hundredths.")
  (wrong-if "0.96" "6 is the tenths digit and comes first: 0.69.")
  (hint "6/10 = 60/100. 60 + 9 = 69 hundredths."))
```

So: hundredths take 2 places after the decimal point; the first is
tenths and the second is hundredths: $62/100 = 0.62$.

# Lecture

## One more place

In the last lesson, the first place after the decimal point held
tenths.

Now cut each tenth into 10 smaller parts. Those parts are hundredths.

So we need one more place. The second place after the decimal point is
the hundredths place.

Each place is worth 1 tenth of the place to its left.

```figure
(still (m4p3-place 45 40 "" "" ""))
(if (>= (said) 1) (text 160 205 "1 tenth = 10 hundredths" 'centre 'body))
(if (>= (said) 2)
  (begin
    (arrow 237 145 237 106 'warm 2)
    (text 237 162 "new place" 'centre 'small 'bold)))
(if (>= (said) 3)
  (begin
    (arrow 90 125 190 125 'ink 1.5)
    (text 140 145 "1 tenth as much" 'centre 'small)))
```

---

## 62 hundredths

Look at 62 hundredths in the square. 6 columns are full, and 2 more
squares are shaded.

The 6 full columns are 6 tenths. The 2 extra squares are 2 hundredths.

So 6 goes in the tenths place. And 2 goes in the hundredths place.

There are no wholes, so put a 0 in the ones place. You get 0.62.

```figure
(still
  (m4p3-hund 20 20 10 62 'warm)
  (math 220 50 "62/100" 22))
(if (>= (said) 1)
  (begin
    (text 220 80 "6 tenths" 'centre 'small)
    (text 220 98 "2 hundredths" 'centre 'small)))
(m4p3-place 45 140 (if (>= (said) 3) "0" "") (if (>= (said) 2) "6" "") (if (>= (said) 2) "2" ""))
(if (>= (said) 3) (text 220 126 "0.62" 'centre 'big 'bold))
```

---

## Saying it

You read 0.62 as "62 hundredths". The last place gives the name.

Some people say "zero point six two". That is fine too.

Why 62 hundredths? 6 tenths is 60 hundredths, and 60 and 2 more
make 62. So $6/10 + 2/100 = 62/100$.

```say
(say "Why 62 hundredths? 6 tenths is 60 hundredths, and 60 and 2 more make 62. So 6 tenths plus 2 hundredths equals 62 hundredths.")
```

```figure
(still (text 160 50 "0.62" 'centre 'big 'bold))
(text 160 90 "\"62 hundredths\"" 'centre 'body)
(if (>= (said) 1) (text 160 120 "\"zero point six two\"" 'centre 'body))
(if (>= (said) 2) (math 160 190 "6/10 + 2/100 = 62/100" 22))
```

---

## A zero that holds a place

Now try 7 hundredths. That is only 7 small squares. It is not even one
full column.

So there are 0 tenths. You still write a 0 in the tenths place.

7 hundredths is 0.07. The 0 holds the place, so the 7 lands in the
hundredths place.

If you leave the 0 out, you get 0.7. That is 7 tenths: 10 times as
much!

```figure
(still (m4p3-hund 20 20 10 7 'warm))
(m4p3-place 45 140 (if (>= (said) 1) "0" "") (if (>= (said) 1) "0" "") (if (>= (said) 2) "7" ""))
(if (>= (said) 2) (text 220 70 "0.07" 'centre 'big 'bold))
(if (>= (said) 3) (text 220 110 "not 0.7" 'centre 'body))
```

---

## A zero at the end

What about 30 hundredths? That is 3 full columns, and no extra
squares.

So 3 goes in the tenths place, and 0 in the hundredths place. That
makes 0.30.

But 3 full columns are also 3 tenths, which is 0.3. So 0.30 and 0.3 are
equal.

A 0 at the very end does not change the amount. A 0 right after the
decimal point does.

```figure
(still
  (m4p3-hund 20 20 10 30 'warm)
  (math 220 50 "30/100" 22))
(if (>= (said) 1) (text 220 90 "0.30" 'centre 'big 'bold))
(if (>= (said) 2) (text 220 120 "= 0.3" 'centre 'big 'bold))
(if (>= (said) 3)
  (begin
    (text 160 170 "0.30 = 0.3" 'centre 'body)
    (text 160 200 "0.03 is much less" 'centre 'body)))
```

---

## Two slips

Here are two slips. Write 6 tenths and 9 hundredths as a decimal.

Some people add 6 and 9, and write 0.15. But tenths and hundredths go
in different places.

Others put the digits the wrong way round: 0.96. The tenths digit
always comes first, right after the decimal point.

The right answer is 0.69. That is 6 in the tenths place, and 9 in the
hundredths place.

```figure
(still (math 160 45 "6/10 + 9/100" 22))
(if (>= (said) 1)
  (begin
    (text 70 95 "0.15" 'centre 'big)
    (line 45 96 95 80 'bad 2)))
(if (>= (said) 2)
  (begin
    (text 160 95 "0.96" 'centre 'big)
    (line 135 96 185 80 'bad 2)))
(if (>= (said) 3)
  (begin
    (text 250 95 "0.69" 'centre 'big 'bold)
    (m4p3-place 45 125 "0" "6" "9")))
```

---

## Back to a fraction

You can go from a decimal back to a fraction, too. Take 0.91.

Count the places after the decimal point. There are 2, so it is
hundredths.

The digits after the decimal point are 91. So 0.91 is 91 hundredths.

Check with the square. 9 full columns and 1 more square make 91.

```figure
(still (text 160 40 "0.91" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 70 "2 places: hundredths" 'centre 'small))
(if (>= (said) 2) (math 160 110 "0.91 = 91/100" 22))
(if (>= (said) 3) (m4p3-hund 120 125 8 91 'warm))
```

---

## A sheet of stickers

Decimals help when a whole has 100 parts. A sheet has 100 stickers.

Mia uses 8 of them. That is 8 hundredths of the sheet, or 0.08.

Her friend Teo uses 25. That is 25 hundredths of the sheet, or 0.25.

```figure
(still (text 160 26 "1 sheet = 100 stickers" 'centre 'small))
(m4p3-hund 30 40 10 (if (>= (said) 1) 8 0) 'warm)
(m4p3-hund 190 40 10 (if (>= (said) 2) 25 0) 'cool)
(if (>= (said) 1)
  (begin
    (text 80 170 "Mia: 0.08" 'centre 'body 'bold)
    (math 80 210 "8/100" 18)))
(if (>= (said) 2)
  (begin
    (text 240 170 "Teo: 0.25" 'centre 'body 'bold)
    (math 240 210 "25/100" 18)))
```

---

## In short

Hundredths take two places after the decimal point.

The first place is tenths. The second place is hundredths.

So 62 hundredths is 0.62, and 7 hundredths is 0.07.

```figure
(still (math 160 62 "62/100 = 0.62" 26))
(if (>= (said) 1) (m4p3-place 45 95 "0" "6" "2"))
(if (>= (said) 2) (text 160 195 "7 hundredths = 0.07" 'centre 'body 'bold))
```
