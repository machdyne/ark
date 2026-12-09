# Adding and subtracting decimals

```lesson
(objective "Add and subtract multi-digit decimals to thousandths by lining up the decimal points, such as 34.07 + 5.916 = 39.986 and 12 - 3.457 = 8.543.")
(standards "6.NS.B.3")
(minutes 25)
```

To add or subtract decimals, line up the decimal points, so that each place is under the same place.

$34.07 + 5.916$: write the numbers in columns with the decimal points in one column. A 0 fills the empty thousandths place of 34.07. Then add as with whole numbers, from the right, and regroup where you need to.

```text
   34.070
 +  5.916
 --------
   39.986
```

```check
(text
  (ask "Find 34.07 + 5.916.")
  (accept "39.986")
  (true "34.07 + 5.916 = 39.986")
  (wrong-if "93.23" "That lines up the last digits: 7 under 6. Line up the decimal points, so ones go under ones.")
  (wrong-if "9.323" "That lines up the last digits: 7 under 6. Line up the decimal points, so ones go under ones.")
  (hint "Write 34.070 over 5.916, points lined up."))
```

---

## Line up the points, not the ends

Lining up the last digits puts thousandths under hundredths. That adds pieces of different sizes, like adding 7 tens to 6 ones.

```check
(choice
  (ask "Which way of writing 2.5 + 1.25 in columns is right?")
  (right "2.50 over 1.25, the points in one column" (true "2.5 + 1.25 = 3.75"))
  (wrong "2.5 over 1.25 with the 5 over the last 5"
    "That puts 5 tenths over 5 hundredths. Line up the decimal points so tenths are over tenths.")
  (wrong "It does not matter how they are lined up"
    "It does: each digit must be added to a digit of the same place. Line up the decimal points.")
  (hint "Tenths go under tenths."))
```

---

## Subtracting from a whole number

$12 - 3.457$: a whole number has a decimal point after its ones. Write 12 as 12.000. Then subtract, regrouping across the zeros.

```text
   12.000
 -  3.457
 --------
    8.543
```

Check by adding: $8.543 + 3.457 = 12$.

```check
(text
  (ask "Find 12 - 3.457.")
  (accept "8.543")
  (true "12 - 3.457 = 8.543")
  (wrong-if "9.457" "That subtracts only the 3 and keeps .457. Write 12.000 and subtract every place.")
  (wrong-if "8.457" "The decimal part was copied. 0 thousandths - 7 thousandths needs regrouping: 1000 - 457 = 543 thousandths.")
  (hint "12 = 12.000.")
  (hint "Regroup across the zeros."))
```

---

## Estimate to check

Round each number to estimate. $34.07 + 5.916$ is about $34 + 6 = 40$, and 39.986 is close to 40.

```check
(choice
  (ask "Which is a sensible answer to 45.2 - 18.67?")
  (right "26.53" (true "45.2 - 18.67 = 26.53"))
  (wrong "2.653" (false "45.2 - 18.67 = 2.653")
    "Estimate: 45 - 19 = 26. 2.653 is far too small, so the decimal point is in the wrong place.")
  (wrong "33.67" (false "45.2 - 18.67 = 33.67")
    "Estimate: 45 - 19 = 26. Check the columns: 45.20 - 18.67, points lined up.")
  (hint "45 - 19 = ?"))
```

---

## Worked example

```example
(example
  (problem "Find 7.5 - 2.684.")
  (step "Write 7.5 as 7.500, so both have thousandths.")
  (step "Line up the points: 7.500 over 2.684.")
  (step "Subtract from the right, regrouping: 7.500 - 2.684 = 4.816.")
  (step "Check: 4.816 + 2.684 = 7.5. Estimate: 7.5 - 2.7 is about 4.8.")
  (answer "7.5 - 2.684 = 4.816"))
```

```check
(text
  (ask "Now you: find 20.08 - 9.375.")
  (accept "10.705")
  (true "20.08 - 9.375 = 10.705")
  (wrong-if "11.705" "Regrouping takes 1 from the ones. 20.080 - 9.375: check the ones place.")
  (hint "Write 20.080."))
```

---

## Practice

```check
(text
  (ask "Find 0.75 + 12.6 + 3.008.")
  (accept "16.358")
  (true "0.75 + 12.6 + 3.008 = 16.358")
  (hint "Write 0.750, 12.600 and 3.008 in columns."))
```

```check
(text
  (ask "Find 100 - 0.125.")
  (accept "99.875")
  (true "100 - 0.125 = 99.875")
  (wrong-if "100.875" "Subtracting makes the number smaller. Write 100.000 - 0.125 and regroup.")
  (wrong-if "99.125" "The decimal part was copied. 1 - 0.125 = 0.875, so 99.875.")
  (hint "100 = 99 + 1, and 1 - 0.125 = 0.875."))
```

---

```check
(text
  (ask "Find 6.009 + 3.991.")
  (accept "10") (accept "10.0") (accept "10.000") (accept "10.00")
  (true "6.009 + 3.991 = 10")
  (wrong-if "9.1" "Add each place and regroup: 9 + 1 = 10 thousandths, then the hundredths and tenths regroup too.")
  (hint "Add from the thousandths: 9 + 1 = 10."))
```

```check
(text
  (ask "A board is 2.4 meters long. You cut off 0.875 meter. How many meters are left?")
  (accept "1.525")
  (true "2.4 - 0.875 = 1.525")
  (wrong-if "2.475" "In each place, the smaller digit was taken from the bigger one. Regroup instead: 2.400 - 0.875.")
  (hint "2.400 - 0.875."))
```

Line up the decimal points, fill empty places with zeros, then add or subtract as with whole numbers.
