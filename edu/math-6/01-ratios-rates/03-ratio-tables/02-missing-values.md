# Missing values in ratio tables

```lesson
(objective "Find a missing value in a ratio table by finding the number that multiplies one quantity and using it on the other.")
(standards "6.RP.A.3a")
(minutes 25)
```

You can find a missing number in a ratio table by finding what the
known quantity was multiplied by.

A punch uses 3 cups of juice for every 5 cups of soda. How much juice
goes with 35 cups of soda?

- Soda went from 5 to 35: 35 ÷ 5 = 7, so it was multiplied by 7.
- Multiply the juice by 7 too: 3 × 7 = 21.

```figure
(m6p1-table 50 80 80 60 '(("juice" "3" "?") ("soda" "5" "35")))
(m6p1-hop 50 80 80 60 0 1 -1 "× 7")
(m6p1-hop 50 132 80 60 0 1 1 "× 7")
(caption "The same number multiplies both rows")
```

```check
(number
  (ask "How many cups of juice go with 35 cups of soda?")
  (answer 21) (from "3 * 7")
  (true "5 * 7 = 35")
  (wrong-if 33 "33 adds 30 to 3, as 5 + 30 = 35. The soda was multiplied by 7, so multiply the juice by 7.")
  (wrong-if 7 "7 is the number the soda was multiplied by. Use it on the juice: 3 × 7.")
  (hint "35 ÷ 5 = 7"))
```

---

## Dividing

The multiplier can take you down the table too. 24 : 40 and ? : 5. The
40 was divided by 8 to get 5, so divide 24 by 8 as well: 3.

```check
(number
  (ask "24 : 40 and ? : 5 are in one ratio table. What is the missing number?")
  (answer 3) (from "24 ÷ 8")
  (true "40 ÷ 8 = 5")
  (wrong-if 8 "8 is what you divide by. Use it on 24: 24 ÷ 8 = 3.")
  (wrong-if 19 "19 is 24 - 5. Subtracting does not keep the ratio. The 40 was divided by 8, so divide 24 by 8.")
  (hint "40 ÷ ? = 5"))
```

---

## Through a smaller column

Sometimes the multiplier is not a whole number. 4 : 6 and ? : 15: 6 does
not go into 15 evenly. Go through a smaller column first.

- Divide 4 : 6 by 2: 2 : 3.
- Multiply 2 : 3 by 5: 10 : 15.

```figure
(m6p1-table 30 80 80 60 '(("top" "4" "2" "10") ("bottom" "6" "3" "15")))
(m6p1-hop 30 80 80 60 0 1 -1 "÷ 2")
(m6p1-hop 30 132 80 60 1 2 1 "× 5")
(caption "Go down to 2 : 3, then up to 10 : 15")
```

```check
(number
  (ask "6 : 9 and ? : 15 are in one ratio table. What is the missing number?")
  (answer 10) (from "(6 ÷ 3) * 5")
  (true "(9 ÷ 3) * 5 = 15")
  (wrong-if 12 "12 adds 6 to 6, as 9 + 6 = 15. Divide 6 : 9 by 3 to get 2 : 3, then multiply by 5.")
  (hint "Divide 6 : 9 by 3 first.")
  (hint "2 : 3 times 5 is ? : 15."))
```

---

## Worked example

```example
(example
  (problem "A printer prints 8 pages every 3 minutes. How many pages does it print in 12 minutes?")
  (step "Minutes went from 3 to 12: 12 ÷ 3 = 4.")
  (step "Multiply the pages by 4 too: 8 × 4 = 32.")
  (step "8 : 3 and 32 : 12 are equivalent ratios.")
  (answer "32 pages"))
```

Now one to finish: the same printer prints 56 pages.

```check
(number
  (ask "How many minutes does the printer take for 56 pages?")
  (answer 21) (from "3 * 7") (unit "minutes")
  (true "8 * 7 = 56")
  (wrong-if 51 "51 adds 48 to 3, as 8 + 48 = 56. 56 is 8 × 7, so multiply 3 by 7.")
  (wrong-if 7 "7 is the multiplier. The minutes are 3 × 7.")
  (hint "56 ÷ 8 = ?"))
```

---

## Practice

```check
(number
  (ask "2 : 9 and 14 : ? are in one ratio table. What is the missing number?")
  (answer 63) (from "9 * 7")
  (true "2 * 7 = 14")
  (wrong-if 21 "21 adds 12 to 9, as 2 + 12 = 14. Multiply 9 by 7.")
  (hint "14 = 2 × ?"))
```

```check
(number
  (ask "A ratio table has 12 : 18. What goes with 30 in the bottom row?")
  (answer 20) (from "(12 ÷ 6) * 10")
  (true "(18 ÷ 6) * 10 = 30")
  (wrong-if 24 "24 adds 12 to 12, as 18 + 12 = 30. Go through 2 : 3 instead: divide by 6, then multiply by 10.")
  (hint "Divide 12 : 18 by 6 first.")
  (hint "2 : 3 times 10 is ? : 30."))
```

---

```check
(number
  (ask "A car uses 3 gallons of gas for every 90 miles. How many miles does it go on 7 gallons?")
  (answer 210) (from "90 ÷ 3 * 7") (unit "miles")
  (wrong-if 94 "94 adds 4, as 3 + 4 = 7. Go through 1 gallon: 90 ÷ 3 = 30 miles, then 30 × 7.")
  (wrong-if 270 "270 is 90 × 3. Find the miles for 1 gallon first: 90 ÷ 3.")
  (hint "1 gallon: 90 ÷ 3 = 30 miles."))
```

So: find the number that multiplies (or divides) the known quantity, use it on the other quantity, and go through a smaller column when it is not a whole number.
