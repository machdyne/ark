# The Moon's month

```lesson
(objective "Say how long the phases take and tell a waxing Moon from a waning one.")
(minutes 20)
(keywords "waxing" "waning" "lunar month")
```

From one new moon to the next takes about 29 and a half days. That is a
**lunar month**. It is a little longer than the 27 days the Moon takes
to go round Earth. While the Moon goes round, Earth moves along its own
orbit, so the Moon must go a bit farther to line up with the Sun again.

```sources
(source "NASA Science, Moon Phases: the phases repeat about every 29.5 days")
```

```check
(choice
  (ask "About how long is it from one full moon to the next?")
  (right "About 29 and a half days")
  (wrong "About 7 days"
    "7 days is only about a quarter of the cycle, such as new moon to first quarter. The whole cycle takes about 29 and a half days.")
  (wrong "About 27 days"
    "27 days is one trip round Earth, measured against the stars. To line up with the Sun again takes about 2 more days.")
  (hint "Full moon to full moon is the same as new moon to new moon."))
```

---

## Growing and shrinking

From new moon to full moon, the lit part grows each night. The Moon is
**waxing**. From full moon back to new moon, the lit part shrinks. The
Moon is **waning**.

Each half of the month takes about 2 weeks.

```check
(number
  (ask "About how many days does the Moon spend waxing, from new moon to full moon? (to the nearest day)")
  (answer 15) (within 1) (from "29.5/2")
  (wrong-if 29 "29 days is the whole month, new moon to new moon. Waxing is only the first half.")
  (hint "Waxing is half of the lunar month.")
  (hint "Half of 29 and a half."))
```

---

## Which side is lit?

From north of the equator, a waxing Moon is lit on the right. A waning
Moon is lit on the left. (From south of the equator, it is the other way
round.)

```figure
(define k (choice 'which '("A" "B" "C" "D")))
(define e (list-ref '(50 300 130 220) k))
(sk-moon 160 104 64 e)
(caption "Seen from the north. Is it waxing or waning?")
```

```check
(choice
  (ask "In the picture, choose A. From the north, the Moon is a crescent lit on the right. Is it waxing or waning?")
  (right "Waxing")
  (wrong "Waning"
    "From the north, a waning Moon is lit on the left. Lit on the right means it is growing: waxing.")
  (hint "North of the equator: lit on the right is waxing."))
```

```check
(choice
  (ask "Now choose B. The crescent is lit on the left. Waxing or waning?")
  (right "Waning")
  (wrong "Waxing"
    "From the north, lit on the left means the lit part is shrinking toward new moon: waning.")
  (hint "Lit on the left, from the north."))
```

---

## Later each day

Each day the Moon moves on along its orbit, toward the east. So Earth
has to turn a little more before the Moon rises again. On average the
Moon rises about 50 minutes later each day.

- A full moon rises about when the Sun sets, and is up all night.
- A first quarter moon is high at sunset and sets around midnight.
- A last quarter moon rises around midnight and is up in the morning.

```check
(number
  (ask "The Moon rises about 50 minutes later each day. About how many minutes later does it rise after 6 days?")
  (answer 300) (from "6*50") (unit "minutes")
  (wrong-if 56 "That adds 6 and 50. It is 50 minutes later each day, for 6 days: 6 times 50.")
  (hint "50 minutes, 6 times."))
```

---

## Working it out

```example
(example
  (problem "Tonight the Moon is full. About what phase is it in 1 week?")
  (step "A week is about a quarter of the lunar month.")
  (step "After full moon, the Moon wanes.")
  (step (choice (ask "So, about a week after full, it is ...")
    (right "Last quarter")
    (wrong "First quarter" "First quarter comes before full moon, while the Moon waxes. A week after full it is last quarter.")))
  (answer "About last quarter."))
```

```check
(choice
  (ask "Tonight there is a new moon. About what phase is it in 2 weeks?")
  (right "Full moon")
  (wrong "New moon again" "New moon comes back after a whole lunar month, about 29 and a half days. 2 weeks is about half of that.")
  (wrong "Last quarter" "Last quarter is about 3 weeks after new moon. After 2 weeks it is about full.")
  (hint "Waxing takes about 2 weeks."))
```

---

## Practice

```check
(text
  (ask "The lit part of the Moon is getting smaller each night. Is the Moon waxing or waning?")
  (accept "waning")
  (wrong-if "waxing" "Waxing means growing. A shrinking lit part means the Moon is waning.")
  (hint "Waxing grows; waning ..."))
```

