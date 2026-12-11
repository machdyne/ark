# Adding and subtracting decimals

```lesson
(objective "Add and subtract multi-digit decimals to thousandths by lining up the decimal points, such as 34.07 + 5.916 = 39.986 and 12 - 3.457 = 8.543.")
(standards "6.NS.B.3")
(minutes 25)
```

To add or subtract decimals, line up the decimal points, so that each place is under the same place.

$34.07 + 5.916$: write the numbers in columns with the decimal points in one column. A 0 fills the empty thousandths place of 34.07. Then add as with whole numbers, from the right, and regroup where you need to.

```text
   34.070
 +  5.916
 --------
   39.986
```

```check
(text
  (ask "Find 34.07 + 5.916.")
  (accept "39.986")
  (true "34.07 + 5.916 = 39.986")
  (wrong-if "93.23" "That lines up the last digits: 7 under 6. Line up the decimal points, so ones go under ones.")
  (wrong-if "9.323" "That lines up the last digits: 7 under 6. Line up the decimal points, so ones go under ones.")
  (hint "Write 34.070 over 5.916, points lined up."))
```

---

## Line up the points, not the ends

Lining up the last digits puts thousandths under hundredths. That adds pieces of different sizes, like adding 7 tens to 6 ones.

```check
(choice
  (ask "Which way of writing 2.5 + 1.25 in columns is right?")
  (right "2.50 over 1.25, the points in one column" (true "2.5 + 1.25 = 3.75"))
  (wrong "2.5 over 1.25 with the 5 over the last 5"
    "That puts 5 tenths over 5 hundredths. Line up the decimal points so tenths are over tenths.")
  (wrong "It does not matter how they are lined up"
    "It does: each digit must be added to a digit of the same place. Line up the decimal points.")
  (hint "Tenths go under tenths."))
```

---

## Subtracting from a whole number

$12 - 3.457$: a whole number has a decimal point after its ones. Write 12 as 12.000. Then subtract, regrouping across the zeros.

```text
   12.000
 -  3.457
 --------
    8.543
```

Check by adding: $8.543 + 3.457 = 12$.

```check
(text
  (ask "Find 12 - 3.457.")
  (accept "8.543")
  (true "12 - 3.457 = 8.543")
  (wrong-if "9.457" "That subtracts only the 3 and keeps .457. Write 12.000 and subtract every place.")
  (wrong-if "8.457" "The decimal part was copied. 0 thousandths - 7 thousandths needs regrouping: 1000 - 457 = 543 thousandths.")
  (hint "12 = 12.000.")
  (hint "Regroup across the zeros."))
```

---

## Estimate to check

Round each number to estimate. $34.07 + 5.916$ is about $34 + 6 = 40$, and 39.986 is close to 40.

```check
(choice
  (ask "Which is a sensible answer to 45.2 - 18.67?")
  (right "26.53" (true "45.2 - 18.67 = 26.53"))
  (wrong "2.653" (false "45.2 - 18.67 = 2.653")
    "Estimate: 45 - 19 = 26. 2.653 is far too small, so the decimal point is in the wrong place.")
  (wrong "33.67" (false "45.2 - 18.67 = 33.67")
    "Estimate: 45 - 19 = 26. Check the columns: 45.20 - 18.67, points lined up.")
  (hint "45 - 19 = ?"))
```

---

## Worked example

```example
(example
  (problem "Find 7.5 - 2.684.")
  (step "Write 7.5 as 7.500, so both have thousandths.")
  (step "Line up the points: 7.500 over 2.684.")
  (step "Subtract from the right, regrouping: 7.500 - 2.684 = 4.816.")
  (step "Check: 4.816 + 2.684 = 7.5. Estimate: 7.5 - 2.7 is about 4.8.")
  (answer "7.5 - 2.684 = 4.816"))
```

```check
(text
  (ask "Now you: find 20.08 - 9.375.")
  (accept "10.705")
  (true "20.08 - 9.375 = 10.705")
  (wrong-if "11.705" "Regrouping takes 1 from the ones. 20.080 - 9.375: check the ones place.")
  (hint "Write 20.080."))
```

---

## Practice

```check
(text
  (ask "Find 0.75 + 12.6 + 3.008.")
  (accept "16.358")
  (true "0.75 + 12.6 + 3.008 = 16.358")
  (hint "Write 0.750, 12.600 and 3.008 in columns."))
```

