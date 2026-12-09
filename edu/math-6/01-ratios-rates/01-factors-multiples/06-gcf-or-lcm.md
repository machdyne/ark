# Factor or multiple?

```lesson
(objective "Decide whether a word problem needs the greatest common factor or the least common multiple, and solve it.")
(standards "6.NS.B.4")
(minutes 25)
```

You can tell from a word problem whether it needs the greatest common
factor or the least common multiple.

Ask what the answer does with the two numbers.

- It **splits** both numbers into equal groups or pieces: it divides
  both. That is a common factor. "The most groups" or "the largest
  piece" asks for the greatest common factor.
- It is **reached** by counting up in steps of both numbers: both
  divide it. That is a common multiple. "The first time together" or
  "the fewest to match" asks for the least common multiple.

```check
(choice
  (ask "Pens come 6 to a box and caps 4 to a box. You want as many pens as caps. Which do you need?")
  (right "the least common multiple of 6 and 4")
  (wrong "the greatest common factor of 6 and 4" "You count up in boxes, 6, 12, 18 pens, until the counts match. That is a common multiple, not a factor.")
  (hint "Do the boxes split something, or do the counts go up?"))
```

---

## The answer's size

A clue to check your choice: a common factor is not greater than the
smaller number. A common multiple other than 0 is not less than the
greater number.

So if 30 children are split into teams, the number of teams is 30 or
fewer. If two lights flash every 4 and 10 seconds, they meet again
after 10 seconds or more.

```check
(choice
  (ask "A teacher splits 24 girls and 18 boys into the most identical groups. Which do you need?")
  (right "the greatest common factor of 24 and 18")
  (wrong "the least common multiple of 24 and 18" "The children are split into groups, so the number of groups divides 24 and 18. That is a common factor. A multiple, 72, would be more groups than children.")
  (hint "Can there be more groups than children?"))
```

```check
(number
  (ask "What is the most identical groups for 24 girls and 18 boys?")
  (answer 6) (from "24 ÷ 4")
  (true "18 ÷ 6 = 3")
  (wrong-if 72 "72 is the least common multiple. There are only 42 children, so there cannot be 72 groups.")
  (wrong-if 3 "3 groups work, but 6 groups work too: 4 girls and 3 boys each.")
  (hint "Find the greatest common factor of 24 and 18."))
```

---

## Worked example

```example
(example
  (problem "A red light flashes every 4 seconds and a green light every 10 seconds. They flash together now. When do they next flash together?")
  (step "The flashes count up: 4, 8, 12 ... and 10, 20, 30 ... That is multiples.")
  (step "The first time together is the least common multiple.")
  (step "Multiples of 10: 10, 20. 4 divides 20.")
  (answer "After 20 seconds."))
```

Now one to decide and finish.

```check
(number
  (ask "A rope 36 feet long and a rope 48 feet long are cut into pieces all the same length, as long as possible, none left over. How long is each piece?")
  (answer 12) (from "36 ÷ 3") (unit "feet")
  (true "48 ÷ 12 = 4")
  (wrong-if 144 "144 is the least common multiple. A piece must fit into a 36-foot rope, so it is 36 feet or shorter.")
  (wrong-if 6 "6-foot pieces work, but 12-foot pieces work too and are longer.")
  (hint "The pieces split both ropes, so the length divides 36 and 48."))
```

---

## Practice

```check
(number
  (ask "Juice boxes come in packs of 6 and granola bars in packs of 8. What is the fewest juice boxes you can buy to have the same number of bars?")
  (answer 24) (from "6 * 4")
  (true "24 ÷ 8 = 3")
  (wrong-if 2 "2 is the greatest common factor. You buy whole packs of 6, so you have 6, 12, 18, 24 ... juice boxes.")
  (wrong-if 48 "48 works, but 24 is fewer: 4 packs of juice, 3 packs of bars.")
  (hint "This counts up in packs. Find the least common multiple of 6 and 8."))
```

```check
(number
  (ask "A baker has 30 muffins and 45 cookies. She fills the most identical plates, none left over. How many plates?")
  (answer 15) (from "30 ÷ 2")
  (true "45 ÷ 15 = 3")
  (wrong-if 90 "90 is the least common multiple. She has only 75 treats, so she cannot fill 90 plates.")
  (wrong-if 5 "5 plates work, but 15 plates work too: 2 muffins and 3 cookies each.")
  (hint "The plates split both amounts. Find the greatest common factor of 30 and 45."))
```

---

```check
(choice
  (ask "Ms. Lee waters one plant every 3 days and another every 5 days. She waters both today. Which do you need to find when she next waters both on the same day?")
  (right "the least common multiple of 3 and 5")
  (wrong "the greatest common factor of 3 and 5" "The waterings count up: days 3, 6, 9 ... and 5, 10, 15. The day both happen is a common multiple. The greatest common factor, 1, would be tomorrow, which is too soon.")
  (hint "Do the days count up in steps?"))
```

```check
(number
  (ask "On which day from today does Ms. Lee next water both plants?")
  (answer 15) (from "3 * 5") (unit "days")
  (wrong-if 8 "8 is 3 + 5. She waters the first plant on days 3, 6, 9, so not on day 8.")
  (wrong-if 1 "1 is the greatest common factor. She waters the first plant only every 3 days.")
  (hint "Multiples of 5: 5, 10, 15. Which does 3 divide?"))
```

So: splitting into the most equal groups or the largest equal pieces needs the greatest common factor; counting up until two things match needs the least common multiple.
