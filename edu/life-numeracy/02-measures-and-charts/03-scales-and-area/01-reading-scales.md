# Reading scales

```lesson
(objective "Read a measuring scale by working out what each small mark is worth.")
(minutes 20)
(keywords "scale (of a measuring tool)" "interval (of a scale)")
```

You can read a kitchen scale, a measuring jug or a gauge, even when most of its marks have no numbers.

The **scale** of a measuring tool is its row of marks with numbers. Only some marks are numbered. To read the others, find the **interval**: what each small step from one mark to the next is worth.

1. Take two numbered marks next to each other.
2. Find the difference between them.
3. Count the small steps between them, and divide.

```figure
(nu2-gauge 30 100 260 0 1000 200 50 #f)
(text 160 60 "a kitchen scale, in grams" 'centre 'small)
```

```check
(number
  (ask "On this scale, how many grams is each small step worth?")
  (answer 50) (unit "g") (from "200 / 4")
  (wrong-if 1 "Each step is not 1 g here. From 0 to 200 there are 4 steps, so each is 200 / 4 = 50 g.")
  (wrong-if 40 "Count the steps, not the marks: from 0 to 200 there are 4 steps. 200 / 4 = 50.")
  (hint "How many small steps are there from 0 to 200?")
  (hint "Divide 200 by that number."))
```

---

## Reading the pointer

Now count steps from the numbered mark just below the pointer.

```figure
(nu2-gauge 30 100 260 0 1000 200 50 650)
(text 160 170 "each small step is 50 g" 'centre 'small)
```

```check
(number
  (ask "What does the scale read?")
  (answer 650) (unit "g") (from "600 + 50")
  (wrong-if 610 "The step after 600 is worth 50 g, not 10 g. So it reads 600 + 50.")
  (wrong-if 700 "The pointer is 1 step past 600, not 2. Each step is 50 g.")
  (hint "Find the numbered mark just below the pointer: 600.")
  (hint "Count the steps after it, each 50 g."))
```

---

## A different interval

Every tool can have its own interval. This measuring jug is marked every 100 mL, with 4 small steps between the numbers.

```figure
(nu2-gauge 30 100 260 0 500 100 25 175)
(text 160 60 "a measuring jug, in mL" 'centre 'small)
```

```check
(number
  (ask "What does the jug show?")
  (answer 175) (unit "mL") (from "100 + 3 * 25")
  (wrong-if 130 "Each small step here is 100 / 4 = 25 mL, not 10 mL. 3 steps past 100 is 175.")
  (hint "What is each small step worth? 100 / 4.")
  (hint "Count 3 steps past 100."))
```

---

## A worked example

```figure
(nu2-gauge 30 100 260 0 50 10 2 34)
(text 160 60 "a tire pressure gauge, in psi" 'centre 'small)
```

```example
(example
  (problem "What does this tire gauge read?")
  (step "Numbered marks go 0, 10, 20 ...: they are 10 apart.")
  (step "There are 5 small steps between them, so each step is 10 / 5 = 2.")
  (step "The pointer is 2 steps past 30: 30 + 2 * 2.")
  (answer "34 psi (pounds per square inch, a US unit of pressure)."))
```

---

## Now you

```figure
(nu2-gauge 30 100 260 0 50 10 2 46)
(text 160 60 "a tire pressure gauge, in psi" 'centre 'small)
```

```check
(number
  (ask "What does this gauge read?")
  (answer 46) (unit "psi") (from "40 + 3 * 2")
  (wrong-if 43 "That counts each step as 1. Each step is 2 here: 40 + 3 * 2.")
  (hint "Each step is worth 2.")
  (hint "The pointer is 3 steps past 40."))
```

---

## Practice

```figure
(line 30 100 290 100 'ink 1.5)
(for-range 0 9 (lambda (i) (line (+ 30 (* i 32.5)) 100 (+ 30 (* i 32.5)) (if (= 0 (modulo i 4)) 114 107) 'ink 1)))
(for-range 0 3 (lambda (i) (text (+ 30 (* i 130)) 128 i 'centre 'small)))
(arrow (+ 30 (* 5 32.5)) 64 (+ 30 (* 5 32.5)) 97 'ink 2)
(text 160 50 "a jug, in liters" 'centre 'small)
```