```check
(text
  (ask "Find 100 - 0.125.")
  (accept "99.875")
  (true "100 - 0.125 = 99.875")
  (wrong-if "100.875" "Subtracting makes the number smaller. Write 100.000 - 0.125 and regroup.")
  (wrong-if "99.125" "The decimal part was copied. 1 - 0.125 = 0.875, so 99.875.")
  (hint "100 = 99 + 1, and 1 - 0.125 = 0.875."))
```

---

```check
(text
  (ask "Find 6.009 + 3.991.")
  (accept "10") (accept "10.0") (accept "10.000") (accept "10.00")
  (true "6.009 + 3.991 = 10")
  (wrong-if "9.1" "Add each place and regroup: 9 + 1 = 10 thousandths, then the hundredths and tenths regroup too.")
  (hint "Add from the thousandths: 9 + 1 = 10."))
```

```check
(text
  (ask "A board is 2.4 meters long. You cut off 0.875 meter. How many meters are left?")
  (accept "1.525")
  (true "2.4 - 0.875 = 1.525")
  (wrong-if "2.475" "In each place, the smaller digit was taken from the bigger one. Regroup instead: 2.400 - 0.875.")
  (hint "2.400 - 0.875."))
```

Line up the decimal points, fill empty places with zeros, then add or subtract as with whole numbers.

# Lecture

## Two ropes

You tie two ropes end to end. One is 34.07 meters long. The other is
5.916 meters. How long are they together?

You need to add 34.07 and 5.916. The numbers have different numbers of
digits after the point.

So how do you line them up? That is the whole secret of adding
decimals.

```figure
(still
  (rect 20 80 200 6 'earth)
  (rect 220 80 35 6 'cool))
(text 120 70 "34.07 m" 'centre 'small)
(text 238 106 "5.916 m" 'centre 'small)
(if (>= (said) 1) (text 160 150 "34.07 + 5.916 = ?" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 195 "how do they line up?" 'centre 'small))
```

---

## Places

Every digit sits in a place. In 34.07, the 3 is in the tens and the 4
is in the ones.

After the point come tenths, hundredths and thousandths. Each place is
worth one tenth of the place to its left.

You can only add digits from the same place. Tenths go with tenths, and
ones go with ones.

```figure
(define (put s k y)
  (for-range 0 (string-length s)
    (lambda (i) (label (+ 150 (* 26 (- i k))) y (substring s i (+ i 1)) 'big 'bold))))
(put "34.070" 2 90)
(text 98 120 "tens" 'centre 'tiny)
(text 124 120 "ones" 'centre 'tiny)
(if (>= (said) 1)
  (begin
    (text 176 120 "tenths" 'centre 'tiny)
    (text 202 140 "hundredths" 'centre 'tiny)
    (text 228 120 "thousandths" 'centre 'tiny)))
(if (>= (said) 2) (text 160 200 "add digits of the same place" 'centre 'small 'bold))
```

---

## Line up the points

So write the numbers in columns with their points in one column. Then
every place lines up.

34.07 has no thousandths. Put a 0 there, to fill the gap. It does not
change the number.

Now add from the right, as with whole numbers. Regroup when a column
makes 10 or more. The answer is 39.986.

```figure
(define (put s k y)
  (for-range 0 (string-length s)
    (lambda (i) (label (+ 160 (* 18 (- i k))) y (substring s i (+ i 1)) 'body 'bold))))
(put (if (>= (said) 1) "34.070" "34.07") 2 70)
(put "5.916" 1 100)
(text 110 100 "+" 'centre 'body 'bold)
(line 110 112 230 112 'ink 1.5)
(if (>= (said) 1) (ring 214 65 10 'ink 1))
(if (>= (said) 2) (put "39.986" 2 136))
(if (>= (said) 2) (text 160 200 "points in one column" 'centre 'small 'bold))
```

---

## The wrong way

Here is a mistake to watch for. Some people line up the last digits,
like this.

Now the 7 hundredths sits over 6 thousandths. That is like adding 7
tens to 6 ones. The pieces are different sizes.

The answer comes out wrong, like 9.323. That is far too small for 34
plus about 6. So line up the points, not the ends.

