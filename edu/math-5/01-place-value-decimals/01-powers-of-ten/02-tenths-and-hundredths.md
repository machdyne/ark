# Tenths and hundredths

```lesson
(objective "Use the same rule on both sides of the decimal point: 0.3 is 10 times 0.03, and 0.3 is 1/10 of 3.")
(standards "5.NBT.A.1")
(minutes 20)
```

You can use the ten-times rule on both sides of the decimal point.

Places to the right of the decimal point follow the same rule. 10
hundredths make 1 tenth. 10 tenths make 1 one.

Move the 3 with the slider. Each move left is 10 times as much.

```figure
(define k (slider 'k -2 2 -1 "Move the 3" 1))
(define v (if (< k 0) (/ 3 (expt 10 (- k))) (* 3 (expt 10 k))))
(m5p1-chart 30 v 2 -2 (min k 0) k)
(label 160 140 (string-append "the 3 is worth " (fmt v (max 0 (- k)))) 'body 'bold)
(caption "The decimal point stays between ones and tenths")
```

```check
(choice
  (ask "How many hundredths make 1 tenth?")
  (right "10" (true "10 * (1/100) = 1/10"))
  (wrong "100" (false "100 * (1/100) = 1/10")
    "100 hundredths make 1 whole one. A tenth is smaller: 10 hundredths.")
  (wrong "2" (false "2 * (1/100) = 1/10")
    "Tenths are the 1st place after the decimal point and hundredths the 2nd, but that does not mean 2. It takes 10 hundredths.")
  (hint "Think of a 10 by 10 square. One column is a tenth.")
  (hint "How many small squares are in one column?"))
```

---

## Ten times a hundredth

0.03 is 3 hundredths. Move the 3 one place left, and it is 3 tenths.

$$ 0.3 = 10 * 0.03 $$

```figure
(m5p1-hund 20 30 14 3 'warm)
(m5p1-hund 170 30 14 30 'warm)
(label 90 190 "0.03" 'big 'bold)
(label 240 190 "0.3" 'big 'bold)
(caption "3 small squares, then 3 columns: 10 times as much")
```

```check
(text
  (ask "What is 10 × 0.05? Type a decimal.")
  (accept "0.5") (accept ".5") (accept "0.50") (accept ".50")
  (true "10 * 0.05 = 0.5")
  (wrong-if "0.005" "That moves the 5 to the right. 10 times moves it one place left: from hundredths to tenths.")
  (wrong-if "5" "That is 2 places left, 100 times. 10 times is one place: 5 tenths.")
  (hint "0.05 is 5 hundredths.")
  (hint "10 times moves the 5 one place left, to the tenths."))
```

---

## A tenth of a one

Now go right. Move a 3 from the ones place to the tenths place. It is
worth 0.3, which is 1/10 of 3.

$$ 0.3 = (1/10) * 3 $$

Cut 3 wholes into 10 equal parts. Each part is 3 tenths.

```check
(text
  (ask "What is 1/10 of 8? Type a decimal.")
  (accept "0.8") (accept ".8") (accept "0.80") (accept ".80")
  (true "(1/10) * 8 = 0.8")
  (wrong-if "80" "80 is 10 times 8. 1/10 is smaller: the 8 moves one place right, to the tenths.")
  (wrong-if "0.08" "That moves the 8 two places right. 1/10 is one place: 8 tenths.")
  (hint "The 8 moves one place to the right.")
  (hint "From the ones place to the tenths place."))
```

---

## The same rule everywhere

The rule does not stop at the decimal point. In any number:

- one place left is 10 times as much;
- one place right is 1/10 as much.

In 0.44, the first 4 is worth 0.4 and the second is worth 0.04. The
first is worth 10 times the second.

```check
(choice
  (ask "In 2.22, what is the 2 in the tenths place worth, compared with the 2 in the ones place?")
  (right "1/10 as much" (true "0.2 = (1/10) * 2"))
  (wrong "10 times as much" (false "0.2 = 10 * 2")
    "The tenths place is to the right of the ones. One place right is worth 1/10 as much: 0.2 is 1/10 of 2.")
  (wrong "1/100 as much" (false "0.2 = (1/100) * 2")
    "The ones and tenths places are next to each other, 1 place apart. That is 1/10, not 1/100.")
  (hint "What is each 2 worth?")
  (hint "2 and 0.2."))
```

---

## Worked example

```example
(example
  (problem "In 5.55, compare the 5 in the ones place with the 5 in the hundredths place.")
  (step "The first 5 is worth 5. The last 5 is worth 0.05.")
  (step "They are 2 places apart: 10 times, then 10 times again.")
  (answer "The 5 in the ones place is worth 100 times the 5 in the hundredths place."))
```

