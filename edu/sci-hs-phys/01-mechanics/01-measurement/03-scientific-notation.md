# Scientific notation

```lesson
(objective "Write and compute with numbers in scientific notation, and round a result to a sensible number of significant figures.")
(standards "HSN-Q.A.3" "8.EE.A.4")
(minutes 25)
(keywords "scientific notation" "significant figures")
```

You can write a very large or very small number short, as a number from 1 to 10 times 10 with an exponent.

Earth's mass is about 5,970,000,000,000,000,000,000,000 kg. Counting those zeros is slow and easy to get wrong. In **scientific notation** it is

$$ 5.97 * 10^24 kg $$

The first part is at least 1 and less than 10. The exponent, 24, says how many places the decimal point moves to the right.

```sources
(source "NASA Goddard Space Flight Center, Earth Fact Sheet (NSSDCA): mass 5.9722 x 10^24 kg")
```

```check
(number
  (ask "Write 4,500,000 m in scientific notation, 4.5 x 10^n m. What is n?")
  (answer 6) (from "6")
  (true "4.5 * 10^6 = 4500000")
  (wrong-if 5 "Count again: from 4.5 to 4,500,000 the point moves 6 places to the right, not 5.")
  (wrong-if 7 "4,500,000 has 7 digits, but the point starts after the 4, so it moves 6 places.")
  (hint "Start at 4.5 and count the places the decimal point moves to reach 4,500,000."))
```

---

## Small numbers

For a number smaller than 1, the exponent is negative: it says how many places the point moves to the left.

$$ 0.00032 = 3.2 * 10^-4 $$

A width of 0.000001 m, a micrometer, is $1 * 10^-6$ m. The prefixes you know follow the same pattern: milli- is $10^-3$ and mega- is $10^6$.

```check
(number
  (ask "Write 0.0075 s as 7.5 x 10^n s. What is n?")
  (answer -3) (from "-3")
  (true "7.5 * 10^-3 = 0.0075")
  (wrong-if 3 "A positive exponent makes a large number: 7,500. For a number smaller than 1, the exponent is negative.")
  (wrong-if -2 "Count the places from 0.0075 to 7.5: the point moves 3 places, so the exponent is -3.")
  (hint "Is the number bigger or smaller than 1?")
  (hint "The point moves 3 places to reach 7.5."))
```

---

## Multiplying and dividing

To multiply, multiply the first parts and add the exponents. To divide, divide the first parts and subtract the exponents.

$$ (3 * 10^4) * (2 * 10^5) = 6 * 10^9 $$

$$ (8 * 10^6) / (2 * 10^2) = 4 * 10^4 $$

If the first part comes out 10 or more, move the point once more: $20 * 10^9 = 2.0 * 10^10$.

```check
(number
  (ask "Find (4 x 10^3) x (5 x 10^6) and write it in scientific notation, 2 x 10^n. What is n?")
  (answer 10) (from "10")
  (true "(4 * 10^3) * (5 * 10^6) = 2 * 10^10")
  (wrong-if 9 "4 x 5 = 20 gives 20 x 10^9, but 20 is not less than 10. Written properly it is 2.0 x 10^10.")
  (wrong-if 18 "Multiplying adds the exponents, 3 + 6. It does not multiply them.")
  (hint "4 x 5 = 20, and 3 + 6 = 9.")
  (hint "Now write 20 x 10^9 with a first part under 10."))
```

---

## Significant figures

A measurement is only as exact as the tool that made it. Its **significant figures** are the digits that carry real information about the measurement:

- every digit that is not zero: 4.56 has 3;
- zeros between other digits: 305 has 3;
- zeros at the end after a decimal point: 2.50 has 3, because someone measured that 0;
- but not zeros at the start: 0.0045 has 2. They only place the point.

```check
(number
  (ask "How many significant figures does 0.00450 m have?")
  (answer 3) (from "3")
  (wrong-if 6 "The zeros at the start only place the decimal point. They are not significant.")
  (wrong-if 2 "The 0 at the end comes after the decimal point, so someone measured it. It counts.")
  (hint "Ignore the zeros before the 4.")
  (hint "Count 4, 5 and the final 0."))
```

---

## Rounding a result

A calculator gives many digits, but the answer cannot be more exact than the measurements. When you multiply or divide, round the result to the fewest significant figures among the numbers you used.

A room is 3.2 m by 4.56 m. The calculator says 14.592 m². But 3.2 has only 2 significant figures, so the area is 15 m².

