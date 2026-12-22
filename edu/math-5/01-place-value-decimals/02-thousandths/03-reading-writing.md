# Reading and writing decimals

```lesson
(objective "Read and write decimals to thousandths in standard form and word form, such as 2.045 = 2 and 45 thousandths.")
(standards "5.NBT.A.3a")
(minutes 20)
```

You can read and write decimals to thousandths in standard form and
word form.

To read a decimal:

1. Read the whole number part.
2. Say "and" for the decimal point.
3. Read the digits after the decimal point as one number, then the
   name of the last place.

$$ 2.045 $$

2.045 ends in the thousandths place. You read it "2 and 45 thousandths".
In word form: two and forty-five thousandths.

```check
(choice
  (ask "How do you read 6.318?")
  (right "6 and 318 thousandths" (true "6.318 = 6 + 318/1000"))
  (wrong "6 and 318 hundredths" (false "6.318 = 6 + 318/100")
    "Name the last place. The 8 is the 3rd digit after the decimal point: thousandths.")
  (wrong "6318 thousandths and 6" (false "6.318 = 6318/1000 + 6")
    "Read the whole number first, then \"and\", then the part after the decimal point.")
  (hint "What place is the last digit in?"))
```

---

## Zeros after the decimal point

A 0 right after the decimal point still holds a place. 2.045 has 0
tenths. So the digits after the decimal point read as 45, and the last
place is still thousandths.

Some people also read 2.045 as "2 point 0 4 5". That names the digits,
not the value. In this course, read it by its last place.

```check
(choice
  (ask "How do you read 0.007?")
  (right "7 thousandths" (true "0.007 = 7/1000"))
  (wrong "7 tenths" (false "0.007 = 7/10")
    "The 7 is the 3rd digit after the decimal point. The zeros hold the tenths and hundredths places.")
  (wrong "7 hundredths" (false "0.007 = 7/100")
    "Count all 3 places after the decimal point, the zeros too. The 7 is in the thousandths.")
  (hint "Count the places after the decimal point, zeros too."))
```

---

## From words to standard form

Standard form is the number written with digits. To write
"14 and 6 thousandths":

- the whole number is 14;
- 6 thousandths ends in the 3rd place: 0.006.

$$ 14 + 0.006 = 14.006 $$

```check
(text
  (ask "Write 3 and 52 thousandths in standard form.")
  (accept "3.052")
  (true "3 + 52/1000 = 3.052")
  (wrong-if "3.52" "3.52 is 3 and 52 hundredths. Thousandths end in the 3rd place: 3.052.")
  (wrong-if "3.0052" "That ends in the 4th place. 52 thousandths ends in the 3rd: 3.052.")
  (wrong-if "352" "The \"and\" is the decimal point: 3, then the decimal point, then 052.")
  (hint "52 thousandths: the 2 must be in the 3rd place.")
  (hint "3 . _ 5 2"))
```

---

## Worked example

```example
(example
  (problem "Write 40.209 in word form.")
  (step "The whole number is 40: forty.")
  (step "The decimal point is \"and\".")
  (step "209 ends in the thousandths: two hundred nine thousandths.")
  (answer "forty and two hundred nine thousandths"))
```

```example
(example
  (problem "Write seven and thirty thousandths in standard form.")
  (step "The whole number is 7.")
  (step "30 thousandths ends in the 3rd place: 0.030.")
  (step (text (ask "So the number is ...") (accept "7.030") (accept "7.03") (true "7 + 30/1000 = 7.03")
    (wrong-if "7.30" "7.30 is 7 and 30 hundredths. 30 thousandths is 0.030.")))
  (answer "7.030, which is the same as 7.03"))
```

---

## Practice

```check
(text
  (ask "Write 125 thousandths in standard form.")
  (accept "0.125") (accept ".125")
  (true "125/1000 = 0.125")
  (wrong-if "125000" "125,000 is a whole number. 125 thousandths is less than 1.")
  (wrong-if "1.25" "1.25 is more than 1. 125 thousandths fills the 3 places after the decimal point: 0.125.")
  (hint "There is no whole number part."))
```

```check
(choice
  (ask "Which is 9.09 in word form?")
  (right "nine and nine hundredths" (true "9.09 = 9 + 9/100"))
  (wrong "nine and nine tenths" (false "9.09 = 9 + 9/10")
    "The last 9 is the 2nd digit after the decimal point: hundredths.")
  (wrong "nine and nine thousandths" (false "9.09 = 9 + 9/1000")
    "9.09 has only 2 places after the decimal point. It ends in hundredths.")
  (hint "How many places does 9.09 have after the decimal point?"))
```

---

```check
(text
  (ask "Write twenty and four hundred one thousandths in standard form.")
  (accept "20.401")
  (true "20 + 401/1000 = 20.401")
  (wrong-if "20.41" "That is 20 and 41 hundredths. 401 thousandths needs 3 places: 401.")
  (wrong-if "2.401" "Twenty is 20, so there are 2 digits before the decimal point.")
  (hint "Twenty, then the decimal point, then 401."))
```

