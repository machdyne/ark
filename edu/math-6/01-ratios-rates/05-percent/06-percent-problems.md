# Percent problems

```lesson
(objective "Solve word problems that find a part, a whole or a percent, such as 18 of 24 seeds sprouted: what percent sprouted?")
(standards "6.RP.A.3c")
(minutes 30)
```

You can solve a percent problem whether it asks for the part, the
whole or the percent.

Every percent problem has three numbers: the part, the whole (100%)
and the percent. Two are given; you find the third.

To find the percent, write the part over the whole as a fraction with
denominator 100. 18 of 24 seeds sprouted:

$$ 18/24 = 3/4 = 75/100 = 75% $$

```check
(number
  (ask "12 of 20 seeds sprouted. What percent sprouted?")
  (answer 60) (from "(12/20) * 100") (unit "%")
  (true "12/20 = 60/100")
  (wrong-if 12 "12 is out of 20, not out of 100. 12/20 = 60/100.")
  (wrong-if 40 "40% is the part that did not sprout: 8 of 20.")
  (hint "12/20 = ?/100. Multiply top and bottom by 5."))
```

---

## Which number is missing?

- "What is 25% of 48?" The part is missing: 12.
- "12 is 25% of what?" The whole is missing: 48.
- "12 is what percent of 48?" The percent is missing: 25%.

```check
(choice
  (ask "\"A team won 9 of its 12 games. What percent did it win?\" Which number is missing?")
  (right "the percent")
  (wrong "the part" "The part is given: 9 games won.")
  (wrong "the whole" "The whole is given: 12 games in all.")
  (hint "Which of part, whole and percent is not in the problem?"))
```

```check
(number
  (ask "What percent of its 12 games did the team win?")
  (answer 75) (from "(9/12) * 100") (unit "%")
  (true "9/12 = 75/100")
  (wrong-if 9 "9 is the number of wins, out of 12. 9/12 = 3/4 = 75/100.")
  (wrong-if 25 "25% is the games lost: 3 of 12.")
  (hint "9/12 = 3/4."))
```

---

## Worked example

```example
(example
  (problem "A store has 250 shirts. 40% of them are blue. How many are blue?")
  (step "The whole, 250, and the percent, 40%, are given. The part is missing.")
  (step "Part = (40/100) × 250.")
  (step "40/100 = 2/5, and (2/5) × 250 = 100.")
  (answer "100 blue shirts"))
```

Now one to finish: 30 students in a club are 20% of the school.

```check
(number
  (ask "How many students are in the school?")
  (answer 150) (from "30 * 5")
  (true "20% * 150 = 30")
  (wrong-if 6 "6 is 20% of 30. Here 30 is the part; the whole is 5 times it.")
  (wrong-if 50 "50 is 30 + 20. 20% is a fifth, so the whole is 5 × 30.")
  (hint "20% is 1/5 of the whole."))
```

---

## Practice

```check
(number
  (ask "A test has 40 questions. Mo gets 85% of them right. How many does he get right?")
  (answer 34) (from "0.85 * 40") (unit "questions")
  (wrong-if 85 "85 is more than 40 questions. 85% of 40 is 0.85 × 40.")
  (wrong-if 6 "6 is the 15% he got wrong.")
  (hint "10% of 40 is 4. 85% is 8.5 steps of 10%."))
```

```check
(number
  (ask "7 of 25 apples in a box are green. What percent are green?")
  (answer 28) (from "7 * 4") (unit "%")
  (true "7/25 = 28/100")
  (wrong-if 7 "7 is out of 25, not 100. Multiply top and bottom by 4.")
  (hint "7/25 = ?/100"))
```

---

```check
(number
  (ask "A hike is 60% done after 9 miles. How long is the whole hike, in miles?")
  (answer 15) (from "(9 ÷ 6) * 10") (unit "miles")
  (true "60% * 15 = 9")
  (wrong-if 5.4 "5.4 is 60% of 9. The 9 miles are the part: 10% is 1.5 miles.")
  (wrong-if 69 "69 is 60 + 9. 60% is 9, so 10% is 1.5 and 100% is 15.")
  (hint "60% is 9, so 10% is 9 ÷ 6."))
```

```check
(choice
  (ask "Which is greater: 50% of 30, or 30% of 50?")
  (right "They are equal: both are 15." (true "50% * 30 = 30% * 50"))
  (wrong "50% of 30" "50% of 30 = 15 and 30% of 50 = 0.3 × 50 = 15. They are equal.")
  (wrong "30% of 50" "30% of 50 = 15 and 50% of 30 = 15. They are equal.")
  (hint "Work out each one."))
```

So: decide whether the part, the whole or the percent is missing, then multiply, use a double number line or a ratio table, or write the part over the whole out of 100.