```check
(number
  (ask "A cart goes 12.0 m in 3.7 s. Its speed is distance / time. Give it with the right number of significant figures.")
  (answer 3.2) (within 0.001) (unit "m/s") (from "3.2")
  (true "abs(12.0/3.7 - 3.2) < 0.05")
  (wrong-if 3.24 "3.7 s has only 2 significant figures, so the speed can have only 2.")
  (wrong-if 3.243 "The calculator shows more digits than the measurements support. 3.7 has 2 significant figures.")
  (hint "Which number has the fewest significant figures?")
  (hint "12.0 / 3.7 = 3.243... Keep 2 figures."))
```

---

## A worked example

```example
(example
  (problem "The Moon is about 3.84 x 10^8 m from Earth. A probe crosses that distance at 1.0 x 10^4 m/s. How long does it take?")
  (step "Time = distance / speed = (3.84 x 10^8 m) / (1.0 x 10^4 m/s).")
  (step "Divide the first parts: 3.84 / 1.0 = 3.84. Subtract the exponents: 8 - 4 = 4.")
  (step "So 3.84 x 10^4 s. The speed has 2 significant figures, so round to 3.8 x 10^4 s.")
  (answer "3.8 x 10^4 s, about 11 hours"))
```

```sources
(source "NASA Goddard Space Flight Center, Moon Fact Sheet (NSSDCA): orbit semimajor axis 0.3844 x 10^6 km")
```

Now you finish one.

```check
(number
  (ask "A probe flies 6.0 x 10^7 m at 2.0 x 10^3 m/s. The time is 3.0 x 10^n s. What is n?")
  (answer 4) (from "7 - 3")
  (true "(6.0 * 10^7) / (2.0 * 10^3) = 3.0 * 10^4")
  (wrong-if 10 "That adds the exponents, which is for multiplying. To divide, subtract them: 7 - 3.")
  (hint "Time = distance / speed.")
  (hint "When you divide, subtract the exponents."))
```

---

## Practice

```check
(number
  (ask "Earth's radius is about 6,370,000 m. Written as 6.37 x 10^n m, what is n?")
  (answer 6) (from "6")
  (true "6.37 * 10^6 = 6370000")
  (wrong-if 7 "6,370,000 has 7 digits, but the point starts after the 6, so it moves 6 places.")
  (hint "Count the places from 6.37 to 6,370,000."))
```

```check
(number
  (ask "How many significant figures does 2,005 kg have?")
  (answer 4) (from "4")
  (wrong-if 2 "Zeros between digits that are not zero are measured, so they count. All four digits are significant.")
  (hint "Zeros between two other digits count."))
```

```check
(choice
  (ask "A runner covers 100.0 m in 9.9 s. A calculator gives 10.1010101 m/s. How should you report the speed?")
  (right "10 m/s, to 2 significant figures")
  (wrong "10.1010101 m/s"
    "The calculator does not know how exact the clock was. 9.9 s has 2 significant figures, so the speed can have only 2.")
  (wrong "10.10 m/s, to 4 significant figures"
    "100.0 m has 4 significant figures, but you round to the fewest among the measurements. 9.9 s has only 2.")
  (hint "Which measurement is the least exact?"))
```

---

So scientific notation writes a number as a first part from 1 to 10 times 10 with an exponent, and a result keeps only as many significant figures as its least exact measurement.

# Lecture

## Too many zeros

Here is the mass of the Earth in kilograms, written out in full.

How many zeros is that? Counting them is slow, and one slip makes the
number ten times too big or too small.

Scientists write 5.97 times 10 to the 24 kilograms. The 24 says how
many places the decimal point moves to the right, from just after the
first digit.

That is scientific notation: short, and easy to read.

```figure
(still
  (text 160 30 "the mass of the Earth" 'centre 'body 'bold)
  (text 160 70 "5,970,000,000,000,000,000,000,000 kg" 'centre 'small))
(define k (if (>= (said) 2) (min 24 (floor (mc-mod (* 3 (seconds)) 30))) 0))
(define idx (if (= k 0) 0 (+ 2 (* 4 (floor (/ (- k 1) 3))) (mc-mod (- k 1) 3))))
(if (= (said) 1) (text 160 104 "how many zeros?" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (dot (+ 34 (* 7 (+ idx 1))) 80 'warm)
    (text 160 104 (string-append "places moved: " (fmt k 0)) 'centre 'small)
    (math 160 152 "5.97 * 10^24" 28)
    (text 160 180 "kilograms" 'centre 'small)))
(if (>= (said) 3) (text 160 210 "short, and easy to read" 'centre 'small 'bold))
```

---

## Moving the point

The first part is at least 1 and less than 10. Then comes 10 with an
exponent.

Take 4,500,000 meters. Put the point after the 4, to get 4.5, and count
the places from there to the end: six.

So it is 4.5 times 10 to the 6, which is 4.5 million.

A common slip is to count the digits. There are seven, but the point
starts after the first one, so it moves only six places.

