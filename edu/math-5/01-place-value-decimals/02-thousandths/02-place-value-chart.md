# The place-value chart

```lesson
(objective "Name the place and the value of each digit in a decimal to thousandths, such as the 2 in 4.125, which is worth 2 hundredths.")
(standards "5.NBT.A.1" "5.NBT.A.3a")
(minutes 20)
```

You can name the place and the value of each digit in a decimal.

Here is 4.125 in a place-value chart. Each digit's place tells what it
is worth. The 2 is in the hundredths place, so it is worth 2
hundredths, or 0.02.

```figure
(define k (- -1 (choice 'c '("tenths" "hundredths" "thousandths") "Place")))
(define d (m5p1-dig 4.125 k))
(m5p1-chart 30 4.125 1 -3 -3 k)
(label 160 130 (string-append "the " (fmt d 0) " is in the " (list-ref '("thousandths" "hundredths" "tenths") (+ k 3)) " place") 'body)
(label 160 165 (string-append "it is worth " (fmt d 0) "/" (fmt (expt 10 (- k)) 0)) 'body 'bold)
(label 160 195 (string-append "= " (fmt (/ d (expt 10 (- k))) (- k))) 'body 'bold)
```

```check
(choice
  (ask "In 4.125, which digit is in the thousandths place?")
  (right "5" (true "4.125 = 4 + 1/10 + 2/100 + 5/1000"))
  (wrong "1" "1 is in the tenths place, the 1st place after the decimal point. Thousandths are the 3rd place.")
  (wrong "4" "4 is in the ones place, left of the decimal point. Thousandths are right of it.")
  (wrong "2" "2 is in the hundredths place, the 2nd place. Look one place further right.")
  (hint "Count 3 places after the decimal point."))
```

---

## The value of a digit

A digit's value is the digit times the value of its place.

- In 4.125, the 1 is worth 1 tenth: 0.1.
- The 2 is worth 2 hundredths: 0.02.
- The 5 is worth 5 thousandths: 0.005.

```check
(text
  (ask "What is the value of the 6 in 3.468? Type a decimal.")
  (accept "0.06") (accept ".06") (accept "0.060") (accept ".060")
  (true "6/100 = 0.06")
  (wrong-if "6" "6 is the digit. Its value depends on its place: the hundredths.")
  (wrong-if "0.6" "0.6 is 6 tenths. The 6 is in the 2nd place after the decimal point: hundredths.")
  (wrong-if "0.006" "0.006 is 6 thousandths. The 6 is in the 2nd place, not the 3rd.")
  (hint "Which place is the 6 in?")
  (hint "The 2nd place after the decimal point is hundredths."))
```

---

## Whole numbers and decimals together

The chart goes on to the left: ones, tens, hundreds, thousands, and
more. In 52.307, the 5 is worth 50 and the 7 is worth 7 thousandths.

The 0 in the hundredths place shows that there are no hundredths.

```figure
(m5p1-chart 40 52.307 2 -3 -3 99)
(label 160 140 "52.307" 'big 'bold)
(label 160 175 "5 tens, 2 ones, 3 tenths," 'small)
(label 160 195 "0 hundredths, 7 thousandths" 'small)
```

```check
(choice
  (ask "In 52.307, what is the 3 worth?")
  (right "3 tenths" (true "3/10 = 0.3"))
  (wrong "3 hundredths" "The 3 is the 1st digit after the decimal point. That is the tenths place.")
  (wrong "3 thousandths" "The thousandths place is the 3rd place. The 3 is in the 1st place after the decimal point.")
  (wrong "3 hundreds" "Hundreds are left of the decimal point. The 3 is right of it.")
  (hint "Find the decimal point. Which place comes right after it?"))
```

---

## Worked example

```example
(example
  (problem "Name the place and value of each digit after the decimal point in 0.684.")
  (step "6 is in the tenths place: 0.6.")
  (step "8 is in the hundredths place: 0.08.")
  (step "4 is in the thousandths place: 0.004.")
  (answer "0.684 is 6 tenths, 8 hundredths and 4 thousandths."))
```

