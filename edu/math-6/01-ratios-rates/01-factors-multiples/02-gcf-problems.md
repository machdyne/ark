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

# Lecture

## Spotting the problem

Last time, 36 pencils and 48 erasers made 12 party bags, all the same.
That was a greatest common factor problem.

Problems like it follow a pattern. There are two amounts. You split
both into equal groups, or equal pieces. Nothing is left over.

And the question asks for the most groups, or the longest pieces. When
you hear that, think of the GCF.

```figure
(still (text 160 40 "36 pencils, 48 erasers" 'centre 'body 'bold))
(text 160 64 "12 bags, all the same" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 104 "two amounts" 'centre 'body)
    (text 160 128 "equal groups or pieces" 'centre 'body)
    (text 160 152 "none left over" 'centre 'body)))
(if (>= (said) 2) (text 160 196 "the most? the longest? GCF" 'centre 'body 'bold))
```

---

## A small case

Start small. You have 8 pens and 12 pencils. You want bags that are
all the same, with every pen and every pencil used.

Try 3 bags. The pencils split into 3 bags of 4. But the pens do not
split into 3 equal shares: 2 are left over. So 3 bags will not work.

Try 4 bags. The pens make 4 shares of 2, and the pencils make 4 shares
of 3. That works.

Can you make more than 4? 6 bags splits the pencils, but not the pens.
8 bags splits the pens, but not the pencils. No number above 4 splits
both.

```figure
(still
  (text 160 28 "8 pens, 12 pencils" 'centre 'body 'bold)
  (for-range 0 8 (lambda (i) (circle (+ 36 (* 14 i)) 52 5 'ink)))
  (for-range 0 12 (lambda (i) (rect (+ 30 (* 14 i)) 68 12 12 'cool) (frame (+ 30 (* 14 i)) 68 12 12 'ink 1)))
  (text 210 56 "pens" 'left 'small)
  (text 210 79 "pencils" 'left 'small))
(if (>= (said) 1) (text 160 110 "3 bags: the pens leave 2 over" 'centre 'small))
(if (>= (said) 2)
  (begin
    (m6p1-groups 36 124 4 2 3)
    (text 160 192 "4 bags: 2 pens, 3 pencils each" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 212 "6 bags? 8 bags? No: 4 is the most" 'centre 'small))
```

---

## Why a common factor

Why did 4 work? The 8 pens are shared equally among the bags. So the
number of bags must divide 8.

The 12 pencils are shared among the same bags. So the number of bags
must divide 12 as well.

A number that divides both is a common factor. The common factors of 8
and 12 are 1, 2 and 4. The most bags is the greatest one: 4.

```figure
(still (text 160 36 "8 pens, 12 pencils" 'centre 'body 'bold))
(m6p1-table 40 60 30 36 '(("8" "1" "2" "4" "8")))
(text 160 146 "the number of bags divides 8" 'centre 'small)
(if (>= (said) 1)
  (begin
    (m6p1-table 40 86 30 36 '(("12" "1" "2" "3" "4" "6" "12")))
    (text 160 168 "and it divides 12" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (for-each (lambda (i) (ring (+ 70 (* 36 (+ i 0.5))) 73 11 'ink 1.5)) '(0 1 2))
    (for-each (lambda (i) (ring (+ 70 (* 36 (+ i 0.5))) 99 11 'ink 1.5)) '(0 1 3))
    (text 160 200 "common: 1, 2, 4     the most: 4" 'centre 'small 'bold)))
```

---

## Two answers

Most of these problems have a second question: what goes in each
group? Take 24 pens and 36 pencils.

The GCF of 24 and 36 is 12. So you can make 12 bags.

Now share. 24 divided by 12 is 2 pens a bag. 36 divided by 12 is 3
pencils a bag.

Look at 2 and 3. Their only common factor is 1. That tells you the
bags cannot be split again, so 12 really is the most.

```figure
(define (bag x y)
  (frame x y 40 40 'grey 1)
  (circle (+ x 12) (+ y 11) 4 'ink)
  (circle (+ x 28) (+ y 11) 4 'ink)
  (for-range 0 3 (lambda (i) (rect (+ x 5 (* 11 i)) (+ y 22) 8 8 'cool))))
(still (text 160 28 "24 pens, 36 pencils" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (for-range 0 12 (lambda (k) (bag (+ 24 (* 46 (modulo k 6))) (+ 44 (* 48 (quotient k 6))))))
    (text 160 156 "GCF of 24 and 36 is 12: 12 bags" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 180 "each bag: 2 pens, 3 pencils" 'centre 'small))
(if (>= (said) 3) (text 160 206 "2 and 3 share only 1" 'centre 'body 'bold))
```

---

## Equal pieces

The same idea works for lengths. Two ribbons are 42 centimeters and 56
centimeters long.

You cut both into pieces of one length, as long as you can, with
nothing left over. So the piece length must divide 42 and 56.

