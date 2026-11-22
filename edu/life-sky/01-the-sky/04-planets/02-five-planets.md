# Five planets by eye

```lesson
(objective "Recognize Mercury, Venus, Mars, Jupiter and Saturn by where and how they shine.")
(minutes 25)
(keywords "morning star" "evening star")
```

Five planets are easy to see without a telescope: Mercury, Venus, Mars,
Jupiter and Saturn. Each looks like a bright star, but each has a way to
know it. Where they are changes from month to month: a sky guide for the
month, or an almanac, tells you which are up.

Mercury and Venus are closer to the Sun than Earth is. So from Earth,
they never get far from the Sun in the sky.

```sources
(source "NASA Science, Planets: Mercury, Venus, Mars, Jupiter and Saturn")
```

```check
(choice
  (ask "Why can't you see Venus high in the sky at midnight?")
  (right "Its orbit is inside Earth's, so it always stays near the Sun in the sky")
  (wrong "Venus is too faint at midnight"
    "Venus is very bright. It is simply never far from the Sun, and at midnight the Sun is far below your horizon.")
  (wrong "Venus only comes out in summer"
    "Venus can be seen in any season. It is never seen at midnight because it stays close to the Sun.")
  (hint "Where is the Sun at midnight?"))
```

---

```warn
(warn "Wait until the Sun has set"
  "Mercury and Venus are near the Sun. Never look toward the Sun with binoculars or a telescope: they can blind you at once. Look for these planets with your eyes, and use binoculars only after the Sun is fully below the horizon.")
```

## Venus

**Venus** is the brightest thing in the night sky after the Moon. You
see it in the west after sunset, or in the east before sunrise.
That is why people call it the **evening star** or the **morning star**,
though it is not a star.

Use the buttons: Venus is never more than about 47 degrees from the Sun,
and Mercury never more than about 28.

```figure
(define p (choice 'which '("Mercury" "Venus")))
(define r (* 3 (if (= p 0) 28 47)))
(rect 0 200 320 4 'earth) (line 0 200 320 200 'ink 1.5)
(circle 160 206 12 'warm)
(text 180 220 "Sun, just set" 'small)
(arc 160 206 r 0 180 'cool 1.5)
(text 160 (- 196 (* r 0.25)) (if (= p 0) "Mercury: inside here" "Venus: inside here") 'small 'centre)
(text 6 14 "Looking west after sunset" 'small)
```

```check
(choice
  (ask "A very bright point is low in the west, just after sunset. What is it most likely?")
  (right "Venus, the evening star")
  (wrong "Polaris"
    "Polaris is in the north and is far fainter than Venus. A dazzling point low in the west after sunset is most likely Venus.")
  (wrong "Saturn"
    "Saturn is far fainter than Venus, and it can be anywhere along the ecliptic. The brightest point near the setting Sun is most likely Venus.")
  (hint "Which planet is the brightest, and stays near the Sun?"))
```

---

## Mercury

Mercury is the planet nearest the Sun. It stays even closer to the Sun
in the sky than Venus does. You see it only low in the twilight, just
after sunset or just before sunrise, for a few weeks at a time. It is
the hardest of the five to catch.

```check
(choice
  (ask "Why is Mercury hard to see?")
  (right "It always stays close to the Sun, low in the twilight")
  (wrong "It is the faintest star in the sky"
    "Mercury is a planet, and it can be fairly bright. It is hard to see because it stays low, near the Sun.")
  (wrong "It is only up in the middle of the night"
    "Mercury is never up in the middle of the night. It stays close to the Sun, so you see it only near sunset or sunrise.")
  (hint "Look at the picture again, with Mercury chosen."))
```

---

## Mars, Jupiter and Saturn

These planets are farther from the Sun than Earth. They can be anywhere
along the ecliptic, even high at midnight.

- **Mars** looks orange-red. Its brightness changes a lot: it is
  brightest about every 2 years.
- **Jupiter** is a bright creamy white, often brighter than any star.
  Binoculars held steady can show up to 4 of its moons as tiny dots in a
  line.
- **Saturn** looks pale yellow, and less bright. Its rings need a
  telescope.

```check
(choice
  (ask "A bright orange-red point shines steadily near the ecliptic at midnight. Which planet is it most likely?")
  (right "Mars")
  (wrong "Venus"
    "Venus is never up at midnight: it stays near the Sun. An orange-red planet is Mars.")
  (wrong "Saturn"
    "Saturn looks pale yellow, not orange-red. The orange-red planet is Mars.")
  (hint "Which planet has a reddish color?"))
```

---

## Working it out

```example
(example
  (problem "At midnight, a very bright white point shines steadily, high in the south. What is it most likely?")
  (step "At midnight, it cannot be Venus or Mercury: they stay near the Sun.")
  (step "It is white, not orange-red, so it is not Mars.")
  (step (choice (ask "It is brighter than any star. Which planet?")
    (right "Jupiter")
    (wrong "Saturn" "Saturn is pale yellow and less bright than the brightest stars. A very bright white planet at midnight is Jupiter.")))
  (answer "Jupiter. Look with binoculars for its moons."))
```

```check
(choice
  (ask "What can steady binoculars show near Jupiter?")
  (right "Up to 4 of its moons, as tiny dots in a line")
  (wrong "Its rings"
    "Saturn has the famous rings, and they need a telescope. Near Jupiter, binoculars show tiny dots: its moons.")
  (hint "Jupiter has many moons. A few are big enough to see."))
```

---

## Practice

```check
(text
  (ask "Which planet do people call the morning star or the evening star?")
  (accept "Venus")
  (wrong-if "Mercury" "Mercury is also seen at dawn and dusk, but it stays low in the twilight and is hard to spot. The dazzling morning and evening star is Venus.")
  (hint "It is the brightest planet.")
  (hint "It starts with V."))
```

```check
(choice
  (ask "Which two planets can never be seen high in the sky at midnight?")
  (right "Mercury and Venus")
  (wrong "Mars and Jupiter"
    "Mars and Jupiter are farther from the Sun than Earth, so they can be high at midnight. Mercury and Venus never are.")
  (wrong "Jupiter and Saturn"
    "Jupiter and Saturn can be opposite the Sun, high at midnight. Mercury and Venus stay close to the Sun.")
  (hint "Which planets are closer to the Sun than Earth?"))
```

So: Venus and Mercury stay near the Sun at dusk or dawn; Mars is
orange-red, Jupiter bright white, Saturn pale yellow.