```check
(choice
  (ask "Which is read \"5 and 5 thousandths\"?")
  (right "5.005" (true "5.005 = 5 + 5/1000"))
  (wrong "5.5" (false "5.5 = 5 + 5/1000")
    "5.5 is 5 and 5 tenths. Thousandths need 3 places after the decimal point.")
  (wrong "5.05" (false "5.05 = 5 + 5/1000")
    "5.05 is 5 and 5 hundredths. Thousandths are the 3rd place.")
  (wrong "5,005" (false "5005 = 5 + 5/1000")
    "5,005 is five thousand five. A comma is not a decimal point.")
  (hint "The last 5 must be in the 3rd place after the decimal point."))
```

So: read the whole number, say "and" for the decimal point, then read
the rest and name its last place.

# Lecture

## Reading a scale

Nadia weighs a bag of flour on a kitchen scale. The screen shows 2.045
kilograms.

How do you say that number? You could read the digits one by one: two
point zero four five.

That names the digits, but not what they are worth. In this lesson, you
read a decimal by its value: two and forty-five thousandths.

```figure
(still
  (frame 70 30 180 80 'ink 2)
  (frame 95 45 130 40 'ink 1.5)
  (text 160 73 "2.045 kg" 'centre 'big 'bold)
  (rect 60 110 200 10 'grey))
(if (>= (said) 1)
  (begin
    (text 160 150 "two point zero four five" 'centre 'small)
    (text 160 168 "the digits, one by one" 'centre 'small)))
(if (>= (said) 2) (text 160 205 "two and forty-five thousandths" 'centre 'body 'bold))
```

---

## Three steps

Reading a decimal takes three steps. First, read the whole number part.
In 2.045, that is 2.

Second, say "and" for the decimal point. In a number, "and" means the
decimal point.

Third, read the digits after the decimal point as one number: 45. Then
say the name of the last place. The 5 is in the thousandths.

Put it together: 2 and 45 thousandths.

```figure
(still (m5p1-digits "2.045" 190 70 20 'big 'bold))
(line 101 80 119 80 'ink 2)
(text 110 110 "2" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (line 122 80 138 80 'ink 2)
    (text 130 135 "and" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (line 141 80 199 80 'ink 2)
    (text 170 160 "45 thousandths" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 205 "2 and 45 thousandths" 'centre 'big 'bold))
```

---

## Why read them together?

Why can you read the digits after the decimal point as one number? Look
at 2.045 on the chart.

After the decimal point, there are 0 tenths, 4 hundredths and 5
thousandths.

Each hundredth is 10 thousandths. So 4 hundredths are 40 thousandths.
Add the 5, and you have 45 thousandths.

So the digits after the decimal point, read together, count parts. The
last place tells you what kind of part you are counting.

```figure
(still (m5p1-chart 30 2.045 0 -3 -3 99))
(if (>= (said) 1) (text 160 125 "0 tenths, 4 hundredths, 5 thousandths" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 160 "4 hundredths = 40 thousandths" 'centre 'small)
    (text 160 185 "40 + 5 = 45 thousandths" 'centre 'body 'bold)))
(if (>= (said) 3) (frame 104 30 168 64 'ink 3))
```

---

## The last place names it

The name you say comes from the last place. Watch it change as a number
gets longer.

The number 6.3 ends in the tenths. It is 6 and 3 tenths.

The number 6.31 ends in the hundredths. It is 6 and 31 hundredths.

The number 6.318 ends in the thousandths. It is 6 and 318 thousandths.

```figure
(still (text 160 30 "the last place names it" 'centre 'body 'bold))
(for-range 0 (min 3 (said))
  (lambda (i)
    (text 50 (+ 75 (* 45 i)) (list-ref '("6.3" "6.31" "6.318") i) 'left 'big 'bold)
    (text 135 (+ 75 (* 45 i)) (list-ref '("6 and 3 tenths" "6 and 31 hundredths" "6 and 318 thousandths") i) 'left 'small)))
```

---

## No whole number

Some decimals have no whole number part, like 0.007. Then you skip the
whole number and the "and".

The zeros right after the decimal point still count. They hold the
tenths and the hundredths, so the 7 lands in the thousandths.

So 0.007 is read 7 thousandths. In the same way, 0.125 is read 125
thousandths.

```figure
(still (m5p1-chart 30 0.007 0 -3 -3 99))
(if (= (said) 0) (text 160 125 "no whole number, no and" 'centre 'small))
(if (>= (said) 1)
  (begin
    (frame 104 30 112 64 'ink 3)
    (text 160 125 "the 0s hold places" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 165 "0.007: 7 thousandths" 'centre 'body 'bold)
    (text 160 195 "0.125: 125 thousandths" 'centre 'body)))
```

---

## Word form