```check
(choice
  (ask "From the north, you see a half moon high in the sky one morning after sunrise, lit on its left. Which phase is it?")
  (right "Last quarter")
  (wrong "First quarter"
    "A first quarter moon is lit on the right in the north and is high in the evening, not the morning.")
  (wrong "Full moon"
    "A full moon is fully lit, and it sets around sunrise. A half moon lit on the left in the morning is last quarter.")
  (hint "Which quarter moon rises around midnight and is up in the morning?"))
```

So: a lunar month is about 29 and a half days; the Moon waxes to full
and wanes to new, rising about 50 minutes later each day.

# Lecture

## From new to new

Watch the Moon for a whole cycle. Start at one new moon, and wait for
the next.

It takes about 29 and a half days. That is called a lunar month.

Full moon to full moon takes the same time. Any phase comes back after
one lunar month.

```figure
(still
  (sk-moon 40 90 16 0)
  (sk-moon 100 90 16 90)
  (sk-moon 160 90 16 180)
  (sk-moon 220 90 16 270)
  (sk-moon 280 90 16 0)
  (line 40 130 280 130 'ink 1.5)
  (text 40 150 "day 0" 'small 'centre)
  (text 296 150 "day 29.5" 'small 'right))
(define d (* 29.5 (modulo (/ (seconds) 15) 1)))
(circle (+ 40 (* 240 (/ d 29.5))) 130 4 'warm)
(if (>= (said) 1)
  (begin
    (arrow 150 170 42 170 'ink 1)
    (arrow 170 170 278 170 'ink 1)
    (text 160 194 "a lunar month" 'small 'bold 'centre)))
(if (>= (said) 2) (text 160 50 "any phase comes back" 'small 'centre))
```

---

## Why not 27 days?

Here is a puzzle. The Moon goes once round Earth in about 27 days,
measured against the stars.

But the phases take longer. Why?

While the Moon goes round, Earth moves along its own orbit round the
Sun.

So after one trip, the Moon is not lined up with the Sun yet. It must go
a bit farther: about 2 more days.

```figure
(still
  (circle 40 150 14 'warm)
  (ring 40 150 14 'ink 1)
  (text 40 182 "Sun" 'small 'centre)
  (path (arc-points 40 150 170 0 32) 'grey 1)
  (ring 210 150 26 'grey 1)
  (sk-moon-top 210 150 8)
  (circle 184 150 5 'ink)
  (text 210 194 "new moon" 'small 'centre)
  (text 24 214 "not to scale" 'small))
(if (>= (said) 1) (text 296 214 "phases: 29.5 days" 'small 'right))
(if (>= (said) 2)
  (begin
    (ring 194 78 26 'grey 1)
    (sk-moon-top 194 78 8)
    (circle 168 78 5 'ink)
    (text 194 46 "27 days later" 'small 'centre)))
(if (>= (said) 3)
  (begin
    (arc 194 78 26 180 205 'ink 2)
    (circle 170 89 5 'paper)
    (ring 170 89 5 'ink 1)
    (text 155 104 "2 more days" 'small 'bold 'right)))
```

---

## Waxing and waning

From new moon to full moon, the lit part grows each night. The Moon is
waxing.

From full moon back to new moon, the lit part shrinks. The Moon is
waning.

Each half takes about 2 weeks. Half of 29 and a half is about 15 days.

So waxing lasts about 15 days, not 29. The 29 days are the whole
month.

```figure
(still
  (for-range 0 9 (lambda (i) (sk-moon (+ 32 (* 32 i)) 100 12 (* 45 i)))))
(arrow 40 136 150 136 'ink 1.5)
(text 95 156 "waxing" 'small 'bold 'centre)
(if (>= (said) 1)
  (begin
    (arrow 170 136 280 136 'ink 1.5)
    (text 225 156 "waning" 'small 'bold 'centre)))
(if (>= (said) 2)
  (begin
    (text 95 176 "about 15 days" 'small 'centre)
    (text 225 176 "about 15 days" 'small 'centre)))
(if (>= (said) 3) (text 160 206 "whole month: 29.5 days" 'small 'centre))
```

---

## Which side is lit?

How can you tell waxing from waning? Look at which side is lit.

From north of the equator, a waxing Moon is lit on the right.

A waning Moon is lit on the left.

From south of the equator, it is the other way round.

```figure
(still (text 160 36 "seen from the north" 'small 'centre))
(sk-moon 90 105 40 60)
(if (>= (said) 1) (text 90 172 "waxing: right" 'small 'bold 'centre))
(if (>= (said) 2)
  (begin
    (sk-moon 230 105 40 300)
    (text 230 172 "waning: left" 'small 'bold 'centre)))
(if (>= (said) 3) (text 160 204 "south: the other way" 'small 'centre))
```

