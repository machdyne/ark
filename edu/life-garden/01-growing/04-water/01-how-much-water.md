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

# Lecture

## About one inch a week

How much should you water a garden? Here is a rule of thumb. Most
vegetable gardens need about one inch of water a week. That is about two
and a half centimeters.

That one inch counts the rain and your watering together.

A rule of thumb is not exact. But it is a good place to start.

```figure
(still
  (gd-oval 130 50 30 16 'grey)
  (gd-oval 172 46 36 20 'grey)
  (gd-oval 204 54 26 14 'grey)
  (text 160 126 "about 1 inch a week" 'big 'bold 'centre)
  (text 160 150 "(2.5 cm)" 'small 'centre))
(define t (seconds))
(for-range 0 5
  (lambda (i)
    (let ((x (+ 116 (* 20 i))) (y (+ 70 (modulo (+ (* 30 t) (* 9 i)) 26))))
      (line x y (- x 2) (+ y 6) 'ink 1))))
(if (>= (said) 1) (text 160 190 "rain + your watering" 'body 'centre))
(if (>= (said) 2) (text 160 212 "a good place to start" 'small 'centre))
```

---

## What one inch means

What does one inch of water mean? Picture rain falling on flat ground.

Now pretend none of it soaks in, and none of it runs off. After one inch
of rain, the water would stand one inch deep.

Of course, real rain soaks into the soil. That is where the roots can
take it in.

```figure
(still (gd-ground 0 160 320 60))
(define t (seconds))
(if (= (said) 0)
  (for-range 0 8
    (lambda (i)
      (let ((x (+ 30 (* 36 i))) (y (+ 40 (modulo (+ (* 60 t) (* 17 i)) 110))))
        (line x y (- x 3) (+ y 8) 'ink 1)))))
(if (= (said) 1)
  (begin
    (rect 0 120 320 40 'sky)
    (line 0 120 320 120 'ink 1)
    (arrow 250 140 250 122 'ink 1)
    (arrow 250 140 250 158 'ink 1)
    (text 240 106 "1 inch deep" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (for-range 0 7
      (lambda (i)
        (let ((x (+ 40 (* 40 i))) (y (+ 176 (* 10 (modulo i 3)))))
          (circle x y 4 'paper)
          (ring x y 4 'ink 1))))
    (gd-tag 120 120 "it soaks in")))
```

---

## A rain gauge

To know how much rain fell, use a rain gauge.

A rain gauge is a container with straight sides and marks on it. The
rain collects inside, and you read the marks.

Put it out in the open, away from trees and roofs. A tree would catch
some of the rain. A roof could drip extra rain into it.

```figure
(still
  (frame 100 48 60 152 'ink 2)
  (text 92 204 "0" 'small 'right)
  (text 92 134 "1" 'small 'right)
  (text 92 64 "2" 'small 'right))
(define t (seconds))
(define r (if (>= (said) 1) (min 0.5 (/ t 30)) 0))
(if (> r 0) (rect 102 (- 200 (* r 70)) 56 (* r 70) 'sky))
(for-range 0 9
  (lambda (i)
    (line 100 (- 200 (* i 17.5)) (if (= (modulo i 4) 0) 122 112) (- 200 (* i 17.5)) 'ink 1)))
(for-range 0 3
  (lambda (i)
    (let ((x (+ 116 (* 14 i))) (y (+ 24 (modulo (+ (* 40 t) (* 11 i)) 30))))
      (line x y (- x 2) (+ y 6) 'ink 1))))
(if (>= (said) 1) (text 240 200 "read the marks" 'small 'centre))
(if (>= (said) 2)
  (begin
    (text 240 90 "in the open," 'small 'centre)
    (text 240 108 "away from" 'small 'centre)
    (text 240 126 "trees, roofs" 'small 'centre)))
```

---

## Reading the gauge

At the end of the week, read the gauge. Say it shows half an inch.

The garden needs about one inch. One take away a half leaves a half. So
you give about half an inch more.

Now say a rainy week fills it to one and a half inches. That is more
than one inch, so you do not need to water at all.

```figure
(still
  (frame 100 48 60 152 'ink 2)
  (text 92 204 "0" 'small 'right)
  (text 92 134 "1" 'small 'right)
  (text 92 64 "2" 'small 'right)
  (text 180 60 "rain:" 'body))
(define r (if (>= (said) 2) 1.5 0.5))
(rect 102 (- 200 (* r 70)) 56 (* r 70) 'sky)
(for-range 0 9
  (lambda (i)
    (line 100 (- 200 (* i 17.5)) (if (= (modulo i 4) 0) 122 112) (- 200 (* i 17.5)) 'ink 1)))
(text 180 82 (if (>= (said) 2) "1 1/2 in" "1/2 in") 'body)
(if (>= (said) 1)
  (begin
    (text 180 120 "still to water:" 'small)
    (text 180 142 (if (>= (said) 2) "none" "1/2 in") 'body 'bold)))
```

---

## Rain counts

Here is a common mistake. People water one inch, and then add all the
rain on top.

But the rain is part of the one inch. If it rained one inch this week,
the garden may need no watering at all.

Too much water is not good either. It fills the air spaces in the soil,
and the roots can rot.