```figure
(define (put s k y)
  (for-range 0 (string-length s)
    (lambda (i) (label (+ 160 (* 18 (- i k))) y (substring s i (+ i 1)) 'body 'bold))))
(put "34.07" 1 70)
(put "5.916" 1 100)
(text 118 100 "+" 'centre 'body 'bold)
(line 118 112 230 112 'ink 1.5)
(line 130 40 250 130 'bad 2)
(if (>= (said) 1) (text 160 160 "hundredths over thousandths" 'centre 'small))
(if (>= (said) 2) (text 160 200 "line up the points, not the ends" 'centre 'small 'bold))
```

---

## Taking from a whole number

Now subtract: 12 minus 3.457.

A whole number has a point after its ones, even if you do not see it.
So write 12 as 12.000.

Now subtract from the right. You cannot take 7 from 0, so regroup
across the zeros. Trade one whole for 10 tenths. Trade one of those
tenths for 10 hundredths, and one hundredth for 10 thousandths.

The answer is 8.543.

```figure
(define (put s k y)
  (for-range 0 (string-length s)
    (lambda (i) (label (+ 160 (* 18 (- i k))) y (substring s i (+ i 1)) 'body 'bold))))
(put (if (>= (said) 1) "12.000" "12") 2 70)
(put "3.457" 1 100)
(text 110 100 "-" 'centre 'body 'bold)
(line 110 112 230 112 'ink 1.5)
(if (>= (said) 2) (text 160 40 "regroup across the zeros" 'centre 'small))
(if (>= (said) 3) (put "8.543" 1 136))
```

---

## Check by adding

You can check a subtraction by adding. If 12 minus 3.457 is 8.543, then
8.543 plus 3.457 should give back 12.

Add from the right: 3 and 7 make 10. Regroup, and keep going.

It comes to 12.000, which is 12. The answer checks.

```figure
(define (put s k y)
  (for-range 0 (string-length s)
    (lambda (i) (label (+ 160 (* 18 (- i k))) y (substring s i (+ i 1)) 'body 'bold))))
(put "8.543" 1 70)
(put "3.457" 1 100)
(text 110 100 "+" 'centre 'body 'bold)
(line 110 112 230 112 'ink 1.5)
(if (>= (said) 1) (ring 214 85 22 'ink 1))
(if (>= (said) 2)
  (begin
    (put "12.000" 2 136)
    (text 160 190 "it checks" 'centre 'body 'bold)))
```

---

## Estimate first

Before you work it out, make a guess. Round each number to a whole
number.

45.2 minus 18.67 is about 45 minus 19. That is 26.

So an answer of 26.53 makes sense. An answer of 2.653 does not. The
point must be in the wrong place.

```figure
(text 160 50 "45.2 - 18.67" 'centre 'big 'bold)
(if (>= (said) 1) (text 160 95 "about 45 - 19 = 26" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 110 150 "26.53" 'centre 'big 'bold)
    (text 110 172 "makes sense" 'centre 'small)
    (text 220 150 "2.653" 'centre 'big)
    (text 220 172 "far too small" 'centre 'small)
    (line 190 144 250 144 'bad 2)))
```

---

## An example, slowly

Find 7.5 minus 2.684.

7.5 has only tenths. Write it as 7.500, so both numbers have
thousandths.

Line up the points. Subtract from the right, regrouping as you go. You
get 4.816.

Check: 4.816 plus 2.684 is 7.5. And the estimate, 7.5 minus about 2.7,
is about 4.8. Close!

```figure
(define (put s k y)
  (for-range 0 (string-length s)
    (lambda (i) (label (+ 160 (* 18 (- i k))) y (substring s i (+ i 1)) 'body 'bold))))
(put (if (>= (said) 1) "7.500" "7.5") 1 70)
(put "2.684" 1 100)
(text 120 100 "-" 'centre 'body 'bold)
(line 120 112 230 112 'ink 1.5)
(if (>= (said) 2) (put "4.816" 1 136))
(if (>= (said) 3)
  (begin
    (text 160 180 "4.816 + 2.684 = 7.5" 'centre 'small)
    (text 160 204 "estimate: about 4.8" 'centre 'small 'bold)))
```

---

## In short

To add or subtract decimals, line up the decimal points.

Fill empty places with zeros. Then work from the right, just like whole
numbers.

And estimate, or check by adding, to catch a point in the wrong place.

```figure
(text 160 60 "line up the points" 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (text 160 105 "fill with zeros" 'centre 'body)
    (text 160 130 "work from the right" 'centre 'body)))
(if (>= (said) 2) (text 160 180 "estimate and check" 'centre 'body 'bold))
```
