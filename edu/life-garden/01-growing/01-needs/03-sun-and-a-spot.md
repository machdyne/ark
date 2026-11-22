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