```example
(example
  (problem "What is the 9 worth in 7.019?")
  (step "After the decimal point: 0 tenths, 1 hundredth, 9 thousandths.")
  (step (text (ask "So the 9 is worth ...") (accept "0.009") (accept ".009") (true "9/1000 = 0.009")
    (wrong-if "0.9" "The 9 is in the 3rd place after the decimal point: thousandths.")))
  (answer "The 9 is worth 9 thousandths, 0.009."))
```

---

## Practice

```check
(text
  (ask "What is the value of the 4 in 1.704? Type a decimal.")
  (accept "0.004") (accept ".004")
  (true "4/1000 = 0.004")
  (wrong-if "0.4" "The 4 is the 3rd digit after the decimal point, not the 1st.")
  (wrong-if "4" "The 4 is not in the ones place. Its place is the thousandths.")
  (hint "Count the places after the decimal point."))
```

```check
(choice
  (ask "In 8.888, the 8 in the hundredths place is worth how many times the 8 in the thousandths place?")
  (right "10 times" (true "0.08 = 10 * 0.008"))
  (wrong "The same" (false "0.08 = 0.008")
    "The digits are the same, but their places are not. 0.08 is more than 0.008.")
  (wrong "1/10 as much" (false "0.08 = (1/10) * 0.008")
    "The hundredths place is left of the thousandths. One place left is 10 times as much.")
  (hint "0.08 and 0.008: one place apart."))
```

---

```check
(choice
  (ask "Which number has a 3 worth 3 thousandths?")
  (right "6.243" (true "6.243 = 6 + 2/10 + 4/100 + 3/1000"))
  (wrong "6.432" "In 6.432 the 3 is in the hundredths place: 3 hundredths.")
  (wrong "3.624" "In 3.624 the 3 is in the ones place: 3 ones.")
  (wrong "6.324" "In 6.324 the 3 is in the tenths place: 3 tenths.")
  (hint "The 3 must be the 3rd digit after the decimal point."))
```

```check
(text
  (ask "What is the value of the 5 in 0.351? Type a decimal.")
  (accept "0.05") (accept ".05") (accept "0.050") (accept ".050")
  (true "5/100 = 0.05")
  (wrong-if "0.5" "The 5 is the 2nd digit after the decimal point: hundredths.")
  (wrong-if "0.005" "The 5 is in the 2nd place, the hundredths, not the 3rd.")
  (hint "Which place is the 5 in?"))
```

So: a digit's place tells its value: tenths, hundredths and thousandths
after the decimal point.

# Lecture

## Five places

In the last lesson, you met thousandths. They live in the 3rd place
after the decimal point.

Now the chart has five places. From left to right, they are tens, ones,
tenths, hundredths and thousandths.

Look at the places to the right of the decimal point. Tenths,
hundredths, thousandths. Each one is a part of a whole, smaller than 1.

Today you will name the place of each digit. Then you will say what it
is worth.

```figure
(still (m5p1-chart 30 0 1 -3 99 99))
(if (>= (said) 2) (frame 132 30 168 64 'ink 3))
(if (>= (said) 2) (text 216 114 "parts of a whole" 'centre 'small))
(if (>= (said) 3)
  (begin
    (text 160 160 "place: where a digit sits" 'centre 'body)
    (text 160 190 "value: what it is worth" 'centre 'body 'bold)))
```

---

## 4.125 in the chart

Here is the number 4.125. Each digit goes in its own place.

The 4 is in the ones place, just left of the decimal point.

The 1 is in the tenths. The 2 is in the hundredths. The 5 is in the
thousandths.

So the place of the 2 is the hundredths. Now, what is it worth?

```figure
(still (m5p1-chart 30 4.125 1 -3 -3 99))
(if (= (said) 1) (frame 76 30 56 64 'ink 3))
(if (>= (said) 2)
  (begin
    (text 160 114 "1st" 'centre 'small)
    (text 216 114 "2nd" 'centre 'small)
    (text 272 114 "3rd" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (frame 188 30 56 64 'ink 3)
    (text 160 160 "the 2 is in the hundredths place" 'centre 'body 'bold)
    (text 160 195 "what is it worth?" 'centre 'body)))
```

