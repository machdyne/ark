# Grams and kilograms

```lesson
(objective "Measure mass in grams and kilograms.")
(standards "3.MD.A.2")
(minutes 20)
(keywords "gram" "kilogram")
```

You can measure a mass and give it a number and a unit.

A **gram** is a small unit of mass. A paper clip has a mass of about 1 gram. You write grams as **g**: 1 g.

To measure in grams, put the object in one pan. Put masses you know in the other pan until the bar is level.

```figure
(define n (slider 'n 0 5 0 "100 g masses" 1))
(ms-balance "toy" (string-append (fmt n 0) " x 100 g") (if (< n 3) -1 (if (> n 3) 1 0)))
(caption (if (= n 3) "Level: the toy is 300 g." "Not level yet."))
```

```check
(number
  (ask "Add 100 g masses until the bar is level. What is the mass of the toy, in grams?")
  (answer 300) (unit "g") (from "3 * 100")
  (wrong-if 3 "3 is how many masses. Each one is 100 g, so 3 of them are 300 g.")
  (wrong-if 400 "With 4 masses the masses side goes down, so 400 g is too much. Level is at 3.")
  (hint "Move the slider until the bar is level.")
  (hint "3 masses of 100 g each."))
```

---

## The kilogram

A **kilogram** is a much bigger unit of mass. 1 kilogram is 1000 grams. That is about the mass of 1000 paper clips. You write kilograms as **kg**: 1 kg.

You use kilograms for heavier things, like a bag of potatoes or a dog.

```figure
(ms-balance "melon" "1 kg 1 kg" 0)
(caption "Level: the melon is 2 kg.")
```

```check
(number
  (ask "A melon balances 2 masses of 1 kg each. What is the mass of the melon in kilograms?")
  (answer 2) (unit "kg") (from "1 + 1")
  (wrong-if 1 "There are 2 masses of 1 kg in the pan. Together they are 2 kg.")
  (wrong-if 11 "1 kg and 1 kg make 2 kg. Add the numbers, do not write them side by side.")
  (hint "Add the masses in the other pan."))
```

```sources
(source "BIPM, The International System of Units (SI), 9th edition (2019): the kilogram; the prefix kilo means 1000")
```

---

## Grams or kilograms?

Use grams for light things, like a coin, a pencil or a leaf. Use kilograms for heavy things, like a bike, a chair or a person.

```check
(choice
  (ask "Which unit makes sense for the mass of a pencil?")
  (right "Grams")
  (wrong "Kilograms"
    "1 kilogram is about 1000 paper clips. A pencil is much lighter than that, so grams fit better.")
  (hint "Is a pencil light, like a few paper clips, or heavy?"))
```

---

## Reading the masses

When the bar is level, add up the masses in the other pan.

```figure
(ms-balance "apple" "3 masses" 0)
(caption "Level: 100 g + 50 g + 50 g")
```

```check
(number
  (ask "An apple balances 1 mass of 100 g and 2 masses of 50 g. What is its mass, in grams?")
  (answer 200) (unit "g") (from "100 + 50 + 50")
  (wrong-if 150 "There are 2 masses of 50 g. Add both of them: 100 + 50 + 50.")
  (wrong-if 3 "3 is how many masses. Add their grams: 100 + 50 + 50.")
  (hint "Add 100 + 50 + 50."))
```

---

## A worked example

```figure
(ms-balance "book" "500+200 g" 0)
(caption "Level: 500 g and 200 g")
```

```example
(example
  (problem "A book balances a 500 g mass and a 200 g mass. What is its mass?")
  (step "The bar is level, so the book has the same mass as the masses.")
  (step "Add the masses: 500 + 200.")
  (step (number (ask "500 + 200 = ?") (answer 700) (from "500 + 200")
          (wrong-if 520 "Add the hundreds: 5 hundreds and 2 hundreds are 7 hundreds.")))
  (answer "The book has a mass of 700 g."))
```

---

## Now you finish one

```figure
(ms-balance "rock" "1 kg x 4" 0)
(caption "Level: 4 masses of 1 kg")
```

The bar is level. There are 4 masses of 1 kg in the other pan.

```check
(number
  (ask "What is the mass of the rock in kilograms?")
  (answer 4) (unit "kg") (from "4 * 1")
  (wrong-if 4000 "4 kg is the same as 4000 g. But the question asks in kilograms, so the answer is 4.")
  (wrong-if 1 "Each mass is 1 kg, and there are 4 of them.")
  (hint "Each mass is 1 kg."))
```

---

## Practice

```check
(choice
  (ask "Which unit makes sense for the mass of a bike?")
  (right "Kilograms")
  (wrong "Grams"
    "A gram is about 1 paper clip. A bike is far heavier, so kilograms fit better.")
  (hint "Is a bike light or heavy?"))
```

```check
(number
  (ask "A bag of rice balances a 2 kg mass and a 1 kg mass. What is its mass in kilograms?")
  (answer 3) (unit "kg") (from "2 + 1")
  (wrong-if 2 "There is a 1 kg mass in the pan too. 2 kg + 1 kg = 3 kg.")
  (wrong-if 21 "Add the masses, do not write them side by side. 2 kg + 1 kg = 3 kg.")
  (hint "Add all the kilograms in the pan."))
```

---

```check
(choice
  (ask "Which is heavier: 1 kilogram or 1 gram?")
  (right "1 kilogram" (true "1000 > 1"))
  (wrong "1 gram"
    "1 gram is about 1 paper clip. 1 kilogram is 1000 grams, so it is much heavier.")
  (wrong "They are the same"
    "Both say 1, but the units are different. 1 kilogram is 1000 grams.")
  (hint "How many grams are in 1 kilogram?"))
```

