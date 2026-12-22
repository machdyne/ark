# How much in one group?

```lesson
(objective "Divide as \"how much in 1 group\", such as 3/4 of a container holds 2/3 liter, so 1 container holds (2/3) ÷ (3/4) = 8/9 liter, and check by multiplying.")
(standards "6.NS.A.1")
(minutes 25)
```

Dividing can also find how much is in 1 whole group, when you know how much is in part of a group.

Division has two questions. $12 ÷ 3$ can ask "how many 3s fit in 12?" It can also ask "12 shared into 3 equal groups: how much in each?"

Here is the second kind with a fraction. Half of a bag of rice weighs 3 pounds. The whole bag is 2 halves, so it weighs 6 pounds:

$$ 3 ÷ (1/2) = 6 $$

```check
(number
  (ask "1/3 of a jug holds 2 liters. How many liters does the whole jug hold?")
  (answer 6) (unit "liters") (from "2 ÷ (1/3)")
  (wrong-if 0.6666666667 "That is 1/3 of 2 liters. The 2 liters fill only 1/3 of the jug, so the whole jug holds more.")
  (wrong-if 5 "That adds 2 and 3. The jug is 3 thirds, and each third holds 2 liters.")
  (hint "The whole jug is 3 thirds."))
```

---

## First find 1 part

3/4 of a container holds 2/3 liter. How much does the whole container hold?

The 3/4 is 3 equal parts of the container. Those 3 parts hold 2/3 liter, so 1 part holds $(2/3) ÷ 3$:

$$ (2/3) ÷ 3 = 2/9 $$

```figure
(frac-bar-at 40 70 240 40 4 3 'cool)
(path '(40 60 40 52 220 52 220 60) 'ink 1.5)
(math 130 36 "2/3" 18)
(text 175 40 "liter" 'left 'small)
(math 70 140 "2/9" 15)
(math 130 140 "2/9" 15)
(math 190 140 "2/9" 15)
(text 250 145 "?" 'centre 'body 'bold)
(text 160 190 "the container: 4 equal parts" 'centre 'small)
```

```check
(fraction
  (ask "How much does 1/4 of the container hold, in liters?")
  (answer 2 9) (equivalent) (true "(2/3) ÷ 3 = 2/9")
  (wrong-if (2 3) "2/3 liter is in 3 parts together. Share it into 3 equal parts: (2/3) ÷ 3.")
  (wrong-if (6 3) "That multiplies by 3. Sharing 2/3 into 3 parts makes each part smaller: 2/9.")
  (hint "Share 2/3 liter into 3 equal parts.")
  (hint "Each part is 1/3 of 2/3."))
```

---

## Then the whole group

The whole container is 4 parts, each holding 2/9 liter:

$$ 4 * (2/9) = 8/9 $$

So the whole container holds 8/9 liter, and

$$ (2/3) ÷ (3/4) = 8/9 $$

```check
(fraction
  (ask "2/3 of a box holds 3/5 pound. First find 1/3 of the box, then the whole box. How many pounds does the whole box hold?")
  (answer 9 10) (equivalent) (true "(3/5) ÷ (2/3) = 9/10")
  (wrong-if (2 5) "That is (2/3) x (3/5), part of the 3/5 pound. The 3/5 pound is in only 2/3 of the box.")
  (wrong-if (3 10) "3/10 is 1/3 of the box. The whole box is 3 thirds: 3 x (3/10).")
  (hint "1/3 of the box: (3/5) ÷ 2 = 3/10.")
  (hint "The whole box: 3 x (3/10)."))
```

---

## Check by multiplying

If the whole container holds 8/9 liter, then 3/4 of it holds $(3/4) * (8/9)$. That should be 2/3:

$$ (3/4) * (8/9) = 24/36 = 2/3 $$

It is, so the quotient is right. A quotient times the divisor gives the dividend.

