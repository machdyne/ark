# The 24-hour clock

```lesson
(objective "Change times between the 12-hour and the 24-hour clock.")
(minutes 20)
(keywords "a.m." "p.m." "noon" "midnight" "24-hour clock")
```

You can read a time written either way: 3:30 p.m. or 15:30.

A clock face shows 12 hours, so each time on it happens twice a day. **Noon** is 12 o'clock in the middle of the day; **midnight** is 12 o'clock at night, when one day ends and the next begins.

Times from midnight to noon are **a.m.** (Latin *ante meridiem*, before midday). Times from noon to midnight are **p.m.** (*post meridiem*, after midday).

```figure
(clock-face 160 115 90 3 30)
(caption "3:30 -- in the morning or the afternoon?")
```

```check
(choice
  (ask "You take a lunch break at 12:45, just after noon. Is that a.m. or p.m.?")
  (right "p.m.")
  (wrong "a.m."
    "Noon is where p.m. begins. 12:45 comes 45 minutes after noon, so it is 12:45 p.m.")
  (hint "Is 12:45 before or after noon?"))
```

---

## Counting all 24 hours

The **24-hour clock** numbers the hours of the day from 0 to 23, so no time happens twice. It is used for buses and trains, in hospitals, in the military and on many phones.

- Midnight is 00:00.
- From 1 a.m. to 12 noon, the hours are the same: 9 a.m. is 09:00.
- After noon, add 12 to the hour: 3:30 p.m. is 15:30.

```figure
(number-line 20 300 110 0 24 1 6)
(nl-mark 9 'ink "09:00")
(nl-mark 15.5 'ink "15:30")
(text 80 160 "a.m." 'centre 'body)
(text 240 160 "p.m." 'centre 'body)
(line 160 92 160 170 'ink 1)
(text 160 190 "noon" 'centre 'small)
(caption "Hours of the day, from midnight to midnight")
```

```check
(number
  (ask "A meeting is at 4 p.m. What is the hour on the 24-hour clock?")
  (answer 16) (from "4 + 12")
  (wrong-if 4 "4 is the hour on a 12-hour clock. After noon, add 12: 4 + 12 = 16.")
  (wrong-if 14 "Count again: 4 + 12 = 16, not 14.")
  (hint "4 p.m. is after noon.")
  (hint "Add 12 to the hour."))
```

---

## From 24-hour back to 12-hour

To go back, look at the hour. If it is 13 or more, take away 12 and write p.m. If it is 0, it is the hour after midnight: 00:20 is 12:20 a.m.

```check
(text
  (ask "A train leaves at 19:40. Write the time on the 12-hour clock, like 3:15 pm.")
  (accept "7:40 pm") (accept "7:40 p.m.") (accept "7:40pm") (accept "7:40p.m.")
  (accept "7.40 pm") (accept "7.40pm") (accept "07:40 pm") (accept "7:40 p.m")
  (wrong-if "9:40 pm" "That takes away 10. To go back, take away 12: 19 - 12 = 7.")
  (wrong-if "7:40 am" "19:40 is after noon, since 19 is more than 12. So it is p.m.")
  (hint "Is 19 more than 12?")
  (hint "Take away 12 from 19, and write p.m."))
```

---

## Noon and midnight

The hour 12 is the one that trips people up. 12:00 in the middle of the day is noon, written 12:00 on the 24-hour clock. Midnight is 00:00. Many people write "12 noon" and "12 midnight" so there is no doubt.

```check
(choice
  (ask "On the 24-hour clock, what is 12:30 just after midnight?")
  (right "00:30")
  (wrong "12:30"
    "12:30 on the 24-hour clock is half past noon. The hour after midnight is hour 0.")
  (wrong "24:30"
    "The 24-hour clock goes up to 23:59 and then starts again at 00:00. There is no 24:30.")
  (hint "The 24-hour clock starts each day at 00:00."))
```

---

## A worked example

```example
(example
  (problem "A night shift starts at 10:15 p.m. Write it on the 24-hour clock.")
  (step "10:15 p.m. is after noon, so add 12 to the hour.")
  (step "10 + 12 = 22.")
  (step "The minutes stay the same: 15.")
  (answer "The shift starts at 22:15."))
```

```check
(text
  (ask "Now you: a flight lands at 6:05 p.m. Write it on the 24-hour clock, like 14:20.")
  (accept "18:05") (accept "1805") (accept "18.05") (accept "18 05")
  (wrong-if "6:05" "That is the 12-hour time. 6:05 p.m. is after noon, so add 12 to the hour.")
  (wrong-if "16:05" "Check the sum: 6 + 12 = 18.")
  (hint "Add 12 to the hour: 6 + 12."))
```

