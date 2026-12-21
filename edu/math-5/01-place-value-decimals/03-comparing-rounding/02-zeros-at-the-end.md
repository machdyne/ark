# Zeros at the end

```lesson
(objective "Explain why 0.4 = 0.40 = 0.400, and use it to compare decimals with different numbers of places, such as 0.4 > 0.375.")
(standards "5.NBT.A.3b")
(minutes 20)
```

You can explain why 0.4 = 0.40 = 0.400, and use it to compare.

4 tenths is the same amount as 40 hundredths. In a 10 by 10 square,
4 columns are 40 small squares.

40 hundredths is the same as 400 thousandths, since each hundredth is
10 thousandths.

$$ 0.4 = 0.40 = 0.400 $$

```figure
(m5p1-hund 20 20 13 40 'warm)
(frac-bar-at 175 20 130 130 10 4 'warm)
(label 85 175 "40 hundredths" 'small)
(label 240 175 "4 tenths" 'small)
(label 160 205 "0.40 = 0.4" 'big 'bold)
```

```check
(choice
  (ask "Which is equal to 0.7?")
  (right "0.700" (true "0.7 = 0.700"))
  (wrong "0.07" (false "0.7 = 0.07")
    "A 0 between the decimal point and the 7 moves the 7 to the hundredths. 0.07 is 7 hundredths.")
  (wrong "0.007" (false "0.7 = 0.007")
    "Zeros before the 7 move it right. Zeros after the 7 do not: 0.700.")
  (hint "Which number still has the 7 in the tenths place?"))
```

---

## Same number of places

To compare decimals with different numbers of places, write zeros at
the end until they have the same number of places.

0.4 and 0.375: write 0.4 as 0.400. Now compare 400 thousandths and 375
thousandths.

$$ 0.400 > 0.375 $$

```figure
(m5p1-nl 20 300 110 0.3 0.5 0.01 0.1 1)
(nl-mark 0.375 'cool "0.375")
(nl-mark 0.4 'warm)
(label 160 150 "0.4 is to the right of 0.375" 'small)
```

```check
(choice
  (ask "Which is greater: 0.6 or 0.58?")
  (right "0.6" (true "0.6 > 0.58"))
  (wrong "0.58" (false "0.58 > 0.6")
    "58 is more than 6, but 0.6 = 0.60, which is 60 hundredths. 60 > 58.")
  (wrong "They are equal" (false "0.6 = 0.58")
    "Write 0.6 as 0.60. 60 hundredths and 58 hundredths are not equal.")
  (hint "Write 0.6 with 2 places."))
```

---

## Zeros in the middle are different

A zero at the end changes nothing. A zero between the decimal point and
a digit moves that digit: 0.5 and 0.05 are not equal.

```check
(choice
  (ask "Which pair is equal?")
  (right "3.2 and 3.200" (true "3.2 = 3.200"))
  (wrong "3.2 and 3.02" (false "3.2 = 3.02")
    "In 3.02 the 0 holds the tenths place, so the 2 is in the hundredths.")
  (wrong "3.2 and 3.002" (false "3.2 = 3.002")
    "In 3.002 the 2 is in the thousandths. Zeros before a digit move it.")
  (hint "Where is the 2 in each number?"))
```

---

## Worked example

```example
(example
  (problem "Compare 1.5 and 1.498.")
  (step "Write 1.5 as 1.500.")
  (step "500 thousandths and 498 thousandths: 500 > 498.")
  (answer "1.5 > 1.498"))
```

```example
(example
  (problem "Compare 0.09 and 0.1.")
  (step "Write both with 2 places: 0.09 and 0.10.")
  (step (choice (ask "9 hundredths and 10 hundredths. So ...")
    (right "0.09 < 0.1" (true "0.09 < 0.1"))
    (wrong "0.09 > 0.1" "9 looks bigger than 1, but 0.1 = 0.10, which is 10 hundredths.")))
  (answer "0.09 < 0.1"))
```

---

## Practice

```check
(choice
  (ask "Which sign makes this true? 0.25 ? 0.250")
  (right "=" (true "0.25 = 0.250"))
  (wrong "<" (false "0.25 < 0.250")
    "250 looks bigger than 25, but the extra 0 is at the end. It changes nothing.")
  (wrong ">" (false "0.25 > 0.250")
    "Both are 25 hundredths. A zero at the end does not make a number smaller.")
  (hint "Write 0.25 with 3 places."))
```

```check
(choice
  (ask "Which is greater: 2.8 or 2.799?")
  (right "2.8" (true "2.8 > 2.799"))
  (wrong "2.799" (false "2.799 > 2.8")
    "2.8 = 2.800. 800 thousandths > 799 thousandths.")
  (wrong "They are equal" (false "2.8 = 2.799")
    "They are very close, but 2.799 is 1 thousandth less than 2.8.")
  (hint "Write 2.8 with 3 places."))
```

---

```check
(text
  (ask "Write 0.9 with 3 places after the decimal point.")
  (accept "0.900") (accept ".900")
  (true "0.9 = 0.900")
  (wrong-if "0.009" "That moves the 9 to the thousandths. Write the zeros after the 9: 0.900.")
  (wrong-if "0.090" "That moves the 9 to the hundredths. The 9 must stay in the tenths.")
  (hint "Keep the 9 in the tenths place."))
```

