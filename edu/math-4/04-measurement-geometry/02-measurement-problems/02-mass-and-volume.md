# Mass and liquid volume problems

```lesson
(objective "Solve word problems about masses and liquid volumes, including amounts with simple fractions or decimals of a unit.")
(standards "4.MD.A.2")
(minutes 25)
```

You can solve problems about mass and liquid volume, even with parts of a unit.

A jug holds 2 liters of juice. That is 2,000 mL. You pour 4 glasses of 250 mL each. How much juice is left?

```figure
(number-line 30 290 120 0 2000 250 500)
(nl-jump 0 250 'warm)
(nl-jump 250 500 'warm)
(nl-jump 500 750 'warm)
(nl-jump 750 1000 'warm)
(nl-mark 2000 'ink "2 L")
(caption "Juice in milliliters")
```

4 glasses: $4 * 250 = 1000$ mL. Left: $2000 - 1000 = 1000$ mL.

```check
(number
  (ask "How many milliliters are left?")
  (answer 1000) (unit "mL") (from "2000 - 4 * 250")
  (wrong-if 1750 "That takes away just 1 glass. You pour 4 glasses: 4 × 250 = 1,000 mL.")
  (wrong-if 1996 "That takes away 4 mL. Each glass is 250 mL.")
  (hint "4 × 250 = 1,000."))
```

---

## Half a unit

Half of a liter is half of 1,000 mL. $1000 ÷ 2 = 500$. So 1/2 L = 500 mL.

In the same way, 1/2 kg = 500 g.

```check
(number
  (ask "A bag of flour has a mass of 1/2 kg. How many grams is that?")
  (answer 500) (unit "g") (from "1000 / 2")
  (wrong-if 50 "Half of 1,000 is 500, not 50. 1 kg is 1,000 g.")
  (wrong-if 2000 "That doubles. Half means share 1,000 g into 2 equal parts.")
  (hint "1 kg = 1,000 g. What is half of 1,000?"))
```

---

## A quarter of a unit

1/4 L is 1 of 4 equal parts of 1,000 mL. $1000 ÷ 4 = 250$. So 1/4 L = 250 mL.

```check
(number
  (ask "A bottle holds 1/4 L of water. How many milliliters is that?")
  (answer 250) (unit "mL") (from "1000 / 4")
  (wrong-if 4000 "That multiplies. A quarter is 1 of 4 equal parts: divide.")
  (wrong-if 25 "1,000 ÷ 4 is 250. Check: 4 × 250 = 1,000.")
  (hint "4 × ? = 1,000"))
```

---

## A decimal amount

0.5 is the same as 5/10, and that is 1/2. So 0.5 L = 500 mL, and 1.5 L = 1,000 mL + 500 mL = 1,500 mL.

```check
(number
  (ask "A pot holds 1.5 L of soup. How many milliliters is that?")
  (answer 1500) (unit "mL") (from "1000 + 1000 / 2")
  (wrong-if 15 "1.5 L is 1 and a half liters. Each liter is 1,000 mL.")
  (wrong-if 1005 "0.5 L is half a liter: 500 mL, not 5 mL.")
  (hint "1 L = 1,000 mL; 0.5 L = 500 mL."))
```

---

## A worked example

```example
(example
  (problem "A melon has a mass of 2 kg. An apple has a mass of 200 g. How much more is the melon?")
  (step "Write both in grams: 2 kg = 2,000 g.")
  (step "Subtract: 2,000 - 200.")
  (step (number (ask "2,000 - 200 = ?") (answer 1800) (unit "g") (from "2000 - 200")
          (wrong-if 0 "2 kg and 200 g are not the same. Write 2 kg as 2,000 g first.")))
  (answer "The melon is 1,800 g more."))
```

---

## Practice

```check
(number
  (ask "3 boxes each have a mass of 4 kg. What is their mass in all, in kilograms?")
  (answer 12) (unit "kg") (from "3 * 4")
  (wrong-if 7 "That adds 3 + 4. There are 3 boxes of 4 kg each: 3 × 4.")
  (hint "3 × 4 = ?"))
```

