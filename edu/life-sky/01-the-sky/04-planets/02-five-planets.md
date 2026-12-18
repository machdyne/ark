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

# Lecture

## Five bright planets

Five planets are easy to see without a telescope. They are Mercury,
Venus, Mars, Jupiter and Saturn.

Each one looks like a bright star. But each has a way to know it.

Where they are changes from month to month. A sky guide for the month,
or an almanac, tells you which ones are up.

```figure
(still
  (path (arc-points 160 260 200 50 130) 'grey 1)
  (rect 20 190 280 6 'earth)
  (line 20 190 300 190 'ink 1.5)
  (circle 45 96 3 'ink)
  (circle 92 72 6 'ink)
  (circle 160 60 4 'ink)
  (circle 228 72 5 'ink)
  (circle 275 96 3.5 'ink)
  (text 24 214 "a sketch" 'small))
(if (>= (said) 1)
  (begin
    (text 50 116 "Mercury" 'small 'centre)
    (text 92 92 "Venus" 'small 'centre)
    (text 160 80 "Mars" 'small 'centre)
    (text 228 92 "Jupiter" 'small 'centre)
    (text 275 116 "Saturn" 'small 'centre)))
(if (>= (said) 2) (text 160 150 "where: changes each month" 'small 'bold 'centre))
```

---

## Inside our orbit

Mercury and Venus are closer to the Sun than Earth is. Their orbits are
inside ours.

So from Earth, they never get far from the Sun in the sky. Venus stays
within about 47 degrees of it.

Mercury stays even closer: within about 28 degrees.

```figure
(still
  (circle 160 124 10 'warm)
  (ring 160 124 10 'ink 1)
  (ring 160 124 31 'grey 1)
  (ring 160 124 58 'grey 1)
  (ring 160 124 80 'grey 1)
  (circle 240 124 6 'ink)
  (text 250 128 "Earth" 'small)
  (text 160 62 "Venus" 'small 'centre)
  (text 160 89 "Mercury" 'small 'centre)
  (text 296 214 "not to scale" 'small 'right))
(if (>= (said) 1)
  (begin
    (line 240 124 196 77 'cool 1.5)
    (line 240 124 196 171 'cool 1.5)
    (circle 202 84 4 'ink)
    (text 24 36 "Venus: 47" 'small 'bold)))
(if (>= (said) 2)
  (begin
    (line 240 124 166 92 'ink 1)
    (line 240 124 166 156 'ink 1)
    (circle 172 95 3 'ink)
    (text 24 52 "Mercury: 28" 'small 'bold)))
```

---

## Never at midnight

That is why you never see Venus or Mercury high in the sky at midnight.

At midnight, the Sun is far below your horizon. And they are always
near the Sun.

So look for them only near sunset or sunrise.

```figure
(still
  (for-each (lambda (y) (arrow 24 y 66 y 'warm 1.5)) '(80 120 160))
  (text 24 64 "sunlight" 'small)
  (sk-moon-top 160 120 46))
(circle 206 120 7 'paper)
(ring 206 120 7 'ink 1.5)
(circle 206 120 3 'ink)
(text 226 110 "you" 'small 'bold)
(if (>= (said) 1)
  (begin
    (arrow 216 120 290 120 'ink 1.5)
    (text 296 150 "midnight sky" 'small 'right)
    (text 24 200 "Venus: on the Sun's side" 'small)))
(if (>= (said) 2) (text 160 40 "look near sunset or sunrise" 'small 'bold 'centre))
```

---

## Safety first

One safety rule before you hunt for them. Mercury and Venus are near
the Sun in the sky.

Never look toward the Sun with binoculars or a telescope. They can blind
you at once.

Look for these planets with your eyes. Use binoculars only after the Sun
is fully below the horizon.

```figure
(define sy (if (>= (said) 2) 200 160))
(circle 220 sy 14 'warm)
(ring 220 sy 14 'ink 1)
(rect 20 170 280 45 'paper)
(rect 20 170 280 6 'earth)
(line 20 170 300 170 'ink 1.5)
(frame 80 86 16 28 'ink 1.5)
(frame 104 86 16 28 'ink 1.5)
(line 96 94 104 94 'ink 1.5)
(if (and (>= (said) 1) (< (said) 2))
  (begin
    (line 70 76 130 124 'ink 3)
    (line 130 76 70 124 'ink 3)
    (text 160 40 "never toward the Sun" 'body 'bold 'centre)))
(if (>= (said) 2) (text 160 212 "Sun fully set: binoculars OK" 'small 'bold 'centre))
```

---

## Venus

Venus is the brightest thing in the night sky after the Moon.

You see it in the west after sunset, or in the east before sunrise.

That is why people call it the evening star, or the morning star. But it
is not a star. It is a planet.

It is never more than about 47 degrees from the Sun. That is about five
fists.

```figure
(still
  (rect 20 190 280 6 'earth)
  (line 20 190 300 190 'ink 1.5)
  (text 160 212 "Sun, just set" 'small 'centre)
  (text 24 36 "looking west after sunset" 'small))
(circle 180 130 6 'ink)
(text 192 126 "Venus" 'small 'bold)
(if (>= (said) 2) (text 192 142 "not a star" 'small))
(if (>= (said) 3)
  (begin
    (arc 160 196 141 0 180 'cool 1.5)
    (text 160 172 "within about 47 degrees" 'small 'centre)))
```