```check
(choice
  (ask "Which is less: 0.3 or 0.299?")
  (right "0.299" (true "0.299 < 0.3"))
  (wrong "0.3" (false "0.3 < 0.299")
    "0.3 has fewer digits, but 0.3 = 0.300, and 300 thousandths is more than 299.")
  (wrong "They are equal" (false "0.3 = 0.299")
    "0.300 and 0.299 are 1 thousandth apart.")
  (hint "Write 0.3 as 0.300."))
```

So: zeros at the end of a decimal do not change it, so you can write
them to compare place by place.

# Lecture

## Is 0.40 bigger?

Lina writes 0.4. Oskar writes 0.40.

Oskar says his number is bigger. After all, 40 is bigger than 4.

Is he right? No. A zero at the end of a decimal changes nothing. Now
you will see why.

```figure
(still
  (text 100 60 "Lina" 'centre 'body)
  (text 220 60 "Oskar" 'centre 'body)
  (text 100 100 "0.4" 'centre 'big 'bold)
  (text 220 100 "0.40" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 150 "40 > 4, so 0.40 > 0.4 ?" 'centre 'body))
(if (>= (said) 2) (text 160 195 "why do end zeros change nothing?" 'centre 'small 'bold))
```

---

## Tenths into hundredths

Start with 0.4 on a 10 by 10 square. That is 4 tenths: 4 columns
shaded.

Each column holds 10 small squares. Each small square is a hundredth.

So 4 columns hold 4 times 10, or 40 small squares. That is 40
hundredths, written 0.40.

The shading did not change at all. Only the way you count it changed.

```figure
(still (m5p1-hund 30 40 14 40 'warm))
(text 245 80 "4 tenths" 'centre 'body)
(text 245 106 "0.4" 'centre 'big 'bold)
(if (= (said) 1) (frame 30 40 14 140 'ink 3))
(if (>= (said) 2)
  (begin
    (text 245 140 "40 hundredths" 'centre 'small)
    (text 245 166 "0.40" 'centre 'big 'bold)))
(if (>= (said) 3) (text 160 210 "the same amount" 'centre 'body 'bold))
```

---

## One amount, three names

Here is the same idea on strips of the same length. The top strip is
cut into tenths. 4 of them are shaded: 0.4.

The middle strip is cut into hundredths. 40 of them are shaded: 0.40.
The shading ends at the same spot.

Now cut each hundredth into 10 again. That is too many cuts to draw.
But 40 hundredths become 400 thousandths: 0.400.

Three names, one amount: $0.4 = 0.40 = 0.400$.

```say
(say "Three names, one amount: 4 tenths equals 40 hundredths equals 400 thousandths.")
```

```figure
(still
  (m5p3-thin 30 45 260 24 10 4 'warm)
  (text 30 38 "4 tenths: 0.4" 'left 'small))
(if (>= (said) 1)
  (begin
    (m5p3-thin 30 100 260 24 100 40 'warm)
    (text 30 93 "40 hundredths: 0.40" 'left 'small)
    (line 134 30 134 185 'cool 1)))
(if (>= (said) 2)
  (begin
    (rect 30 155 104 24 'warm)
    (frame 30 155 260 24 'ink 1.5)
    (text 30 148 "400 thousandths: 0.400" 'left 'small)))
(if (>= (said) 3) (math 160 212 "0.4 = 0.40 = 0.400" 20))
```

---

## Why nothing moves

Now look at the chart. In 0.4, the 4 is in the tenths place.

Write a 0 after it. The 4 is still in the tenths. The new 0 just says
there are no hundredths.

Write another 0. Still 4 tenths, and now no thousandths either. Adding
nothing adds nothing.

Whole numbers are different. In 40, the 0 sits in the ones place, and
it pushes the 4 into the tens. After the decimal point, nothing gets
pushed.

```figure
(still (m5p1-chart 30 0 0 -3 99 99))
(label 76 84 "0" 'big 'bold)
(label 132 84 "4" 'big 'bold)
(if (= (said) 0) (frame 104 30 56 64 'ink 3))
(if (>= (said) 1)
  (begin
    (label 188 84 "0" 'big 'bold)
    (text 160 130 "the 4 stays in the tenths" 'centre 'body 'bold)
    (text 160 158 "+ 0 hundredths" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (label 244 84 "0" 'big 'bold)
    (text 160 182 "+ 0 thousandths" 'centre 'body)))
(if (>= (said) 3) (text 160 210 "whole numbers: 4 and 40 differ" 'centre 'small))
```

---

## Zeros in the middle

A zero in the middle is a different story. Compare 0.5 and 0.05.

In 0.5, the 5 is in the tenths. In 0.05, a 0 sits between the decimal
point and the 5.

That 0 holds the tenths place. It pushes the 5 one place right, into
the hundredths.

So 0.05 is only 5 hundredths, and 0.5 is 10 times as much.

