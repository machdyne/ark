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

# Lecture

## The evening sky changes

Look at the sky one evening. Remember the stars you see.

Look again a few months later, at the same time of night. Different
stars are up.

Why? Because in those months, Earth has moved.

```figure
(still
  (rect 20 190 280 6 'earth)
  (line 20 190 300 190 'ink 1.5)
  (text 24 214 "the same time of night" 'small))
(if (= (said) 0)
  (begin
    (sk-chart sk-orion sk-orion-l 5.6 0 160 110 3)
    (text 296 52 "one evening" 'small 'bold 'right))
  (begin
    (sk-chart sk-tri sk-tri-l 19.6 27 160 110 2.2)
    (text 296 52 "months later" 'small 'bold 'right)))
(if (>= (said) 2) (text 160 170 "Earth has moved" 'small 'centre))
```

---

## Earth's orbit

Earth travels round the Sun. Never look straight at the Sun, though:
learn about it from pictures like this one.

Earth's path round the Sun is called its orbit.

Earth goes all the way round once a year. Then the same evening stars
come back.

```figure
(still
  (ring 160 118 70 'grey 1)
  (circle 160 118 14 'warm)
  (ring 160 118 14 'ink 1)
  (text 160 150 "Sun" 'small 'centre))
(define L (* 0.5 (seconds)))
(define ex (+ 160 (* 70 (cos L))))
(define ey (- 118 (* 70 (sin L))))
(circle ex ey 7 'paper)
(poly (arc-points ex ey 7 (+ 90 (rad->deg L)) (+ 270 (rad->deg L))) 'ink)
(ring ex ey 7 'ink 1)
(if (>= (said) 1) (text 250 40 "orbit" 'small 'bold))
(if (>= (said) 2) (text 160 214 "once round: about a year" 'small 'centre))
```

---

## The night side

At night, your side of Earth faces away from the Sun. You see the stars
in that direction.

The arrow points out from Earth's night side. It shows your midnight
sky.

Now watch Earth move along its orbit. The night side turns to face
different stars. In December it faces one group. By March it faces
another.

```figure
(still
  (ring 160 120 50 'grey 1)
  (circle 160 120 13 'warm)
  (ring 160 120 13 'ink 1)
  (text 160 146 "Sun" 'small 'centre)
  (for-each
    (lambda (g)
      (let* ((a (deg->rad (car g)))
             (gx (+ 160 (* 100 (cos a))))
             (gy (- 120 (* 80 (sin a)))))
        (sk-star gx gy 1) (sk-star (+ gx 7) (+ gy 4) 2) (sk-star (- gx 6) (+ gy 6) 2)
        (text (+ gx (cadr g)) (+ gy (caddr g)) (list-ref g 3) 'small
              (if (= (cadr g) 0) 'centre 'left))))
    '((86 14 4 "December") (176 0 22 "March") (266 14 4 "June") (356 0 22 "September"))))
(define m (if (>= (said) 2) (+ 1 (modulo (* 0.5 (seconds)) 12)) 12))
(define L (deg->rad (+ 86 (* 30 m))))
(define ex (+ 160 (* 50 (cos L))))
(define ey (- 120 (* 50 (sin L))))
(if (>= (said) 1)
  (arrow (+ ex (* 9 (cos L))) (- ey (* 9 (sin L)))
         (+ ex (* 34 (cos L))) (- ey (* 34 (sin L))) 'ink 1.5))
(circle ex ey 7 'paper)
(poly (arc-points ex ey 7 (+ 90 (rad->deg L)) (+ 270 (rad->deg L))) 'ink)
(ring ex ey 7 'ink 1)
(for-range 0 12
  (lambda (i)
    (if (= i (floor (- m 1)))
      (text 24 40 (list-ref '("Jan" "Feb" "Mar" "Apr" "May" "Jun" "Jul" "Aug" "Sep" "Oct" "Nov" "Dec") i) 'body 'bold))))
```

---

## Still there in the day

What about the stars on the Sun's side? They have not gone anywhere.

They are up in the daytime. The Sun's bright light hides them.

A common mistake is to think they are not there at that time of year.
They are there. You just cannot see them.

And never look at the Sun to check. It can hurt your eyes for good,
even for a moment.

```figure
(still
  (rect 20 180 280 6 'earth)
  (line 20 180 300 180 'ink 1.5)
  (circle 240 90 14 'warm)
  (ring 240 90 14 'ink 1))
(for-each
  (lambda (p)
    (if (>= (said) 1)
      (ring (car p) (cadr p) 3 'grey 1)
      (sk-star (car p) (cadr p) 1.5)))
  '((60 80) (100 120) (150 70) (180 140) (70 150)))
(if (>= (said) 1) (text 160 210 "hidden by daylight" 'small 'centre))
(if (>= (said) 2) (text 110 104 "still there" 'small 'bold 'centre))
(if (>= (said) 3) (text 160 40 "never look at the Sun" 'body 'bold 'centre))
```

---

## A little earlier each night

Earth turns once in about 24 hours, measured by the Sun.

Measured by the stars, one turn is a little shorter: about 23 hours and
56 minutes.

Why? While Earth turns, it also moves a little along its orbit. So after
one turn by the stars, it must turn a tiny bit more to face the Sun
again.

That extra bit takes about 4 minutes. So each star rises about 4
minutes earlier each night.