```figure
(still
  (text 160 30 "4,500,000 m" 'centre 'big 'bold)
  (for-range 0 7
    (lambda (i) (text (+ 76 (* 28 i)) 90 (if (= i 0) "4" (if (= i 1) "5" "0")) 'centre 'big))))
(define k (if (= (said) 1) (min 6 (floor (mc-mod (* 1.5 (seconds)) 8))) (if (>= (said) 2) 6 0)))
(circle (+ 90 (* 28 k)) 89 3 'warm)
(if (>= (said) 1) (text 160 126 (string-append "places moved: " (fmt k 0)) 'centre 'small))
(if (>= (said) 2) (math 160 172 "4.5 * 10^6" 24))
(if (>= (said) 3) (text 160 210 "7 digits, but only 6 places" 'centre 'small 'bold))
```

---

## Small numbers

For a number smaller than 1, the point moves the other way, to the
left. Then the exponent is negative.

Take 0.00032. From 3.2, the point moves four places to the left, so it
is 3.2 times 10 to the minus 4.

That means 3.2 divided by ten, four times. Negative does not mean below
zero here: the number is still positive, just small.

```figure
(still
  (text 160 30 "less than 1: the point moves left" 'centre 'small 'bold)
  (for-range 0 6
    (lambda (i) (text (+ 90 (* 28 i)) 80 (if (= i 4) "3" (if (= i 5) "2" "0")) 'centre 'big))))
(define k (if (= (said) 1) (min 4 (floor (mc-mod (* 1.5 (seconds)) 6))) (if (>= (said) 2) 4 0)))
(circle (- 216 (* 28 k)) 79 3 'warm)
(if (>= (said) 1)
  (begin
    (text 160 112 (string-append "places left: " (fmt k 0)) 'centre 'small)
    (math 160 152 "3.2 * 10^-4" 24)))
(if (>= (said) 2)
  (begin
    (text 160 184 "10^-4: divide by 10 four times" 'centre 'small)
    (text 160 206 "small, not below zero" 'centre 'small 'bold)))
```

---

## Prefixes are powers of ten

The prefixes you know are powers of ten too. Kilo is 10 to the 3, and
mega is 10 to the 6.

Milli is 10 to the minus 3, and micro is 10 to the minus 6. So a
micrometer is 1 times 10 to the minus 6 meters.

```figure
(define (row y p e)
  (text 70 y p 'body)
  (math 210 y e 18))
(still
  (text 160 30 "prefixes are powers of ten" 'centre 'body 'bold)
  (row 70 "mega" "10^6")
  (row 96 "kilo" "10^3"))
(if (>= (said) 1)
  (begin
    (row 130 "milli" "10^-3")
    (row 156 "micro" "10^-6")
    (text 160 200 "1 micrometer = 1 x 10^-6 m" 'centre 'small 'bold)))
```

---

## Multiplying and dividing

To multiply, multiply the first parts and add the exponents. So 3 times
10 to the 4, times 2 times 10 to the 5, is 6 times 10 to the 9.

Why add? Ten to the 4 is four tens multiplied together, and ten to the
5 is five more: nine tens in all.

To divide, divide the first parts and subtract the exponents. 8 times
10 to the 6, divided by 2 times 10 to the 2, is 4 times 10 to the 4.

```figure
(still
  (math 160 56 "(3 * 10^4) * (2 * 10^5)" 20)
  (math 160 92 "= 6 * 10^9" 20)
  (text 160 118 "3 x 2 = 6      4 + 5 = 9" 'centre 'small))
(if (= (said) 1)
  (begin
    (for-range 0 9
      (lambda (i)
        (rect (+ 25 (* 30 i)) 136 26 20 (if (< i 4) 'grey 'paper))
        (frame (+ 25 (* 30 i)) 136 26 20 'ink 1)
        (text (+ 38 (* 30 i)) 151 "10" 'centre 'tiny)))
    (text 160 182 "4 tens and 5 tens: 9 tens" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (math 160 168 "(8 * 10^6)/(2 * 10^2) = 4 * 10^4" 20)
    (text 160 210 "divide: subtract, 6 - 2 = 4" 'centre 'small 'bold)))
```

---

## Tidying up

Sometimes the first part comes out too big. 4 times 10 to the 3, times
5 times 10 to the 6, gives 20 times 10 to the 9.

But 20 is not less than 10. Move the point one place left and add one
to the exponent: 2.0 times 10 to the 10. The first part is ten times
smaller and the power ten times bigger, so the value is the same.

And never multiply the exponents: 18 is a common wrong exponent here.

