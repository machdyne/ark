# How much water

```lesson
(objective "Measure water with a rain gauge against the rule of thumb of about 1 inch a week.")
(minutes 20)
(keywords "rain gauge")
```

You can work out how much to water your garden each week.

A rule of thumb: most vegetable gardens need about 1 inch (2.5 cm) of water a week. That counts rain and your watering together.

1 inch of water would stand 1 inch deep on the ground. (That is if none soaked in or ran off.)

```sources
(source "University of Minnesota Extension, vegetable gardening guides")
```

```check
(choice
  (ask "By the rule of thumb, about how much water does a vegetable garden need each week?")
  (right "About 1 inch, from rain and watering together")
  (wrong "About 1 inch of watering, plus all the rain"
    "The 1 inch counts the rain too. If it rained 1 inch this week, you may not need to water at all.")
  (wrong "As much as you can give it"
    "Too much water fills the air spaces in the soil and can rot the roots. About 1 inch a week is the rule of thumb.")
  (hint "Does rain count?"))
```

---

## A rain gauge

A **rain gauge** is a container with straight sides and marks on it. It measures how much rain has fallen. Put it in the open, away from trees and roofs.

Move the slider to fill the gauge with a week's rain.

```figure
(define r (slider 'rain 0 2 0.5 "Rain (inches)" 0.25))
(define u 70)
(define b 200)
(rect 100 (- b (* r u)) 60 (* r u) 'sky)
(frame 100 (- b (* 2 u) 12) 60 (+ (* 2 u) 12) 'ink 2)
(for-range 0 9 (lambda (i)
  (line 100 (- b (* i (/ u 4))) (if (= (modulo i 4) 0) 122 112) (- b (* i (/ u 4))) 'ink 1)))
(text 92 (+ b 4) "0" 'small 'right)
(text 92 (+ (- b u) 4) "1" 'small 'right)
(text 92 (+ (- b (* 2 u)) 4) "2" 'small 'right)
(text 176 60 (string-append "Rain: " (fmt r 2) " in") 'body)
(text 176 90 "Still to water:" 'small)
(text 176 112 (string-append (fmt (max 0 (- 1 r)) 2) " in") 'body 'bold)
(caption "Inches of rain this week")
```

```check
(number
  (ask "This week the gauge shows 1/2 inch of rain. About how much more water should you give, in inches?")
  (answer 0.5) (from "1 - 1/2") (unit "inches")
  (wrong-if 1 "1 inch is the whole week's need. The rain already gave 1/2 inch.")
  (wrong-if 1.5 "That adds the rain to the need. Rain counts toward the 1 inch, so take it away.")
  (hint "Set the slider to 0.5. Read how much is still to water.")
  (hint "1 take away 1/2."))
```

---

## Measuring your watering

You can measure a sprinkler too. Set a few cans with straight sides around the garden. Run the sprinkler and time how long it takes to fill them 1 inch deep.

Then you know how long to run it each week.

```check
(choice
  (ask "Your sprinkler fills a can 1/2 inch deep in 30 minutes. How long to give 1 inch?")
  (right "60 minutes" (true "2 * 30 = 60"))
  (wrong "30 minutes"
    "30 minutes gives only 1/2 inch. You need twice as much water, so twice as long.")
  (wrong "1 minute"
    "That mixes up the inch and the minutes. 1/2 inch takes 30 minutes, so 1 inch takes 60.")
  (hint "1 inch is 2 times 1/2 inch."))
```

---

## More or less

The rule of thumb is a start. Gardens need more water when:

- it is hot, sunny or windy;
- the soil is sandy;
- the plants are big, or full of fruit.

They need less in cool, cloudy weather, and in clay soil.

```check
(choice
  (ask "A hot, windy week, and the soil is sandy. What should you do?")
  (right "Give a little more than 1 inch")
  (wrong "Give less than 1 inch"
    "Heat and wind dry the soil fast, and sand holds little water. Give more, not less.")
  (wrong "Give exactly 1 inch, no matter what"
    "1 inch is only a rule of thumb. Hot, windy weather and sandy soil need more.")
  (hint "Think of what dries soil out fast."))
```

---

## A worked example

```example
(example
  (problem "It rains 1/4 inch on Monday and 1/2 inch on Thursday. How much more water does the garden need this week?")
  (step "Rain: 1/4 + 1/2 = 3/4 inch.")
  (step "The garden needs about 1 inch.")
  (step "1 - 3/4 = 1/4 inch.")
  (answer "About 1/4 inch more."))
```

---

## Now you finish one

```check
(number
  (ask "It rains 1/4 inch on Tuesday and 1/4 inch on Saturday. How much more water does the garden need this week, in inches?")
  (answer 0.5) (from "1 - (1/4 + 1/4)") (unit "inches")
  (wrong-if 0.75 "That takes away only one rain. It rained twice: 1/4 + 1/4 = 1/2 inch.")
  (hint "First add the 2 rains.")
  (hint "1/4 + 1/4 = 1/2. Then take that from 1."))
```

---

## Practice

```check
(number
  (ask "A rainy week: the gauge shows 1 1/4 inches. How much should you water, in inches?")
  (answer 0) (true "1 1/4 > 1") (unit "inches")
  (wrong-if 0.25 "The rain gave more than the 1 inch needed. There is nothing left to add.")
  (wrong-if 1 "The rain already gave more than 1 inch. You do not need to water at all.")
  (hint "Is 1 1/4 more or less than 1?"))
```

```check
(text
  (ask "Type the name of the container that measures how much rain has fallen.")
  (accept "rain gauge") (accept "raingauge") (accept "rain gage") (accept "gauge")
  (hint "It is a rain g...")
  (hint "rain gau..."))
```

Most gardens need about 1 inch of water a week; a rain gauge tells you how much the rain gave and how much to add.
