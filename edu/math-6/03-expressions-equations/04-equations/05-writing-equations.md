# Writing equations for word problems

```lesson
(objective "Write an equation for a word problem, saying what the variable stands for, and solve it, such as 4 equal boxes hold 36 pens: 4b = 36.")
(standards "6.EE.B.6" "6.EE.B.7")
(minutes 25)
```

You can turn a word problem into an equation, solve it, and answer the
question.

Four equal boxes hold 36 pens in all. How many pens are in each box?

1. Say what the variable stands for: let b be the number of pens in
   one box.
2. Write the equation: 4 boxes of b pens make 36, so $4b = 36$.
3. Solve: $b = 36 ÷ 4 = 9$.
4. Answer the question: each box holds 9 pens.

```check
(choice
  (ask "6 equal bags hold 48 apples. Let a be the number of apples in one bag. Which equation fits?")
  (right "6a = 48")
  (wrong "a + 6 = 48" "That adds 6 apples once. There are 6 bags of a apples each: 6 times a.")
  (wrong "48a = 6" "That says 48 bags. There are 6 bags, holding 48 apples in all.")
  (hint "6 bags, each with a apples."))
```

---

## Adding situations

Sam had some stickers. He got 15 more, and now he has 42. Let s be the
number he had at first.

$$ s + 15 = 42 $$

Subtract 15 from both sides: $s = 27$. He had 27 stickers.

```check
(choice
  (ask "A plant grew 8 centimeters and is now 31 centimeters tall. Let h be its height before. Which equation fits?")
  (right "h + 8 = 31")
  (wrong "8h = 31" "8h is 8 times h. The plant grew by 8: add 8.")
  (wrong "h = 31 + 8" "That makes h taller than now. Before it grew, the plant was shorter.")
  (hint "Height before, plus what it grew, is the height now."))
```

---

## Say what the variable is

A variable stands for a number, so name the quantity and its unit:
"let t be the time in hours", not just "let t be time".

```figure
(m6p3-tape 30 70 260 40 4 "b" "36 pens")
(label 160 150 "b = pens in 1 box" 'body 'bold)
(label 160 180 "4b = 36, so b = 9" 'body)
(caption "4 equal boxes, 36 pens in all")
```

```check
(number
  (ask "A plant grew 8 centimeters and is now 31 centimeters tall. Solve h + 8 = 31: how tall was it before?")
  (answer 23) (from "31 - 8") (unit "centimeters")
  (wrong-if 39 "39 is 31 + 8. The plant was shorter before it grew: 31 - 8.")
  (hint "Subtract 8 from both sides."))
```

---

## Worked example

```example
(example
  (problem "A 3.6-meter ribbon is cut into equal pieces of 0.4 meter. How many pieces are there?")
  (step "Let n be the number of pieces.")
  (step "n pieces of 0.4 meter make 3.6 meters: $0.4n = 3.6$.")
  (step "Divide both sides by 0.4: $n = 3.6 ÷ 0.4 = 36 ÷ 4 = 9$.")
  (step "Check: $0.4 * 9 = 3.6$. True.")
  (answer "There are 9 pieces."))
```

Now you finish one. A class collects 450 cans in 5 equal days. Let c
be the cans for 1 day: $5c = 450$.

```check
(number
  (ask "How many cans does the class collect each day?")
  (answer 90) (from "450 ÷ 5")
  (wrong-if 445 "445 is 450 - 5. 5c is 5 times c: divide by 5.")
  (wrong-if 2250 "2250 is 450 · 5. The 450 cans are shared over 5 days.")
  (hint "450 ÷ 5."))
```

---

## Practice

```check
(number
  (ask "Mia saved some money, then earned 12.50 dollars. Now she has 40 dollars. Write m + 12.5 = 40. How much did she have at first, in dollars?")
  (answer 27.5) (from "40 - 12.5") (unit "dollars")
  (wrong-if 52.5 "52.5 is 40 + 12.5. She had less before she earned more: subtract.")
  (hint "40 - 12.50."))
```

```check
(choice
  (ask "A pack of 8 batteries costs 6 dollars. Let p be the price of 1 battery. Which equation fits?")
  (right "8p = 6")
  (wrong "6p = 8" "6p says 6 batteries cost 8 dollars. The pack has 8 batteries for 6 dollars.")
  (wrong "p + 8 = 6" "The price is not added to the count. 8 batteries at p dollars each cost 8p.")
  (hint "8 batteries, each at p dollars."))
```

---

```check
(text
  (ask "Solve 8p = 6. What is the price of 1 battery, in dollars?")
  (accept "0.75") (accept ".75") (accept "$0.75") (accept "$.75")
  (true "6 ÷ 8 = 0.75")
  (wrong-if "1.33" "That is 8 ÷ 6. Divide the cost by the number of batteries: 6 ÷ 8.")
  (wrong-if "48" "48 is 8 · 6. Divide both sides by 8.")
  (hint "6 ÷ 8."))
```

```check
(choice
  (ask "In the equation 4b = 36 for the pens, what does b stand for?")
  (right "the number of pens in one box")
  (wrong "the boxes" "A variable stands for a number. b is how many pens are in one box.")
  (wrong "the 36 pens" "36 is the total, already known. b is the unknown: pens in one box.")
  (hint "4 boxes times b makes 36 pens."))
```

So: to solve a word problem with an equation, say what the variable stands for, write the equation, solve it, check, and answer in words.
