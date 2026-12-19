# Scaling a recipe

```lesson
(objective "Scale a recipe up or down for more or fewer people.")
(minutes 20)
(keywords "scale (a recipe)")
```

A recipe for 4 that you need for 6, or for 2: every amount changes by
the same number, so the dish tastes the same.

To **scale** a recipe is to change every amount in it by the same
number, so the amounts stay in the same ratio. For twice as many
people, double everything; for half as many, halve everything.

| Chili for 4 | for 8 (double) | for 2 (half) |
|---|---|---|
| 2 onions | 4 onions | 1 onion |
| 2 cans of beans | 4 cans | 1 can |
| 6 spoonfuls of spice | 12 spoonfuls | 3 spoonfuls |

```check
(number
  (ask "A soup for 4 uses 6 carrots. How many carrots for 8 people?")
  (answer 12) (from "6 * 8 / 4")
  (wrong-if 10 "Adding 4 carrots for 4 more people does not keep the ratio. 8 people is twice 4, so double: 12.")
  (wrong-if 3 "8 people is more than 4, so you need more carrots, not fewer.")
  (hint "8 people is how many times 4 people?"))
```

---

## The number to multiply by

When it is not simply double or half, find the amount for 1 person
first, then multiply.

For 6 people from a recipe for 4: one person needs a quarter of each
amount, then 6 people need 6 times that. That is the same as
multiplying by $6/4 = 1 1/2$.

```example
(example
  (problem "Pancakes for 4 use 2 eggs and 8 spoonfuls of flour. How much for 6?")
  (step "The number to multiply by is 6/4 = 1.5.")
  (step "Eggs: 2 * 1.5 = 3.")
  (step "Flour: 8 * 1.5 = 12 spoonfuls.")
  (answer "3 eggs and 12 spoonfuls of flour"))
```

```example
(example
  (problem "A stew for 6 uses 9 potatoes. How many for 4?")
  (step "One person: 9 ÷ 6 = 1.5 potatoes.")
  (step (number (ask "How many potatoes for 4 people?") (answer 6) (from "9 / 6 * 4")
    (wrong-if 7 "Taking 2 potatoes away for 2 fewer people does not keep the ratio. 1.5 potatoes each, times 4.")))
  (answer "6 potatoes"))
```

---

## Things that do not scale

Some things in a recipe do not change in the same ratio. Cooking time
and the oven setting often stay much the same when you double a
recipe; a bigger pot may need longer. Scale the ingredients; for time,
follow the recipe and check the food.

```check
(choice
  (ask "A cake for 8 bakes for 40 minutes. You make it for 4 in a smaller tin. Which is most sensible?")
  (right "Start checking it before 40 minutes")
  (wrong "Bake it for exactly 20 minutes" "Baking time does not halve with the amounts. A smaller cake may need a little less time, but not half: check it.")
  (wrong "Bake it for 80 minutes" "Fewer ingredients do not need more time. A smaller cake usually needs a little less.")
  (hint "Do cooking times change in the same ratio as amounts?"))
```

---

## Practice

```check
(number
  (ask "A drink for 2 uses 3 spoonfuls of syrup. How many spoonfuls for 10 people?")
  (answer 15) (from "3 * 10 / 2")
  (wrong-if 11 "Adding 8 for 8 more people does not keep the ratio. 10 people is 5 times 2, so 5 times 3.")
  (hint "10 people is how many times 2?"))
```

```check
(number
  (ask "Rice for 6 uses 3 mugs of water. How many mugs of water for 4 people?")
  (answer 2) (from "3 / 6 * 4")
  (wrong-if 1 "Taking 2 away for 2 fewer people does not keep the ratio. Each person needs half a mug: 4 halves.")
  (hint "One person needs 3 ÷ 6 mugs."))
```

```check
(number
  (ask "A recipe for 4 uses 10 spoonfuls of oats. How many spoonfuls for 6?")
  (answer 15) (from "10 * 6 / 4")
  (wrong-if 12 "Adding 2 for 2 more people does not keep the ratio. Multiply by 6/4 = 1.5: 10 * 1.5.")
  (hint "Multiply by 6/4, which is 1.5."))
```

To scale a recipe, multiply every amount by the new number of people
divided by the old one.

# Lecture

## More people, or fewer

You have a recipe for 4 people. Tonight there are 6 at the table. Or
perhaps only 2. What happens to the amounts?

The answer is to scale the recipe. To scale it is to change every
amount in it by the same number.

Then the amounts stay in the same ratio to each other. The dish tastes
the same: there is simply more of it, or less.

