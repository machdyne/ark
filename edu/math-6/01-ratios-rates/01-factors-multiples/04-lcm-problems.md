# Problems with the least common multiple

```lesson
(objective "Solve problems that need a least common multiple, such as the fewest packs of 8 buns and 6 rolls to have the same number of each.")
(standards "6.NS.B.4")
(minutes 25)
```

Some problems ask when two counts that go up in steps first match.
The least common multiple answers them.

Buns come in packs of 8. Rolls come in packs of 6. You want the same
number of buns as rolls, and you buy whole packs only.

- Buns: 8, 16, 24, 32 ...
- Rolls: 6, 12, 18, 24 ...

The fewest you can have of each is the least common multiple of 8 and
6: 24.

```figure
(m6p1-tapes 70 70 72 '(("buns" 3 "8")))
(m6p1-tapes 70 110 54 '(("rolls" 4 "6")))
(m6p1-over 70 286 70 "24 of each")
(caption "3 packs of 8 and 4 packs of 6")
```

```check
(number
  (ask "How many packs of buns give 24 buns?")
  (answer 3) (from "24 ÷ 8")
  (wrong-if 4 "4 is the number of packs of rolls: 24 ÷ 6. Buns come 8 to a pack.")
  (wrong-if 24 "24 is the number of buns. Each pack holds 8.")
  (hint "24 ÷ 8 = ?"))
```

---

## Why each count is a multiple

Every whole pack adds 8 buns, so the number of buns is a multiple of 8.
The number of rolls is a multiple of 6. When the two are equal, that
number is a common multiple. The fewest is the least one.

```check
(number
  (ask "Hot dogs come in packs of 10 and buns in packs of 8. What is the fewest hot dogs you can buy to have the same number of buns?")
  (answer 40) (from "10 * 4")
  (true "40 ÷ 8 = 5")
  (wrong-if 80 "80 = 10 × 8 is a common multiple, but 40 is less: 4 packs of hot dogs and 5 packs of buns.")
  (wrong-if 2 "2 is the greatest common factor of 10 and 8, not a number of hot dogs you can buy.")
  (wrong-if 18 "18 is 10 + 8. It is not a multiple of 10.")
  (hint "Multiples of 10: 10, 20, 30, 40 ... Which does 8 divide?"))
```

---

## Things that repeat

Two lights start blinking together. One blinks every 4 seconds, the
other every 6 seconds. They blink together again after the least
common multiple of 4 and 6: 12 seconds.

```check
(number
  (ask "Two buses leave a stop together. One comes back every 9 minutes, the other every 12 minutes. After how many minutes do they first meet at the stop again?")
  (answer 36) (from "9 * 4") (unit "minutes")
  (true "36 ÷ 12 = 3")
  (wrong-if 108 "108 = 9 × 12 is a time they meet, but they meet sooner, at 36 minutes.")
  (wrong-if 3 "3 is the greatest common factor of 9 and 12. Each bus comes back after 9 or 12 minutes, so 3 minutes is too soon.")
  (wrong-if 21 "21 is 9 + 12. It is not a multiple of 9 or of 12.")
  (hint "Multiples of 12: 12, 24, 36 ... Which does 9 divide?"))
```

---

## Worked example

```example
(example
  (problem "Plates come in packs of 12 and cups in packs of 9. What is the fewest packs of each so there are as many plates as cups?")
  (step "The number of plates is a multiple of 12; the number of cups is a multiple of 9.")
  (step "Multiples of 12: 12, 24, 36. 36 is the first one 9 divides.")
  (step "Plates: 36 ÷ 12 = 3 packs. Cups: 36 ÷ 9 = 4 packs.")
  (answer "3 packs of plates and 4 packs of cups, 36 of each."))
```

Now one to finish: forks come in packs of 10 and spoons in packs of 4.

```check
(number
  (ask "What is the fewest forks you can buy to have the same number of spoons?")
  (answer 20) (from "10 * 2")
  (true "20 ÷ 4 = 5")
  (wrong-if 40 "40 = 10 × 4 works, but 20 is less: 2 packs of forks, 5 packs of spoons.")
  (wrong-if 2 "2 is the greatest common factor of 10 and 4.")
  (hint "Multiples of 10: 10, 20 ... Which does 4 divide?"))
```

```check
(number
  (ask "How many packs of spoons is that?")
  (answer 5) (from "20 ÷ 4")
  (wrong-if 2 "2 is the number of packs of forks: 20 ÷ 10.")
  (hint "20 spoons, 4 to a pack."))
```

---

## Practice

```check
(number
  (ask "Ana visits the library every 6 days and Ben every 8 days. They are both there today. In how many days are they both there again first?")
  (answer 24) (from "6 * 4") (unit "days")
  (true "24 ÷ 8 = 3")
  (wrong-if 48 "48 = 6 × 8 is a day they meet, but 24 comes first.")
  (wrong-if 14 "14 is 6 + 8. Ana is there on days 6, 12, 18, 24.")
  (hint "Multiples of 8: 8, 16, 24 ..."))
```

```check
(number
  (ask "Red beads come in bags of 5 and blue beads in bags of 7. What is the fewest red beads you can buy to have as many blue?")
  (answer 35) (from "5 * 7")
  (wrong-if 12 "12 is 5 + 7. It is not a multiple of 5.")
  (wrong-if 1 "1 is the greatest common factor of 5 and 7.")
  (hint "Multiples of 7: 7, 14, 21, 28, 35."))
```

---

```check
(choice
  (ask "A drum beats every 3 seconds and a bell rings every 4 seconds. They start together. When do they next sound together?")
  (right "after 12 seconds" (true "12 ÷ 3 = 4") (true "12 ÷ 4 = 3"))
  (wrong "after 7 seconds" (true "3 + 4 = 7") "7 is 3 + 4. The drum beats at 3, 6, 9, 12, so not at 7.")
  (wrong "after 1 second" "1 is the greatest common factor of 3 and 4. Neither sounds again before 3 seconds.")
  (wrong "after 24 seconds" "They do sound together at 24, but they already did at 12.")
  (hint "Drum: 3, 6, 9, 12. Bell: 4, 8, 12."))
```

So: when two things go up in steps of different sizes and you want the first time they match, find the least common multiple.