```check
(number
  (ask "A pitcher holds 1 L. You pour out 1/4 L. How many milliliters are left?")
  (answer 750) (unit "mL") (from "1000 - 1000 / 4")
  (wrong-if 250 "250 mL is what you poured out. What is left is 1,000 - 250.")
  (wrong-if 996 "1/4 L is 250 mL, not 4 mL.")
  (hint "1/4 L = 250 mL."))
```

---

```check
(number
  (ask "6 kg of rice is shared into 3 equal bags. What is the mass of each bag, in grams?")
  (answer 2000) (unit "g") (from "6 * 1000 / 3")
  (wrong-if 2 "2 is in kilograms. The question asks for grams: 2 kg = 2,000 g.")
  (wrong-if 18000 "That multiplies. Sharing into bags means divide.")
  (hint "6 ÷ 3 = 2 kg.")
  (hint "2 kg = ? g"))
```

To solve mass and liquid volume problems, write the amounts in the same unit, then add, subtract, multiply or divide.

# Lecture

## The same unit first

A jug holds 2 liters of juice. You pour 4 glasses of 250 milliliters
each. How much juice is left?

The jug is in liters. The glasses are in milliliters. First, write both
in the same unit.

1 liter is 1,000 milliliters. So 2 liters is 2,000 milliliters.

```figure
(still
  (rect 42 30 76 160 'warm)
  (frame 40 30 80 160 'ink 2)
  (for-range 1 5
    (lambda (k)
      (line 120 (- 190 (* 40 k)) 128 (- 190 (* 40 k)) 'ink 1))))
(if (>= (said) 1) (text 245 80 "L and mL?" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 132 154 "500 mL" 'small)
    (text 132 114 "1,000 mL" 'small)
    (text 132 74 "1,500 mL" 'small)
    (text 132 34 "2,000 mL" 'small)
    (text 160 215 "2 L = 2,000 mL" 'centre 'body 'bold)))
```

---

## Pour, then subtract

Now pour. Each glass takes 250 milliliters out of the jug.

4 glasses take 4 times 250. That is 1,000 milliliters.

Then subtract. 2,000 minus 1,000 is 1,000. There are 1,000 milliliters
left. That is 1 liter.

```figure
(define k (if (>= (said) 1) 4 (min 4 (floor (modulo (seconds) 6)))))
(define h (* 0.08 (- 2000 (* 250 k))))
(still
  (frame 40 30 80 160 'ink 2)
  (text 132 114 "1,000 mL" 'small)
  (text 132 34 "2,000 mL" 'small))
(rect 42 (- 190 h) 76 h 'warm)
(for-range 0 4
  (lambda (i)
    (if (< i k) (rect (+ 202 (* 24 i)) 160 18 30 'warm))
    (frame (+ 200 (* 24 i)) 150 22 40 'ink 1.5)))
(if (>= (said) 1) (text 240 70 "4 x 250 = 1,000" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 240 100 "2,000 - 1,000" 'centre 'small)
    (text 240 120 "= 1,000 mL" 'centre 'small 'bold)
    (text 160 215 "1 liter left" 'centre 'body 'bold)))
```

---

## Half and a quarter

Some problems use parts of a unit. What is half a liter?

Half of 1,000 milliliters is 1,000 divided by 2. That is 500
milliliters.

A quarter of a liter is 1 of 4 equal parts. 1,000 divided by 4 is 250
milliliters.

Kilograms work the same way. Half a kilogram is 500 grams. A quarter of
a kilogram is 250 grams.

```figure
(still
  (text 35 70 "1 L" 'centre 'small)
  (text 35 140 "1 L" 'centre 'small))
(frac-bar-at 60 50 220 30 2 1 'warm)
(if (>= (said) 1) (text 170 105 "1/2 L = 500 mL" 'centre 'body))
(if (>= (said) 2)
  (begin
    (frac-bar-at 60 120 220 30 4 1 'cool)
    (text 170 175 "1/4 L = 250 mL" 'centre 'body)))
(if (>= (said) 3) (text 160 210 "1/2 kg = 500 g    1/4 kg = 250 g" 'centre 'small 'bold))
```

---

## A decimal of a unit

Sometimes the part is a decimal. 0.5 is 5 tenths, and 5 tenths is a
half.