```figure
(still
  (path (arc-points 70 170 180 0 35) 'grey 1)
  (circle 70 170 12 'warm)
  (ring 70 170 12 'ink 1)
  (text 70 200 "Sun" 'small 'centre)
  (text 296 214 "not to scale" 'small 'right)
  (circle 250 170 8 'paper)
  (ring 250 170 8 'ink 1.5)
  (arrow 242 170 214 170 'ink 1.5)
  (text 250 196 "day 1" 'small 'centre))
(text 24 36 "by the Sun: 24 hours" 'small)
(if (>= (said) 1)
  (begin
    (text 24 52 "by the stars: 23 h 56 min" 'small)
    (circle 233 94 8 'paper)
    (ring 233 94 8 'ink 1.5)
    (arrow 225 94 197 94 'ink 1.5)
    (text 200 70 "one turn later" 'small 'right)))
(if (>= (said) 2)
  (begin
    (arrow 224 99 208 106 'grey 1.5)
    (arc 233 94 22 180 205 'ink 1)
    (text 200 130 "a bit more" 'small 'right)))
(if (>= (said) 3) (text 200 146 "about 4 minutes" 'small 'bold 'right))
```

---

## It adds up

Four minutes is not much. But it adds up, night after night.

After 30 nights, it is 30 times 4. That makes 120 minutes.

Be careful here. It is not 30 plus 4. It is 4 minutes for each of 30
nights.

And 120 minutes is 2 hours. So each month, the stars rise about 2 hours
earlier.

```figure
(still (text 160 52 "one night: 4 minutes earlier" 'small 'centre))
(define n (if (>= (said) 1) (clamp (+ 1 (floor (* 4 (seconds)))) 1 30) 1))
(for-range 0 n
  (lambda (i)
    (rect (+ 50 (* 22 (modulo i 10))) (+ 76 (* 20 (floor (/ i 10)))) 18 14 'grey)))
(if (>= (said) 1) (text 160 170 "30 x 4 = 120 minutes" 'body 'bold 'centre))
(if (>= (said) 2) (text 160 192 "not 30 + 4" 'small 'centre))
(if (>= (said) 3) (text 160 212 "120 minutes = 2 hours" 'small 'bold 'centre))
```

---

## One worked slowly

Here is one, slowly. A star rises at 11 pm tonight. When does it rise
one month from now?

Each month, it rises about 2 hours earlier.

So take 2 hours from 11 pm. That gives 9 pm. One month from now, it
rises at about 9 pm.

Two months from now, it is 2 hours earlier twice. That is 4 hours
earlier: about 7 pm.

```figure
(still
  (line 40 150 280 150 'ink 1.5)
  (for-range 0 6
    (lambda (i) (line (+ 40 (* 48 i)) 144 (+ 40 (* 48 i)) 156 'ink 1)))
  (text 40 175 "6 pm" 'small 'centre)
  (text 88 175 "7 pm" 'small 'centre)
  (text 136 175 "8 pm" 'small 'centre)
  (text 184 175 "9 pm" 'small 'centre)
  (text 232 175 "10 pm" 'small 'centre)
  (text 280 175 "11 pm" 'small 'centre)
  (text 160 44 "when does it rise?" 'small 'centre))
(sk-star 280 118 1)
(text 296 100 "tonight" 'small 'right)
(if (>= (said) 1) (arrow 272 132 192 132 'ink 1.5))
(if (>= (said) 2)
  (begin
    (sk-star 184 118 1)
    (text 184 100 "1 month" 'small 'centre)))
(if (>= (said) 3)
  (begin
    (arrow 176 132 96 132 'ink 1.5)
    (sk-star 88 118 1)
    (text 88 100 "2 months" 'small 'centre)))
```

---

## North and south

South of the equator, the seasons are the other way round. In December,
it is winter in the north and summer in the south.

Many stars seen on a December evening in the north are seen on a
December evening in the south too.

So the same stars are winter stars in the north, and summer stars in
the south.

The circumpolar stars are different. They are up on every clear night
of the year.

```figure
(still
  (ring 110 120 60 'ink 1.5)
  (line 50 120 170 120 'ink 1)
  (text 24 36 "December" 'body 'bold)
  (text 110 98 "north: winter" 'small 'centre)
  (text 110 152 "south: summer" 'small 'centre))
(if (>= (said) 1)
  (begin
    (sk-star 250 110 1)
    (sk-star 262 118 1.5)
    (sk-star 244 130 2)
    (sk-star 258 134 2.5)
    (arrow 172 96 232 112 'ink 1.5)
    (arrow 172 144 232 128 'ink 1.5)))
(if (>= (said) 2) (text 245 84 "the same stars" 'small 'bold 'centre))
(if (>= (said) 3) (text 160 214 "circumpolar: every clear night" 'small 'centre))
```

---

## In short

Earth goes round the Sun once a year. Its path is its orbit.

At night, you face away from the Sun. As Earth moves, the night side
faces different stars.

Each star rises about 4 minutes earlier each night. That is about 2
hours earlier each month.

```figure
(still
  (ring 160 110 50 'grey 1)
  (circle 160 110 13 'warm)
  (ring 160 110 13 'ink 1)
  (text 24 36 "one orbit: a year" 'small))
(define L (* 0.5 (seconds)))
(define ex (+ 160 (* 50 (cos L))))
(define ey (- 110 (* 50 (sin L))))
(if (>= (said) 1)
  (arrow (+ ex (* 9 (cos L))) (- ey (* 9 (sin L)))
         (+ ex (* 34 (cos L))) (- ey (* 34 (sin L))) 'ink 1.5))
(circle ex ey 7 'paper)
(poly (arc-points ex ey 7 (+ 90 (rad->deg L)) (+ 270 (rad->deg L))) 'ink)
(ring ex ey 7 'ink 1)
(if (>= (said) 2) (text 160 214 "4 minutes a night, 2 hours a month" 'small 'centre))
```

```sources
(source "The Astronomical Almanac (US Naval Observatory, HM Nautical Almanac Office)")
```