---

## Practice

```check
(text
  (ask "A pharmacy opens at 08:30. Write it on the 12-hour clock, like 3:15 pm.")
  (accept "8:30 am") (accept "8:30 a.m.") (accept "8:30am") (accept "8:30a.m.")
  (accept "8.30 am") (accept "8.30am") (accept "08:30 am") (accept "8:30 a.m")
  (wrong-if "8:30 pm" "Hours below 12 on the 24-hour clock are a.m.: 08:30 is in the morning.")
  (hint "Is the hour less than 12?"))
```

```check
(number
  (ask "A show starts at 21:00. On the 12-hour clock, it is at what hour p.m.?")
  (answer 9) (from "21 - 12")
  (wrong-if 11 "That takes away 10. Take away 12: 21 - 12 = 9.")
  (hint "Take away 12."))
```

---

```check
(choice
  (ask "Which time is the latest in the day?")
  (right "23:10" (true "23 > 21"))
  (wrong "12:05"
    "12:05 on the 24-hour clock is just after noon. 23:10 is 11:10 p.m., much later.")
  (wrong "09:45"
    "09:45 is in the morning. The bigger the hour on the 24-hour clock, the later in the day.")
  (wrong "21:30"
    "21:30 is 9:30 p.m. 23:10 has a bigger hour, so it is later.")
  (hint "On the 24-hour clock, a bigger hour is later in the day."))
```

On the 24-hour clock, the hours after noon are the 12-hour hours plus 12, and midnight is 00:00.

# Lecture

## Twice a day

A clock face shows 12 hours. But a day has 24. So every time on the
face happens twice a day.

This clock says half past three. Is that in the morning, when most
people are asleep, or in the afternoon? The face alone cannot tell
you.

```figure
(still (clock-face 160 110 80 3 30))
(if (>= (said) 1) (text 160 214 "morning or afternoon?" 'centre 'small 'bold))
```

---

## Noon and midnight

Two times have their own names. Noon is 12 o'clock in the middle of
the day. Midnight is 12 o'clock at night, when one day ends and the
next begins.

From midnight to noon, times are a.m. That is from the Latin ante
meridiem: before midday.

From noon to midnight, times are p.m., from post meridiem: after
midday.

```figure
(still
  (line 50 110 270 110 'ink 1.5)
  (line 50 102 50 118 'ink 1.5)
  (line 160 96 160 124 'ink 1.5)
  (line 270 102 270 118 'ink 1.5)
  (text 50 88 "midnight" 'centre 'tiny)
  (text 160 82 "noon" 'centre 'small 'bold)
  (text 270 88 "midnight" 'centre 'tiny))
(if (>= (said) 1)
  (begin
    (text 105 150 "a.m." 'centre 'body 'bold)
    (text 105 170 "before midday" 'centre 'tiny)))
(if (>= (said) 2)
  (begin
    (text 215 150 "p.m." 'centre 'body 'bold)
    (text 215 170 "after midday" 'centre 'tiny)))
```

---

## Counting all 24 hours

The 24-hour clock solves this. It numbers the hours of the day from 0
to 23, so no time happens twice.

You will see it on bus and train timetables, in hospitals, and on
many phones.

```figure
(still
  (number-line 40 280 100 0 24 1 6)
  (text 160 60 "hours of one day" 'centre 'small))
(text 160 164 "each time happens once" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 200 "timetables, hospitals, phones" 'centre 'small))
```

---

## The morning hours

Midnight is written 00:00. That is hour zero, and zero minutes.

From 1 a.m. up to noon, the hour stays the same. So 9 a.m. is 09:00.

The 0 in front keeps four digits, so every time is written the same
way. It is said as oh nine hundred, or just nine o'clock.

```figure
(define (display y s) (begin (frame 110 y 100 40 'ink 2) (text 160 (+ y 28) s 'centre 'big 'bold)))
(still
  (display 40 "00:00")
  (text 160 100 "midnight" 'centre 'small))
(if (>= (said) 1)
  (begin
    (display 120 "09:00")
    (text 160 180 "9 a.m." 'centre 'small)))
(if (>= (said) 2) (text 160 210 "the 0 keeps four digits" 'centre 'small))
```

---

## After noon, add 12

After noon, the 24-hour clock keeps counting, where the 12-hour clock
starts again. So 1 p.m. is hour 13, 2 p.m. is hour 14, and so on.

That means you add 12 to the hour. So 3:30 p.m. becomes 15:30. The
minutes do not change.

At 4 p.m., the hour is 4 plus 12, which is 16. A meeting at 4 p.m. is
at 16:00.