So 0.5 liter is 500 milliliters.

A pot holds 1.5 liters of soup. That is 1 liter, and a half liter more.

So it holds 1,000 plus 500. That makes 1,500 milliliters.

```figure
(text 160 50 "0.5 = 5/10 = 1/2" 'centre 'body)
(if (>= (said) 1) (text 160 80 "0.5 L = 500 mL" 'centre 'body))
(if (>= (said) 2)
  (begin
    (m4p3-wholes 110 110 170 28 3 2 'warm)
    (text 100 130 "1 L" 'right 'small)
    (text 100 166 "0.5 L" 'right 'small)))
(if (>= (said) 3) (text 160 210 "1,000 + 500 = 1,500 mL" 'centre 'body 'bold))
```

---

## How many days?

Kofi's dog eats 250 grams of food each day. A bag holds 3 kilograms.
How many days does the bag last?

Same unit first. 3 kilograms is 3,000 grams.

Now share 3,000 grams into parts of 250 grams each.

4 parts of 250 make 1,000 grams, 1 kilogram. So 3 kilograms make 3
times 4 parts. That is 12. The bag lasts 12 days.

```figure
(define k (if (>= (said) 3) (min 12 (floor (* 1.5 (modulo (seconds) 10)))) 0))
(still
  (frac-bar-at 70 50 200 28 4 0 'warm)
  (frac-bar-at 70 86 200 28 4 0 'warm)
  (frac-bar-at 70 122 200 28 4 0 'warm))
(if (>= (said) 1)
  (begin
    (text 40 69 "1 kg" 'centre 'small)
    (text 40 105 "1 kg" 'centre 'small)
    (text 40 141 "1 kg" 'centre 'small)
    (text 160 30 "3 kg = 3,000 g" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 178 "each part: 250 g" 'centre 'small))
(if (> k 0) (m4p3-wholes 70 50 200 28 k 4 'warm))
(if (>= (said) 3) (text 160 210 (string-append (fmt k 0) (if (= k 1) " day" " days")) 'centre 'big 'bold))
```

---

## A mistake to watch for

Watch out for mixed units. A bucket holds 2 liters of water. Then 300
milliliters spill out.

Some people write 300 minus 2, and get 298. But the 2 means liters,
not milliliters.

Change first. 2 liters is 2,000 milliliters.

Now subtract. 2,000 minus 300 is 1,700 milliliters left.

```figure
(still (text 160 36 "2 L, then 300 mL spill" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 80 "300 - 2 = 298" 'centre 'body)
    (line 100 76 220 76 'bad 2)))
(if (>= (said) 2) (text 160 125 "2 L = 2,000 mL" 'centre 'body))
(if (>= (said) 3) (text 160 180 "2,000 - 300 = 1,700 mL" 'centre 'big 'bold))
```

---

## An example, slowly

Let's solve one slowly. A loaf of bread needs half a kilogram of flour.
How much flour do 3 loaves need?

Half a kilogram is 500 grams.

3 loaves need 3 times 500. That is 1,500 grams.

1,500 grams is 1 kilogram and 500 grams. That is 1 and a half
kilograms.

```figure
(still (text 160 36 "3 loaves, 1/2 kg each" 'centre 'body 'bold))
(for-range 0 3
  (lambda (i)
    (circle (+ 80 (* 80 i)) 90 26 'warm)
    (ring (+ 80 (* 80 i)) 90 26 'ink 1.5)
    (if (>= (said) 1) (text (+ 80 (* 80 i)) 140 "500 g" 'centre 'small))))
(if (>= (said) 2) (text 160 175 "3 x 500 = 1,500 g" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 205 "= 1 kg and 500 g" 'centre 'body))
```

---

## In short

Write every amount in the same unit first.

Then add, subtract, multiply or divide, as the problem needs.

Half a liter is 500 milliliters, and a quarter is 250. Grams in a
kilogram work the same way.

```figure
(still (text 160 50 "same unit first" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 100 "then add, subtract, multiply or divide" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 155 "1/2 L = 500 mL   1/4 L = 250 mL" 'centre 'small)
    (text 160 180 "1/2 kg = 500 g   1/4 kg = 250 g" 'centre 'small)))
```
