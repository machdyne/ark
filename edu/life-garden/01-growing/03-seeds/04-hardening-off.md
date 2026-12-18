# Hardening off

```lesson
(objective "Harden off seedlings over about 1 to 2 weeks before planting them out.")
(minutes 20)
(keywords "hardening off")
```

You can get indoor seedlings ready for life outside.

Seedlings grown indoors have had an easy life. Outside, strong sun can burn their leaves. Wind can snap them, and cold nights can stunt or kill them.

If you take them straight from the house to the garden, many droop or die.

```check
(choice
  (ask "Why can indoor seedlings be hurt when moved straight outside?")
  (right "They are not used to strong sun, wind and cold")
  (wrong "Outdoor soil is poisonous to them"
    "Garden soil is where they will grow. The danger is the sudden change: sun, wind and cold they have never felt.")
  (wrong "They only grow in pots"
    "Seedlings can grow well in the garden. They just need to get used to the outdoors first.")
  (hint "What is outside that is not inside the house?"))
```

---

## A little at a time

**Hardening off** means getting seedlings used to the outdoors a little more each day, over about 1 to 2 weeks.

- Start with an hour or two outside, in a shady spot out of the wind.
- Each day, leave them out longer and give them a little more sun.
- Bring them in if the night will be cold.
- At the end, they stay out all day and night.

```sources
(source "University of Minnesota Extension, vegetable gardening guides")
```

```figure
(bar-chart '(("1" 1) ("2" 2) ("3" 3) ("4" 4) ("5" 6) ("6" 8) ("7" 10) ("8" 12)) 'good 12)
(text 160 24 "hours outside each day" 'small 'centre)
(caption "An example plan, days 1 to 8")
```

```check
(choice
  (ask "On the first day of hardening off, where should the seedlings go?")
  (right "Outside for an hour or two, in shade, out of the wind")
  (wrong "Outside all day in full sun"
    "That is the sudden change that hurts them. Start short, in shade, and add more each day.")
  (wrong "Straight into the garden"
    "They are not ready yet. Hardening off comes first, over 1 to 2 weeks.")
  (hint "Hardening off goes a little at a time."))
```

---

## Reading the plan

```check
(number
  (ask "In the example plan, how many hours are the seedlings outside on day 6?")
  (answer 8) (unit "hours")
  (wrong-if 6 "6 is the day number. Look at how tall the bar for day 6 is.")
  (hint "Find the bar labelled 6. Read its height."))
```

```check
(number
  (ask "How many more hours outside is day 8 than day 4?")
  (answer 8) (from "12 - 4") (unit "hours")
  (wrong-if 4 "4 is the number of days between them. Subtract the hours: 12 minus 4.")
  (wrong-if 12 "12 is day 8's hours. Take away day 4's 4 hours.")
  (hint "Day 8: 12 hours. Day 4: 4 hours."))
```

---

## Watch the weather

Water seedlings while they harden off. Pots dry out fast in sun and wind.

Some plants, like tomatoes, are killed by frost. Frost is ice that forms on cold nights. Keep these plants inside on cold nights, and plant them out only after the last frost of spring.

When they are ready, plant them out on a cloudy day or in the evening. Then they settle in before strong sun.

```check
(choice
  (ask "Your tomato seedlings are hardened off. The forecast says frost tonight. What should you do?")
  (right "Keep them inside and wait to plant them out")
  (wrong "Plant them out: they are hardened off now"
    "Hardening off helps with sun and wind. It does not make tomatoes able to live through frost.")
  (wrong "Plant them out and water them well"
    "Water will not protect tomatoes from frost. Wait for warmer nights.")
  (hint "What does frost do to tomato plants?"))
```

---

## A worked example

```example
(example
  (problem "Mo hardens off lettuce seedlings. On day 1 they are out for 1 hour. He adds 1 hour each day. How long on day 4?")
  (step "Day 1: 1 hour.")
  (step "Day 2: 2 hours. Day 3: 3 hours.")
  (step "Day 4: 4 hours.")
  (answer "4 hours outside on day 4."))
```

---

## Now you finish one

```check
(number
  (ask "Ella starts with 2 hours outside on day 1 and adds 2 hours each day. How many hours outside on day 5?")
  (answer 10) (from "2 * 5") (unit "hours")
  (wrong-if 7 "That adds 2 hours just once to 5. Each day adds 2 more: 2, 4, 6, 8, 10.")
  (wrong-if 8 "8 is day 4. One more day adds 2 more hours.")
  (hint "Count up by 2: day 1 is 2, day 2 is 4 ...")
  (hint "2, 4, 6, 8, ..."))
```

---

## Practice

```check
(text
  (ask "Type the 2 words for getting seedlings used to the outdoors a little at a time.")
  (accept "hardening off") (accept "harden off") (accept "hardening-off")
  (hint "The seedlings grow harder, or tougher.")
  (hint "hardening ..."))
```