```figure
(still
  (m5p1-chart 30 0.5 0 -3 -1 99)
  (m5p1-chart 110 0.05 0 -3 -2 99))
(if (>= (said) 1)
  (begin
    (frame 104 30 56 64 'ink 3)
    (frame 160 110 56 64 'ink 3)))
(if (>= (said) 2)
  (begin
    (frame 104 110 56 64 'ink 2)
    (text 160 192 "the 0 holds the tenths" 'centre 'small)))
(if (>= (said) 3) (text 160 215 "0.5 = 10 × 0.05" 'centre 'big 'bold))
```

---

## Comparing with zeros

Now put this to work. Which is greater, 0.4 or 0.375?

The first has one place after the decimal point. The second has three.
So write 0.4 as 0.400.

Now both are in thousandths: 400 thousandths and 375 thousandths. And
400 is more than 375.

So 0.4 is greater than 0.375, even though 375 looks bigger than 4.

```figure
(still
  (m5p1-chart 30 0.4 0 -3 -1 99)
  (m5p1-chart 110 0.375 0 -3 -3 99))
(if (>= (said) 1)
  (begin
    (label 188 84 "0" 'big 'bold)
    (label 244 84 "0" 'big 'bold)))
(if (>= (said) 2) (text 160 192 "400 thousandths > 375 thousandths" 'centre 'small))
(if (>= (said) 3) (text 160 215 "0.4 > 0.375" 'centre 'big 'bold))
```

---

## On a number line

A number line shows the same thing. This one runs from 0.3 to 0.5, in
hundredths.

Here is 0.375. It sits between 0.3 and 0.4, a little closer to 0.4.

And here is 0.4, further to the right. On a number line, further right
means greater.

The gap between them is 25 thousandths. It is small, but it is there.

```figure
(m5p1-nl 30 290 130 0.3 0.5 0.01 0.1 1)
(if (>= (said) 1)
  (begin
    (nl-mark 0.375 'cool)
    (text (nl-x 0.375) 114 "0.375" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (nl-mark 0.4 'warm)
    (text 160 190 "further right: greater" 'centre 'body 'bold)))
(if (>= (said) 3)
  (begin
    (line (nl-x 0.375) 90 (nl-x 0.4) 90 'ink 1)
    (line (nl-x 0.375) 85 (nl-x 0.375) 95 'ink 1)
    (line (nl-x 0.4) 85 (nl-x 0.4) 95 'ink 1)
    (text 160 78 "0.025" 'centre 'small)))
```

---

## A common slip

Which is greater, 0.6 or 0.58? Many people say 0.58, because 58 is
more than 6.

But write 0.6 as 0.60. Now it is 60 hundredths against 58 hundredths.
So 0.6 is greater.

The same trap hides in 0.09 and 0.1. The 9 looks bigger than the 1.

But 0.1 is the same as 0.10, which is 10 hundredths. That beats 9
hundredths. So 0.09 is less than 0.1.

```figure
(text 160 50 "0.6 or 0.58 ?" 'centre 'big)
(if (>= (said) 1)
  (begin
    (text 160 85 "0.60 > 0.58" 'centre 'big 'bold)
    (text 160 105 "60 hundredths > 58 hundredths" 'centre 'small)))
(if (>= (said) 2) (text 160 145 "0.09 or 0.1 ?" 'centre 'big))
(if (>= (said) 3)
  (begin
    (text 160 180 "0.09 < 0.10" 'centre 'big 'bold)
    (text 160 200 "9 hundredths < 10 hundredths" 'centre 'small)))
```

---

## An example, slowly

Let us compare 1.5 and 1.498.

Line them up by the decimal points. Both have 1 one. But 1.5 has one
place after the decimal point, and 1.498 has three.

So write 1.5 as 1.500. The two zeros change nothing.

Now read the parts after the decimal point as thousandths. That gives
500 thousandths and 498 thousandths.

And 500 is more than 498. So 1.5 is greater than 1.498.

```figure
(still
  (m5p1-chart 30 1.5 0 -3 -1 99)
  (m5p1-chart 110 1.498 0 -3 -3 99))
(if (= (said) 1)
  (begin
    (frame 48 30 56 64 'ink 3)
    (frame 48 110 56 64 'ink 3)))
(if (>= (said) 2)
  (begin
    (label 188 84 "0" 'big 'bold)
    (label 244 84 "0" 'big 'bold)))
(if (>= (said) 3) (text 160 192 "500 thousandths and 498 thousandths" 'centre 'small))
(if (>= (said) 4) (text 160 215 "1.5 > 1.498" 'centre 'big 'bold))
```

---

## Price tags

You see end zeros on price tags. A juice might cost 1.50 dollars.

That is the same as 1.5 dollars, since 5 dimes are 50 cents. Shops
write two places so that every price shows the cents.

So zeros at the end of a decimal change nothing. You can write them to
compare place by place. Next, you will try it yourself.

```figure
(still
  (frame 80 40 160 60 'ink 2)
  (text 160 78 "1.50 dollars" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 135 "= 1.5 dollars" 'centre 'body)
    (text 160 158 "5 dimes = 50 cents" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "zeros at the end change nothing" 'centre 'small 'bold))
```
