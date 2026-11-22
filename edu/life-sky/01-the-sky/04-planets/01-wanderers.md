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