```example
(example
  (problem "What is 1/10 of 0.6?")
  (step "0.6 is 6 tenths.")
  (step "1/10 moves the 6 one place right, to the hundredths.")
  (step (text (ask "So what is 1/10 of 0.6?") (accept "0.06") (accept ".06") (true "(1/10) * 0.6 = 0.06")
    (wrong-if "6" "That moves the 6 to the left. 1/10 moves it right: 6 hundredths.")))
  (answer "1/10 of 0.6 is 0.06."))
```

---

## Practice

```check
(text
  (ask "Fill in the missing decimal: 0.7 = 10 × ?")
  (accept "0.07") (accept ".07") (accept "0.070") (accept ".070")
  (true "10 * 0.07 = 0.7")
  (wrong-if "7" "10 × 7 is 70. You need a number that is 1/10 of 0.7: one place to the right.")
  (wrong-if "0.007" "10 × 0.007 is only 0.07. Move the 7 just one place right: 0.07.")
  (hint "0.7 is 7 tenths. What is one place to the right of tenths?"))
```

```check
(text
  (ask "What is 10 × 0.4? Type the answer.")
  (accept "4") (accept "4.0") (accept "4.00")
  (true "10 * 0.4 = 4")
  (wrong-if "0.04" "That is 1/10 of 0.4. 10 times moves the 4 one place left: to the ones.")
  (wrong-if "0.40" "0.40 is the same as 0.4. Writing a 0 at the end does not multiply. Move the 4 one place left.")
  (hint "10 tenths make 1 one."))
```

---

```check
(choice
  (ask "Which is true?")
  (right "0.09 is 1/10 of 0.9" (true "0.09 = (1/10) * 0.9"))
  (wrong "0.09 is 10 times 0.9" (false "0.09 = 10 * 0.9")
    "0.09 is 9 hundredths and 0.9 is 9 tenths. Hundredths are smaller, so 0.09 is the smaller one.")
  (wrong "0.09 and 0.9 are the same" (false "0.09 = 0.9")
    "The 9s are in different places. 9 tenths is 10 times 9 hundredths.")
  (hint "Which place is each 9 in?"))
```

```check
(text
  (ask "A digit is worth 0.6. What is the same digit worth one place to the left?")
  (accept "6") (accept "6.0")
  (true "10 * 0.6 = 6")
  (wrong-if "0.06" "That is one place to the right. One place left is 10 times as much: 6.")
  (wrong-if "60" "That is 2 places to the left. One place left of tenths is the ones place.")
  (hint "What place is one step left of the tenths?"))
```

So: on both sides of the decimal point, each place is 10 times the place
to its right.

# Lecture

## Past the decimal point

In the last lesson, a 7 moved along the place value chart. One place to
the left, it was worth 10 times as much. One place to the right, it was
worth one tenth as much.

But that chart stopped at the ones. What about the places after the
decimal point?

The decimal point sits between the ones and the tenths. To its right
come the tenths, then the hundredths. The same rule works there too.
Let us see why.

```figure
(still (m5p1-chart 30 0 2 -2 99 99))
(if (>= (said) 1) (frame 188 30 112 64 'ink 3))
(if (>= (said) 2)
  (begin
    (arrow 188 140 188 100 'ink 1.5)
    (text 188 160 "decimal point" 'centre 'body 'bold)
    (text 160 205 "the same rule on both sides" 'centre 'small)))
```

---

## Hundredths make a tenth

Here is one whole, drawn as a big square. It is cut into 10 columns
and 10 rows.

One column is 1 of 10 equal parts. So it is one tenth, written 0.1.

One small square is 1 of 100 equal parts. It is one hundredth,
written 0.01.

Now count the small squares in one column. There are 10. So 10
hundredths make 1 tenth, just as 10 ones make 1 ten.

```figure
(define n (cond ((= (said) 1) 10) ((= (said) 2) 1) ((= (said) 3) 10) (else 0)))
(m5p1-hund 30 30 16 n 'warm)
(text 110 212 "1 whole" 'centre 'body)
(if (= (said) 1)
  (begin
    (text 250 100 "1 column" 'centre 'body)
    (text 250 126 "0.1" 'centre 'big 'bold)))
(if (= (said) 2)
  (begin
    (text 250 100 "1 small square" 'centre 'small)
    (text 250 126 "0.01" 'centre 'big 'bold)))
(if (= (said) 3)
  (begin
    (text 250 100 "10 hundredths" 'centre 'small)
    (text 250 126 "= 1 tenth" 'centre 'body 'bold)))
```

---

## Ten times 3 hundredths

