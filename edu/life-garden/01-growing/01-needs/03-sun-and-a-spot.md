# Sun and a spot

```lesson
(objective "Tell full sun from partial shade and choose a spot for a vegetable garden.")
(minutes 20)
(keywords "full sun" "partial shade")
```

You can find a good sunny spot for growing food.

Most vegetables need a lot of light. Gardeners count the hours of direct sun a spot gets in a day. Direct sun means the sun itself shines on the spot, with no shadow.

**Full sun** means at least 6 hours of direct sun a day. Most vegetables grow best in full sun.

```figure
(define n (slider 'sun 0 12 8 "Hours of sun" 1))
(define s (floor (/ (- 12 n) 2)))
(for-range s (+ s n) (lambda (i) (gd-cell 16 90 24 i 'accent)))
(gd-row 16 90 12 24 '("6" "7" "8" "9" "10" "11" "12" "1" "2" "3" "4" "5"))
(text 16 80 "morning" 'small)
(text 172 80 "noon" 'small 'centre)
(text 304 80 "evening" 'small 'right)
(text 160 160 (string-append (fmt n 0) " hours of direct sun") 'body 'centre)
(text 160 190 (if (>= n 6) "full sun" (if (>= n 3) "partial shade" "shade")) 'big 'centre 'bold)
(caption "The bar marks the hours in direct sun.")
```

```sources
(source "University of Minnesota Extension, vegetable gardening guides")
```

```check
(choice
  (ask "A spot gets direct sun from 8 in the morning to 3 in the afternoon. Is it full sun?")
  (right "Yes: that is 7 hours" (true "15 - 8 = 7") (true "7 >= 6"))
  (wrong "No: full sun means sun all day"
    "Full sun means at least 6 hours of direct sun, not sun all day. From 8 to 3 is 7 hours.")
  (wrong "No: that is only 5 hours"
    "Count again: 8 to 12 is 4 hours, and 12 to 3 is 3 more. That is 7 hours.")
  (hint "Count the hours from 8 to 3. Use the slider to see them.")
  (hint "8 to 12 is 4 hours. 12 to 3 is 3 hours."))
```

---

## Partial shade

**Partial shade** means about 3 to 6 hours of direct sun a day. A house or a tree shades the spot for the rest.

Plants grown for fruit, such as tomatoes, squash and beans, need full sun. Plants grown for their leaves, such as lettuce, can grow in partial shade.

```sources
(source "University of Minnesota Extension, vegetable gardening guides")
```

```check
(choice
  (ask "A spot gets 4 hours of direct sun a day. What could grow well there?")
  (right "Lettuce")
  (wrong "Tomatoes"
    "Tomatoes are grown for fruit, and fruit needs full sun: 6 hours or more. 4 hours suits leafy crops like lettuce.")
  (wrong "Nothing at all"
    "4 hours is partial shade, not deep shade. Leafy crops such as lettuce can do well there.")
  (hint "4 hours is partial shade. Which crop is grown for its leaves?"))
```

---

## Watching a spot

To count the hours, look at the spot every hour or two on a sunny day. Note when it is in sun and when it is in shadow.

Shadows change with the seasons. In winter the sun is lower, so shadows are longer. Check in the season you will grow in.

```check
(number
  (ask "You check a spot. It is in sun from 10 in the morning until 1 in the afternoon. How many hours of direct sun is that?")
  (answer 3) (from "13 - 10")
  (wrong-if 9 "That is 10 minus 1. But 1 in the afternoon is 13 on a 24-hour clock: 13 minus 10 is 3.")
  (wrong-if 4 "Count the hours, not the times: 10 to 11, 11 to 12, 12 to 1. That is 3.")
  (hint "Count each hour: 10 to 11, 11 to 12, 12 to 1.")
  (hint "10 to 12 is 2 hours, and 12 to 1 is 1 more."))
```

---

## A good spot

A good spot for a vegetable garden:

- gets full sun;
- is near a tap or a hose, so watering is easy;
- is away from big trees, whose roots take water;
- does not stay soggy after rain.

With no yard, you can grow food in pots on a sunny step or balcony.