```check
(choice
  (ask "Which multiplication checks" (math "(3/5) ÷ (2/3) = 9/10") "?")
  (right "(2/3) x (9/10) = 3/5" (true "(2/3) * (9/10) = 3/5"))
  (wrong "(3/5) x (2/3) = 2/5" (false "(3/5) * (2/3) = 9/10")
    "That multiplies the two numbers you started with. The check is quotient x divisor, which should give the dividend 3/5.")
  (wrong "(3/5) x (9/10) = 27/50" (false "(3/5) * (9/10) = 3/5")
    "That multiplies the dividend by the quotient. Multiply the quotient by the divisor, 2/3, instead.")
  (hint "Quotient x divisor = dividend."))
```

---

## Worked example

```example
(example
  (problem "2/5 of a path is 3/4 mile long. How long is the whole path?")
  (step "2/5 is 2 equal parts of the path, together 3/4 mile.")
  (step "1 part: (3/4) ÷ 2 = 3/8 mile.")
  (step "The whole path is 5 parts: 5 x (3/8) = 15/8 = 1 7/8 miles.")
  (step "Check: (2/5) x (15/8) = 30/40 = 3/4.")
  (answer "(3/4) ÷ (2/5) = 1 7/8 miles"))
```

```check
(fraction
  (ask "Now you: 2/3 of a tank holds 5/6 gallon. How many gallons does the whole tank hold?")
  (answer 5 4) (equivalent) (true "(5/6) ÷ (2/3) = 5/4")
  (wrong-if (5 9) "That is 2/3 of 5/6. The 5/6 gallon fills only 2/3 of the tank, so the tank holds more.")
  (wrong-if (5 12) "5/12 gallon is 1/3 of the tank. The whole tank is 3 thirds: 3 x (5/12).")
  (hint "1/3 of the tank: (5/6) ÷ 2 = 5/12.")
  (hint "The whole tank: 3 x (5/12)."))
```

---

## Practice

```check
(fraction
  (ask "1/2 of a box of cereal weighs 1/4 kilogram. How much does the whole box weigh, in kilograms?")
  (answer 1 2) (equivalent) (true "(1/4) ÷ (1/2) = 1/2")
  (wrong-if (1 8) "That is half of 1/4. The 1/4 kilogram is only half the box; the whole box is twice as heavy.")
  (hint "The whole box is 2 halves."))
```

```check
(fraction
  (ask "3/5 of a board is 1/2 meter long. How long is the whole board, in meters?")
  (answer 5 6) (equivalent) (true "(1/2) ÷ (3/5) = 5/6")
  (wrong-if (3 10) "That is 3/5 of 1/2. The 1/2 meter is only 3/5 of the board.")
  (wrong-if (1 6) "1/6 meter is 1/5 of the board. The whole board is 5 fifths: 5 x (1/6).")
  (hint "1/5 of the board: (1/2) ÷ 3 = 1/6."))
```

---

```check
(fraction
  (ask "2/3 of a jar holds 4/5 cup of honey. How many cups does the whole jar hold?")
  (answer 6 5) (equivalent) (true "(4/5) ÷ (2/3) = 6/5")
  (wrong-if (8 15) "That is 2/3 of 4/5. The 4/5 cup is only 2/3 of the jar.")
  (wrong-if (2 5) "2/5 cup is 1/3 of the jar. The whole jar is 3 thirds: 3 x (2/5).")
  (hint "1/3 of the jar: (4/5) ÷ 2."))
```

```check
(choice
  (ask "3/4 of a bottle holds 1/2 liter. Without working it out, the whole bottle holds")
  (right "more than 1/2 liter" (true "(1/2) ÷ (3/4) > 1/2"))
  (wrong "less than 1/2 liter"
    "The 1/2 liter fills only part of the bottle. The whole bottle holds that and more.")
  (wrong "exactly 3/4 liter" (false "(1/2) ÷ (3/4) = 3/4")
    "3/4 is the part of the bottle, not an amount in liters. The whole holds (1/2) ÷ (3/4) = 2/3 liter.")
  (hint "Does 1/2 liter fill the whole bottle?"))
```

