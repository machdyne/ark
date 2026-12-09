# Ratio tables

```lesson
(objective "Make a table of equivalent ratios by multiplying both quantities by the same number and by adding columns.")
(standards "6.RP.A.3a")
(minutes 25)
(keywords "ratio table")
```

You can list many equivalent ratios at once in a table.

A green paint is 2 cups of yellow for every 3 cups of blue. Multiply
both numbers by 2, 3 and 4 to get 4 : 6, 6 : 9 and 8 : 12.

A **ratio table** is a table of equivalent ratios. Each column is one
pair, and every column describes the same mixture.

```figure
(m6p1-table 30 80 84 44 '(("yellow" "2" "4" "6" "8") ("blue" "3" "6" "9" "12")))
(m6p1-hop 30 80 84 44 0 1 -1 "× 2")
(m6p1-hop 30 132 84 44 0 2 1 "× 3")
(caption "Cups of yellow and blue paint")
```

```check
(number
  (ask "Add a column to the table: 10 cups of yellow go with how many cups of blue?")
  (answer 15) (from "3 * 5")
  (true "2 * 5 = 10")
  (wrong-if 11 "11 adds 8 to 3, as 2 + 8 = 10. But 10 is 5 times 2, so multiply 3 by 5.")
  (wrong-if 14 "14 continues 12 by adding 2. The blue grows by 3 for each 2 yellow: 12 + 3 = 15.")
  (hint "10 = 2 × 5"))
```

---

## Adding columns

You can also add two columns. 2 : 3 is 1 batch and 4 : 6 is 2 batches.
Pour them together and you have 3 batches: 2 + 4 = 6 cups of yellow and
3 + 6 = 9 cups of blue. So 6 : 9 is in the table too.

This works because both columns are batches of the same mixture.
Adding the same number to both quantities does not work: 2 : 3 is not
equivalent to 4 : 5.

```check
(choice
  (ask "A table has the columns 3 : 5 and 6 : 10. Which column can you get by adding them?")
  (right "9 : 15" (true "3 + 6 = 9") (true "5 + 10 = 15"))
  (wrong "9 : 10" "Add both rows: the top gives 3 + 6 = 9 and the bottom 5 + 10 = 15.")
  (wrong "8 : 10" (true "3 + 5 = 8") "8 adds the 3 and the 5 of one column. Add the two columns, top with top and bottom with bottom.")
  (hint "Add the top numbers, then the bottom numbers."))
```

---

## Adding the first column again

Adding the first column again and again gives the multiples: 2 : 3,
4 : 6, 6 : 9, 8 : 12. The top row counts by 2 and the bottom row by 3.
Each row goes up by its own number, never both by the same number.

```check
(number
  (ask "A ratio table starts 5 : 2, 10 : 4, 15 : 6. What goes with 20 in the next column?")
  (answer 8) (from "2 * 4")
  (true "5 * 4 = 20")
  (wrong-if 7 "The top row goes up by 5 each time, the bottom by 2. 6 + 2 = 8.")
  (wrong-if 11 "11 adds 5, the step of the top row. The bottom row goes up by 2.")
  (hint "The bottom row counts by 2."))
```

---

## Worked example

```example
(example
  (problem "A recipe uses 3 eggs for every 4 cups of flour. Make a ratio table with 4 columns.")
  (step "First column: 3 eggs, 4 cups.")
  (step "Times 2: 6 eggs, 8 cups. Times 3: 9 eggs, 12 cups.")
  (step "Add the first and third columns: 3 + 9 = 12 eggs, 4 + 12 = 16 cups.")
  (answer "3 : 4, 6 : 8, 9 : 12, 12 : 16"))
```

Now one to finish: the same recipe with 30 eggs.

```check
(number
  (ask "How many cups of flour go with 30 eggs?")
  (answer 40) (from "4 * 10") (unit "cups")
  (true "3 * 10 = 30")
  (wrong-if 31 "31 adds 27 to 4, as 3 + 27 = 30. Multiply instead: 30 = 3 × 10.")
  (hint "30 = 3 × ?"))
```

---

## Practice

```check
(number
  (ask "A ratio table for 4 : 7 has a column 12 : ?. What is the missing number?")
  (answer 21) (from "7 * 3")
  (true "4 * 3 = 12")
  (wrong-if 15 "15 adds 8 to 7, as 4 + 8 = 12. Multiply both by 3.")
  (hint "12 = 4 × 3"))
```

```check
(choice
  (ask "Which list could be one row of a ratio table whose other row is 2, 4, 6, 8?")
  (right "5, 10, 15, 20")
  (wrong "5, 7, 9, 11" "This row adds 2 each time, the same as the other row. Then 2 : 5 and 4 : 7 would not be equivalent.")
  (wrong "5, 6, 7, 8" "This row adds 1 each time. 2 : 5 times 2 is 4 : 10, not 4 : 6.")
  (hint "The first column is 2 : 5. Multiply both by 2, 3, 4."))
```

---

```check
(number
  (ask "A ratio table has the columns 6 : 1 and 18 : 3. Add them. What is the top number of the new column?")
  (answer 24) (from "6 + 18")
  (true "1 + 3 = 4")
  (wrong-if 19 "19 is 18 + 1, a top and a bottom number. Add top with top: 6 + 18.")
  (hint "Add the top numbers."))
```

So: a ratio table lists equivalent ratios; make columns by multiplying both quantities by the same number, or by adding two columns.