```check
(choice
  (ask "About how long does hardening off take?")
  (right "About 1 to 2 weeks")
  (wrong "About 1 hour"
    "An hour is only the first step. Seedlings need days to toughen up: about 1 to 2 weeks.")
  (wrong "About 6 months"
    "That is far too long. The seedlings would outgrow their pots. About 1 to 2 weeks is enough.")
  (hint "It goes a little more each day, for several days."))
```

Harden off seedlings over about 1 to 2 weeks, a little more sun and wind each day, before planting them out.

# Lecture

## An easy life

Seedlings grown indoors have had an easy life. No strong sun, no wind, and no cold nights.

Outside, it is different. Strong sun can burn their leaves.

Wind can snap them. And cold nights can stunt them, or even kill them.

So if you take them straight from the house to the garden, many droop or die.

```figure
(still
  (path '(40 110 90 70 140 110) 'ink 2)
  (frame 50 110 80 80 'ink 2)
  (gd-ground 0 190 320 30)
  (line 90 186 90 160 'ink 1.5)
  (gd-leaf 90 162 14 -1 'plant)
  (gd-leaf 90 162 14 1 'plant)
  (text 90 60 "indoors" 'small 'centre))
(if (>= (said) 1)
  (begin
    (circle 270 60 14 'accent)
    (ring 270 60 14 'ink 1.5)
    (text 230 64 "sun" 'small 'right)))
(if (>= (said) 2)
  (begin
    (for-range 0 3
      (lambda (i)
        (let ((x (+ 170 (modulo (+ (* 50 (seconds)) (* 30 i)) 90))))
          (arrow x (+ 110 (* 16 i)) (+ x 20) (+ 110 (* 16 i)) 'ink 1.5))))
    (text 200 98 "wind" 'small 'centre)
    (text 270 100 "cold" 'small 'centre)))
(if (>= (said) 3) (gd-tag 180 210 "straight out? no"))
```

---

## A little at a time

The answer is hardening off. It means getting seedlings used to the outdoors a little more each day. It takes about one to two weeks.

Start with an hour or two outside. Pick a shady spot, out of the wind.

Each day, leave them out a little longer, with a little more sun. Bring them in if the night will be cold.

At the end, they stay out all day and all night. Now they are ready.

```figure
(define hs '(1 2 3 4 6 8 10 12))
(define n (if (= (said) 0) 0 (if (= (said) 1) 1 (if (= (said) 2) 7 8))))
(still
  (line 40 190 290 190 'ink 1.5)
  (text 160 44 "hours outside each day" 'small 'centre))
(for-range 0 n
  (lambda (i)
    (let ((h (* 10 (list-ref hs i))) (x (+ 50 (* 30 i))))
      (rect x (- 190 h) 22 h 'good)
      (frame x (- 190 h) 22 h 'ink 1)
      (text (+ x 11) 208 (fmt (+ i 1) 0) 'small 'centre))))
(if (= (said) 0) (text 160 120 "1 to 2 weeks" 'body 'bold 'centre))
(if (= (said) 1) (text 140 150 "shade, no wind" 'small))
(if (>= (said) 3) (text 300 56 "all day" 'small 'bold 'right))
```

---

## Reading a plan

Here is that example plan again. Each bar is one day. Its height shows the hours outside.

Day one is one hour. Day four is four hours.

Be careful here. The day number and the hours are not the same thing. Day seven is ten hours, not seven.

To compare two days, take away. Day seven is ten hours. Day five is six hours. So day seven is four hours longer.

```figure
(define hs '(1 2 3 4 6 8 10 12))
(still
  (line 40 190 290 190 'ink 1.5)
  (text 160 44 "hours outside each day" 'small 'centre)
  (for-range 0 8
    (lambda (i)
      (let ((h (* 10 (list-ref hs i))) (x (+ 50 (* 30 i))))
        (rect x (- 190 h) 22 h 'good)
        (frame x (- 190 h) 22 h 'ink 1)
        (text (+ x 11) 208 (fmt (+ i 1) 0) 'small 'centre)))))
(define (mark i)
  (let ((h (* 10 (list-ref hs i))) (x (+ 50 (* 30 i))))
    (frame (- x 2) (- 188 h) 26 (+ h 4) 'ink 2)
    (text (+ x 11) (- 182 h) (fmt (list-ref hs i) 0) 'small 'bold 'centre)))
(if (= (said) 1) (begin (mark 0) (mark 3)))
(if (= (said) 2) (mark 6))
(if (>= (said) 3)
  (begin
    (mark 6)
    (mark 4)
    (text 40 74 "10 - 6 = 4" 'body 'bold)))
```

---

## Why it works

What changes in the seedlings? Bit by bit, they toughen up.

