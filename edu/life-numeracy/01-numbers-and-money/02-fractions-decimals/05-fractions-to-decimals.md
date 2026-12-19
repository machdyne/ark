# Fractions to decimals

```lesson
(objective "Change a fraction to a decimal by dividing, and compare decimals.")
(minutes 20)
```

A fraction is a division waiting to be done: divide the top by the
bottom and you have its decimal.

$3/4$ is 3 divided by 4. On a calculator, 3 ÷ 4 = 0.75. So $3/4$ is
0.75, which is 75 hundredths.

$$ 3/4 = 3 ÷ 4 = 0.75 $$

```check
(number
  (ask "Change" (math "1/2") "to a decimal.")
  (answer 0.5) (from "1 / 2")
  (wrong-if 1.2 "1/2 is not 1 and 2 written with a point. It is 1 divided by 2, which is 5 tenths: 0.5.")
  (wrong-if 2 "Divide the top by the bottom, 1 ÷ 2, not the bottom by the top.")
  (hint "Divide 1 by 2."))
```

---

## Fractions worth knowing

These come up so often that it helps to know them by heart.

| fraction | decimal |
|---|---|
| 1/2 | 0.5 |
| 1/4 | 0.25 |
| 3/4 | 0.75 |
| 1/5 | 0.2 |
| 1/10 | 0.1 |

Tenths and hundredths change at once: $7/10$ is 0.7, and $23/100$ is
0.23.

```check
(number
  (ask "Write" (math "9/100") "as a decimal.")
  (answer 0.09) (from "9 / 100")
  (wrong-if 0.9 "0.9 is 9 tenths. 9 hundredths needs the 9 in the second place after the point: 0.09.")
  (hint "Hundredths are the second place after the point."))
```

---

## When the digits go on

Some fractions never come out exactly. $1/3$ is 0.333..., with the 3s
going on for ever; a calculator shows as many as it has room for. For everyday use,
round it: to two places, $1/3$ is about 0.33.

To round a decimal, use the same rule as for whole numbers: look at
the next digit; 5 or more rounds up.

```try
(try (app "calc")
  (task "Press Open calc (or open calc from the dock's Desk group). Type 2 / 3 and press Enter. Then come back to the lesson.")
  (check (number (ask "Round the answer to two places after the point.") (answer 0.67) (from "2 / 3") (within 0.005))))
```

```check
(number
  (ask "Change" (math "5/8") "to a decimal. Give the exact answer.")
  (answer 0.625) (from "5 / 8")
  (wrong-if 1.6 "That is 8 ÷ 5. Divide the top by the bottom: 5 ÷ 8.")
  (wrong-if 0.58 "5/8 is not 5 and 8 after a point. Work out 5 ÷ 8.")
  (hint "Work out 5 ÷ 8 on paper or the calculator."))
```

---

## Comparing fractions as decimals

Two fractions with different bottoms are easy to compare as decimals.

```example
(example
  (problem "Which is more: 3/5 or 5/8?")
  (step "3/5 = 3 ÷ 5 = 0.6.")
  (step "5/8 = 5 ÷ 8 = 0.625.")
  (step "0.625 is more than 0.600.")
  (answer "5/8 is a little more."))
```

```example
(example
  (problem "Which is more: 2/5 or 3/8?")
  (step "2/5 = 2 ÷ 5 = 0.4. 3/8 = 3 ÷ 8 = 0.375.")
  (step (choice (ask "Which is more?") (right "2/5" (true "2/5 > 3/8"))
    (wrong "3/8" (false "3/8 > 2/5") "0.375 has more digits, but compare the tenths: 4 tenths against 3 tenths. 0.4 is more.")))
  (answer "2/5 is more."))
```

---

## Practice

```check
(number
  (ask "Write" (math "3/10") "as a decimal.")
  (answer 0.3) (from "3 / 10")
  (wrong-if 0.03 "0.03 is 3 hundredths. 3 tenths has the 3 in the first place after the point.")
  (wrong-if 3.1 "3/10 is 3 divided by 10, less than one: 0.3.")
  (hint "Tenths are the first place after the point."))
```

```check
(choice
  (ask "A survey: 7 of 20 people walk to work. As a decimal, what part is that?")
  (right "0.35" (true "7/20 = 0.35"))
  (wrong "0.7" (false "7/20 = 0.7") "0.7 would be 7 out of 10. Out of 20, each person is half as much: 7 ÷ 20 = 0.35.")
  (wrong "2.86" "That is 20 ÷ 7. The part is 7 out of 20, so divide 7 by 20.")
  (hint "Divide 7 by 20."))
```