Now shade just 3 small squares. That is 3 hundredths, or 0.03.

What is 10 times as much? Take 10 groups of 3 small squares. That
makes 30 small squares.

Look where they go. They fill exactly 3 columns. And 3 columns are 3
tenths, or 0.3.

So 10 times 0.03 is 0.3. Ten times as much moved the 3 from the
hundredths to the tenths.

```figure
(still
  (m5p1-hund 25 30 12 3 'warm)
  (text 85 172 "0.03" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (m5p1-hund 175 30 12 30 'warm)
    (text 160 94 "× 10" 'centre 'small 'bold)))
(if (= (said) 1) (text 235 172 "30 hundredths" 'centre 'small))
(if (>= (said) 2) (text 235 172 "0.3" 'centre 'big 'bold))
(if (>= (said) 3) (text 160 205 "10 × 0.03 = 0.3" 'centre 'big 'bold))
```

---

## On the chart

Now see the same thing on the chart. In 0.03, the 3 sits in the
hundredths place.

Multiply by 10, and the 3 moves one place to the left. It lands in the
tenths. Now the number is 0.3.

The decimal point did not move. It still sits between the ones and the
tenths. Only the digit moved.

```figure
(still (m5p1-chart 30 0 2 -2 99 99))
(define k (if (>= (said) 1) -1 -2))
(label 160 84 "0" 'big 'bold)
(if (= k -2) (label 216 84 "0" 'big 'bold))
(label (m5p1-cx k 2 -2) 84 "3" 'big 'bold)
(text 160 135 (if (>= (said) 1) "the 3 is worth 0.3" "the 3 is worth 0.03") 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (arrow 268 108 220 108 'ink 1.5)
    (text 160 172 "0.3 = 10 × 0.03" 'centre 'big 'bold)))
(if (>= (said) 2)
  (begin
    (frame 178 68 20 20 'ink 2)
    (text 160 205 "the decimal point stays" 'centre 'small)))
```

---

## One tenth of 3

Now go the other way. Put a 3 in the ones place. It is worth 3.

Move it one place to the right, into the tenths. Now it is worth 0.3.
That is one tenth of 3.

Why? Picture a strip that is 3 wholes long. Cut it into 10 equal
parts.

Each part is 3 tenths, or 0.3. Look at the first part. It ends at 0.3
on the number line.

```figure
(if (< (said) 2)
  (begin
    (m5p1-chart 30 0 2 -2 99 99)
    (if (= (said) 0)
      (begin
        (label 160 84 "3" 'big 'bold)
        (text 160 140 "the 3 is worth 3" 'centre 'body 'bold))
      (begin
        (label 160 84 "0" 'big 'bold)
        (label 216 84 "3" 'big 'bold)
        (arrow 164 108 212 108 'ink 1.5)
        (text 160 140 "the 3 is worth 0.3" 'centre 'body 'bold)
        (text 160 180 "0.3 is 1/10 of 3" 'centre 'big 'bold))))
  (begin
    (m5p2-tape 30 70 260 30 10 (if (>= (said) 3) "0.3" "") "3")
    (line 30 150 290 150 'ink 1.5)
    (for-range 0 4
      (lambda (i)
        (line (+ 30 (* i (/ 260 3))) 143 (+ 30 (* i (/ 260 3))) 157 'ink 1.5)
        (text (+ 30 (* i (/ 260 3))) 176 (fmt i 0) 'centre 'body)))
    (if (>= (said) 3)
      (begin
        (frame 30 70 26 30 'ink 3.5)
        (line 56 100 56 150 'ink 1)
        (text 56 200 "0.3" 'centre 'body 'bold)))))
```

---

## The same rule everywhere

So the rule does not stop at the decimal point. One place left is 10
times as much. One place right is one tenth as much.

Look at 0.44. The first 4 is in the tenths place. It is worth 0.4.

The second 4 is in the hundredths place. It is worth 0.04.

It is the same digit, one place apart. So the first 4 is worth 10 times
the second.

```figure
(still
  (m5p1-chart 30 0.44 2 -2 -2 99)
  (text 160 185 "one place left: 10 times as much" 'centre 'small)
  (text 160 205 "one place right: 1/10 as much" 'centre 'small))
(if (>= (said) 1)
  (begin
    (frame 188 30 56 64 'ink 3)
    (text 216 114 "0.4" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (frame 244 30 56 64 'ink 3)
    (text 272 114 "0.04" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 152 "0.4 = 10 × 0.04" 'centre 'big 'bold))
```

---

## Two places apart

What about digits two places apart? Look at 5.55.

The first 5 is in the ones place, so it is worth 5. The last 5 is in
the hundredths place, so it is worth 0.05.