---

## Mercury

Mercury is the planet nearest the Sun. In the sky, it stays even closer
to the Sun than Venus does: within about 28 degrees.

So you see it only low in the twilight, just after sunset or just
before sunrise.

And only for a few weeks at a time. It is the hardest of the five to
catch.

```figure
(still
  (rect 20 190 280 6 'earth)
  (line 20 190 300 190 'ink 1.5)
  (text 100 212 "Sun, just set" 'small 'centre)
  (text 24 36 "looking west after sunset" 'small)
  (arc 160 196 141 0 180 'grey 1))
(arc 160 196 84 0 180 'cool 1.5)
(circle 186 160 3 'ink)
(text 176 156 "Mercury" 'small 'bold 'right)
(text 160 100 "within about 28" 'small 'centre)
(if (>= (said) 1) (text 24 52 "low, in twilight" 'small))
(if (>= (said) 2) (text 296 212 "the hardest one" 'small 'bold 'right))
```

---

## Mars

Mars, Jupiter and Saturn are farther from the Sun than Earth is.

So they can be anywhere along the ecliptic, the path the planets follow
across our sky. They can even be high at midnight.

Mars looks orange-red. Its brightness changes a lot. It is brightest
about every 2 years.

```figure
(still
  (circle 100 120 8 'warm)
  (ring 100 120 8 'ink 1)
  (ring 100 120 50 'grey 1)
  (ring 100 120 76 'grey 1)
  (circle 150 120 5 'ink)
  (text 150 106 "Earth" 'small 'centre)
  (text 24 214 "not to scale" 'small))
(define mr (if (>= (said) 2) (+ 3 (* 2.5 (+ 0.5 (* 0.5 (sin (* 0.8 (seconds))))))) 4))
(circle 176 120 mr 'ink)
(text 186 140 "Mars" 'small 'bold)
(if (>= (said) 1)
  (begin
    (line 156 120 170 120 'grey 1)
    (text 296 100 "high at midnight" 'small 'right)))
(if (>= (said) 2)
  (begin
    (text 296 160 "orange-red" 'small 'right)
    (text 296 180 "brightest about" 'small 'right)
    (text 296 196 "every 2 years" 'small 'right)))
```

---

## Jupiter and Saturn

Jupiter is a bright, creamy white. It is often brighter than any star.

Binoculars held steady can show up to four of its moons, as tiny dots in
a line.

Saturn looks pale yellow, and it is less bright. Its rings need a
telescope.

```figure
(still
  (circle 100 90 10 'paper)
  (ring 100 90 10 'ink 1.5)
  (text 100 124 "Jupiter" 'small 'bold 'centre))
(if (>= (said) 1)
  (begin
    (circle 70 90 1.8 'ink)
    (circle 82 90 1.8 'ink)
    (circle 120 90 1.8 'ink)
    (circle 136 90 1.8 'ink)
    (text 100 146 "up to 4 moons" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (circle 230 90 6 'paper)
    (ring 230 90 6 'ink 1.5)
    (line 212 96 248 84 'ink 1.5)
    (text 230 124 "Saturn" 'small 'bold 'centre)
    (text 230 146 "rings: telescope" 'small 'centre)))
```

---

## One worked slowly

Here is one, slowly. At midnight, a very bright white point shines high
in the south. What is it?

At midnight, it cannot be Venus or Mercury. They stay near the Sun.

It is white, not orange-red, so it is not Mars.

It is brighter than any star, and Saturn is less bright. So it is
Jupiter. Get out the binoculars, and look for its moons.

```figure
(still
  (rect 20 190 220 6 'earth)
  (line 20 190 240 190 'ink 1.5)
  (text 110 212 "south, at midnight" 'small 'centre)
  (circle 110 70 5 'ink))
(if (= (said) 0) (text 122 66 "?" 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 200 60 "Venus: no" 'small)
    (text 200 76 "Mercury: no" 'small)))
(if (>= (said) 2) (text 200 92 "Mars: no" 'small))
(if (>= (said) 3)
  (begin
    (text 200 108 "Saturn: no" 'small)
    (text 200 132 "Jupiter!" 'body 'bold)
    (text 122 66 "Jupiter" 'small 'bold)))
```

---

## In short

Venus and Mercury stay near the Sun. Look for them at dusk or dawn, and
only with your eyes until the Sun has set.

Mars is orange-red. Jupiter is bright white. Saturn is pale yellow.

A sky guide for the month tells you which ones are up.

```figure
(still
  (text 160 50 "Venus, Mercury: dusk or dawn" 'small 'centre))
(if (>= (said) 1)
  (begin
    (text 160 100 "Mars: orange-red" 'small 'centre)
    (text 160 120 "Jupiter: bright white" 'small 'centre)
    (text 160 140 "Saturn: pale yellow" 'small 'centre)))
(if (>= (said) 2) (text 160 190 "check a sky guide" 'small 'bold 'centre))
```

```sources
(source "NASA Science, Planets: Mercury, Venus, Mars, Jupiter and Saturn")
```