```figure
(still
  (rect 60 34 12 12 'sky) (frame 60 34 12 12 'ink 1) (text 78 45 "rain" 'small)
  (rect 160 34 12 12 'cool) (frame 160 34 12 12 'ink 1) (text 178 45 "watering" 'small)
  (line 40 110 280 110 'grey 1)
  (text 280 104 "1 inch" 'small 'right)
  (line 40 186 280 186 'ink 1.5))
(rect 75 148 50 38 'sky)
(rect 75 72 50 76 'cool)
(frame 75 72 50 114 'ink 1.5)
(text 100 202 "too much" 'small 'centre)
(if (>= (said) 1)
  (begin
    (rect 205 148 50 38 'sky)
    (rect 205 110 50 38 'cool)
    (frame 205 110 50 76 'ink 1.5)
    (text 230 202 "just right" 'small 'centre)))
(if (>= (said) 2) (text 100 216 "roots can rot" 'small 'centre))
```

---

## Measuring a sprinkler

You can measure your watering too. Set a few cans with straight sides
around the garden.

Run the sprinkler, and time how long it takes to fill them.

Say a can fills a quarter inch deep in 15 minutes. One inch is four
quarters. So it takes four times as long: 60 minutes.

Now you know how long to run it in a week with no rain.

```figure
(define t (seconds))
(define lev (if (= (said) 1) (* 0.25 (min 1 (/ (modulo t 6) 4))) (if (>= (said) 2) 0.25 0)))
(for-range 0 3
  (lambda (i)
    (let ((x (+ 70 (* 90 i))))
      (if (> lev 0) (rect (- x 19) (- 180 (* 60 lev)) 38 (* 60 lev) 'sky))
      (frame (- x 20) 120 40 60 'ink 1.5)
      (line (- x 20) 165 (- x 12) 165 'ink 1)
      (if (>= (said) 1) (dot x (+ 92 (modulo (+ (* 40 t) (* 9 i)) 24)) 'ink)))))
(if (>= (said) 2)
  (begin
    (text 160 40 "1/4 inch: 15 minutes" 'small 'centre)
    (text 160 62 "1 inch: 60 minutes" 'small 'bold 'centre)))
(if (>= (said) 3) (text 160 212 "no rain: 60 minutes a week" 'small 'centre))
```

---

## More or less

One inch is only a start. Look at your garden, and at the weather.

Give more when it is hot, sunny or windy. They dry the soil out fast.

Give more in sandy soil, which holds little water. And give more when
the plants are big, or full of fruit.

Give less in cool, cloudy weather. Give less in clay soil, too, which
holds water well.

```figure
(still
  (text 30 50 "more" 'body 'bold)
  (text 190 50 "less" 'body 'bold)
  (line 170 36 170 150 'grey 1))
(if (>= (said) 1) (text 30 80 "hot, sunny, windy" 'small))
(if (>= (said) 2)
  (begin
    (text 30 100 "sandy soil" 'small)
    (text 30 120 "big plants, fruit" 'small)))
(if (>= (said) 3)
  (begin
    (text 190 80 "cool, cloudy" 'small)
    (text 190 100 "clay soil" 'small)))
```

---

## A week, slowly

Here is a whole week. On Monday it rains a quarter inch.

On Thursday it rains half an inch more.

Add them. A quarter and a half make three quarters of an inch.

The garden needs about one inch. One take away three quarters leaves a
quarter. So you water about a quarter inch more.

```figure
(still
  (frame 100 48 60 152 'ink 2)
  (text 92 204 "0" 'small 'right)
  (text 92 134 "1" 'small 'right)
  (text 92 64 "2" 'small 'right))
(define r (if (>= (said) 1) 0.75 0.25))
(rect 102 (- 200 (* r 70)) 56 (* r 70) 'sky)
(if (>= (said) 3) (rect 102 130 56 17.5 'cool))
(for-range 0 9
  (lambda (i)
    (line 100 (- 200 (* i 17.5)) (if (= (modulo i 4) 0) 122 112) (- 200 (* i 17.5)) 'ink 1)))
(text 184 60 "Mon: 1/4" 'small)
(if (>= (said) 1) (text 184 82 "Thu: 1/2" 'small))
(if (>= (said) 2) (text 184 112 "rain: 3/4" 'body 'bold))
(if (>= (said) 3) (text 184 144 "water: 1/4" 'body 'bold))
```

---

## In short

Most gardens need about one inch of water a week, from rain and
watering together.

A rain gauge tells you what the rain gave. You water the rest.

Give more in hot, windy weather and in sandy soil. Give less when it is
cool, and in clay.

```figure
(still
  (frame 100 48 60 152 'ink 2)
  (text 92 204 "0" 'small 'right)
  (text 92 134 "1" 'small 'right)
  (text 92 64 "2" 'small 'right)
  (rect 102 147.5 56 52.5 'sky)
  (line 100 130 160 130 'ink 1.5)
  (text 180 134 "1 inch a week" 'small 'bold))
(if (>= (said) 1)
  (begin
    (rect 102 130 56 17.5 'cool)
    (text 180 176 "rain, then you" 'small)))
(if (>= (said) 2) (text 180 80 "more? less?" 'small))
```