The common factors of 42 and 56 are 1, 2, 7 and 14. The longest piece
is 14 centimeters.

The short ribbon makes 3 pieces, and the long one makes 4. This time
the GCF is a length, not a number of groups.

```figure
(still (text 160 34 "two ribbons" 'centre 'body 'bold))
(if (< (said) 2)
  (begin
    (frame 70 60 150 26 'ink 1.5)
    (frame 70 100 200 26 'ink 1.5)
    (text 62 78 "42 cm" 'right 'small 'bold)
    (text 62 118 "56 cm" 'right 'small 'bold))
  (m6p1-tapes 70 60 50 '(("42 cm" 3 "14") ("56 cm" 4 "14"))))
(if (>= (said) 1) (text 160 160 "a piece length divides 42 and 56" 'centre 'small))
(if (>= (said) 2) (text 160 184 "common: 1, 2, 7, 14   longest: 14 cm" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 208 "3 pieces and 4 pieces" 'centre 'small))
```

---

## Square tiles

Here is one more kind. A floor is 48 inches by 60 inches. You cover it
with square tiles, all the same size, with no cut tiles.

The side of a tile must fit along 48 inches exactly, and along 60
inches exactly. So it is a common factor of 48 and 60.

The common factors are 1, 2, 3, 4, 6 and 12. The largest tile is 12
inches on a side.

That makes 4 tiles across and 5 tiles down: 20 tiles in all.

```figure
(still
  (frame 100 40 120 150 'ink 2)
  (text 160 32 "48 in" 'centre 'small 'bold)
  (text 92 120 "60 in" 'right 'small 'bold))
(if (>= (said) 2)
  (begin
    (grid 100 40 4 5 30)
    (line 228 40 228 70 'ink 1.5)
    (text 236 60 "12 in" 'left 'small 'bold)))
(if (>= (said) 1)
  (text 160 212 (if (>= (said) 3) "4 across, 5 down: 20 tiles" "a side divides 48 and 60") 'centre 'small))
```

---

## Three mix-ups

Watch for three mix-ups. Take 30 roses and 45 tulips, made into the
most bunches that are all the same.

First: stopping too soon. 5 bunches work, with 6 roses and 9 tulips
each. But 6 and 9 still share 3, so each bunch can split again. The
GCF is 15: 15 bunches of 2 roses and 3 tulips.

Second: adding. 30 plus 45 is 75. That is the number of flowers, not
a number of bunches.

Third: a common multiple, such as 90. The bunches share the flowers,
so there can't be more bunches than the 30 roses. If your answer is
bigger than the smaller amount, look again.

```figure
(still (text 160 34 "30 roses, 45 tulips" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 70 "5 bunches: 6 roses, 9 tulips" 'centre 'small)
    (text 160 92 "15 bunches: 2 roses, 3 tulips" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 132 "75? that is all the flowers" 'centre 'small))
(if (>= (said) 3)
  (begin
    (text 160 168 "90? a common multiple" 'centre 'small)
    (text 160 200 "never more than the smaller" 'centre 'body 'bold)))
```

---

## One more, slowly

A craft club has 54 red beads and 72 blue beads. They make the most
kits that are all the same, using every bead. How many kits, and what
is in each?

The factors of 54 are 1, 2, 3, 6, 9, 18, 27 and 54.

Which of these divide 72? 1, 2, 3, 6, 9 and 18 do. 27 and 54 do not.
So the GCF is 18.

That makes 18 kits. Each gets 54 divided by 18, which is 3 red beads.
It also gets 72 divided by 18, which is 4 blue beads.

Check: 18 times 3 is 54, and 18 times 4 is 72. And 3 and 4 share only
1, so the kits can't be split again.

```figure
(text 20 34 "54 red, 72 blue: most kits?" 'body 'bold)
(if (>= (said) 1) (text 20 66 "54: 1, 2, 3, 6, 9, 18, 27, 54" 'body))
(if (>= (said) 2) (text 20 96 "in 72 too: 1, 2, 3, 6, 9, 18" 'body))
(if (>= (said) 2) (text 20 126 "GCF = 18" 'body 'bold))
(if (>= (said) 3) (text 20 156 "18 kits: 3 red, 4 blue each" 'body))
(if (>= (said) 4) (text 20 190 "18 x 3 = 54     18 x 4 = 72" 'body))
```

---

## In short

To spot a GCF problem, look for two amounts split into equal groups or
equal pieces, with none left over.

Find the GCF. It is the most groups, the longest piece or the largest
tile.

Then divide each amount by it, to see what goes in each group. Those
numbers share only 1.

```figure
(still (text 160 44 "two amounts, equal groups" 'centre 'body 'bold))
(text 160 80 "none left over" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 120 "the GCF is the most groups," 'centre 'small)
    (text 160 140 "the longest piece, the largest tile" 'centre 'small)))
(if (>= (said) 2) (text 160 186 "then divide to fill each group" 'centre 'body 'bold))
```
