# Problems with the greatest common factor

```lesson
(objective "Solve problems that need a greatest common factor, such as the most identical gift bags you can make from 24 pens and 36 pencils with none left over.")
(standards "6.NS.B.4")
(minutes 25)
```

Some problems ask for the most equal groups you can make from two
kinds of things. The greatest common factor answers them.

Look at a small case first. You have 8 pens and 12 pencils. You want
identical bags, with none left over. Each bag gets the same number of
pens and the same number of pencils.

The number of bags must divide 8 and 12, so it is a common factor.
The most bags is the greatest common factor: 4.

```figure
(m6p1-groups 32 70 4 2 3)
(label 160 150 "4 bags: 2 pens and 3 pencils each" 'small)
(caption "Circles are pens, squares are pencils")
```

```check
(choice
  (ask "Why must the number of bags be a factor of 8?")
  (right "The 8 pens are shared equally among the bags, with none left over.")
  (wrong "Because 8 is less than 12." "The size of 8 is not the reason. The pens must split into equal shares with nothing left, so the number of bags divides 8.")
  (wrong "Because each bag gets 8 pens." "Each bag gets only some of the pens. All 8 are shared equally among the bags.")
  (hint "What happens to the 8 pens?"))
```

---

## 24 pens and 36 pencils

The greatest common factor of 24 and 36 is 12. So the most identical
bags you can make is 12.

Each bag gets 24 ÷ 12 = 2 pens and 36 ÷ 12 = 3 pencils.

```check
(number
  (ask "You make 12 identical bags from 24 pens and 36 pencils. How many pencils go in each bag?")
  (answer 3) (from "36 ÷ 12")
  (wrong-if 2 "2 is the number of pens in each bag: 24 ÷ 12. The pencils: 36 ÷ 12.")
  (wrong-if 12 "12 is the number of bags. Share 36 pencils into 12 bags.")
  (hint "Share the 36 pencils among the 12 bags."))
```

---

## Flowers

```check
(number
  (ask "A florist has 18 roses and 27 tulips. What is the most identical bunches she can make, using every flower?")
  (answer 9) (from "18 ÷ 2")
  (true "27 ÷ 9 = 3")
  (wrong-if 3 "3 bunches work, but 9 bunches work too: 2 roses and 3 tulips each.")
  (wrong-if 45 "45 is the number of flowers in all. The number of bunches must divide 18 and 27.")
  (wrong-if 54 "54 is a common multiple of 18 and 27. The bunches share the flowers, so their number divides both.")
  (hint "Find the greatest common factor of 18 and 27."))
```

---

## Equal pieces

The same idea works for lengths. Two ribbons are 42 centimeters and 56
centimeters long. You cut both into pieces of one length, as long as
you can, with nothing left over.

The piece length divides 42 and 56. The longest piece is their greatest
common factor.

```check
(number
  (ask "How long is each piece, in centimeters?")
  (answer 14) (from "42 ÷ 3") (unit "cm")
  (true "56 ÷ 14 = 4")
  (wrong-if 7 "7 cm pieces work, but 14 cm pieces work too and are longer.")
  (wrong-if 2 "2 cm pieces leave nothing over, but they are not the longest. Try 14.")
  (wrong-if 98 "98 cm is both ribbons together. Each piece must fit into each ribbon a whole number of times.")
  (hint "Factors of 42: 1, 2, 3, 6, 7, 14, 21, 42.")
  (hint "Which of those divide 56?"))
```

---

## Worked example

```example
(example
  (problem "A floor is 48 inches by 60 inches. You cover it with square tiles, all the same size, with no gaps and no cut tiles. What is the largest side length the tiles can have?")
  (step "The side length must divide 48 and 60, so it is a common factor.")
  (step "Factors of 48: 1, 2, 3, 4, 6, 8, 12, 16, 24, 48.")
  (step "Of these, 1, 2, 3, 4, 6 and 12 divide 60. The greatest is 12.")
  (step "Check: 48 ÷ 12 = 4 tiles across and 60 ÷ 12 = 5 tiles down.")
  (answer "12 inches"))
```

Now one to finish: a board is 18 inches by 24 inches.

```check
(number
  (ask "What is the largest side length of square tiles that cover 18 by 24 inches exactly?")
  (answer 6) (from "18 ÷ 3") (unit "inches")
  (true "24 ÷ 6 = 4")
  (wrong-if 3 "3-inch tiles fit, but 6-inch tiles fit too and are larger.")
  (wrong-if 72 "72 is a common multiple. A tile side must fit into 18 and 24, so it divides both.")
  (hint "Find the greatest common factor of 18 and 24."))
```

---

## Practice

```check
(number
  (ask "A class has 32 boys and 40 girls. The teacher makes identical teams with no one left out. What is the most teams?")
  (answer 8) (from "32 ÷ 4")
  (true "40 ÷ 8 = 5")
  (wrong-if 4 "4 teams work, but 8 teams work too: 4 boys and 5 girls each.")
  (wrong-if 72 "72 is the number of children. The number of teams divides 32 and 40.")
  (hint "Find the greatest common factor of 32 and 40."))
```

```check
(number
  (ask "You make 8 identical teams from 32 boys and 40 girls. How many girls are on each team?")
  (answer 5) (from "40 ÷ 8")
  (wrong-if 4 "4 is the number of boys on each team: 32 ÷ 8.")
  (hint "Share 40 girls among 8 teams."))
```

---

```check
(choice
  (ask "Which problem needs the greatest common factor of 20 and 30?")
  (right "The most identical snack packs from 20 apples and 30 crackers, none left over")
  (wrong "The cost of 20 apples at 30 cents each" "That is one product: 20 × 30 cents. No sharing into equal groups is asked.")
  (wrong "How many fruits there are if you have 20 apples and 30 pears" "That is a sum: 20 + 30. No equal groups are made.")
  (hint "Look for equal groups made from two kinds of things."))
```

So: when you share two amounts into the most equal groups, or cut two lengths into the longest equal pieces, find the greatest common factor.
