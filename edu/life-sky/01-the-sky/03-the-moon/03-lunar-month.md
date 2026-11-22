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