Word form writes a number all in words. Take 40.209.

The whole number is forty. The decimal point is "and".

After it comes 209, which ends in the thousandths. So the word form is
forty and two hundred nine thousandths.

Say "and" only once, at the decimal point. Do not say "two hundred and
nine". That extra "and" would sound like a second decimal point.

```figure
(still (text 160 55 "40.209" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 100 "forty and" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 125 "two hundred nine thousandths" 'centre 'body 'bold))
(if (>= (said) 3)
  (begin
    (text 160 170 "not: two hundred and nine" 'centre 'small)
    (text 160 195 "one and, at the decimal point" 'centre 'small 'bold)))
```

---

## From words to digits

Now go the other way. Write fourteen and six thousandths in standard
form, with digits.

The part before "and" is the whole number, 14. Then write the decimal
point.

Six thousandths must end in the 3rd place. So the 6 goes there, and
zeros fill the tenths and the hundredths.

The number is 14.006.

```figure
(still (text 160 40 "fourteen and six thousandths" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 120 100 "14" 'right 'big 'bold)
    (circle 127 98 3 'ink)
    (for-range 0 3 (lambda (i) (frame (+ 133 (* 30 i)) 72 26 36 'ink 1)))))
(if (>= (said) 2)
  (for-range 0 3 (lambda (i)
    (text (+ 146 (* 30 i)) 100 (if (= i 2) "6" "0") 'centre 'big 'bold)
    (text (+ 146 (* 30 i)) 128 (list-ref '("1st" "2nd" "3rd") i) 'centre 'small))))
(if (>= (said) 3) (text 160 180 "14.006" 'centre 'big 'bold))
```

---

## A common slip

Here is a slip to watch for. Someone writes 3 and 52 thousandths
as 3.52.

But 3.52 ends in the hundredths. It is 3 and 52 hundredths.

Thousandths need 3 places after the decimal point. Put a 0 in the
tenths to hold its place: 3.052.

And a comma is not a decimal point. The number 5,005 is five thousand
five. But 5.005 is 5 and 5 thousandths.

```figure
(still (text 160 36 "3 and 52 thousandths" 'centre 'body 'bold))
(text 160 75 "3.52 ?" 'centre 'big)
(if (>= (said) 1) (text 160 97 "that is 3 and 52 hundredths" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 135 "3.052" 'centre 'big 'bold)
    (text 160 157 "a 0 holds the tenths" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (text 160 190 "5,005 is five thousand five" 'centre 'small)
    (text 160 210 "5.005 is 5 and 5 thousandths" 'centre 'small 'bold)))
```

---

## An example, slowly

Write seven and thirty thousandths in standard form.

The whole number is 7. Then comes the decimal point.

Thirty thousandths must end in the 3rd place. Thirty has two digits, 3
and 0. The 0 goes in the thousandths, the 3 in the hundredths, and
another 0 holds the tenths.

The number is 7.030. Thirty thousandths are 3 hundredths, so you may
also write 7.03.

```figure
(still
  (m5p1-chart 30 0 0 -3 99 99)
  (text 160 125 "seven and thirty thousandths" 'centre 'body))
(if (>= (said) 1) (label (m5p1-cx 0 0 -3) 84 "7" 'big 'bold))
(if (>= (said) 2)
  (for-range 1 4 (lambda (i) (label (m5p1-cx (- 0 i) 0 -3) 84 (list-ref '("" "0" "3" "0") i) 'big 'bold))))
(if (>= (said) 3)
  (begin
    (text 160 165 "7.030 = 7.03" 'centre 'big 'bold)
    (text 160 192 "30 thousandths = 3 hundredths" 'centre 'small)))
```

---

## Back to the scale

Now go back to Nadia's flour. The scale showed 2.045 kilograms.

Read by its value, that is two and forty-five thousandths kilograms.

A thousandth of a kilogram is one gram. So the flour weighs 2 kilograms
and 45 grams. Next, you will read and write some decimals yourself.

```figure
(still
  (frame 70 30 180 80 'ink 2)
  (frame 95 45 130 40 'ink 1.5)
  (text 160 73 "2.045 kg" 'centre 'big 'bold)
  (rect 60 110 200 10 'grey))
(if (>= (said) 1) (text 160 150 "two and forty-five thousandths" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 160 178 "0.001 kg = 1 g" 'centre 'small)
    (text 160 202 "2 kg and 45 g" 'centre 'body 'bold)))
```

---

## In short

Read the whole number, then say "and" for the decimal point.

Read the digits after it as one number, and name the last place.

To write it back, make the last digit land in that place. Zeros hold
any empty places.

```figure
(still (m5p1-digits "2.045" 190 60 20 'big 'bold))
(text 160 105 "whole number, then and" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 160 135 "the digits, then the last place" 'centre 'small)
    (text 160 165 "2 and 45 thousandths" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 200 "zeros hold empty places" 'centre 'body))
```
