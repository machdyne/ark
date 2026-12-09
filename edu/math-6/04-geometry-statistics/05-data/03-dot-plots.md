# Dot plots

```lesson
(objective "Make and read a dot plot of a data set, with one dot for each value above a number line.")
(standards "6.SP.B.4")
(minutes 25)
(keywords "dot plot")
```

A dot plot shows every value of a data set at once, so you can see how the values vary.

15 students said how many books they read last month:

3, 5, 2, 4, 3, 1, 6, 3, 4, 8, 2, 5, 3, 6, 4

A **dot plot** shows each value as a dot above its place on a number line. Dots for the same value stack up.

```figure
(number-line 30 290 190 0 10 1 1)
(m6p4-dots '(1 2 2 3 3 3 3 4 4 4 5 5 6 6 8) 'ink)
(text 160 222 "books read last month" 'centre 'small)
```

```check
(number
  (ask "How many students read 3 books?")
  (answer 4) (unit "students") (from "4")
  (wrong-if 3 "3 is the value, the number of books. Count the dots stacked above 3.")
  (hint "Count the dots above the 3."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.SP.B.4: display numerical data in plots on a number line, including dot plots")
```

---

## Reading a dot plot

Each dot is one observation. So the number of dots is the number of observations.

```check
(number
  (ask "How many students read more than 4 books?")
  (answer 5) (unit "students") (from "2 + 2 + 1")
  (wrong-if 8 "That counts the 3 students who read exactly 4. \"More than 4\" starts at 5.")
  (wrong-if 3 "That counts the stacks, not the dots. There are 2 dots at 5, 2 at 6 and 1 at 8.")
  (hint "Count the dots above 5, 6, 7, 8, 9 and 10.")
  (hint "2 + 2 + 0 + 1 = ?"))
```

```check
(number
  (ask "How many dots are in the whole plot?")
  (answer 15) (unit "dots") (from "1 + 2 + 4 + 3 + 2 + 2 + 1")
  (wrong-if 7 "7 is the number of stacks. Some stacks have more than one dot.")
  (hint "One dot for each student."))
```

---

## Making a dot plot

1. Draw a number line that covers the least and the greatest value, with even spaces.
2. Put one dot above the line for each value.
3. Name what the numbers measure, with the units.

```check
(choice
  (ask "Jumps, in feet: 4, 6, 5, 4, 7, 5, 4, 6, 5, 4. Which number line suits a dot plot of these?")
  (right "From 0 to 10, a mark every 1 foot")
  (wrong "From 4 to 7, marks only at 4, 5 and 7" "Leaving out 6 makes the spaces uneven. Every value on the line needs its place, evenly spaced.")
  (wrong "From 0 to 100, a mark every 10 feet" "Every value would land between 0 and 10, squashed together. Choose marks that fit the values.")
  (hint "The values are whole numbers from 4 to 7."))
```

---

## A worked example

```example
(example
  (problem "Make a dot plot of the jumps: 4, 6, 5, 4, 7, 5, 4, 6, 5, 4 feet.")
  (step "Count each value: 4 appears 4 times, 5 three times, 6 twice, 7 once.")
  (step "Check: 4 + 3 + 2 + 1 = 10 dots, one for each jump.")
  (step "Stack 4 dots over 4, 3 over 5, 2 over 6 and 1 over 7.")
  (answer "The dots pile up most at 4 and fewer toward 7."))
```

```figure
(number-line 40 280 190 0 10 1 1)
(m6p4-dots '(4 4 4 4 5 5 5 6 6 7) 'ink)
(text 160 222 "length of jump (feet)" 'centre 'small)
```

```check
(number
  (ask "In the jump plot, how many dots are above 5?")
  (answer 3) (unit "dots") (from "3")
  (wrong-if 5 "5 is the value. Count the jumps of 5 feet in the list.")
  (hint "Find every 5 in the list."))
```

---

## Practice

The dot plot shows how long 9 students ride the bus, in minutes.

```figure
(number-line 40 280 190 0 35 5 5)
(m6p4-dots '(10 10 15 15 15 20 20 25 30) 'ink)
(text 160 222 "minutes on the bus" 'centre 'small)
```

```check
(number
  (ask "How many students ride more than 15 minutes?")
  (answer 4) (unit "students") (from "2 + 1 + 1")
  (wrong-if 7 "That counts the 3 students who ride exactly 15. \"More than 15\" starts above 15.")
  (hint "Count the dots above 20, 25 and 30."))
```

```check
(number
  (ask "What is the longest ride, in minutes?")
  (answer 30) (unit "minutes") (from "30")
  (wrong-if 15 "15 has the tallest stack, but the longest ride is the dot farthest right.")
  (hint "Look for the dot farthest to the right."))
```

A dot plot puts one dot for each value above a number line, so you can count values and see where they pile up.
