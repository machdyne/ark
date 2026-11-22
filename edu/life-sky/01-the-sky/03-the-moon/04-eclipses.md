# Eclipses

```lesson
(objective "Explain lunar and solar eclipses and how to watch them safely.")
(minutes 25)
(keywords "eclipse" "lunar eclipse" "solar eclipse" "solar viewer")
```

Sometimes the Sun, Earth and the Moon line up exactly. Then one of them
blocks the Sun's light from another. That is an **eclipse**.

Use the buttons to see the two kinds, and a month with no eclipse. The
picture is not to scale: the Sun is really far bigger and farther away.

```figure
(define k (choice 'kind '("lunar" "solar" "none")))
(define sy 110)
(circle 24 sy 22 'warm) (ring 24 sy 22 'ink 1)
(text 24 (+ sy 38) "Sun" 'small 'centre)
(poly (list 180 (- sy 14) 180 (+ sy 14) 316 (+ sy 6) 316 (- sy 6)) 'grey)
(circle 180 sy 14 'paper) (ring 180 sy 14 'ink 1.5)
(text 180 (+ sy 32) "Earth" 'small 'centre)
(cond
  ((= k 0)
   (circle 290 sy 6 'ink)
   (text 290 (- sy 16) "Moon" 'small 'centre)
   (caption "Lunar eclipse: the Moon in Earth's shadow, at full moon."))
  ((= k 1)
   (poly (list 120 (- sy 5) 120 (+ sy 5) 167 (+ sy 1) 167 (- sy 1)) 'ink)
   (circle 120 sy 6 'paper) (ring 120 sy 6 'ink 1.5)
   (text 120 (- sy 16) "Moon" 'small 'centre)
   (caption "Solar eclipse: the Moon's shadow on Earth, at new moon."))
  (else
   (line 120 (+ sy 24) 290 (- sy 24) 'cool 1)
   (circle 290 (- sy 24) 6 'paper) (ring 290 (- sy 24) 6 'ink 1.5)
   (text 290 (- sy 38) "Moon" 'small 'centre)
   (caption "Most months: the Moon's tilted orbit misses the shadow.")))
```

```sources
(source "NASA Science, Eclipses: lunar and solar eclipses")
```

```check
(choice
  (ask "What is an eclipse?")
  (right "One of the Sun, Earth and Moon blocks sunlight from another")
  (wrong "The Moon's dark side facing us"
    "That is a new moon, which happens every month. An eclipse needs an exact line-up, so that a shadow falls on Earth or the Moon.")
  (wrong "Clouds covering the Sun or Moon"
    "Clouds are in Earth's air. In an eclipse, the shadow is cast by Earth or by the Moon itself.")
  (hint "Look at the shadows in the picture."))
```

---

## A lunar eclipse

In a **lunar eclipse**, Earth is between the Sun and the Moon. Earth's
shadow falls on the Moon. It can happen only at full moon.

The Moon often turns a dark, coppery red, as a little sunlight bends
through Earth's air onto it. A lunar eclipse is safe to watch with your
eyes, binoculars or a telescope.

```check
(choice
  (ask "At which phase can a lunar eclipse happen?")
  (right "Full moon")
  (wrong "New moon"
    "At new moon the Moon is on the Sun's side of Earth. Earth's shadow points the other way, so it cannot fall on the Moon.")
  (wrong "Any phase"
    "Earth's shadow points straight away from the Sun. The Moon is there only at full moon.")
  (hint "Where must the Moon be to get into Earth's shadow?"))
```

---

## A solar eclipse

```warn
(warn "Never look at the Sun"
  "Even in an eclipse, looking at the Sun can harm your eyes for good. The next step shows how to watch safely.")
```

In a **solar eclipse**, the Moon is between the Sun and Earth. The Moon
blocks the Sun, and its shadow falls on a small part of Earth. It can
happen only at new moon.

In some solar eclipses, people along a narrow path see the Sun covered
completely. Others nearby see only a part of the Sun covered.

```check
(choice
  (ask "Why do only some people see a solar eclipse, when everyone on the night side sees a lunar eclipse?")
  (right "The Moon's shadow on Earth is small; Earth's shadow covers the whole Moon")
  (wrong "Solar eclipses happen only at night"
    "A solar eclipse covers the Sun, so it happens in the day. Only people under the Moon's small shadow see it.")
  (hint "Compare the two shadows in the picture."))
```

---

```warn
(warn "Never look at the Sun, even in an eclipse"
  "Looking at the Sun, even when the Moon covers most of it, can harm your eyes for good, without any pain. Sunglasses are not enough. Never look at the Sun through binoculars, a telescope or a camera: they gather its light and can blind you at once.")
```

## Watching a solar eclipse safely

Look at the Sun only through a **solar viewer**: eclipse glasses or a
hand viewer made for looking at the Sun. It must meet the safety
standard ISO 12312-2, and have no scratches or holes. A grown-up should
check it.

Never use eclipse glasses with binoculars or a telescope: the light
burns through them. Or watch safely with no viewer: make a pinhole in a
card, and let the Sun shine through it onto paper. Look at the paper,
with your back to the Sun.

```sources
(source "NASA Science, Eclipse Safety: solar viewers that meet ISO 12312-2, no sunglasses, no viewers with binoculars or telescopes, pinhole projection")
```

```check
(choice
  (ask "How can you look at a partial solar eclipse safely?")
  (right "Through a solar viewer that meets ISO 12312-2, or by a pinhole onto paper")
  (wrong "Through dark sunglasses"
    "Sunglasses let through far too much of the Sun's light. Only a proper solar viewer, or a pinhole onto paper, is safe.")
  (wrong "Through binoculars, quickly"
    "Binoculars gather the Sun's light and can blind you at once, even for a moment. Never point them at the Sun.")
  (hint "Only one kind of viewer is made for looking at the Sun."))
```

---

## Why not every month?

The Moon's orbit is tilted about 5 degrees from Earth's path round the
Sun. So in most months, the Moon passes a little above or below the
shadows. Eclipses happen only when a new or full moon comes at a place
where the two paths cross.

```check
(choice
  (ask "There is a full moon every month. Why is there not a lunar eclipse every month?")
  (right "The Moon's tilted orbit usually takes it above or below Earth's shadow")
  (wrong "Earth's shadow is too small to reach the Moon"
    "Earth's shadow does reach the Moon: that is a lunar eclipse. Most months the Moon just passes above or below it.")
  (wrong "Eclipses happen only in winter"
    "Eclipses can happen in any season. They need a full or new moon at the right place in the Moon's tilted orbit.")
  (hint "Choose 'none' in the first picture."))
```

---

## Practice

```check
(text
  (ask "In which kind of eclipse does the Moon block the Sun: lunar or solar?")
  (accept "solar") (accept "a solar eclipse") (accept "solar eclipse")
  (wrong-if "lunar" "In a lunar eclipse, Earth's shadow falls on the Moon. When the Moon blocks the Sun, it is a solar eclipse.")
  (hint "Sol is the Latin word for the Sun."))
```

```check
(choice
  (ask "Your friend wants to watch a solar eclipse through binoculars with eclipse glasses held over the eyepieces. Is that safe?")
  (right "No: the binoculars gather the light and it burns through the glasses")
  (wrong "Yes: the glasses block the Sun"
    "Eclipse glasses are made for eyes alone. Binoculars concentrate the light so much that it burns through them and harms the eyes.")
  (hint "Read the warning again."))
```

So: a lunar eclipse is the Moon in Earth's shadow at full moon; a solar
eclipse is the Moon blocking the Sun at new moon, watched only through a
proper solar viewer.