```check
(number
  (ask "Change" (math "1/6") "to a decimal, rounded to two places after the point.")
  (answer 0.17) (from "1 / 6") (within 0.005)
  (wrong-if 0.16 "1 ÷ 6 = 0.1666..., and the third digit is 6, which is 5 or more. So round up to 0.17.")
  (wrong-if 6 "Divide the top by the bottom: 1 ÷ 6, not 6 ÷ 1.")
  (hint "1 ÷ 6 = 0.1666... Look at the third digit."))
```

To change a fraction to a decimal, divide the top by the bottom, and
round when the digits go on.

# Lecture

## A division waiting to be done

A fraction is a division waiting to be done. Three quarters means 3
divided by 4.

Do the division, and you have the fraction as a decimal. On a
calculator, 3 divided by 4 is 0.75.

So three quarters and 0.75 are the same amount: 75 hundredths.

```figure
(still (text 160 64 "3/4" 'centre 'big 'bold))
(if (>= (said) 0) (text 160 100 "3 divided by 4" 'centre 'body))
(if (>= (said) 1) (text 160 140 "3 / 4 = 0.75" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 184 "75 hundredths" 'centre 'small))
```

---

## Why dividing works

Think of 3 dollars shared fairly among 4 people. Each person's share
is 3 divided by 4.

Cut each dollar into quarters. Each person gets one quarter of every
dollar. That is three quarters of a dollar.

And three quarters of a dollar is 75 cents, or 0.75 dollars. The
division and the fraction give the same share.

```figure
(still
  (frac-bar-at 40 50 160 30 4 0 'warm)
  (frac-bar-at 40 90 160 30 4 0 'warm)
  (frac-bar-at 40 130 160 30 4 0 'warm)
  (text 214 70 "1 dollar" 'left 'small)
  (text 214 110 "1 dollar" 'left 'small)
  (text 214 150 "1 dollar" 'left 'small))
(if (>= (said) 1)
  (begin
    (frac-bar-at 40 50 160 30 4 1 'warm)
    (frac-bar-at 40 90 160 30 4 1 'warm)
    (frac-bar-at 40 130 160 30 4 1 'warm)
    (text 160 188 "one share: 3 quarters" 'centre 'small)))
(if (>= (said) 2) (text 160 210 "= 75 cents = 0.75" 'centre 'body 'bold))
```

---

## Top divided by bottom

Always divide the top by the bottom. One half is 1 divided by 2, which
is 0.5: five tenths.

Two slips are common. One is to write the top and bottom with a point
between them, as 1.2. That is more than one, and a half is less than
one.

The other is to divide the wrong way: 2 divided by 1 is 2. When the top
is smaller than the bottom, the answer must be less than one. That is
a quick check.

```figure
(still (text 160 56 "1/2 = 1 / 2 = 0.5" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 100 110 "1.2" 'centre 'big)
    (line 82 104 118 104 'bad 2)))
(if (>= (said) 2)
  (begin
    (text 220 110 "2" 'centre 'big)
    (line 208 104 232 104 'bad 2)
    (text 160 170 "top smaller than bottom:" 'centre 'small)
    (text 160 190 "less than one" 'centre 'small 'bold)))
```

---

## Ones worth knowing

Some fractions come up so often that it pays to know them by heart.

One half is 0.5. One quarter is 0.25, and three quarters is 0.75.
Think of coins: a quarter of a dollar is 25 cents.

One fifth is 0.2, and one tenth is 0.1.

```figure
(still
  (text 110 50 "fraction" 'centre 'small 'bold)
  (text 210 50 "decimal" 'centre 'small 'bold)
  (line 60 58 260 58 'ink 1))
(if (>= (said) 1)
  (begin
    (text 110 84 "1/2" 'centre 'body)
    (text 210 84 "0.5" 'centre 'body)
    (text 110 110 "1/4" 'centre 'body)
    (text 210 110 "0.25" 'centre 'body)
    (text 110 136 "3/4" 'centre 'body)
    (text 210 136 "0.75" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (text 110 162 "1/5" 'centre 'body)
    (text 210 162 "0.2" 'centre 'body)
    (text 110 188 "1/10" 'centre 'body)
    (text 210 188 "0.1" 'centre 'body)))
```

---

## Tenths and hundredths at once

Tenths and hundredths need no division at all. Seven tenths is 0.7:
the 7 goes in the tenths place.

Twenty-three hundredths is 0.23. It fills two places after the point.

Nine hundredths needs care. The 9 must go in the second place, so the
tenths place gets a zero: 0.09. Written 0.9, it would be nine tenths,
ten times as much.

```figure
(still
  (text 160 50 "tenths: one place" 'centre 'small)
  (text 160 76 "7/10 = 0.7" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 112 "hundredths: two places" 'centre 'small)
    (text 160 138 "23/100 = 0.23" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 178 "9/100 = 0.09" 'centre 'body 'bold)
    (text 160 200 "not 0.9" 'centre 'small)))
```