Their leaves get used to strong sun. And their stems grow sturdier as the wind moves them.

That is where the name comes from. The seedlings grow harder, or tougher.

```figure
(still (gd-ground 0 180 320 40))
(define w (if (>= (said) 1) 4 1.5))
(define sway (* 6 (sin (* 2 (seconds)))))
(line 160 180 (+ 160 sway) 110 'ink w)
(gd-leaf (+ 160 sway) 112 30 -1 'plant)
(gd-leaf (+ 160 sway) 112 30 1 'plant)
(if (>= (said) 1) (text 250 140 "sturdier" 'small 'centre))
(if (>= (said) 2) (text 160 54 "harder, tougher" 'body 'bold 'centre))
```

---

## Water and frost

Keep watering while they harden off. Pots dry out fast in sun and wind.

Watch the weather too. Some plants, like tomatoes, are killed by frost. Frost is ice that forms on cold nights.

Keep these plants inside on cold nights. Plant them out only after the last frost of spring.

Hardening off helps with sun and wind. It does not help a tomato live through frost.

```figure
(define (pot x) (poly (list (- x 22) 150 (+ x 22) 150 (+ x 16) 190 (- x 16) 190) 'earth) (frame (- x 22) 146 44 4 'ink 1))
(still
  (pot 80)
  (line 80 148 80 116 'ink 1.5)
  (gd-leaf 80 118 16 -1 'plant)
  (gd-leaf 80 118 16 1 'plant))
(define t (seconds))
(for-range 0 3
  (lambda (i)
    (let ((y (+ 60 (modulo (+ (* 40 t) (* 20 i)) 50))))
      (ring (+ 70 (* 10 i)) y 3 'ink 1))))
(text 80 214 "keep watering" 'small 'centre)
(if (>= (said) 1)
  (begin
    (circle 240 60 14 'accent)
    (circle 248 54 12 'paper)
    (path '(226 120 254 120) 'ink 1.5)
    (path '(240 106 240 134) 'ink 1.5)
    (path '(230 110 250 130) 'ink 1.5)
    (path '(250 110 230 130) 'ink 1.5)
    (text 240 160 "frost" 'small 'bold 'centre)))
(if (>= (said) 2) (text 240 190 "wait: last frost" 'small 'centre))
```

---

## Planting out

When they are ready, plant them out on a cloudy day, or in the evening.

Then they can settle in before the strong sun hits them.

```figure
(still
  (gd-ground 0 170 320 50)
  (gd-oval 120 60 40 16 'grey)
  (gd-oval 160 52 36 18 'grey)
  (gd-oval 200 60 40 16 'grey))
(gd-sprout 160 170 6 4)
(if (= (said) 0) (text 160 100 "cloudy day" 'small 'centre))
(if (>= (said) 1) (gd-tag 60 210 "settle in first"))
```

---

## Mo's lettuce, slowly

Here is an example. Mo hardens off lettuce seedlings. On day one, they are out for one hour. He adds one hour each day. How long are they out on day four?

Day two is two hours. Day three is three hours.

Day four is four hours.

Each day is one more than the day before. So you can count up, one at a time.

```figure
(define n (if (= (said) 0) 1 (if (= (said) 1) 3 4)))
(still
  (line 60 190 260 190 'ink 1.5)
  (text 160 44 "hours outside" 'small 'centre))
(for-range 0 n
  (lambda (i)
    (let ((h (* 25 (+ i 1))) (x (+ 80 (* 44 i))))
      (rect x (- 190 h) 30 h 'good)
      (frame x (- 190 h) 30 h 'ink 1)
      (text (+ x 15) (- 182 h) (fmt (+ i 1) 0) 'small 'bold 'centre)
      (text (+ x 15) 208 (string-append "day " (fmt (+ i 1) 0)) 'small 'centre))))
(if (>= (said) 3) (text 280 80 "+1" 'body 'bold 'right))
```

---

## In short

Indoor seedlings are not used to strong sun, wind and cold.

Harden them off over about one to two weeks. Start with an hour or two in shade, and add a little more each day.

Keep them watered, and keep plants like tomatoes in on cold nights. Plant out after the last frost, on a cloudy day or in the evening.

Now try the questions.

```figure
(define hs '(1 2 3 4 6 8 10 12))
(still
  (line 40 190 290 190 'ink 1.5)
  (for-range 0 8
    (lambda (i)
      (let ((h (* 10 (list-ref hs i))) (x (+ 50 (* 30 i))))
        (rect x (- 190 h) 22 h 'good)
        (frame x (- 190 h) 22 h 'ink 1)))))
(text 50 44 "sun, wind, cold" 'small)
(if (>= (said) 1) (text 50 64 "1 to 2 weeks" 'small 'bold))
(if (>= (said) 2) (text 160 214 "after the last frost" 'small 'centre))
```