```check
(number
  (ask "This jug is marked in liters, with 4 steps from one liter to the next. How many liters does it show?")
  (answer 1.25) (unit "L") (from "1 + 1/4")
  (wrong-if 1.1 "Each step is a quarter of a liter, not a tenth: 1 / 4 = 0.25. One step past 1 is 1.25.")
  (wrong-if 1.5 "Half a liter would be 2 steps past 1. The pointer is 1 step past.")
  (hint "Each step is 1 / 4 of a liter.")
  (hint "Count the steps past 1."))
```

```check
(choice
  (ask "On a scale numbered 0, 20, 40, 60 with 10 small steps between numbers, what is each step worth?")
  (right "2" (true "20 / 10 = 2"))
  (wrong "10"
    "10 is how many steps there are. Each is worth the gap between numbers divided by the steps: 20 / 10.")
  (wrong "20"
    "20 is the gap between numbered marks. Divide it among the 10 steps.")
  (hint "Divide the gap between numbers by the number of steps."))
```

To read a scale, find the interval -- the gap between numbers divided by the steps -- and count steps from the last number.

# Lecture

## Marks without numbers

Kitchen scales, measuring jugs, fuel gauges. Each has a scale: a row
of marks, with numbers by some of them.

Most marks have no number at all. To read them, you need the interval:
what each small step, from one mark to the next, is worth.

Once you know the interval, every mark can be read, numbered or not.
Makers leave most numbers off on purpose, so the scale stays easy to
see at a glance.

```figure
(still
  (nu2-gauge 40 110 240 0 1000 200 50 #f)
  (text 160 60 "a kitchen scale, in grams" 'centre 'small))
(if (>= (said) 1) (text 160 190 "what is each small step worth?" 'centre 'small 'bold))
```

---

## Finding the interval

There is a simple recipe. First, take two numbered marks next to each
other. Here, 0 and 200.

Second, find the difference between them: 200.

Third, count the small steps between them. There are 4. Divide 200 by
4, and each step is worth 50 grams.

```figure
(still
  (nu2-gauge 40 110 240 0 1000 200 50 #f)
  (text 160 50 "a kitchen scale, in grams" 'centre 'small))
(line 40 84 88 84 'warm 2.5)
(line 40 78 40 90 'warm 1.5)
(line 88 78 88 90 'warm 1.5)
(if (>= (said) 1) (text 160 172 "200 - 0 = 200" 'centre 'small))
(if (>= (said) 2)
  (begin
    (for-range 0 4 (lambda (i) (arc (+ 46 (* 12 i)) 106 6 0 180 'warm 1.5)))
    (text 160 200 "200 / 4 = 50 g a step" 'centre 'body 'bold)))
```

---

## Steps, not marks

Here is the slip to watch for. Between 0 and 200 there are 5 marks, if
you count both ends. But there are only 4 steps.

Count the gaps, not the marks. It is like fence posts: 5 posts hold up
only 4 lengths of fence.

So each step is 200 divided by 4, which is 50. Divide by 5 and you
would wrongly get 40.

```figure
(still
  (line 60 110 260 110 'ink 1.5)
  (for-range 0 5 (lambda (i) (line (+ 60 (* 50 i)) 110 (+ 60 (* 50 i)) (if (or (= i 0) (= i 4)) 124 117) 'ink 1)))
  (text 50 114 "0" 'right 'small)
  (text 268 114 "200" 'left 'small))
(for-range 0 5 (lambda (i) (text (+ 60 (* 50 i)) 140 (+ i 1) 'centre 'tiny)))
(text 160 166 "5 marks" 'centre 'small)
(if (>= (said) 1)
  (begin
    (for-range 0 4 (lambda (i) (arc (+ 85 (* 50 i)) 106 24 0 180 'warm 1.5)))
    (for-range 0 4 (lambda (i) (text (+ 85 (* 50 i)) 74 (+ i 1) 'centre 'small 'bold)))
    (text 160 48 "4 steps" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 200 "200 / 4 = 50, not 200 / 5 = 40" 'centre 'small))
```

---

## Reading the pointer

Now the pointer. Find the numbered mark just below it. Here that is
200.

Then count the steps past that mark. The pointer is 3 steps past 200.

Each step is 50 grams, so 3 steps is 150. And 200 plus 150 is 350
grams.

