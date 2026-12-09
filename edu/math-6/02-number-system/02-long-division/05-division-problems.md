# What the remainder tells you

```lesson
(objective "Solve word problems with long division, decide what the remainder means in each one, and check the quotient by multiplying.")
(standards "6.NS.B.2")
(minutes 30)
```

In a word problem, the same remainder can lead to different answers. Read the question to decide what to do with it.

158 students go on a trip. Each bus holds 45 students. How many buses are needed?

$158 ÷ 45$ is 3 R 23. 3 buses carry 135 students, and 23 students are left. They need a bus too, so the answer is 4 buses.

```check
(number
  (ask "500 people come to a dinner. Each table seats 12. How many tables are needed so everyone has a seat?")
  (answer 42) (unit "tables") (from "(500 - 8) ÷ 12 + 1")
  (true "500 = 12 * 41 + 8")
  (wrong-if 41 "41 tables seat 492 people, and 8 people are left standing. They need one more table.")
  (wrong-if 41.6666666667 "You cannot have part of a table. 41 full tables leave 8 people, so 42 tables.")
  (hint "500 ÷ 12 = 41 R 8.")
  (hint "The 8 people left need a table too."))
```

---

## Leave the remainder out

A ribbon is 158 inches long. You cut pieces 45 inches long. How many pieces do you get?

Again $158 ÷ 45$ is 3 R 23. The 23 inches left are too short for another piece. The answer is 3 pieces.

```check
(number
  (ask "How many full weeks are in 365 days?")
  (answer 52) (unit "weeks") (from "(365 - 1) ÷ 7")
  (true "365 = 7 * 52 + 1")
  (wrong-if 53 "365 ÷ 7 = 52 R 1. The 1 day left is not a full week.")
  (hint "365 ÷ 7 = 52 R 1."))
```

---

## Share it exactly

4 friends share 158 dollars equally. How much does each get?

Money can be split into cents, so divide on past the decimal point: $158 ÷ 4 = 39.5$. Each gets \$39.50.

```check
(text
  (ask "4 friends share 90 dollars equally. How many dollars does each get?")
  (accept "22.50") (accept "22.5")
  (true "90 ÷ 4 = 22.5")
  (wrong-if "22" "90 ÷ 4 = 22 R 2, but money can be split. The 2 dollars left are 50 cents each.")
  (wrong-if "22.2" "22 R 2 is not 22.2. The 2 left is 20 tenths: 20 ÷ 4 = 5 tenths. So 22.50.")
  (hint "90 ÷ 4 = 22 R 2. Keep dividing."))
```

---

## The remainder is the answer

158 pencils are packed in boxes of 45. How many pencils are left over? Here the question asks for the remainder itself: 23 pencils.

```check
(number
  (ask "A baker has 1,250 cookies and packs them in boxes of 24. How many cookies are left over?")
  (answer 2) (unit "cookies") (from "1250 - 24 * 52")
  (true "1250 = 24 * 52 + 2")
  (wrong-if 52 "52 is the number of full boxes. The question asks how many cookies are left: 1,250 - 1,248.")
  (hint "1,250 ÷ 24 = 52 R ?"))
```

---

## Check by multiplying

To check a quotient with a remainder, multiply the quotient by the divisor and add the remainder. You should get the dividend:

$$ 45 * 3 + 23 = 158 $$

```check
(choice
  (ask "Maya finds 1,250 ÷ 24 = 51 R 26. What does a check show?")
  (right "26 is more than 24, so 51 is too small: it is 52 R 2" (true "1250 = 24 * 52 + 2"))
  (wrong "It is right, since 24 x 51 + 26 = 1,250" (true "24 * 51 + 26 = 1250")
    "The sum is right, but a remainder must be less than the divisor. 26 holds another 24, so 52 R 2.")
  (wrong "It is wrong, since 24 x 51 = 1,250" (false "24 * 51 = 1250")
    "24 x 51 = 1,224. Add the remainder: 1,224 + 26 = 1,250. The trouble is that 26 is not less than 24.")
  (hint "Is the remainder less than the divisor?"))
```

---

## Worked example

```example
(example
  (problem "1,250 cans go in boxes of 24. How many boxes are needed to hold all the cans?")
  (step "1,250 ÷ 24: 125 ÷ 24 = 5, 5 left. Bring down 0: 50 ÷ 24 = 2, 2 left. So 52 R 2.")
  (step "52 full boxes hold 1,248 cans. 2 cans are left.")
  (step "Those 2 cans need a box too: 53 boxes.")
  (step "Check: 24 x 52 + 2 = 1,250.")
  (answer "53 boxes"))
```

```check
(number
  (ask "Now you: 1,344 seats are in rows of 32. How many rows are there?")
  (answer 42) (unit "rows") (from "1344 ÷ 32")
  (wrong-if 32 "32 is the number of seats in a row. Divide the seats by 32 to count rows.")
  (hint "134 ÷ 32 = 4, 6 left. Bring down 4: 64."))
```

---

## Practice

```check
(number
  (ask "A rope is 1,000 centimeters long. How many 27-centimeter pieces can you cut from it?")
  (answer 37) (unit "pieces") (from "(1000 - 1) ÷ 27")
  (true "1000 = 27 * 37 + 1")
  (wrong-if 38 "38 pieces need 1,026 centimeters. 1,000 ÷ 27 = 37 R 1, and 1 centimeter is too short.")
  (hint "1,000 ÷ 27 = 37 R 1."))
```

```check
(number
  (ask "A school orders 730 notebooks. They come in packs of 15. How many packs must it buy to have enough?")
  (answer 49) (unit "packs") (from "(730 - 10) ÷ 15 + 1")
  (true "730 = 15 * 48 + 10")
  (wrong-if 48 "48 packs hold 720 notebooks, 10 short. One more pack is needed.")
  (hint "730 ÷ 15 = 48 R 10."))
```

Decide from the question whether to add 1 to the quotient, leave the remainder out, divide on into decimals, or give the remainder itself.
