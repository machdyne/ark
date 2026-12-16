# Wanderers

```lesson
(objective "Explain that planets move against the stars, near the path of the Sun.")
(minutes 20)
(keywords "planet" "ecliptic")
```

Some of the bright points in the night sky are not stars. A **planet**
is a big round world that goes round the Sun in its own orbit, as Earth
does. Like the Moon, a planet shines with sunlight that bounces off it.

Long ago, people noticed that a few bright "stars" slowly moved among
the others. The word planet comes from a Greek word for a wanderer.

```sources
(source "Oxford English Dictionary, 'planet': from Greek planetes, wanderer")
(source "NASA Science, Planets: what a planet is, and the planets of our solar system")
```

```check
(choice
  (ask "How does a planet shine?")
  (right "Sunlight bounces off it, as it does off the Moon")
  (wrong "It burns like a star"
    "Stars like the Sun make their own light. Planets make none: they shine with the Sun's light.")
  (wrong "It glows with heat from inside"
    "Planets do not glow brightly enough to be seen that way. What we see is sunlight bouncing off them.")
  (hint "Think of how the Moon shines."))
```

---

## Moving against the stars

The stars keep their patterns for a lifetime. A planet moves slowly
among them, from night to night. Move the slider to see a planet move
over some weeks.

```figure
(define w (slider 'week 0 8 0 "Weeks later" 1))
(for-each (lambda (s) (sk-star (car s) (cadr s) (caddr s)))
  '((40 60 2) (90 150 1.5) (150 70 2.5) (210 160 1) (260 50 2) (290 130 2.5) (120 200 3) (60 110 3)))
(define px (+ 50 (* 28 w))) (define py (+ 120 (* -4 w)))
(circle px py 4.5 'ink) (ring px py 8 'ink 1)
(text px (+ py 22) "planet" 'small 'centre)
(caption "A made-up patch of sky. The stars stay; the planet moves.")
```

```check
(choice
  (ask "How can you tell a planet from a star by watching for a few weeks?")
  (right "The planet moves among the stars; the stars keep their pattern")
  (wrong "The planet rises in the west"
    "Planets rise in the east and set in the west, like everything else. What gives a planet away is its slow move among the stars.")
  (wrong "The planet disappears every other night"
    "A planet can be seen on every clear night it is up. It moves slowly among the stars.")
  (hint "Move the slider. What moves, and what stays?"))
```

---

## A steady light

Stars often twinkle: their light flickers as it passes through Earth's
moving air. Planets usually twinkle less. A star is so far away that it
is a single point, but a planet is a tiny disc, and its light is
steadier.

```check
(choice
  (ask "You see two bright points low in the sky. One twinkles a lot. One shines steadily. Which is more likely a planet?")
  (right "The steady one")
  (wrong "The twinkling one"
    "Stars twinkle more, because each is a single point of light. A planet's tiny disc gives a steadier light.")
  (hint "Planets usually twinkle less."))
```

---

## The path of the Sun

Through the year, the Sun seems to move round the sky against the
stars, as Earth goes round it. Its path is the **ecliptic**. The orbits
of the planets and the Moon are almost flat with Earth's. So the planets
and the Moon are always found near the ecliptic.

```figure
(define t (toggle 'show "Ecliptic" #t))
(rect 0 196 320 4 'earth) (line 0 196 320 196 'ink 1.5)
(if t (path (arc-points 160 420 330 115 65) 'cool 1.5))
(if t (text 300 140 "ecliptic" 'small 'right))
(circle 70 108 7 'ink) (text 70 130 "Moon" 'small 'centre)
(circle 150 95 3.5 'ink) (text 150 80 "planet" 'tiny 'centre)
(circle 228 91 3 'ink) (text 228 76 "planet" 'tiny 'centre)
(for-each (lambda (s) (sk-star (car s) (cadr s) 3)) '((40 40) (110 160) (200 30) (280 176) (250 150) (20 170)))
(text 160 214 "horizon" 'small 'centre)
(caption "The Moon and 2 planets lie close to the ecliptic.")
```

```check
(choice
  (ask "Where in the sky do you look for planets?")
  (right "Near the ecliptic, the path the Sun and Moon follow")
  (wrong "Near Polaris"
    "Planets go round the Sun nearly in Earth's own flat plane, so they stay near the ecliptic, far from Polaris.")
  (wrong "Anywhere at all"
    "Planets are never far from the ecliptic. Search along the path where the Sun and Moon go.")
  (hint "The orbits are almost flat with Earth's."))
```

---

## Working it out