---

## Place and value

A digit's place is where it sits. Its value is what it is worth there.

The 2 sits in the hundredths place. So it is worth 2 hundredths.

On a hundredths square, that is 2 small squares out of 100. As a
decimal, it is 0.02.

So the value is the digit times the value of its place:
$2 * (1/100) = 0.02$.

```say
(say "So the value is the digit times the value of its place: 2 times one hundredth equals 2 hundredths.")
```

```figure
(still
  (m5p1-hund 30 40 13 2 'warm)
  (text 240 70 "place:" 'centre 'small)
  (text 240 90 "hundredths" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 240 125 "value:" 'centre 'small)
    (text 240 145 "2 hundredths" 'centre 'small 'bold)))
(if (>= (said) 2) (text 240 180 "0.02" 'centre 'big 'bold))
(if (>= (said) 3) (text 160 208 "2 × 1/100 = 0.02" 'centre 'body 'bold))
```

---

## Every digit of 4.125

Do the same for every digit. The 4 is in the ones, so it is worth 4.

The 1 is in the tenths. It is worth 1 tenth, or 0.1.

The 2 is worth 2 hundredths, or 0.02. The 5 is worth 5 thousandths,
or 0.005.

Put the four values together, and you get 4.125 back.

```figure
(still
  (m5p1-chart 30 4.125 1 -3 -3 99)
  (text 48 114 "value:" 'centre 'small)
  (text 104 114 "4" 'centre 'small 'bold))
(if (>= (said) 1) (text 160 114 "0.1" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (text 216 114 "0.02" 'centre 'small 'bold)
    (text 272 114 "0.005" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 165 "4 + 0.1 + 0.02 + 0.005 = 4.125" 'centre 'small 'bold))
```

---

## Counting places

Here is a handy link between the places and fractions.

One tenth is 1/10. Its denominator has one zero, and tenths are the
1st place.

One hundredth is 1/100: two zeros, the 2nd place. One thousandth is
1/1000: three zeros, the 3rd place.

So 5 thousandths needs 3 places after the decimal point. You write it
as 0.005. Two zeros hold the places, and the 5 comes last.

```figure
(still
  (text 70 40 "fraction" 'centre 'small)
  (text 160 40 "decimal" 'centre 'small)
  (text 250 40 "place" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 70 75 "1/10" 'centre 'body)
    (text 160 75 "0.1" 'centre 'body)
    (text 250 75 "1st" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (text 70 110 "1/100" 'centre 'body)
    (text 160 110 "0.01" 'centre 'body)
    (text 250 110 "2nd" 'centre 'body)
    (text 70 145 "1/1000" 'centre 'body)
    (text 160 145 "0.001" 'centre 'body)
    (text 250 145 "3rd" 'centre 'body)))
(if (>= (said) 3) (text 160 200 "5/1000 = 0.005" 'centre 'big 'bold))
```

---

## Whole numbers too

The chart goes on to the left as well. Here is 52.307.

The 5 is in the tens place, so it is worth 50. The 2 is in the ones,
so it is worth 2.

After the decimal point come 3 tenths, 0 hundredths and 7 thousandths.

So the 7 is worth 7 thousandths, or 0.007.

```figure
(still (m5p1-chart 30 52.307 1 -3 -3 99))
(if (>= (said) 1)
  (begin
    (text 48 114 "50" 'centre 'small 'bold)
    (text 104 114 "2" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 114 "0.3" 'centre 'small 'bold)
    (text 216 114 "0" 'centre 'small 'bold)))
(if (>= (said) 3)
  (begin
    (text 272 114 "0.007" 'centre 'small 'bold)
    (text 160 165 "the 7 is worth 7 thousandths" 'centre 'body 'bold)))
```

---

## A zero holds a place

What is that 0 doing in 52.307? It says there are no hundredths.