```check
(choice
  (ask "After rain, puddles stay in one sunny spot for 2 days. Why is it a poor place for vegetables?")
  (right "The soil stays soaked, so the roots get too little air")
  (wrong "Plants do not like rain"
    "Plants need water, and rain is good for them. The trouble is soil that stays soaked, so roots cannot get air.")
  (wrong "It has too much sun"
    "Full sun is what most vegetables want. The problem here is the water that does not drain away.")
  (hint "Think back: what do roots need besides water?"))
```

---

## A worked example

```example
(example
  (problem "Ana has 2 spots. Spot A is in sun from 9 to 5. Spot B is in sun from 9 to 12. She wants to grow tomatoes. Which spot is better?")
  (step "Spot A: 9 to 5 is 8 hours of sun. That is full sun.")
  (step "Spot B: 9 to 12 is 3 hours. That is partial shade.")
  (step "Tomatoes are grown for fruit, so they need full sun.")
  (answer "Spot A is better for tomatoes."))
```

---

## Now you finish one

Leo's spot C gets sun from 11 to 6. His spot D gets sun from 1 to 4.

```check
(choice
  (ask "Leo wants to grow squash. Which spot should he use?")
  (right "Spot C: 7 hours of sun" (true "18 - 11 = 7"))
  (wrong "Spot D: 3 hours of sun"
    "3 hours is partial shade. Squash is grown for its fruit and needs full sun, so spot C, with 7 hours, is better.")
  (wrong "Either: they are the same"
    "Count them: 11 to 6 is 7 hours, and 1 to 4 is only 3. Spot C has much more sun.")
  (hint "Count the hours of sun in each spot. Squash needs at least 6."))
```

---

## Practice

```check
(number
  (ask "Full sun means at least how many hours of direct sun a day?")
  (answer 6)
  (wrong-if 12 "Full sun does not mean all day. 6 hours of direct sun or more is full sun.")
  (wrong-if 3 "3 hours is where partial shade begins. Full sun is 6 hours or more.")
  (hint "It is more than partial shade, which is 3 to 6 hours."))
```

```check
(choice
  (ask "Which spot is best for a vegetable garden?")
  (right "A sunny spot near a hose, away from big trees")
  (wrong "A shady spot under a big tree, where it stays cool"
    "Shade means too little light, and the tree's roots take water. Most vegetables need full sun.")
  (wrong "A sunny spot where puddles stay after rain"
    "The sun is good, but the soggy soil is not. Roots need air in the soil.")
  (hint "Think of light, water and air for the roots."))
```

Most vegetables need full sun, at least 6 hours a day; leafy crops can grow in partial shade.

# Lecture

## Counting hours of sun

Most vegetables need a lot of light. Gardeners measure it in a simple way. They count the hours of direct sun a spot gets in a day.

Direct sun means the sun itself shines on the spot. No shadow is in the way.

Here is a day, from six in the morning to six in the evening. Each box is one hour.

Say this spot is in sun from nine in the morning to five in the afternoon. Count the boxes: that is eight hours of direct sun.

```figure
(define hl '("6" "7" "8" "9" "10" "11" "12" "1" "2" "3" "4" "5"))
(define (day x0 y)
  (for-range 0 12
    (lambda (i)
      (frame (+ x0 (* 22 i)) y 22 22 'ink 1)
      (text (+ x0 (* 22 i) 11) (+ y 16) (list-ref hl i) 'small 'centre))))
(if (<= (said) 1)
  (begin
    (circle 80 50 16 'accent)
    (ring 80 50 16 'ink 1.5)
    (gd-ground 20 170 280 40)
    (text 200 56 "count the hours" 'small 'centre)))
(if (= (said) 1)
  (begin
    (arrow 92 64 180 164 'ink 1.5)
    (gd-tag 170 200 "direct sun")))
(if (>= (said) 2)
  (begin
    (day 28 100)
    (text 28 88 "morning" 'small)
    (text 292 88 "evening" 'small 'right)))
(if (>= (said) 3)
  (begin
    (for-range 3 11 (lambda (i) (gd-cell 28 100 22 i 'accent)))
    (text 160 180 "9 to 5: 8 hours" 'body 'bold 'centre)))
```

---

## Full sun and partial shade

Full sun means at least six hours of direct sun a day. It does not have to be sun all day. Six hours is enough.

From about three to six hours is called partial shade. A house or a tree shades the spot for the rest of the day.

Less than three hours is shade. Few vegetables do well there.