---

## Try one slowly

Try one slowly. From the north, you see a crescent lit on the right. Is
it waxing or waning?

Lit on the right, from the north, means the lit part is growing. It is
waxing.

Now a crescent lit on the left. From the north, that means it is
shrinking toward new moon. It is waning.

```figure
(still (text 160 36 "seen from the north" 'small 'centre))
(define e (if (>= (said) 2) 300 50))
(sk-moon 160 110 55 e)
(if (= (said) 0) (text 160 200 "waxing or waning?" 'small 'centre))
(if (= (said) 1) (text 160 200 "waxing" 'body 'bold 'centre))
(if (>= (said) 2) (text 160 200 "waning" 'body 'bold 'centre))
```

---

## Later each day

The Moon also rises later each day. Why?

Each day, the Moon moves on along its orbit, toward the east. So Earth
has to turn a little more before the Moon rises again.

On average, the Moon rises about 50 minutes later each day.

After 6 days, that is 6 times 50: 300 minutes, or 5 hours. It is not 6
plus 50.

```figure
(still
  (line 80 186 260 186 'ink 1)
  (text 80 204 "6 pm" 'small 'centre)
  (text 260 204 "11 pm" 'small 'centre))
(define n (if (>= (said) 2) 7 (+ 1 (said))))
(for-range 0 n
  (lambda (k)
    (text 24 (+ 64 (* 18 k)) (string-append "day " (fmt (+ k 1) 0)) 'small)
    (circle (+ 80 (* 30 k)) (+ 60 (* 18 k)) 5 'ink)))
(if (>= (said) 2) (text 296 40 "50 minutes later" 'small 'right))
(if (>= (said) 3) (text 296 120 "6 x 50 = 300 min" 'small 'bold 'right))
```

---

## When to look

This tells you when each phase is up. A full moon rises about when the
Sun sets. It is up all night.

A first quarter moon is high at sunset. It sets around midnight.

A last quarter moon rises around midnight. It is still up in the
morning.

And whenever the Sun is up, never look straight at it.

```figure
(still
  (line 60 170 252 170 'ink 1)
  (text 60 190 "sunset" 'small 'centre)
  (text 156 190 "midnight" 'small 'centre)
  (text 252 190 "sunrise" 'small 'centre))
(sk-moon 30 66 10 180)
(rect 60 60 192 12 'grey)
(if (>= (said) 1)
  (begin
    (sk-moon 30 106 10 90)
    (rect 60 100 96 12 'grey)))
(if (>= (said) 2)
  (begin
    (sk-moon 30 146 10 270)
    (rect 156 140 96 12 'grey)))
(if (>= (said) 3) (text 160 214 "never look at the Sun" 'small 'bold 'centre))
```

---

## One worked slowly

Here is one, slowly. Tonight the Moon is full. About what phase is it
in one week?

A week is about a quarter of the lunar month.

After full moon, the Moon wanes. A quarter of the way on from full is
last quarter.

So in one week, it is about last quarter. And two weeks after a new
moon? About full.

```figure
(still
  (for-range 0 8
    (lambda (i)
      (let ((a (deg->rad (* 45 i))))
        (sk-moon (+ 160 (* 70 (sin a))) (- 115 (* 70 (cos a))) 13 (* 45 i))))))
(text 160 214 "tonight: full" 'small 'centre)
(if (>= (said) 1)
  (begin
    (text 160 108 "1 week" 'small 'centre)
    (text 160 124 "a quarter" 'small 'centre)))
(if (>= (said) 2) (arc 160 115 50 180 270 'ink 1.5))
(if (>= (said) 2) (arrow 112 128 110 117 'ink 1.5))
(if (>= (said) 3) (text 90 92 "1 week" 'small 'bold 'centre))
```

---

## In short

A lunar month, from new moon to new moon, is about 29 and a half days.

The Moon waxes for about 2 weeks, then wanes for about 2 weeks. From
the north, a waxing Moon is lit on the right.

And the Moon rises about 50 minutes later each day.

```figure
(still (text 160 40 "about 29.5 days" 'body 'bold 'centre))
(if (>= (said) 1)
  (begin
    (sk-moon 100 110 34 60)
    (sk-moon 220 110 34 300)
    (text 100 168 "waxing" 'small 'centre)
    (text 220 168 "waning" 'small 'centre)))
(if (>= (said) 2) (text 160 204 "50 minutes later each day" 'small 'centre))
```

```sources
(source "NASA Science, Moon Phases: the phases repeat about every 29.5 days")
```