```check
(number
  (ask "A toy balances 3 masses of 20 g. What is its mass?")
  (answer 60) (unit "g") (from "3 * 20")
  (wrong-if 23 "There are 3 masses, each 20 g. Add 20 + 20 + 20.")
  (wrong-if 20 "20 g is 1 mass. There are 3 of them.")
  (hint "20 + 20 + 20 = ?"))
```

Now you can measure mass in grams (g) for light things and kilograms (kg) for heavy things.

# Lecture

## How much mass?

You know that a balance shows which thing has more mass.

Now you want a number. How much mass does this toy have?

For that, you need a unit. A unit is a mass that everyone agrees on.

```figure
(ms-balance "toy" (if (>= (said) 1) "?" #f) -1)
(if (>= (said) 1) (text 160 36 "how much?" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 214 "you need a unit" 'centre 'small))
```

---

## The gram

A gram is a small unit of mass.

A paper clip has a mass of about 1 gram.

You write grams with the letter g. So 1 gram is 1 g, and 5 grams is 5 g.

```figure
(still (text 160 36 "gram: a small unit" 'centre 'body 'bold))
(if (>= (said) 1) (ms-balance "clip" "1 g" 0) (ms-balance #f #f 0))
(if (>= (said) 2) (text 160 214 "1 gram = 1 g" 'centre 'small 'bold))
```

---

## Measuring a toy

To measure, put the toy in one pan.

Then put 100 g masses in the other pan, one at a time. The toy side stays down.

With 3 masses, the bar is level. So the toy has the same mass as 3 masses of 100 g. That is 300 g.

```figure
(define n (cond ((= (said) 0) 0) ((= (said) 1) (modulo (floor (/ (seconds) 1.2)) 3)) (else 3)))
(ms-balance "toy" (string-append (fmt n 0) " x 100 g") (if (< n 3) -1 0))
(if (>= (said) 2)
  (begin
    (text 160 36 "level: 300 g" 'centre 'body 'bold)
    (text 160 214 "3 x 100 = 300" 'centre 'small)))
```

---

## The kilogram

For heavy things, the number of grams gets very big. So there is a bigger unit, the kilogram.

1 kilogram is 1000 grams. That is about the mass of 1000 paper clips.

You write kilograms as kg. You use them for heavy things, like a dog or a bag of potatoes.

```figure
(still (text 160 36 "kilogram: a big unit" 'centre 'body 'bold))
(if (>= (said) 1) (ms-balance "1 kg" "1000 g" 0) (ms-balance #f #f 0))
(if (>= (said) 1) (text 160 214 "about 1000 paper clips" 'centre 'small))
```

---

## Grams or kilograms?

How do you choose? Think about how heavy the thing is.

Use grams for light things, like a coin, a pencil or a leaf.

Use kilograms for heavy things, like a bike, a chair or a person.

Ask yourself: is it about as light as a few paper clips? Then grams fit best.

```figure
(still
  (text 90 50 "grams: g" 'centre 'body 'bold)
  (text 230 50 "kilograms: kg" 'centre 'body 'bold)
  (line 160 36 160 170 'ink 1))
(if (>= (said) 1)
  (begin
    (text 90 90 "a coin" 'centre 'small)
    (text 90 114 "a pencil" 'centre 'small)
    (text 90 138 "a leaf" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 230 90 "a bike" 'centre 'small)
    (text 230 114 "a chair" 'centre 'small)
    (text 230 138 "a person" 'centre 'small)))
(if (>= (said) 3) (text 160 200 "light: grams. heavy: kilograms." 'centre 'small 'bold))
```

---

## Add up the masses

Often the other pan holds masses of different sizes.

This apple balances 1 mass of 100 g and 2 masses of 50 g.

Add them all up. 100 + 50 + 50 = 200. So the apple is 200 g.

```figure
(if (>= (said) 1) (ms-balance "apple" "100+50+50" 0) (ms-balance "apple" #f -1))
(if (>= (said) 2)
  (begin
    (text 160 36 "the apple: 200 g" 'centre 'body 'bold)
    (text 160 214 "100 + 50 + 50 = 200" 'centre 'small)))
```

---

## A slip to watch for

A toy balances 4 masses. Each mass is 20 g.

Some people say the toy is 4 g. But 4 is how many masses there are, not how many grams.

Count the grams instead: 20, 40, 60, 80. The toy is 80 g.

```figure
(still (ms-balance "toy" "4 x 20 g" 0))
(if (>= (said) 1) (text 160 36 "not 4 g" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 192 "20, 40, 60, 80" 'centre 'small)
    (text 160 214 "the toy: 80 g" 'centre 'body 'bold)))
```

---

## An example, slowly

A pumpkin balances a 2 kg mass and 2 masses of 1 kg.

First, look at the bar. It is level. So the pumpkin has the same mass as the masses.

Next, add the masses. 2 + 1 + 1 = 4.

Last, write the unit. The pumpkin is 4 kg, not 4 g.

```figure
(still (ms-balance "pumpkin" "2+1+1 kg" 0))
(if (>= (said) 1) (text 160 36 "level: the same mass" 'centre 'small))
(if (>= (said) 2) (text 160 192 "2 + 1 + 1 = 4" 'centre 'small))
(if (>= (said) 3) (text 160 214 "4 kg" 'centre 'body 'bold))
```

---

## In short

A gram is a small unit. A paper clip is about 1 g.

A kilogram is a big unit. 1 kilogram is 1000 grams, written 1 kg.

Always write the unit. 1 kg is much more than 1 g, even though both say 1.

```figure
(still
  (ms-balance "1 kg" "1 g" -1)
  (text 160 36 "1 g: about 1 paper clip" 'centre 'small))
(if (>= (said) 1) (text 160 192 "1 kg = 1000 g" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 214 "always write the unit" 'centre 'small))
```
