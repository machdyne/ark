# Phases of the Moon

```lesson
(objective "Name the Moon's phases and explain them by the Moon's orbit, not Earth's shadow.")
(minutes 25)
(keywords "phase (of the Moon)" "new moon" "crescent" "first quarter" "gibbous" "full moon" "last quarter")
```

The Moon's shape seems to change from night to night. Each shape is a
**phase** of the Moon. Half of the Moon is always lit. The phase is how
much of that lit half we can see from Earth.

Move the slider. On the left, the Moon goes round Earth. On the right is
how it looks from Earth, from north of the equator.

```figure
(define d (slider 'day 0 29 4 "Days" 1))
(define e (* 360 (/ d 29.53)))
(define ex 96) (define ey 116)
(define a (deg->rad (+ 180 e)))
(for-each (lambda (y) (arrow 2 y 20 y 'warm 1.5)) '(76 116 156))
(text 2 62 "sunlight" 'tiny)
(ring ex ey 64 'grey 1)
(sk-moon-top ex ey 15)
(sk-moon-top (+ ex (* 64 (cos a))) (- ey (* 64 (sin a))) 9)
(line (+ ex 17) ey 188 ey 'grey 1)
(sk-moon 252 104 44 e)
(text 252 172 (sk-phase e) 'body 'bold 'centre)
(text 252 190 "seen from Earth" 'small 'centre)
(caption "Solid: lit by the Sun. Outline: dark. Not to scale.")
```

```sources
(source "NASA Science, Moon Phases: the phases and their names")
```

```check
(choice
  (ask "What makes the Moon look like a different shape on different nights?")
  (right "We see different amounts of its lit half as it goes round Earth")
  (wrong "The Moon really changes shape"
    "The Moon is always a round ball, half lit by the Sun. Only how much of the lit half faces us changes.")
  (wrong "Clouds cover part of it"
    "Clouds come and go in minutes. The phases change slowly and in the same order every month, even on clear nights.")
  (hint "Move the slider and watch the left side of the picture."))
```

---

## New moon and crescent

At **new moon**, the Moon is between Earth and the Sun. Its dark side
faces us, and it is close to the Sun in the sky, so we cannot see it.

A few days later, a thin curved sliver of the lit half shows. That is a
**crescent** moon.

```check
(choice
  (ask "Why can't you see the Moon at new moon?")
  (right "Its lit half faces away from Earth, and it is close to the Sun in the sky")
  (wrong "Earth's shadow covers it"
    "At new moon, the Moon is on the Sun's side of Earth. Earth's shadow points the other way, so it cannot reach the Moon.")
  (wrong "The Moon has gone behind Earth"
    "At new moon the Moon is between Earth and the Sun, not behind Earth.")
  (hint "Set the slider to 0. Which half of the Moon faces Earth?"))
```

---

## Quarters, gibbous and full

- At **first quarter**, the Moon has gone a quarter of the way round. We
  see half of the Moon's face lit.
- Then more than half is lit. That is a **gibbous** moon.
- At **full moon**, the Moon is on the far side of Earth from the Sun.
  Its whole lit half faces us.
- Then it shrinks: gibbous again, then **last quarter** (half lit, the
  other half), then a crescent, then new moon again.

```check
(choice
  (ask "The Moon looks more than half lit, but not full. What is this phase called?")
  (right "Gibbous")
  (wrong "Crescent"
    "A crescent is less than half lit: a thin curve. More than half lit is gibbous.")
  (wrong "First quarter"
    "At first quarter, exactly half the face is lit. More than half is gibbous.")
  (hint "Move the slider to between first quarter and full moon."))
```

---

## Not Earth's shadow

Many people think Earth's shadow makes the phases. It does not. Earth's
shadow points away from the Sun. At a crescent, the Moon is on the Sun's
side of Earth, nowhere near the shadow.

The dark part of a crescent moon is simply the Moon's own night side.

```check
(choice
  (ask "A friend says the dark part of a half moon is Earth's shadow. What is it really?")
  (right "The Moon's own dark half, facing away from the Sun")
  (wrong "Earth's shadow, as your friend says"
    "Earth's shadow points straight away from the Sun. At a half moon the Moon is off to one side, not in the shadow.")
  (wrong "A cloud in front of the Moon"
    "Clouds do not keep the same shape for days. The dark part is the Moon's own night side.")
  (hint "Half of the Moon is always dark. Which half?"))
```

---

## North and south

The phase names and pictures here are for the northern hemisphere. South
of the equator, people see the Moon upside down. So the Moon looks
flipped there: a crescent that is lit on the right in the north is lit on
the left in the south.

```check
(choice
  (ask "In the north, a crescent moon is lit on its right side. How does the same Moon look from the south?")
  (right "Lit on its left side")
  (wrong "Lit on its right side too"
    "From the south, people see the Moon upside down. So right and left swap.")
  (wrong "Fully dark"
    "The phase is the same all over Earth. Only which way round it looks is different.")
  (hint "From the south, the Moon looks upside down."))
```

---

## Working it out

```example
(example
  (problem "It is sunset. The Moon is high in the south, and exactly half of its face is lit. What phase is it?")
  (step "Half of the face lit means a quarter moon.")
  (step "At sunset the Sun is in the west. The Moon is a quarter of the way round from the Sun.")
  (step (choice (ask "First quarter or last quarter?")
    (right "First quarter")
    (wrong "Last quarter" "A last quarter moon rises around midnight, so it is not high at sunset. A half moon high at sunset is a first quarter.")))
  (answer "First quarter."))
```

```check
(choice
  (ask "The Moon rises just as the Sun sets, and its whole face is lit. What phase is it?")
  (right "Full moon")
  (wrong "New moon" "At new moon, we cannot see the Moon at all. A Moon with its whole face lit is full.")
  (wrong "Gibbous" "A gibbous moon still has part of its face dark. A whole face lit is a full moon.")
  (hint "The Moon is opposite the Sun in the sky."))
```

---

## Practice

```check
(text
  (ask "What is the phase called when the Moon is between Earth and the Sun? (2 words)")
  (accept "new moon")
  (wrong-if "full moon" "At full moon, Earth is between the Sun and the Moon. With the Moon between Earth and the Sun, it is a new moon.")
  (hint "We cannot see the Moon then.")
  (hint "_ _ _ moon"))
```

```check
(choice
  (ask "What shape is a crescent moon?")
  (right "A thin curved sliver")
  (wrong "A half circle" "A half circle is a quarter moon. A crescent is thinner: a curved sliver.")
  (wrong "Almost a full circle" "That is a gibbous moon. A crescent is less than half lit.")
  (hint "Less than half is lit."))
```

So: the phases are how much of the Moon's lit half we see as it goes
round Earth, from new to full and back again.
