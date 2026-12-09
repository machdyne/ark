# Choosing a ratio tool

```lesson
(objective "Choose a ratio table, a tape diagram or a double number line to solve a ratio word problem, and solve it.")
(standards "6.RP.A.3")
(minutes 30)
```

You can pick the tool that fits a ratio problem best.

- A **tape diagram** fits when you know the total or the difference of
  the two quantities.
- A **ratio table** fits when you scale a ratio up or down to a given
  amount.
- A **double number line** fits when you count along in steps, such as
  minutes or dollars.

Any of them can work; one is often quicker.

```check
(choice
  (ask "Boys to girls at a camp is 4 : 5, and there are 72 campers. Which tool fits best?")
  (right "a tape diagram, because the total is known")
  (wrong "a ratio table, starting with 4 : 5 and 72 : ?" "72 is all the campers, not the boys. The total is split into 4 + 5 = 9 parts: a tape diagram shows that.")
  (wrong "a double number line with 72 on the top line" "72 is the total, not one of the two quantities. A tape diagram splits the total into equal parts.")
  (hint "Is 72 one quantity, or both together?"))
```

---

## Solving it

With the tape: 9 equal parts are 72 campers, so 1 part is 8. Boys: 4 ×
8 = 32. Girls: 5 × 8 = 40.

```figure
(m6p1-tapes 90 70 24 '(("boys" 4 "8") ("girls" 5 "8")))
(m6p1-brace 216 70 136 "72")
(caption "9 equal parts make 72")
```

```check
(number
  (ask "How many girls are at the camp?")
  (answer 40) (from "5 * (72 ÷ 9)")
  (wrong-if 32 "32 is the boys: 4 parts of 8.")
  (wrong-if 8 "8 is 1 part. Girls are 5 parts.")
  (hint "1 part is 72 ÷ 9."))
```

---

## A ratio table problem

A recipe uses 5 cups of flour for every 2 cups of sugar. How much flour
for 8 cups of sugar? The sugar is multiplied by 4, so the flour is too:
5 × 4 = 20 cups. A ratio table shows it.

```check
(number
  (ask "With the same recipe, how much sugar goes with 35 cups of flour?")
  (answer 14) (from "2 * 7") (unit "cups")
  (true "5 * 7 = 35")
  (wrong-if 32 "32 takes 3 from 35, as 5 - 3 = 2. Divide: 35 ÷ 5 = 7, so sugar is 2 × 7.")
  (wrong-if 7 "7 is the multiplier. Sugar is 2 × 7.")
  (hint "35 = 5 × ?"))
```

---

## Worked example

```example
(example
  (problem "A machine fills 6 bottles every 4 minutes. How many bottles does it fill in 10 minutes?")
  (step "Counting minutes along: a double number line fits.")
  (step "Halve 6 : 4 to get 3 bottles in 2 minutes.")
  (step "10 minutes is 5 steps of 2 minutes: 5 × 3 = 15 bottles.")
  (answer "15 bottles"))
```

```figure
(m6p1-dnl 90 290 80 5 "bottles" "minutes" '("0" "3" "6" "9" "12" "15") '("0" "2" "4" "6" "8" "10"))
(caption "3 bottles for every 2 minutes")
```

Now one to finish: the same machine for 30 bottles.

```check
(number
  (ask "How many minutes does the machine take to fill 30 bottles?")
  (answer 20) (from "2 * 10") (unit "minutes")
  (wrong-if 28 "28 adds 24 to 4, as 6 + 24 = 30. 30 bottles is 10 steps of 3 bottles: 10 × 2 minutes.")
  (wrong-if 45 "45 is 30 × 1.5, the bottles per minute turned the wrong way. 3 bottles take 2 minutes, so 30 bottles take 20.")
  (hint "30 bottles is 10 steps of 3 bottles."))
```

---

## Practice

```check
(number
  (ask "Lia and Max share stickers in the ratio 2 : 7. Max gets 25 more than Lia. How many does Lia get?")
  (answer 10) (from "2 * (25 ÷ 5)")
  (wrong-if 5 "5 is 1 part. Lia has 2 parts.")
  (wrong-if 35 "35 is Max: 7 parts of 5.")
  (hint "Max has 7 - 2 = 5 more parts than Lia. Those 5 parts are 25 stickers."))
```

```check
(number
  (ask "A paint is 3 cans of white for every 1 can of black. How many cans of white go with 9 cans of black?")
  (answer 27) (from "3 * 9") (unit "cans")
  (wrong-if 3 "3 is 9 ÷ 3. The white is 3 times the black: 3 × 9.")
  (wrong-if 11 "11 adds 8, as 1 + 8 = 9. Multiply: 9 cans of black is 9 times 1.")
  (hint "1 can of black, 3 of white."))
```

---

```check
(choice
  (ask "Nuts to raisins in a mix are 3 : 2. You use 12 cups of nuts. Which is NOT a right way to find the raisins?")
  (right "Add 9 to the raisins, because 3 + 9 = 12")
  (explain "Adding the same number does not keep the ratio. 12 is 3 × 4, so the raisins are 2 × 4 = 8 cups.")
  (wrong "A ratio table: 3 : 2 times 4 is 12 : 8" "This one is right: it multiplies both by 4.")
  (wrong "A tape: 3 parts are 12 cups, so 1 part is 4, and raisins are 2 parts" "This one is right: 1 part is 4 cups, raisins 8 cups.")
  (hint "Which way adds instead of multiplying?"))
```

So: use a tape diagram when you know the total or the difference, a ratio table to scale, and a double number line to count along in steps.
