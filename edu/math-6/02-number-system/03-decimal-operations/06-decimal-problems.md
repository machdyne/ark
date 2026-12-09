# Decimal word problems

```lesson
(objective "Solve multi-step word problems with all four operations on decimals, such as the cost per liter of a 2.5-liter bottle, and check with estimates.")
(standards "6.NS.B.3")
(minutes 30)
```

Real problems with money and measures mix all four operations on decimals. Estimate first, so you can tell whether an answer makes sense.

A 2.5-liter bottle of juice costs \$3.45. What is the cost per liter?

Estimate: $3.5 ÷ 2.5$ is a little more than 1. Now divide: multiply both by 10, then $34.5 ÷ 25 = 1.38$. The juice costs \$1.38 per liter.

```check
(text
  (ask "A 1.5-liter bottle costs 2.37 dollars. What is the cost per liter, in dollars?")
  (accept "1.58") (accept "1.580")
  (true "2.37 ÷ 1.5 = 1.58")
  (wrong-if "3.555" "That multiplies. Cost per liter: divide the cost by the liters.")
  (wrong-if "0.63" "That divides the liters by the cost. Per liter: cost ÷ liters.")
  (hint "Multiply both by 10: 23.7 ÷ 15."))
```

---

## Two steps

You buy 3 notebooks at \$2.75 each and a pen for \$1.89. You pay with a 20-dollar bill. What is your change?

1. The notebooks: $3 * 2.75 = 8.25$.
2. All together: $8.25 + 1.89 = 10.14$.
3. The change: $20 - 10.14 = 9.86$.

Estimate: about $3 * 3 + 2 = 11$ spent, so about 9 dollars change.

```check
(text
  (ask "You buy 4 bottles of water at 1.35 dollars each and pay with a 10-dollar bill. How many dollars of change do you get?")
  (accept "4.60") (accept "4.6")
  (true "10 - 4 * 1.35 = 4.6")
  (wrong-if "5.4" "5.40 dollars is what you spend. The change is 10 - 5.40.")
  (wrong-if "8.65" "That takes off only one bottle. 4 bottles cost 4 x 1.35 = 5.40.")
  (hint "First find 4 x 1.35."))
```

---

## Does it make sense?

An estimate shows a misplaced decimal point or the wrong operation.

```check
(choice
  (ask "Fabric costs 6.80 dollars per meter. Leo buys 4.5 meters and says it costs 3.06 dollars. What do you say?")
  (right "That is too little: about 7 x 4 = 28 dollars, so 30.60" (true "4.5 * 6.8 = 30.6"))
  (wrong "That is right" (false "4.5 * 6.8 = 3.06")
    "4 meters at almost 7 dollars each cost about 28 dollars. 3.06 is ten times too small: 30.60.")
  (wrong "That is too much: it should be 1.51" (false "4.5 * 6.8 = 1.51")
    "1.51 would be 6.80 ÷ 4.5. For the cost of many meters, multiply: 4.5 x 6.80.")
  (hint "Estimate: 4 meters at about 7 dollars."))
```

---

## Worked example

```example
(example
  (problem "A garden is 3.6 meters long and 2.25 meters wide. Soil costs 4.50 dollars per square meter. What does soil for the whole garden cost?")
  (step "Area: 3.6 x 2.25. 36 x 225 = 8,100, and 1 + 2 = 3 decimal places: 8.100 = 8.1 square meters.")
  (step "Cost: 8.1 x 4.50 = 36.45 dollars.")
  (step "Estimate: 4 x 2 = 8 square meters, and 8 x 4.5 = 36. Close.")
  (answer "36.45 dollars"))
```

```check
(text
  (ask "Now you: apples cost 3.15 dollars per kilogram. What do 2.4 kilograms cost, in dollars?")
  (accept "7.56") (accept "7.560")
  (true "2.4 * 3.15 = 7.56")
  (wrong-if "75.6" "Estimate: 2 x 3 = 6. 75.6 is far too big: 1 + 2 = 3 decimal places.")
  (wrong-if "0.76" "That divides 2.4 by 3.15. The cost of 2.4 kilograms is 2.4 x 3.15.")
  (hint "24 x 315 = 7,560."))
```

---

## Practice

```check
(text
  (ask "A runner covers 12.6 kilometers in 3 days, the same distance each day. How many kilometers is that each day?")
  (accept "4.2") (accept "4.20")
  (true "12.6 ÷ 3 = 4.2")
  (wrong-if "37.8" "That multiplies. Each day is 1 of 3 equal parts: divide.")
  (hint "12.6 ÷ 3."))
```

```check
(text
  (ask "A rope 7.5 meters long is cut into pieces 0.25 meter long. How many pieces?")
  (accept "30")
  (true "7.5 ÷ 0.25 = 30")
  (wrong-if "3" "Multiply both by 100: 750 ÷ 25 = 30, not 75 ÷ 25.")
  (wrong-if "1.875" "That is 7.5 x 0.25. How many 0.25s fit in 7.5? Divide.")
  (hint "750 ÷ 25 = ?"))
```

---

```check
(text
  (ask "Ana has 25 dollars. She buys 2 books at 8.95 dollars each. How many dollars are left?")
  (accept "7.10") (accept "7.1")
  (true "25 - 2 * 8.95 = 7.1")
  (wrong-if "16.05" "That takes off only one book. 2 books cost 17.90 dollars.")
  (hint "2 x 8.95 = 17.90."))
```

```check
(text
  (ask "A 0.75-kilogram bag of rice costs 2.85 dollars. What is the cost per kilogram, in dollars?")
  (accept "3.80") (accept "3.8")
  (true "2.85 ÷ 0.75 = 3.8")
  (wrong-if "2.1375" "That multiplies. Per kilogram: divide the cost by the kilograms.")
  (hint "Multiply both by 100: 285 ÷ 75."))
```

In a decimal word problem, choose each operation from the question, work step by step, and check the answer with an estimate.