But it does a second job. It keeps the 7 in the thousandths place.

Leave the 0 out, and you get 52.37. Now the 7 has slid into the
hundredths.

There it is worth 0.07. That is 10 times as much as before. One small
zero changes a lot.

```figure
(still (m5p1-digits "52.307" 140 60 16 'big 'bold))
(frame 116 38 16 28 'ink 2)
(if (>= (said) 1) (text 230 60 "7 thousandths" 'centre 'small))
(if (>= (said) 2)
  (begin
    (m5p1-digits "52.37" 124 120 16 'big 'bold)
    (arrow 140 70 126 100 'ink 1.5)
    (text 230 120 "7 hundredths" 'centre 'small)))
(if (>= (said) 3) (text 160 180 "0.07 = 10 × 0.007" 'centre 'big 'bold))
```

---

## A common slip

Some place names sound almost the same. Tens and tenths. Hundreds and
hundredths.

But they are very different. 3 hundreds is 300. But 3 hundredths
is 0.03, which is less than 1.

Here is how to tell them apart. Find the decimal point first. Places to
its left count wholes. Places to its right count parts of a whole.

So always ask: is the digit left or right of the decimal point?

```figure
(if (>= (said) 1)
  (begin
    (text 160 50 "3 hundreds = 300" 'centre 'body 'bold)
    (text 160 74 "3 hundredths = 0.03" 'centre 'body 'bold))
  (begin
    (text 160 50 "tens and tenths" 'centre 'body)
    (text 160 74 "hundreds and hundredths" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (circle 160 140 5 'ink)
    (arrow 145 140 75 140 'ink 1.5)
    (arrow 175 140 245 140 'ink 1.5)
    (text 90 165 "wholes" 'centre 'body)
    (text 230 165 "parts of 1" 'centre 'body)))
(if (>= (said) 3) (text 160 205 "left or right?" 'centre 'body 'bold))
```

---

## An example, slowly

What is the 9 worth in 7.019?

Start at the decimal point. The 7 is just left of it, in the ones.

Now go right. The 0 is in the tenths. The 1 is in the hundredths. The
9 is in the thousandths.

So the 9 is worth 9 thousandths. As a decimal, that is 0.009.

A common wrong answer is 0.9. But that puts the 9 in the 1st place.
Here it is in the 3rd.

```figure
(still (m5p1-chart 30 7.019 1 -3 -3 99))
(if (= (said) 1) (frame 76 30 56 64 'ink 3))
(if (>= (said) 2)
  (begin
    (text 160 114 "1st" 'centre 'small)
    (text 216 114 "2nd" 'centre 'small)
    (text 272 114 "3rd" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (frame 244 30 56 64 'ink 3)
    (text 160 155 "9 thousandths = 0.009" 'centre 'body 'bold)))
(if (>= (said) 4) (text 160 195 "not 0.9: that is 9 tenths" 'centre 'body))
```

---

## One digit, four values

Last, look at 8.888. Every digit is an 8, but no two are worth the
same.

They are worth 8, then 0.8, then 0.08, then 0.008.

Each 8 is worth 10 times the 8 on its right. So the 8 in the
hundredths is worth 10 times the 8 in the thousandths.

A digit's place tells its value. Next, you will name some places
yourself.

```figure
(still (m5p1-chart 30 8.888 1 -3 -3 99))
(if (>= (said) 1)
  (begin
    (text 104 114 "8" 'centre 'small 'bold)
    (text 160 114 "0.8" 'centre 'small 'bold)
    (text 216 114 "0.08" 'centre 'small 'bold)
    (text 272 114 "0.008" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (arrow 266 132 222 132 'ink 1.5)
    (arrow 210 132 166 132 'ink 1.5)
    (arrow 154 132 110 132 'ink 1.5)
    (text 244 152 "× 10" 'centre 'small)
    (text 188 152 "× 10" 'centre 'small)
    (text 132 152 "× 10" 'centre 'small)))
(if (>= (said) 3) (text 160 200 "the place tells the value" 'centre 'body 'bold))
```