To find how much is in 1 group, divide the amount by the fraction of a group it fills.

# Lecture

## Two questions

You know one question that division asks. 12 divided by 3 asks: how
many 3s fit in 12? 4 of them fit.

But division asks a second question too. Share 12 into 3 equal
groups. How much is in each group? Again, 4.

In the last two lessons, you asked the first question with fractions.
Now it is time for the second one: how much is in 1 group?

```figure
(still
  (text 160 40 "how many 3s fit in 12?" 'centre 'small)
  (for-range 0 4 (lambda (g)
    (frame (+ 30 (* g 66)) 50 60 30 'grey 1)
    (for-range 0 3 (lambda (i) (circle (+ 44 (* g 66) (* 16 i)) 65 5 'ink))))))
(if (>= (said) 1)
  (begin
    (text 160 104 "3 equal groups: how much in each?" 'centre 'small)
    (for-range 0 3 (lambda (g)
      (frame (+ 30 (* g 88)) 114 80 30 'grey 1)
      (for-range 0 4 (lambda (i) (circle (+ 43 (* g 88) (* 18 i)) 129 5 'ink)))))))
(if (>= (said) 2) (text 160 200 "how much in 1 group?" 'centre 'body 'bold))
```

---

## Half a bag

Here is the second question with a fraction. Half of a bag of rice
weighs 3 pounds. How much does the whole bag weigh?

The whole bag is 2 halves. Each half weighs 3 pounds. So the whole bag
weighs 6 pounds.

As a division, that is 3 divided by one half, which is 6. You know the
amount in part of a group. You find the amount in 1 whole group.

```figure
(still
  (frac-bar-at 60 80 200 40 2 1 'cool)
  (text 110 140 "3 lb" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 210 140 "3 lb" 'centre 'small 'bold)
    (m6p1-over 60 260 80 "6 lb")))
(if (>= (said) 2) (math 160 194 "3 ÷ (1/2) = 6" 22))
```

---

## A fuel tank

You meet this kind of question often. A car's fuel gauge shows the tank
is one fourth full. That is 3 gallons.

The whole tank is 4 fourths. Each fourth holds 3 gallons, so the whole
tank holds 12 gallons.

So 3 divided by one fourth is 12. The answer is bigger than 3, because
3 gallons fill only part of the tank.

```figure
(still
  (rect 40 160 60 40 'cool)
  (frame 40 40 60 160 'ink 2)
  (for-range 1 4 (lambda (i) (line 40 (+ 40 (* 40 i)) 100 (+ 40 (* 40 i)) 'ink 1)))
  (text 110 185 "3 gal" 'left 'small 'bold))
(if (>= (said) 1)
  (for-range 0 3 (lambda (i) (text 110 (+ 65 (* 40 i)) "3 gal" 'left 'small))))
(if (>= (said) 2)
  (begin
    (math 235 110 "3 ÷ (1/4) = 12" 18)
    (text 235 150 "12 gallons" 'centre 'body 'bold)))
```

---

## Why it is division

Why is this a division? Think of a multiplication with a missing
number. One fourth times the whole tank is 3 gallons.

When a factor is missing, you find it by dividing. So the whole tank is
3 divided by one fourth.

That gives you a check for every answer. The quotient times the
divisor gives back the dividend: 12 times one fourth is 3.

```figure
(text 160 60 "1/4 x the whole tank = 3 gal" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 128 116 "whole tank =" 'right 'small)
    (math 200 120 "3 ÷ (1/4) = 12" 22)))
(if (>= (said) 2)
  (begin
    (text 160 168 "quotient x divisor = dividend" 'centre 'small 'bold)
    (math 160 200 "12 * (1/4) = 3" 20)))
```

---

## First, 1 part

Now a harder one. Three fourths of a container holds two thirds of a
liter. How much does the whole container hold?

Three fourths is 3 equal parts of the container. Together, those 3
parts hold two thirds of a liter.

So first find 1 part. Share two thirds of a liter into 3 equal parts.
Two thirds is six ninths, and 6 ninths shared 3 ways is 2 ninths each.