```figure
(define xs '(52 106 160 214 268))
(define (row y l) (for-range 0 5 (lambda (i) (text (list-ref xs i) y (list-ref l i) 'centre 'body))))
(still
  (text 160 50 "p.m. hours" 'centre 'tiny)
  (row 76 '("1" "3" "6" "9" "11"))
  (for-range 0 5 (lambda (i) (arrow (list-ref xs i) 84 (list-ref xs i) 104 'ink 1)))
  (row 124 '("13" "15" "18" "21" "23"))
  (text 160 144 "24-hour hours" 'centre 'tiny))
(if (>= (said) 1) (text 160 180 "3:30 p.m. = 15:30" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 206 "4 p.m. = 16:00" 'centre 'small))
```

---

## Going back

To go the other way, look at the hour. If it is 13 or more, take away
12, and write p.m.

A train leaves at 19:40. Its hour is more than 12, so take away 12.
That leaves 7, and the train leaves at 7:40 p.m.

A common slip is to take away 10, and get 9:40. Always take away 12:
a clock face has 12 hours, not 10.

```figure
(still
  (frame 110 40 100 40 'ink 2)
  (text 160 68 "19:40" 'centre 'big 'bold)
  (text 160 102 "13 or more? take away 12" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 134 "19 - 12 = 7" 'centre 'body)
    (text 160 164 "7:40 p.m." 'centre 'big 'bold)))
(if (>= (said) 2) (text 160 204 "not 9:40" 'centre 'small))
```

---

## Twelve o'clock

The hour 12 is where people slip. Noon is 12:00 on both clocks.

Midnight is 00:00. So 12:30 just after midnight is 00:30 on the
24-hour clock, not 12:30.

The 24-hour clock runs up to 23:59. One minute later, it starts again
at 00:00, and a new day begins.

```figure
(define (two v) (if (< v 10) (string-append "0" (fmt v 0)) (fmt v 0)))
(define t (+ 1437 (modulo (floor (seconds)) 6)))
(define hh (modulo (floor (/ t 60)) 24))
(define mm (modulo t 60))
(still
  (text 160 50 "noon = 12:00" 'centre 'body 'bold)
  (frame 110 124 100 40 'ink 2))
(text 160 152 (string-append (two hh) ":" (two mm)) 'centre 'big 'bold)
(if (>= (said) 1) (text 160 84 "12:30 after midnight = 00:30" 'centre 'small))
(if (>= (said) 2) (text 160 194 "23:59, then 00:00" 'centre 'small 'bold))
```

---

## A night shift, slowly

A night shift starts at 10:15 p.m. What is that on the 24-hour clock?

It is p.m., after noon, so add 12 to the hour. 10 and 12 make 22.

The minutes stay as they are: 15. So the shift starts at 22:15. Said
aloud, that is twenty-two fifteen.

```figure
(still
  (clock-face 90 112 60 10 15)
  (text 230 70 "10:15 p.m." 'centre 'body))
(if (>= (said) 1) (text 230 104 "10 + 12 = 22" 'centre 'body))
(if (>= (said) 2) (text 230 146 "22:15" 'centre 'big 'bold))
```

---

## Which is later?

The 24-hour clock has one more gift. The bigger the hour, the later in
the day. You never need to check for a.m. or p.m.

Here are 09:45, 12:05, 21:30 and 23:10. Read as numbers, they are
already in order. The latest is 23:10: ten past eleven at night.

That is why timetables use it. A list of departures sorts itself.

```figure
(still
  (text 130 62 "09:45" 'right 'body)
  (text 130 92 "12:05" 'right 'body)
  (text 130 122 "21:30" 'right 'body)
  (text 130 152 "23:10" 'right 'body 'bold))
(if (>= (said) 1)
  (begin
    (arrow 50 54 50 150 'ink 1.5)
    (text 50 172 "later" 'centre 'tiny)
    (text 150 62 "in the morning" 'left 'small)
    (text 150 92 "just after noon" 'left 'small)
    (text 150 122 "9:30 p.m." 'left 'small)
    (text 150 152 "11:10 p.m." 'left 'small)))
(if (>= (said) 2) (text 160 206 "the bigger, the later" 'centre 'small 'bold))
```

---

## In short

A clock face shows each time twice. The 24-hour clock counts the hours
from 0 to 23, so it never does.

After noon, add 12 to the hour. To go back, take 12 away and write
p.m. Midnight is 00:00, and noon is 12:00.

Next, the practice: timetables, shifts and opening hours.

```figure
(still (text 160 70 "the 24-hour clock: 0 to 23" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 110 "after noon: add 12" 'centre 'small)
    (text 160 132 "going back: take away 12, p.m." 'centre 'small)
    (text 160 154 "midnight 00:00, noon 12:00" 'centre 'small)))
```