```figure
(still
  (text 160 40 "the recipe: for 4" 'centre 'small)
  (ring 100 66 12 'ink 1.5) (ring 140 66 12 'ink 1.5)
  (ring 180 66 12 'ink 1.5) (ring 220 66 12 'ink 1.5)
  (text 160 104 "tonight: for 6" 'centre 'small)
  (for-range 0 6 (lambda (i) (ring (+ 60 (* 40 i)) 130 12 'ink 1.5))))
(if (>= (said) 1) (text 160 176 "every amount x the same number" 'centre 'small))
(if (>= (said) 2) (text 160 204 "same ratio, same taste" 'centre 'body 'bold))
```

---

## Double or half

Take a chili for 4 people. It uses 2 onions, 2 cans of beans and 6
spoonfuls of spice.

For 8 people, twice as many, double everything: 4 onions, 4 cans and
12 spoonfuls of spice.

For 2 people, half as many, halve everything: 1 onion, 1 can and 3
spoonfuls.

```figure
(still
  (text 190 50 "for 4" 'right 'small 'bold)
  (text 28 80 "onions" 'left 'small)
  (text 28 104 "cans of beans" 'left 'small)
  (text 28 128 "spoons of spice" 'left 'small)
  (text 190 80 "2" 'right 'small)
  (text 190 104 "2" 'right 'small)
  (text 190 128 "6" 'right 'small))
(if (>= (said) 1)
  (begin
    (text 240 50 "for 8" 'right 'small 'bold)
    (text 240 80 "4" 'right 'small)
    (text 240 104 "4" 'right 'small)
    (text 240 128 "12" 'right 'small)
    (text 240 164 "double" 'right 'small)))
(if (>= (said) 2)
  (begin
    (text 292 50 "for 2" 'right 'small 'bold)
    (text 292 80 "1" 'right 'small)
    (text 292 104 "1" 'right 'small)
    (text 292 128 "3" 'right 'small)
    (text 292 164 "half" 'right 'small)))
```

---

## Adding does not work

A soup for 4 people uses 6 carrots. How many carrots for 8 people?

It is tempting to say: 4 more people, so 4 more carrots, 10 in all. But
then each person gets only one and a quarter carrots, not one and a
half. The soup has changed.

Eight people is twice 4 people. So double the carrots: 12. Each person
still gets one and a half.

Scaling always multiplies or divides. Adding the same amount to every
line is the most common slip.

```figure
(define (carrots y n role)
  (for-range 0 n (lambda (i) (rect (+ 130 (* 12 i)) y 8 16 role))))
(still
  (text 24 52 "for 4: 6" 'left 'small)
  (carrots 38 6 'warm)
  (text 130 72 "1.5 each" 'left 'small))
(if (>= (said) 1)
  (begin
    (text 24 100 "add 4: 10" 'left 'small)
    (carrots 86 10 'grey)
    (text 130 120 "1.25 each" 'left 'small)))
(if (>= (said) 2)
  (begin
    (text 24 156 "x 2: 12" 'left 'small 'bold)
    (carrots 142 12 'warm)
    (text 130 176 "1.5 each" 'left 'small 'bold)))
(if (>= (said) 3) (text 160 206 "multiply, never add" 'centre 'body 'bold))
```

---

## One person first

When the new number is not simply double or half, work out the amount
for one person first.

A stew for 6 people uses 9 potatoes. One person's share is 9 divided
by 6: one and a half potatoes.

Then 4 people need 4 times that. Four times one and a half is 6
potatoes.

The slip here is to take away 2 potatoes for 2 fewer people, and use 7.
That breaks the ratio again.

```figure
(still
  (frame 20 80 80 50 'ink 1.5)
  (text 60 100 "for 6" 'centre 'small)
  (text 60 122 "9" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (arrow 102 105 118 105 'ink 1.5)
    (frame 120 80 80 50 'ink 1.5)
    (text 160 100 "for 1" 'centre 'small)
    (text 160 122 "1.5" 'centre 'body 'bold)
    (text 160 160 "9 / 6 = 1.5" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (arrow 202 105 218 105 'ink 1.5)
    (frame 220 80 80 50 'ink 1.5)
    (text 260 100 "for 4" 'centre 'small)
    (text 260 122 "6" 'centre 'body 'bold)
    (text 160 182 "1.5 x 4 = 6" 'centre 'small)))
(if (>= (said) 3) (text 160 210 "not 9 - 2 = 7" 'centre 'small 'bold))
```

---

## The number to multiply by

There is a quicker way to say the same thing. Divide the new number of
people by the old one. That is the number to multiply every amount by.