```figure
(still
  (frac-bar-at 40 80 240 40 4 3 'cool)
  (path '(40 70 40 62 220 62 220 70) 'ink 1.5)
  (math 130 44 "2/3" 18)
  (text 145 48 "liter" 'left 'small))
(if (>= (said) 1) (text 160 140 "3 parts hold 2/3 liter" 'centre 'small))
(if (>= (said) 2)
  (begin
    (math 160 180 "(2/3) ÷ 3 = (6/9) ÷ 3 = 2/9" 18)
    (text 160 212 "1 part: 2/9 liter" 'centre 'small 'bold)))
```

---

## Then the whole

The whole container is 4 parts, and each part holds two ninths of a
liter.

4 times two ninths is eight ninths. So the whole container holds eight
ninths of a liter.

That is the quotient: two thirds divided by three fourths is eight
ninths.

In the last lesson, you found the same quotient with twelfths. 8
twelfths divided by 9 twelfths is eight ninths too. Two ways, one
answer.

```figure
(still
  (frac-bar-at 40 70 240 40 4 3 'cool)
  (for-range 0 4 (lambda (i) (math (+ 70 (* 60 i)) 136 "2/9" 15))))
(if (>= (said) 1) (math 160 170 "4 * (2/9) = 8/9" 18))
(if (>= (said) 2) (math 160 204 "(2/3) ÷ (3/4) = 8/9" 18))
(if (>= (said) 3) (math 160 48 "(8/12) ÷ (9/12) = 8 ÷ 9 = 8/9" 16))
```

---

## Check it

Check by multiplying. If the whole holds eight ninths of a liter, then
three fourths of it should hold two thirds.

Three fourths times eight ninths is 24 thirty-sixths. In simplest
form, that is two thirds. It checks.

Here is a slip. Someone multiplies two thirds by three fourths and gets
one half. But one half of a liter is less than the part holds! The
whole must hold more than two thirds.

```figure
(text 160 40 "3/4 of the whole: 2/3 liter?" 'centre 'small)
(if (>= (said) 1) (math 160 80 "(3/4) * (8/9) = 24/36 = 2/3" 20))
(if (>= (said) 2)
  (begin
    (math 160 140 "(2/3) * (3/4) = 1/2" 20)
    (text 160 176 "less than the part holds: no" 'centre 'small)
    (text 160 204 "the whole holds more than 2/3" 'centre 'small 'bold)))
```

---

## One more, slowly

Two thirds of a ribbon is three fourths of a meter long. How long is
the whole ribbon?

Two thirds is 2 equal parts. So 1 part is three fourths divided by 2,
which is three eighths of a meter.

The whole ribbon is 3 parts. 3 times three eighths is nine eighths, or
1 and one eighth meters.

Check: two thirds times nine eighths is 18 twenty-fourths, which is
three fourths. And the whole is longer than the part, as it should be.

```figure
(text 160 46 "3/4 m is 2/3 of the ribbon" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 20 89 "1 part:" 'left 'body)
    (math 190 93 "(3/4) ÷ 2 = 3/8" 18)))
(if (>= (said) 2)
  (begin
    (text 20 134 "3 parts:" 'left 'body)
    (math 195 138 "3 * (3/8) = 9/8 = 1 1/8" 18)))
(if (>= (said) 3)
  (begin
    (text 20 179 "check:" 'left 'body)
    (math 195 183 "(2/3) * (9/8) = 18/24 = 3/4" 18)))
```

---

## In short

Division can ask how much is in 1 whole group, when you know how much
is in part of a group.

First find the amount in 1 part. Then multiply by the number of parts
in the whole.

Check: the quotient times the divisor gives back the dividend.

```figure
(still (text 160 50 "how much in 1 group?" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 100 "first, 1 part" 'centre 'body)
    (text 160 126 "then all the parts of the whole" 'centre 'body)))
(if (>= (said) 2) (text 160 176 "quotient x divisor = dividend" 'centre 'body 'bold))
```
