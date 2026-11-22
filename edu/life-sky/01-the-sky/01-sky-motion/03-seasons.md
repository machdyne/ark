# Stars of the seasons

```lesson
(objective "Explain why different stars are out in the evening in different seasons.")
(minutes 15)
(keywords "orbit")
```

The stars you see in the evening change through the year. That is
because Earth travels round the Sun.

Earth goes all the way round the Sun once a year. Its path round the
Sun is its **orbit**. Move the slider to move Earth along its orbit.

```figure
(define m (slider 'month 1 12 12 "Month" 1))
(define cx 160) (define cy 120)
(define L (deg->rad (+ 86 (* 30 m))))
(define ex (+ cx (* 58 (cos L)))) (define ey (- cy (* 58 (sin L))))
(ring cx cy 58 'grey 1)
(circle cx cy 13 'warm) (ring cx cy 13 'ink 1)
(text cx (+ cy 26) "Sun" 'small 'centre)
(for-each
  (lambda (g)
    (let* ((a (deg->rad (car g))) (gx (+ cx (* 100 (cos a)))) (gy (- cy (* 96 (sin a)))))
      (sk-star gx gy 1) (sk-star (+ gx 7) (+ gy 4) 2) (sk-star (- gx 6) (+ gy 6) 2)
      (text (+ gx (caddr g)) (+ gy 4) (cadr g) 'small (if (< (caddr g) 0) 'right 'left))))
  '((86 "December" 14) (176 "March" 14) (266 "June" 14) (356 "September" -14)))
(arrow (+ ex (* 9 (cos L))) (- ey (* 9 (sin L))) (+ ex (* 34 (cos L))) (- ey (* 34 (sin L))) 'ink 1.5)
(circle ex ey 7 'paper)
(poly (arc-points ex ey 7 (+ 90 (rad->deg L)) (+ 270 (rad->deg L))) 'ink)
(ring ex ey 7 'ink 1)
(text 4 14 (list-ref '("Jan" "Feb" "Mar" "Apr" "May" "Jun" "Jul" "Aug" "Sep" "Oct" "Nov" "Dec") (- m 1)) 'body 'bold)
(caption "The arrow points from Earth's night side: the midnight sky.")
```

```check
(choice
  (ask "How long does Earth take to go once round its orbit?")
  (right "About a year")
  (wrong "About a day"
    "A day is one turn of Earth on its axis. Going all the way round the Sun takes much longer: a year.")
  (wrong "About a month"
    "A month is about how long the Moon takes to go round Earth. Earth takes a year to go round the Sun.")
  (hint "Think of the seasons. How long before the same season comes back?"))
```

---

## The night side

At night, your side of Earth faces away from the Sun. You see the stars
in that direction. As Earth moves along its orbit, the night side faces
different stars.

The stars on the Sun's side are still there in the day. The Sun's
bright light hides them.

```check
(choice
  (ask "Why can't you see the stars that are in the Sun's direction?")
  (right "They are up in the daytime, when sunlight hides them")
  (wrong "They are not there at that time of year"
    "The stars do not go anywhere. They are in the same direction as the Sun, so they are up in the day, and daylight hides them.")
  (wrong "Earth blocks them all year"
    "Earth blocks only the stars below your horizon. These stars are up in the day, and the bright sky hides them.")
  (hint "Is it day or night when you face the Sun's direction?"))
```

---

## A little earlier each night

Earth turns once in about 24 hours by the Sun. By the stars, one turn is
a little shorter: about 23 hours 56 minutes. So each star rises about 4
minutes earlier each night.

```sources
(source "The Astronomical Almanac (US Naval Observatory and HM Nautical Almanac Office): the sidereal day, 23 hours 56 minutes 4 seconds")
```

```check
(number
  (ask "A star rises about 4 minutes earlier each night. About how many minutes earlier does it rise after 30 nights?")
  (answer 120) (from "30*4") (unit "minutes")
  (wrong-if 34 "That adds 30 and 4. It is 4 minutes for each of 30 nights: 30 times 4.")
  (hint "4 minutes, 30 times.")
  (hint "Work out 30 times 4."))
```

---

## Working it out

120 minutes is 2 hours. So the stars rise about 2 hours earlier each
month.

```example
(example
  (problem "A star rises at 11 pm tonight. At about what time does it rise 1 month from now?")
  (step "Each month, a star rises about 2 hours earlier.")
  (step "11 pm minus 2 hours is 9 pm.")
  (answer "About 9 pm."))
```

```check
(choice
  (ask "A star rises at 10 pm tonight. At about what time does it rise 2 months from now?")
  (right "About 6 pm")
  (wrong "About 8 pm"
    "8 pm is 1 month later: 2 hours earlier. After 2 months it is 2 hours earlier twice: 4 hours.")
  (wrong "About midnight"
    "Stars rise earlier each night, not later. After 2 months a star rises about 4 hours earlier.")
  (hint "2 hours earlier each month, for 2 months."))
```

---

## North and south

South of the equator, the seasons are the other way round. December is
summer there. Many of the stars seen on a December evening in the north
are seen on a December evening in the south too. They are winter stars
in the north and summer stars in the south.

The circumpolar stars are different. They are up on every clear night.

```check
(choice
  (ask "Which stars can you see on every clear night of the year?")
  (right "Circumpolar stars")
  (wrong "Stars in the Sun's direction"
    "Stars in the Sun's direction are up in the daytime, so daylight hides them.")
  (wrong "No stars: they all change"
    "Most stars change with the seasons. But stars close to the pole never set, so they are up every night.")
  (hint "Which stars never set?"))
```

---

## Practice

```check
(text
  (ask "Earth's path round the Sun is called its ... (one word)")
  (accept "orbit")
  (wrong-if "axis" "The axis is the line Earth spins round. Its path round the Sun is its orbit.")
  (hint "It starts with o."))
```

```check
(choice
  (ask "You see a group of stars rising in the east at 9 pm. In 3 months, where are they at 9 pm?")
  (right "Much higher, as they rose about 6 hours earlier")
  (wrong "Rising in the east again"
    "Each month they rise about 2 hours earlier. In 3 months they rise about 6 hours earlier, so by 9 pm they are high up.")
  (hint "How much earlier do stars rise each month?"))
```

So: as Earth goes round its orbit, the night side faces different stars,
so the evening sky changes with the seasons.