```example
(example
  (problem "You see a bright point that is not on your star chart. It shines steadily, near where the Moon was last week. Is it a planet?")
  (step "It is not on the star chart, so it may have wandered in.")
  (step "Its light is steady, as a planet's usually is.")
  (step "It is near the Moon's path, so it is near the ecliptic.")
  (answer "Very likely a planet. Check over a few weeks: it moves among the stars."))
```

```check
(choice
  (ask "A bright point is right next to Polaris and twinkles. Is it likely a planet?")
  (right "No: planets stay near the ecliptic, far from Polaris")
  (wrong "Yes: any bright point could be a planet"
    "Planets are never far from the ecliptic. Next to Polaris is a star.")
  (hint "Where are planets always found?"))
```

---

## Practice

```check
(text
  (ask "What is the path of the Sun among the stars called?")
  (accept "ecliptic") (accept "the ecliptic")
  (hint "It is also where eclipses happen.")
  (hint "It starts with e."))
```

```check
(choice
  (ask "Which of these is a planet?")
  (right "Earth")
  (wrong "The Moon" "The Moon goes round Earth, not round the Sun on its own. It is a moon, not a planet.")
  (wrong "The Sun" "The Sun is a star. Planets go round it.")
  (hint "A planet goes round the Sun in its own orbit."))
```

So: planets are worlds that go round the Sun; they wander slowly among
the stars, always near the ecliptic.

# Lecture

## Not every star is a star

Some of the bright points in the night sky are not stars at all. They
are planets.

A planet is a big round world. It goes round the Sun in its own orbit,
as Earth does.

A planet makes no light of its own. Like the Moon, it shines with
sunlight that bounces off it.

The Sun is different. It is a star, and stars make their own light.

```figure
(define t (seconds))
(if (= (said) 0)
  (begin
    (for-each (lambda (p) (dot (car p) (cadr p) 'ink))
      '((40 50) (90 150) (150 70) (260 50) (290 130) (120 196) (60 110) (230 170)))
    (circle 200 96 4 'ink)
    (ring 200 96 9 'ink 1)
    (text 200 124 "not a star" 'small 'centre)))
(if (>= (said) 1)
  (begin
    (circle 90 120 14 'warm)
    (ring 90 120 14 'ink 1.5)
    (ring 90 120 46 'grey 1)
    (ring 90 120 84 'grey 1)
    (circle (+ 90 (* 46 (cos (* 0.6 t)))) (- 120 (* 46 (sin (* 0.6 t)))) 5 'ink)
    (circle (+ 90 (* 84 (cos (* 0.3 t)))) (- 120 (* 84 (sin (* 0.3 t)))) 6 'ink)
    (text 196 60 "planets go" 'small)
    (text 196 76 "round the Sun" 'small)))
(if (>= (said) 2)
  (begin
    (text 196 110 "planets make" 'small)
    (text 196 126 "no light" 'small 'bold)))
(if (>= (said) 3)
  (begin
    (text 196 160 "the Sun is" 'small)
    (text 196 176 "a star" 'small 'bold)))
```

---

## Wanderers

Long ago, people watched the sky night after night.

They noticed that a few bright stars slowly moved among the others.

The word planet comes from a Greek word for a wanderer.

```figure
(still
  (for-each (lambda (s) (sk-star (car s) (cadr s) (caddr s)))
    '((40 60 2) (90 150 1.5) (150 60 2.5) (210 160 1) (260 50 2) (290 140 2.5) (120 196 3) (60 110 3))))
(define px (+ 50 (modulo (* 6 (seconds)) 220)))
(define py (- 120 (* 0.14 (- px 50))))
(if (>= (said) 1)
  (begin
    (for-range 0 8
      (lambda (k)
        (let ((x (+ 50 (* 28 k))))
          (if (< x px) (dot x (- 120 (* 0.14 (- x 50))) 'grey)))))
    (circle px py 4.5 'ink)
    (ring px py 8 'ink 1)))
(if (>= (said) 2) (text 160 214 "planet: a wanderer" 'body 'bold 'centre))
```

---

## Night after night

The stars keep their patterns for a lifetime.

A planet moves slowly among them, from night to night.

Here is a made-up patch of sky. Each week, the planet is in a new place.
The stars stay put.

```figure
(still
  (for-each (lambda (s) (sk-star (car s) (cadr s) (caddr s)))
    '((40 60 2) (90 150 1.5) (150 70 2.5) (210 160 1) (260 50 2) (290 130 2.5) (120 200 3) (60 110 3))))
(define w (if (= (said) 0) 0 (modulo (floor (/ (seconds) 1.2)) 9)))
(define px (+ 50 (* 28 w))) (define py (+ 120 (* -4 w)))
(circle px py 4.5 'ink)
(ring px py 8 'ink 1)
(text px (+ py 22) "planet" 'small 'centre)
(if (>= (said) 2) (text 160 36 (string-append "week " (fmt w 0)) 'small 'bold 'centre))
```