Pancakes for 4 use 2 eggs and 8 spoonfuls of flour. For 6 people, the
number is 6 over 4, which is one and a half.

Eggs: 2 times one and a half is 3. Flour: 8 times one and a half is 12
spoonfuls.

It is the same as the one-person way. A quarter of each amount, taken
six times over.

```figure
(still (text 160 44 "multiply by new / old" 'centre 'body 'bold))
(if (>= (said) 1) (math 160 92 "6/4 = 1.5" 24))
(if (>= (said) 2)
  (begin
    (text 160 138 "eggs: 2 x 1.5 = 3" 'centre 'small)
    (text 160 162 "flour: 8 x 1.5 = 12" 'centre 'small)))
(if (>= (said) 3) (text 160 204 "the same as: 1/4, six times" 'centre 'small 'bold))
```

---

## Rice for a crowd, slowly

Here is one slowly. A curry for 4 people uses 300 grams of rice. You
are cooking for 10.

First, check the direction. More people means more rice, so the answer
must be more than 300.

The number to multiply by is 10 over 4, which is two and a half.

Three hundred times 2 is 600, and half of 300 is 150. Together, that
makes 750 grams.

Check it another way. 750 divided by 10 is 75 grams each, and 75 times
4 is 300. It agrees.

```figure
(still (text 160 44 "for 4: 300 g of rice" 'centre 'small))
(if (>= (said) 1) (text 160 70 "for 10: more than 300" 'centre 'small))
(if (>= (said) 2) (text 160 98 "10 / 4 = 2.5" 'centre 'small))
(if (>= (said) 3)
  (begin
    (text 160 126 "300 x 2.5 = 600 + 150" 'centre 'small)
    (text 160 152 "= 750 g" 'centre 'body 'bold)))
(if (>= (said) 4)
  (begin
    (text 160 186 "check: 750 / 10 = 75 g each" 'centre 'small)
    (text 160 208 "75 x 4 = 300" 'centre 'small)))
```

---

## Awkward amounts

Sometimes the answer is not a neat number. A sauce for 4 uses 3 eggs.
For 6 people, that is 3 times one and a half: four and a half eggs.

In the kitchen, round to something you can measure, such as 4 eggs or 5.
For a pinch of salt or a little spice, go by taste.

Work out the exact amount first, then round. Rounding early, before
you multiply, can take you further from the right amount.

```figure
(still
  (text 24 70 "for 4" 'left 'small)
  (ring 110 66 10 'ink 1.5) (ring 140 66 10 'ink 1.5) (ring 170 66 10 'ink 1.5)
  (text 24 124 "for 6" 'left 'small)
  (ring 110 120 10 'ink 1.5) (ring 140 120 10 'ink 1.5)
  (ring 170 120 10 'ink 1.5) (ring 200 120 10 'ink 1.5)
  (arc 230 120 10 90 270 'ink 1.5)
  (line 230 110 230 130 'ink 1.5)
  (text 290 124 "4.5" 'right 'small 'bold))
(if (>= (said) 1) (text 160 168 "round: 4 eggs or 5" 'centre 'small))
(if (>= (said) 2) (text 160 204 "exact first, then round" 'centre 'body 'bold))
```

---

## What does not scale

Scaling is for the ingredients. Other things in a recipe do not follow
the same ratio.

Double a stew, and the oven setting stays the same. The cooking time
stays much the same too, though a bigger pot may need longer.

Halve a cake that bakes for 40 minutes, and bake it in a smaller tin. It
will not take 20 minutes. It may need a little less than 40, so start
checking it before then.

For time, follow the recipe and check the food.

```figure
(still
  (text 90 48 "scales" 'centre 'body 'bold)
  (text 90 76 "onions" 'centre 'small)
  (text 90 96 "beans" 'centre 'small)
  (text 90 116 "spice" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 230 48 "does not" 'centre 'body 'bold)
    (text 230 76 "oven setting" 'centre 'small)
    (text 230 96 "cooking time" 'centre 'small)))
(if (>= (said) 2) (text 160 160 "half a cake: not 20 minutes" 'centre 'small))
(if (>= (said) 3) (text 160 200 "check the food" 'centre 'body 'bold))
```

---

## In short

To scale a recipe, multiply every amount by the new number of people
divided by the old one.

Or find one person's share first, and multiply that. Never add the same
amount to every line.

Next, the practice: soups, drinks and rice.

```figure
(still (text 160 70 "multiply by new / old" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 110 "or: one person first" 'centre 'small)
    (text 160 134 "never add to every line" 'centre 'small 'bold)))
```