```figure
(still
  (nu2-gauge 40 110 240 0 1000 200 50 350)
  (text 160 50 "each small step is 50 g" 'centre 'small))
(frame 74 125 28 18 'warm 1.5)
(if (>= (said) 1)
  (begin
    (for-range 0 3 (lambda (i) (arc (+ 94 (* 12 i)) 106 6 0 180 'warm 1.5)))
    (text 160 176 "3 steps past 200" 'centre 'small)))
(if (>= (said) 2) (text 160 204 "200 + 3 x 50 = 350 g" 'centre 'body 'bold))
```

---

## A different tool

Every tool can have its own interval. This measuring jug is numbered
every 100 milliliters, with 4 steps between the numbers.

So each step is 100 divided by 4: 25 milliliters.

The level is 1 step past 300. That is 300 and 25: 325 milliliters. If
you took each step as 10, you would say 310, and be wrong.

```figure
(still
  (nu2-gauge 40 110 240 0 500 100 25 325)
  (text 160 50 "a measuring jug, in mL" 'centre 'small))
(if (>= (said) 1) (text 160 176 "100 / 4 = 25 mL a step" 'centre 'small))
(if (>= (said) 2) (text 160 204 "300 + 25 = 325 mL" 'centre 'body 'bold))
```

---

## A tire gauge, slowly

One more, slowly. This tire pressure gauge reads in psi, a US unit of
pressure. Its numbers go 0, 10, 20, and so on.

The numbers are 10 apart, and there are 5 steps between them. So each
step is 10 divided by 5: 2.

The pointer is past 20. Count the steps: 4 of them. Four steps of 2
is 8, and 20 plus 8 is 28.

```figure
(still
  (nu2-gauge 40 110 240 0 50 10 2 28)
  (text 160 50 "a tire gauge, in psi" 'centre 'small))
(if (>= (said) 1) (text 160 176 "10 / 5 = 2 a step" 'centre 'small))
(if (>= (said) 2) (text 160 204 "20 + 4 x 2 = 28 psi" 'centre 'body 'bold))
```

---

## Parts of a liter

Sometimes the steps are parts of a unit. This jug is marked in liters,
with 4 steps from one liter to the next.

Each step is a quarter of a liter. As a decimal, that is 0.25.

The level is 3 steps past 0: three quarters of a liter, or 0.75. A
common slip is to read each step as a tenth.

```figure
(still
  (line 40 110 280 110 'ink 1.5)
  (for-range 0 9 (lambda (i) (line (+ 40 (* 30 i)) 110 (+ 40 (* 30 i)) (if (= 0 (modulo i 4)) 124 117) 'ink 1)))
  (for-range 0 3 (lambda (i) (text (+ 40 (* 120 i)) 138 i 'centre 'small)))
  (arrow 130 74 130 107 'ink 2)
  (text 160 50 "a jug, in liters" 'centre 'small))
(if (>= (said) 1) (text 160 176 "1 step = 1/4 L = 0.25 L" 'centre 'small))
(if (>= (said) 2) (text 160 204 "3 steps: 0.75 L" 'centre 'body 'bold))
```

---

## Between two marks

What if the pointer stops between two marks? Then you estimate.

On this part of a kitchen scale, the pointer sits halfway between 350
and 400. Half of a 50 gram step is 25 more. So it reads about 375
grams.

Saying about is honest. A scale can only be read as finely as its
marks allow.

```figure
(still
  (nu2-gauge 40 110 240 300 500 100 50 375)
  (text 160 50 "part of a kitchen scale, in grams" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 100 96 "350" 'centre 'tiny)
    (text 160 176 "halfway from 350 to 400" 'centre 'small)
    (text 160 204 "about 375 g" 'centre 'body 'bold)))
```

---

## In short

To read a scale, first find the interval. Take two numbered marks,
find the difference, and divide by the number of steps between them.

Then find the number just below the pointer, and count the steps past
it. If the pointer stops between marks, say about, and estimate.

Next, the practice: jugs, gauges and kitchen scales.

```figure
(still (text 160 60 "the interval" 'centre 'body 'bold))
(text 160 96 "gap between numbers / steps" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 136 "the number below the pointer," 'centre 'small)
    (text 160 154 "plus the steps past it" 'centre 'small)))
```