From hundredths to tenths is 10 times. From tenths to ones is 10 times
again. And 10 times 10 is 100.

So the first 5 is worth 100 times the last 5. The other way round, the
last 5 is one hundredth of the first.

```figure
(still (m5p1-chart 30 5.55 2 -2 -2 99))
(if (>= (said) 1)
  (begin
    (frame 132 30 56 64 'ink 3)
    (frame 244 30 56 64 'ink 3)
    (text 160 114 "5" 'centre 'body 'bold)
    (text 272 114 "0.05" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (arrow 266 132 222 132 'ink 1.5)
    (arrow 210 132 166 132 'ink 1.5)
    (text 244 152 "× 10" 'centre 'small)
    (text 188 152 "× 10" 'centre 'small)))
(if (>= (said) 3) (text 160 195 "5 = 100 × 0.05" 'centre 'big 'bold))
```

---

## A common slip

Some people learn a shortcut for whole numbers. To multiply by 10, put
a 0 on the end. So 4 becomes 40.

Try that with 0.4, and you get 0.40. But 0.40 is still 4 tenths. The 4
has not moved at all.

Here is the safe way. Ask where the digit goes. Ten times moves it one
place left, from the tenths to the ones. So 10 times 0.4 is 4.

Another slip is moving the wrong way. Bigger is to the left. So 10
times 0.05 is 0.5, not 0.005.

```figure
(still
  (text 160 36 "whole numbers:" 'centre 'small)
  (text 160 60 "10 × 4 = 40" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 96 "10 × 0.4 = 0.40 ?" 'centre 'big)
    (text 160 118 "0.40 is still 4 tenths" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (line 75 89 245 89 'ink 2)
    (text 160 152 "10 × 0.4 = 4" 'centre 'big 'bold)
    (text 160 172 "the 4 moves to the ones" 'centre 'small)))
(if (>= (said) 3) (text 160 205 "10 × 0.05 = 0.5" 'centre 'big 'bold))
```

---

## An example, slowly

What is one tenth of 0.6?

First, read it by its place. The 6 is in the tenths, so 0.6 is 6
tenths.

One tenth moves the 6 one place to the right. It goes from the tenths
to the hundredths.

So one tenth of 0.6 is 0.06. That is 6 hundredths.

Check it the other way. Ten times 0.06 moves the 6 back to the tenths.
That gives 0.6 again.

```figure
(still (m5p1-chart 30 0 2 -2 99 99))
(label 160 84 "0" 'big 'bold)
(if (>= (said) 2)
  (begin
    (label 216 84 "0" 'big 'bold)
    (label 272 84 "6" 'big 'bold)
    (arrow 220 108 268 108 'ink 1.5))
  (label 216 84 "6" 'big 'bold))
(text 160 140 (if (>= (said) 3) "1/10 of 0.6 = 0.06" "1/10 of 0.6 = ?") 'centre 'big 'bold)
(if (>= (said) 1)
  (text 160 172 (if (>= (said) 3) "0.06 is 6 hundredths" "0.6 is 6 tenths") 'centre 'body))
(if (>= (said) 4) (text 160 205 "check: 10 × 0.06 = 0.6" 'centre 'body 'bold))
```

---

## Dimes and cents

A dime is one tenth of a dollar. A cent is one hundredth of a dollar.

It takes 10 cents to make a dime, and 10 dimes to make a dollar. It is
ten for one, on both sides.

So 3 cents is 0.03 of a dollar. And 3 dimes are 0.3 of a dollar: 10
times as much.

On both sides of the decimal point, each place is worth 10 times the
place to its right. Next, you will try it yourself.

```figure
(still
  (frame 30 40 60 40 'ink 1.5)
  (frame 130 40 60 40 'ink 1.5)
  (frame 230 40 60 40 'ink 1.5)
  (text 60 65 "dollar" 'centre 'small 'bold)
  (text 160 65 "dime" 'centre 'small 'bold)
  (text 260 65 "cent" 'centre 'small 'bold)
  (text 60 105 "1" 'centre 'body)
  (text 160 105 "0.1" 'centre 'body)
  (text 260 105 "0.01" 'centre 'body))
(if (>= (said) 1)
  (begin
    (arrow 226 52 194 52 'ink 1.5)
    (arrow 126 52 94 52 'ink 1.5)
    (text 210 76 "× 10" 'centre 'small)
    (text 110 76 "× 10" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 145 "3 cents = 0.03 of a dollar" 'centre 'small)
    (text 160 167 "3 dimes = 0.3 of a dollar" 'centre 'small)))
(if (>= (said) 3) (text 160 205 "10 times the place to its right" 'centre 'small 'bold))
```