---

## When the digits go on

Some fractions never come out exactly. One third is 1 divided by 3,
and that is 0.3333, with the threes going on for ever.

A calculator shows as many threes as it has room for. For everyday
use, you round. To two places after the point, one third is
about 0.33.

Rounding a decimal uses the same rule as for whole numbers: look at
the next digit, and 5 or more rounds up. Two thirds is 0.6666, and so
on. The third digit is 6, so it rounds up to 0.67.

```figure
(still (text 160 50 "1/3 = 0.3333..." 'centre 'body))
(if (>= (said) 1) (text 160 82 "about 0.33" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 160 130 "2/3 = 0.6666..." 'centre 'body)
    (text 160 156 "third digit 6: round up" 'centre 'small)
    (text 160 186 "about 0.67" 'centre 'body 'bold)))
```

---

## Another that goes on

One sixth is 1 divided by 6. That is 0.1666, with the sixes going on.

To two places, look at the third digit. It is a 6, so round up: 0.17.

It is easy to just cut off the extra digits and write 0.16. But that
is not rounding. The next digit says which way to go.

Some fractions do stop, even if they take a few places. Five eighths
is exactly 0.625.

```figure
(still (text 160 50 "1/6 = 0.1666..." 'centre 'body))
(if (>= (said) 1) (text 160 86 "0.17" 'centre 'big 'bold))
(if (>= (said) 2)
  (begin
    (text 160 124 "0.16" 'centre 'body)
    (line 136 119 184 119 'bad 2)
    (text 160 146 "cut off, not rounded" 'centre 'small)))
(if (>= (said) 3) (text 160 190 "5/8 = 0.625 exactly" 'centre 'body))
```

---

## Comparing fractions

Decimals make fractions easy to compare, even when their bottoms
differ.

Which is more, three fifths or five eighths? Three fifths is 0.6, and
five eighths is 0.625. Write 0.6 as 0.600 to line them up. Five eighths
is a little more.

Which is more, two fifths or three eighths? Two fifths is 0.4, and
three eighths is 0.375. Compare the tenths: 4 beats 3. Two fifths is
more, though 0.375 has more digits.

```figure
(define (dx v) (+ 40 (* 600 (- v 0.3))))
(still
  (line 34 130 286 130 'ink 1.5)
  (for-range 0 5 (lambda (i) (line (+ 40 (* 60 i)) 124 (+ 40 (* 60 i)) 136 'ink 1)))
  (text 40 156 "0.3" 'centre 'small)
  (text 100 156 "0.4" 'centre 'small)
  (text 160 156 "0.5" 'centre 'small)
  (text 220 156 "0.6" 'centre 'small)
  (text 280 156 "0.7" 'centre 'small))
(if (>= (said) 1)
  (begin
    (circle (dx 0.6) 130 4 'cool)
    (circle (dx 0.625) 130 4 'warm)
    (text 214 104 "3/5" 'right 'small)
    (text 242 84 "5/8" 'left 'small)
    (line (dx 0.625) 88 (dx 0.625) 124 'grey 1)))
(if (>= (said) 2)
  (begin
    (circle (dx 0.4) 130 4 'cool)
    (circle (dx 0.375) 130 4 'warm)
    (text 106 104 "2/5" 'left 'small)
    (text 80 84 "3/8" 'right 'small)
    (line (dx 0.375) 88 (dx 0.375) 124 'grey 1)))
```

---

## Out in the world

A survey finds that 7 of 20 people walk to work. As a fraction, that
is seven twentieths. As a decimal, divide 7 by 20: 0.35.

It would be 0.7 if it were 7 out of 10. Out of 20, each person counts
for half as much, so the part is half of 0.7.

Decimals like this are how surveys, reports and calculators share out
a whole. They are also one step from percents, which come next in the
course.

```figure
(still (text 160 50 "7 of 20 walk" 'centre 'body 'bold))
(if (>= (said) 0) (text 160 90 "7 / 20 = 0.35" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 130 "7 of 10 would be 0.7" 'centre 'small)
    (text 160 152 "of 20: half of that" 'centre 'small)))
(if (>= (said) 2) (text 160 196 "0.35" 'centre 'big 'bold))
```

---

## In short

A fraction is the top divided by the bottom. Do the division, and you
have its decimal.

When the digits go on, round: look at the next digit. And to compare
fractions with different bottoms, change them to decimals and line up
the points. Next, the practice.

```figure
(still (text 160 70 "top / bottom" 'centre 'big 'bold))
(if (>= (said) 0) (text 160 110 "3/4 = 0.75" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 156 "goes on? round it" 'centre 'small)
    (text 160 180 "compare? line up the points" 'centre 'small)))
```
