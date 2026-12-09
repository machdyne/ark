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