---

## Two kinds of motion

Careful here. Planets still rise in the east and set in the west, like
everything else. That is Earth turning.

What gives a planet away is different. It slowly shifts among the
stars, over many nights.

So watch the same patch of sky for a few weeks. The one that moves
against the others is the planet.

```figure
(still
  (rect 0 186 320 6 'earth)
  (line 0 186 320 186 'ink 1.5)
  (text 24 210 "East" 'small 'bold)
  (text 296 210 "West" 'small 'bold 'right))
(define t (seconds))
(define n (floor (/ t 6)))
(define ang (* pi (+ 0.12 (* 0.76 (/ (modulo t 6) 6)))))
(define gx (- 160 (* 120 (cos ang))))
(define gy (- 186 (* 110 (sin ang))))
(dot (- gx 20) gy 'ink)
(dot gx (- gy 14) 'ink)
(dot (+ gx 20) (+ gy 6) 'ink)
(define off (if (>= (said) 1) (modulo (* 8 n) 48) 0))
(circle (- (+ gx 24) off) (+ gy 16) 3.5 'ink)
(ring (- (+ gx 24) off) (+ gy 16) 7 'ink 1)
(if (>= (said) 1) (text 160 210 (string-append "night " (fmt (+ n 1) 0)) 'small 'centre))
(if (>= (said) 2) (text 160 40 "the one that shifts: a planet" 'small 'centre))
```

---

## A steady light

Here is another clue. Stars often twinkle. Their light flickers as it
passes through Earth's moving air.

Planets usually twinkle less.

Why? A star is so far away that it is a single point of light. A planet
is a tiny disc, so its light is steadier.

```figure
(define t (seconds))
(still
  (circle 230 80 6 'ink)
  (text 90 190 "star" 'small 'centre)
  (text 230 190 "planet" 'small 'centre))
(define k (+ 7 (* 3 (sin (* 11 t))) (* 2 (sin (* 17 t)))))
(dot 90 80 'ink)
(line (- 90 k) 80 (+ 90 k) 80 'ink 1)
(line 90 (- 80 k) 90 (+ 80 k) 'ink 1)
(if (= (said) 0)
  (path (list 20 (+ 140 (* 5 (sin (* 3 t)))) 80 (+ 140 (* 5 (sin (+ 1 (* 3 t)))))
              140 (+ 140 (* 5 (sin (+ 2 (* 3 t))))) 200 (+ 140 (* 5 (sin (+ 3 (* 3 t)))))
              260 (+ 140 (* 5 (sin (+ 4 (* 3 t))))) 300 (+ 140 (* 5 (sin (+ 5 (* 3 t))))))
        'grey 1))
(if (= (said) 0) (text 160 126 "moving air" 'small 'centre))
(if (>= (said) 1) (text 230 126 "steadier" 'small 'centre))
(if (>= (said) 2)
  (begin
    (text 90 210 "a point" 'small 'centre)
    (text 230 210 "a tiny disc" 'small 'centre)))
```

---

## The path of the Sun

Now, where should you look for planets? Start with the Sun.

Through the year, the Sun seems to move round the sky against the
stars, as Earth goes round it.

The Sun's path among the stars is called the ecliptic.

```figure
(define cx 160) (define cy 120)
(still
  (for-range 0 16
    (lambda (i)
      (let ((a (* i (/ pi 8))))
        (dot (+ cx (* 100 (cos a))) (- cy (* 100 (sin a))) 'ink))))
  (circle cx cy 12 'warm)
  (ring cx cy 12 'ink 1.5)
  (ring cx cy 50 'grey 1))
(define a (* 0.5 (seconds)))
(define ex (+ cx (* 50 (cos a))))
(define ey (- cy (* 50 (sin a))))
(circle ex ey 5 'ink)
(if (>= (said) 1)
  (let ((sx (- cx (* 100 (cos a)))) (sy (+ cy (* 100 (sin a)))))
    (line ex ey sx sy 'grey 1)
    (ring sx sy 8 'ink 1.5)))
(if (>= (said) 2) (text 250 214 "ecliptic" 'small 'bold 'centre))
```

---

## A flat family

The planets go round the Sun in orbits that are almost flat with
Earth's, like a plate.

Seen from its edge, a flat plate looks like a line. So from Earth, the
planets and the Moon all stay near one line across the sky: the
ecliptic.

That line is where to look. Planets are never far from it, and never up
near Polaris.