```figure
(define hl '("6" "7" "8" "9" "10" "11" "12" "1" "2" "3" "4" "5"))
(define (day x0 y)
  (for-range 0 12
    (lambda (i)
      (frame (+ x0 (* 22 i)) y 22 22 'ink 1)
      (text (+ x0 (* 22 i) 11) (+ y 16) (list-ref hl i) 'small 'centre))))
(still
  (day 28 70)
  (text 28 58 "morning" 'small)
  (text 292 58 "evening" 'small 'right))
(define n (if (= (said) 0) 8 (if (= (said) 1) 4 2)))
(define s (floor (/ (- 12 n) 2)))
(for-range s (+ s n) (lambda (i) (gd-cell 28 70 22 i 'accent)))
(text 160 140 (string-append (fmt n 0) " hours of direct sun") 'body 'centre)
(text 160 176 (if (>= n 6) "full sun" (if (>= n 3) "partial shade" "shade")) 'big 'bold 'centre)
```

---

## Fruit or leaves

Plants grown for their fruit need full sun. Tomatoes, squash and beans are like this.

Making fruit takes a lot of food. And the plant makes its food from light. So more light means more fruit.

Plants grown for their leaves, such as lettuce, need less. They can grow in partial shade.

```figure
(still
  (gd-ground 0 170 320 50)
  (line 90 170 90 86 'ink 2)
  (gd-leaf 90 150 26 -1 'plant)
  (gd-leaf 90 128 26 1 'plant)
  (gd-leaf 90 106 22 -1 'plant)
  (for-each (lambda (p) (circle (car p) (cadr p) 7 'warm) (ring (car p) (cadr p) 7 'ink 1))
    '((106 140) (74 120) (106 100)))
  (text 90 70 "fruit: full sun" 'small 'centre))
(if (>= (said) 1)
  (begin
    (circle 160 40 12 'accent)
    (ring 160 40 12 'ink 1.5)))
(if (>= (said) 2)
  (begin
    (gd-leaf 230 170 44 -1 'plant)
    (gd-leaf 230 170 44 1 'plant)
    (gd-leaf 230 164 30 -1 'good)
    (gd-leaf 230 164 30 1 'good)
    (text 230 70 "leaves: less sun" 'small 'centre)))
```

---

## Watching a spot

How do you count the hours? Pick a sunny day. Look at the spot every hour or two.

Each time, write down whether the spot is in sun or in shadow.

The sun moves across the sky during the day. So a tree's shadow moves too. A spot can be shady in the morning and sunny after lunch.

```figure
(still
  (gd-ground 0 170 320 50)
  (line 120 170 120 120 'ink 3)
  (gd-oval 120 104 24 26 'plant)
  (rect 200 166 20 5 'accent)
  (text 210 158 "spot" 'small 'centre))
(define a (* pi (modulo (/ (seconds) 8) 1)))
(define sx (- 160 (* 120 (cos a))))
(define sy (- 150 (* 100 (sin a))))
(define tx (clamp (+ 120 (* 1.6 (- 120 sx))) 30 290))
(circle sx sy 10 'accent)
(ring sx sy 10 'ink 1.5)
(line 120 176 tx 176 'ink 5)
(if (>= (said) 1) (gd-tag 230 204 (if (>= tx 210) "in shade" "in sun")))
(if (>= (said) 2) (text 160 34 "the shadow moves" 'small 'bold 'centre))
```

---

## Shadows and seasons

Shadows also change with the seasons.

In winter, the sun stays lower in the sky. So shadows are longer. A spot that is sunny in summer may be shady in winter.

So check your spot in the season when you will grow your food.

```figure
(still
  (gd-ground 0 170 320 50)
  (line 160 170 160 120 'ink 3)
  (gd-oval 160 104 24 26 'plant))
(circle 250 50 10 'accent)
(ring 250 50 10 'ink 1.5)
(text 250 78 "summer" 'small 'centre)
(line 160 176 132 176 'ink 5)
(if (>= (said) 1)
  (begin
    (circle 280 140 10 'accent)
    (ring 280 140 10 'ink 1.5)
    (text 270 120 "winter" 'small 'right)
    (line 160 188 40 188 'ink 5)
    (gd-tag 40 210 "long shadow")))
(if (>= (said) 2) (text 110 40 "check in your season" 'small 'bold 'centre))
```

---

## A good spot

