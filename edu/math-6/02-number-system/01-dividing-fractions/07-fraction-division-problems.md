# Fraction division problems

```lesson
(objective "Solve word problems that divide fractions, such as how many 3/4-cup servings are in 2/3 of a cup, or how wide a strip of land with length 3/4 mile and area 1/2 square mile is.")
(standards "6.NS.A.1")
(minutes 30)
```

Many real problems ask "how many groups?" or "how much in 1 group?" with fractions. Both are division.

You have 2/3 cup of yogurt. A serving is 3/4 cup. How many servings do you have?

$$ (2/3) ÷ (3/4) = (2/3) * (4/3) = 8/9 $$

You have 8/9 of a serving: not quite one whole serving.

```check
(fraction
  (ask "You have 3/4 cup of yogurt. A serving is 2/3 cup. How many servings do you have?")
  (answer 9 8) (equivalent) (true "(3/4) ÷ (2/3) = 9/8")
  (wrong-if (8 9) "That is (2/3) ÷ (3/4), the other way round. The yogurt you have, 3/4 cup, is the dividend.")
  (wrong-if (1 2) "That is (3/4) x (2/3). You want how many 2/3-cup servings fit in 3/4 cup: divide.")
  (hint "How many 2/3s fit in 3/4?")
  (hint "(3/4) x (3/2) = ?"))
```

---

## A strip of land

A strip of land is a rectangle. Its area is 1/2 square mile, and its length is 3/4 mile. How wide is it?

Area = length x width, so the width is the area divided by the length:

$$ (1/2) ÷ (3/4) = (1/2) * (4/3) $$

$$ (1/2) * (4/3) = 4/6 = 2/3 $$

The strip is 2/3 mile wide. The figure shows it inside a square mile: 6 of the 12 parts, which is 1/2.

```figure
(rect 60 40 112.5 100 'cool)
(for-range 1 4 (lambda (i) (line (+ 60 (* 37.5 i)) 40 (+ 60 (* 37.5 i)) 190 'ink 1)))
(for-range 1 3 (lambda (j) (line 60 (+ 40 (* 50 j)) 210 (+ 40 (* 50 j)) 'ink 1)))
(frame 60 40 150 150 'ink 2)
(frame 60 40 112.5 100 'ink 3)
(text 116 32 "3/4 mile" 'centre 'small)
(text 52 95 "?" 'right 'body 'bold)
(text 135 210 "1 square mile in all" 'centre 'small)
```

```check
(fraction
  (ask "A garden has area 3/8 square meter and length 3/4 meter. How wide is it, in meters?")
  (answer 1 2) (equivalent) (true "(3/8) ÷ (3/4) = 1/2")
  (wrong-if (9 32) "That multiplies the area by the length. Width = area ÷ length.")
  (wrong-if (2 1) "That is (3/4) ÷ (3/8), the other way round. Divide the area by the length.")
  (hint "Width = area ÷ length.")
  (hint "(3/8) x (4/3) = ?"))
```

---

## Multiply or divide?

Ask what the problem wants:

- How many groups of a size fit? Divide.
- How much is in 1 group, when you know part of a group? Divide.
- How much is a fraction of an amount? Multiply.

```check
(choice
  (ask "A ribbon is 3/4 yard long. You use 2/3 of it. Which finds how much you use?")
  (right "(2/3) x (3/4)" (true "(2/3) * (3/4) = 1/2"))
  (wrong "(3/4) ÷ (2/3)"
    "That finds how many 2/3-yard pieces fit in the ribbon. You want 2/3 of the ribbon: multiply.")
  (wrong "(2/3) ÷ (3/4)"
    "That asks how many 3/4s fit in 2/3. \"2/3 of it\" is a fraction of an amount: multiply.")
  (hint "\"2/3 of\" an amount is a product."))
```

---

## Worked example

```example
(example
  (problem "A ribbon is 5 1/4 yards long. You cut it into pieces 3/4 yard long. How many pieces do you get?")
  (step "The question: how many 3/4s fit in 5 1/4? Divide.")
  (step "5 1/4 = 21/4.")
  (step "(21/4) ÷ (3/4): the same denominator, so 21 ÷ 3 = 7.")
  (step "Check: 7 x (3/4) = 21/4 = 5 1/4.")
  (answer "7 pieces"))
```

```check
(number
  (ask "Now you: a bag holds 2 1/2 kilograms of rice. How many 1/4-kilogram scoops does it hold?")
  (answer 10) (unit "scoops") (from "(5/2) ÷ (1/4)")
  (wrong-if 0.625 "That is 2 1/2 x (1/4), a part of the bag. You want how many 1/4s fit in 2 1/2.")
  (hint "Each kilogram holds 4 quarters.")
  (hint "(5/2) x 4 = ?"))
```

---

## Practice

```check
(number
  (ask "A recipe uses 2/3 cup of sugar for each batch. You have 2 cups of sugar. How many batches can you make?")
  (answer 3) (unit "batches") (from "2 ÷ (2/3)")
  (wrong-if 1.3333333333 "That is 2/3 of 2 cups. You want how many 2/3s fit in 2: divide.")
  (hint "2 x (3/2) = ?"))
```

```check
(number
  (ask "Sam walks 4 1/2 miles in 1 1/2 hours, at the same pace all the way. How many miles does he walk in 1 hour?")
  (answer 3) (unit "miles") (from "(9/2) ÷ (3/2)")
  (wrong-if 6.75 "That multiplies. Miles in 1 hour: divide the miles by the hours.")
  (hint "How much in 1 group: miles ÷ hours.")
  (hint "(9/2) ÷ (3/2): halves, so 9 ÷ 3."))
```

---

```check
(fraction
  (ask "3/5 of a tank of water is 3/4 gallon. How many gallons fill the whole tank?")
  (answer 5 4) (equivalent) (true "(3/4) ÷ (3/5) = 5/4")
  (wrong-if (9 20) "That is 3/5 of 3/4 gallon. The 3/4 gallon is only 3/5 of the tank: divide.")
  (hint "1/5 of the tank: (3/4) ÷ 3 = 1/4 gallon."))
```

```check
(number
  (ask "5/6 pound of trail mix is put into bags of 1/6 pound each. How many bags?")
  (answer 5) (unit "bags") (from "(5/6) ÷ (1/6)")
  (wrong-if 0.1388888889 "That is (5/6) x (1/6). How many sixths fit in 5/6?")
  (hint "Same denominator: 5 ÷ 1."))
```

In a word problem, divide fractions to find how many groups fit or how much is in 1 group, and check by multiplying.