```figure
(define t (seconds))
(define (ell rx ry)
  (let loop ((i 0) (acc '()))
    (if (> i 24) acc
        (let ((a (* i (/ pi 12))))
          (loop (+ i 1) (cons (+ 160 (* rx (cos a))) (cons (- 120 (* ry (sin a))) acc)))))))
(define f (if (= (said) 0) 0.35 0.06))
(if (< (said) 2)
  (begin
    (circle 160 120 9 'warm)
    (ring 160 120 9 'ink 1)
    (for-each (lambda (r)
                (path (ell r (* f r)) 'grey 1)
                (circle (+ 160 (* r (cos (/ t (/ r 40))))) (- 120 (* f r (sin (/ t (/ r 40))))) 4 'ink))
              '(50 90 130))
    (text 160 214 (if (= (said) 0) "almost flat, like a plate" "edge on: a line") 'small 'centre)))
(if (>= (said) 2)
  (begin
    (rect 0 196 320 4 'earth)
    (line 0 196 320 196 'ink 1.5)
    (path (arc-points 160 420 330 115 65) 'cool 1.5)
    (text 290 140 "ecliptic" 'small 'right)
    (circle 70 108 7 'ink)
    (circle 150 95 3.5 'ink)
    (circle 228 91 3 'ink)
    (text 160 214 "look along the line" 'small 'centre)))
```

---

## Five you can see

Five planets can be seen without a telescope: Mercury, Venus, Mars,
Jupiter and Saturn.

The others are too faint. Uranus is very hard to see, and Neptune needs
a telescope.

Look for the five near the ecliptic, shining steadily.

```figure
(still
  (rect 0 196 320 4 'earth)
  (line 0 196 320 196 'ink 1.5)
  (path (arc-points 160 420 330 115 65) 'cool 1.5)
  (circle 50 109 2.5 'ink) (text 50 136 "Mercury" 'small 'centre)
  (circle 100 96 4.5 'ink) (text 100 76 "Venus" 'small 'centre)
  (circle 160 90 3 'ink) (text 160 116 "Mars" 'small 'centre)
  (circle 215 95 4 'ink) (text 215 76 "Jupiter" 'small 'centre)
  (circle 265 107 3 'ink) (text 265 136 "Saturn" 'small 'centre))
(if (>= (said) 1) (text 160 172 "Uranus, Neptune: too faint" 'small 'centre))
(if (>= (said) 2) (text 160 40 "steady, near the ecliptic" 'small 'bold 'centre))
```

---

## Is it a planet?

Here is one worked slowly. You see a bright point that is not on your
star chart. It shines steadily. It is near where the Moon was last
week.

It is not on the chart, so it may have wandered in.

Its light is steady, as a planet's usually is.

It is near the Moon's path, so it is near the ecliptic.

So it is very likely a planet. To be sure, watch it for a few weeks. If
it moves among the stars, it is a planet.

```figure
(still
  (path '(170 160 300 112) 'cool 1.5)
  (dot 190 100 'ink) (dot 280 170 'ink) (dot 250 80 'ink)
  (circle 236 132 4 'ink)
  (ring 236 132 9 'ink 1))
(if (>= (said) 1) (text 24 60 "not on the chart" 'small))
(if (>= (said) 2) (text 24 90 "steady light" 'small))
(if (>= (said) 3) (text 24 120 "near the ecliptic" 'small))
(if (>= (said) 4)
  (begin
    (text 24 160 "very likely a planet" 'small 'bold)
    (text 24 180 "watch for weeks" 'small)))
```

---

## In short

A planet is a world that goes round the Sun. It shines with sunlight.

Planets wander slowly among the stars, and they usually twinkle less
than stars.

Look for them near the ecliptic, the path of the Sun.

```figure
(still
  (rect 0 196 320 4 'earth)
  (line 0 196 320 196 'ink 1.5)
  (circle 150 95 3.5 'ink)
  (circle 228 91 3 'ink)
  (for-each (lambda (s) (sk-star (car s) (cadr s) 3)) '((40 40) (110 160) (200 40) (280 176) (250 150) (30 170))))
(if (>= (said) 1)
  (begin
    (ring 150 95 8 'ink 1)
    (ring 228 91 8 'ink 1)
    (text 160 60 "wanderers" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (path (arc-points 160 420 330 115 65) 'cool 1.5)
    (text 290 140 "ecliptic" 'small 'right)))
```

```sources
(source "NASA Science, Planetary Alignments and Planet Parades (science.nasa.gov): five planets, Mercury, Venus, Mars, Jupiter and Saturn, can be seen without optical aid; Uranus is faint and Neptune needs a telescope; the planets orbit in a nearly flat plane, which seen edge-on appears as a line, the ecliptic")
```