```figure
(still
  (math 160 50 "(4 * 10^3) * (5 * 10^6)" 20)
  (math 160 84 "= 20 * 10^9" 20))
(if (>= (said) 1)
  (begin
    (math 160 120 "= 2.0 * 10^10" 20)
    (text 160 148 "20 is not less than 10" 'centre 'small)
    (text 160 176 "first part / 10, power x 10" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 208 "add 3 + 6, not 3 x 6 = 18" 'centre 'small 'bold))
```

---

## How many digits to believe

A measurement is only as exact as the tool that made it. Its
significant figures are the digits that carry real information.

A balance that reads to a hundredth of a gram shows 2.50 grams. That
last zero was measured, so 2.50 has three significant figures.

Zeros between digits count too: 305 has three. But zeros at the start
do not. In 0.0045 there are only two. Those zeros just place the point,
and in scientific notation they vanish.

```figure
(still (text 160 30 "which digits count?" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (frame 100 46 120 36 'ink 1.5)
    (text 160 72 "2.50 g" 'centre 'big 'bold)
    (text 160 104 "2.50: 3 figures, the 0 measured" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 132 "4.56: 3        305: 3" 'centre 'small)
    (text 160 160 "0.0045: 2, the first zeros place the point" 'centre 'tiny)
    (math 160 200 "0.0045 = 4.5 * 10^-3" 20)))
```

---

## Rounding a result

A room is 3.2 meters by 4.56 meters. The calculator says its area is
14.592 square meters.

But 3.2 only tells you the width is somewhere from 3.15 to 3.25 meters.
Then the area is anywhere from about 14.4 to 14.8. The digits after
the 14 are not known at all.

So when you multiply or divide, round to the fewest significant
figures among the numbers you used. 3.2 has only two, so the area is
15 square meters.

```figure
(still
  (frame 30 56 137 96 'ink 1.5)
  (text 98 48 "4.56 m" 'centre 'small)
  (text 98 108 "3.2 m" 'centre 'small)
  (text 240 70 "calculator:" 'centre 'small)
  (text 240 88 "14.592 m^2" 'centre 'small 'bold))
(define w (+ 3.2 (* 0.05 (sin (* 2.5 (seconds))))))
(if (>= (said) 1)
  (begin
    (text 240 116 "width 3.15 to 3.25" 'centre 'tiny)
    (text 240 140 (string-append "area " (fmt (* 4.56 w) 3)) 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 184 "fewest figures: 3.2 has 2" 'centre 'small)
    (text 160 208 "area = 15 m^2" 'centre 'body 'bold)))
```

---

## An example, slowly

The Moon is about 3.84 times 10 to the 8 meters from Earth. A probe
flies at 1.0 times 10 to the 4 meters per second. How long does the
trip take?

Time is distance divided by speed. Divide the first parts: 3.84 over
1.0 is 3.84. Subtract the exponents: 8 minus 4 is 4.

So the time is 3.84 times 10 to the 4 seconds. Meters divided by
meters per second leaves seconds, as it should.

But the speed, 1.0, has only two significant figures. So round the
time to 3.8 times 10 to the 4 seconds.

Is that sensible? It is 38,000 seconds. Divided by 3,600 seconds in an
hour, that is about 11 hours.

```figure
(still
  (circle 40 50 14 'grey)
  (ring 40 50 14 'ink 1.5)
  (text 40 80 "Earth" 'centre 'tiny)
  (circle 280 50 6 'grey)
  (ring 280 50 6 'ink 1)
  (text 280 80 "Moon" 'centre 'tiny)
  (text 24 104 "d = 3.84 x 10^8 m" 'small)
  (text 24 122 "v = 1.0 x 10^4 m/s" 'small))
(define f (/ (mc-mod (seconds) 8) 8))
(rect (+ 54 (* 216 f)) 47 8 6 'ink)
(if (>= (said) 1) (text 24 148 "t = d / v: 3.84 / 1.0, and 8 - 4" 'small))
(if (>= (said) 2) (text 24 168 "t = 3.84 x 10^4 s" 'small))
(if (>= (said) 3) (text 24 190 "2 figures: t = 3.8 x 10^4 s" 'small 'bold))
(if (>= (said) 4) (text 24 210 "38,000 s / 3,600 = about 11 h" 'small))
```

---

## In short

Scientific notation writes a number as a first part from 1 up to 10,
times 10 with an exponent. A negative exponent means a small number.

To multiply, add the exponents. To divide, subtract them. And keep only
as many significant figures as the least exact measurement. Next, you
practice.

```figure
(still (math 160 60 "5.97 * 10^24" 26))
(if (>= (said) 1)
  (begin
    (text 160 112 "multiply: add exponents" 'centre 'body)
    (text 160 136 "divide: subtract them" 'centre 'body)
    (text 160 182 "keep the fewest figures" 'centre 'body 'bold)))
```