So what makes a good spot for a vegetable garden? First, it gets full sun.

Second, it is near a tap or a hose. Then watering is easy, and you will do it more.

Third, it is away from big trees. Their roots spread wide and take the water.

Fourth, it does not stay soggy after rain. Roots need air in the soil, remember.

No yard at all? You can still grow food in pots, on a sunny step or a balcony.

```figure
(define (tick y) (path (list 30 (- y 6) 36 y 46 (- y 12)) 'ink 2))
(tick 54) (text 56 54 "full sun" 'body)
(if (>= (said) 1) (begin (tick 84) (text 56 84 "near a tap or hose" 'body)))
(if (>= (said) 2) (begin (tick 114) (text 56 114 "away from big trees" 'body)))
(if (>= (said) 3) (begin (tick 144) (text 56 144 "not soggy after rain" 'body)))
(if (>= (said) 4) (text 160 196 "no yard? sunny pots" 'body 'bold 'centre))
```

---

## Two spots, slowly

Here is an example. Ana has two spots. She wants to grow tomatoes. Which spot is better?

Spot A is in sun from nine to five. Nine to twelve is three hours. Twelve to five is five more. That makes eight hours: full sun.

Spot B is in sun from nine to twelve. That is three hours: partial shade.

Tomatoes are grown for fruit, so they need full sun. Spot A is better.

```figure
(define hl '("6" "7" "8" "9" "10" "11" "12" "1" "2" "3" "4" "5"))
(define (day x0 y)
  (for-range 0 12
    (lambda (i)
      (frame (+ x0 (* 22 i)) y 22 22 'ink 1)
      (text (+ x0 (* 22 i) 11) (+ y 16) (list-ref hl i) 'small 'centre))))
(still
  (text 28 60 "spot A" 'small 'bold)
  (day 28 70)
  (text 28 140 "spot B" 'small 'bold)
  (day 28 150))
(if (>= (said) 1)
  (begin
    (for-range 3 11 (lambda (i) (gd-cell 28 70 22 i 'accent)))
    (text 292 124 "8 hours: full sun" 'small 'right)))
(if (>= (said) 2)
  (begin
    (for-range 3 6 (lambda (i) (gd-cell 28 150 22 i 'accent)))
    (text 292 204 "3 hours: partial shade" 'small 'right)))
(if (>= (said) 3) (text 90 60 "for tomatoes" 'small 'bold))
```

---

## Count hours, not times

People often slip here. They count the times on the clock instead of the hours between them.

Take sun from ten until one. The times are ten, eleven, twelve and one. That is four times on the clock.

But the hours are the gaps between them. Ten to eleven, eleven to twelve, twelve to one. That is three hours.

One more slip: one in the afternoon comes after ten, not before. After twelve, the clock starts again at one.

```figure
(define xs '(70 130 190 250))
(define ls '("10" "11" "12" "1"))
(still
  (line 50 140 270 140 'ink 1.5)
  (for-range 0 4
    (lambda (i)
      (circle (list-ref xs i) 140 4 'ink)
      (text (list-ref xs i) 166 (list-ref ls i) 'body 'centre))))
(if (= (said) 1) (text 160 204 "4 times on the clock" 'small 'centre))
(if (>= (said) 2)
  (begin
    (for-range 0 3
      (lambda (i)
        (arc (+ (list-ref xs i) 30) 140 30 0 180 'ink 1.5)
        (text (+ (list-ref xs i) 30) 102 "1" 'small 'centre)))
    (text 160 204 "3 hours" 'body 'bold 'centre)))
(if (>= (said) 3) (text 160 54 "after 12, start at 1" 'small 'centre))
```

---

## In short

Full sun means at least six hours of direct sun a day. Most vegetables want it, and fruit crops like tomatoes need it.

Partial shade is about three to six hours. Leafy crops like lettuce can grow there.

A good spot is sunny, near water, away from big trees, and drains after rain.

Now the questions. Each time, count the hours, not the times.

```figure
(text 160 60 "full sun: 6 hours or more" 'body 'centre)
(if (>= (said) 1) (text 160 100 "partial shade: 3 to 6" 'body 'centre))
(if (>= (said) 2) (text 160 140 "sunny, near water, drains" 'body 'centre))
(if (>= (said) 3) (text 160 196 "count the hours" 'body 'bold 'centre))
```
