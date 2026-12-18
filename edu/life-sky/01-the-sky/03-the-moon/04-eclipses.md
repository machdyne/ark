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

# Lecture

## A line-up

Sometimes the Sun, Earth and the Moon line up exactly.

Then one of them blocks the Sun's light from another. That is an
eclipse.

There are two kinds. This picture is not to scale: the Sun is really
far bigger, and much farther away.

```figure
(still
  (circle 40 110 18 'warm)
  (ring 40 110 18 'ink 1)
  (text 40 146 "Sun" 'small 'centre)
  (circle 180 110 14 'paper)
  (ring 180 110 14 'ink 1.5)
  (text 180 88 "Earth" 'small 'centre))
(define my (if (>= (said) 1) 110 (- 110 (* 40 (cos (clamp (* 0.4 (seconds)) 0 (/ pi 2)))))))
(if (>= (said) 1)
  (begin
    (poly '(180 96 180 124 300 116 300 104) 'grey)
    (circle 180 110 14 'paper)
    (ring 180 110 14 'ink 1.5)))
(circle 270 my 6 'paper)
(ring 270 my 6 'ink 1.5)
(text 270 (- my 14) "Moon" 'small 'centre)
(line 60 110 166 110 'grey 1)
(if (>= (said) 2) (text 24 214 "not to scale" 'small))
```

---

## A lunar eclipse

In a lunar eclipse, Earth is between the Sun and the Moon.

Earth's shadow falls on the Moon.

So it can happen only at full moon. That is the only time the Moon is
on the far side of Earth from the Sun.

```figure
(still
  (circle 40 110 18 'warm)
  (ring 40 110 18 'ink 1)
  (text 40 146 "Sun" 'small 'centre)
  (poly '(180 96 180 124 300 116 300 104) 'grey)
  (circle 180 110 14 'paper)
  (ring 180 110 14 'ink 1.5)
  (text 180 88 "Earth" 'small 'centre))
(define my (+ 110 (* 30 (cos (* 0.4 (seconds))))))
(if (< (abs (- my 110)) 7)
  (begin (circle 270 my 6 'ink) (ring 270 my 6 'ink 1))
  (sk-moon-top 270 my 6))
(if (>= (said) 1) (text 225 170 "Earth's shadow" 'small 'centre))
(if (>= (said) 2) (text 296 60 "full moon" 'small 'bold 'right))
```

---

## A red Moon

During a lunar eclipse, the Moon often turns a dark, coppery red.

That is because a little sunlight bends through Earth's air, onto the
Moon.

A lunar eclipse is safe to watch with your eyes, with binoculars, or
with a telescope.

```figure
(if (= (said) 0)
  (begin
    (circle 160 105 55 'warm)
    (ring 160 105 55 'ink 1.5)
    (text 160 190 "dark, coppery red" 'small 'bold 'centre)))
(if (>= (said) 1)
  (begin
    (circle 90 150 30 'paper)
    (ring 90 150 36 'grey 1)
    (ring 90 150 30 'ink 1.5)
    (text 90 156 "Earth" 'small 'centre)
    (path '(24 116 90 116 260 146) 'warm 1.5)
    (path '(24 184 90 184 260 154) 'warm 1.5)
    (circle 270 150 12 'warm)
    (ring 270 150 12 'ink 1)
    (text 90 96 "air bends light" 'small 'centre)))
(if (>= (said) 2) (text 160 214 "safe to watch" 'small 'bold 'centre))
```

---

## A solar eclipse

First, a rule. Never look at the Sun. Even in an eclipse, it can harm
your eyes for good.

In a solar eclipse, the Moon is between the Sun and Earth. The Moon
blocks the Sun.

Its shadow falls on a small part of Earth.

So it can happen only at new moon.

```figure
(still
  (text 160 40 "never look at the Sun" 'body 'bold 'centre)
  (circle 40 110 18 'warm)
  (ring 40 110 18 'ink 1)
  (text 40 146 "Sun" 'small 'centre)
  (circle 180 110 14 'paper)
  (ring 180 110 14 'ink 1.5)
  (text 180 142 "Earth" 'small 'centre))
(if (>= (said) 1)
  (begin
    (circle 120 110 6 'paper)
    (ring 120 110 6 'ink 1.5)
    (text 120 94 "Moon" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (poly '(120 105 120 115 167 111 167 109) 'ink)
    (circle 166 110 3 'ink)))
(if (>= (said) 3) (text 120 180 "new moon" 'small 'bold 'centre))
```

---

## All or part

In some solar eclipses, people along a narrow path see the Sun covered
completely.

Others nearby see only a part of the Sun covered.

That is why only some people see a solar eclipse: the Moon's shadow on
Earth is small. In a lunar eclipse, Earth's shadow covers the whole
Moon. So everyone on the night side can see it.

```figure
(still
  (circle 130 120 70 'paper)
  (ring 130 120 70 'ink 1.5)
  (path '(80 150 110 128 140 115 170 108 190 104) 'grey 1))
(define t (modulo (/ (seconds) 8) 1))
(define sx (+ 80 (* 100 t)))
(define sy (- 150 (* 42 t)))
(if (>= (said) 1) (circle sx sy 22 'grey))
(circle sx sy 6 'ink)
(circle 210 86 5 'ink)
(text 220 90 "all covered" 'small)
(if (>= (said) 1)
  (begin
    (circle 210 146 6 'grey)
    (text 220 150 "partly" 'small)))
(if (>= (said) 2) (text 160 214 "the Moon's shadow is small" 'small 'centre))
```

---

## Never look at the Sun

Never look at the Sun, even when the Moon covers most of it. It can
harm your eyes for good, without any pain.

Sunglasses are not enough. They let through far too much light.

And never look at the Sun through binoculars, a telescope or a camera.
They gather its light, and can blind you at once.

```figure
(still
  (poly '(110 80 160 56 210 80 160 104) 'paper)
  (path '(110 80 160 56 210 80 160 104 110 80) 'ink 2)
  (circle 160 80 14 'ink)
  (line 104 40 216 120 'ink 4))
(if (>= (said) 1)
  (begin
    (frame 52 150 24 16 'ink 1.5)
    (frame 84 150 24 16 'ink 1.5)
    (line 76 156 84 156 'ink 1.5)
    (line 50 140 110 176 'ink 3)
    (line 110 140 50 176 'ink 3)
    (text 80 200 "sunglasses: no" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (frame 220 144 16 28 'ink 1.5)
    (frame 244 144 16 28 'ink 1.5)
    (line 236 152 244 152 'ink 1.5)
    (line 210 136 270 180 'ink 3)
    (line 270 136 210 180 'ink 3)
    (text 240 200 "binoculars: no" 'small 'centre)))
```

---

## Watching safely

To look at the Sun, use only a solar viewer. That means eclipse
glasses, or a hand viewer made for looking at the Sun.

It must meet the safety standard called ISO 12312-2.

It must have no scratches or holes. A grown-up should check it.

Never use eclipse glasses with binoculars or a telescope. The light
burns through them.

```figure
(still
  (frame 70 70 180 60 'ink 2)
  (rect 90 82 60 36 'ink)
  (rect 170 82 60 36 'ink)
  (text 160 50 "a solar viewer" 'small 'bold 'centre))
(if (>= (said) 1) (text 160 154 "ISO 12312-2" 'body 'bold 'centre))
(if (>= (said) 2) (text 160 178 "no scratches, no holes" 'small 'centre))
(if (>= (said) 3) (text 160 210 "never with binoculars" 'small 'bold 'centre))
```

---

## A pinhole

You can also watch with no viewer at all. Make a small hole in a card
with a pin.

Let the Sun shine through the hole onto a sheet of paper.

A small picture of the Sun shows on the paper. In an eclipse, you see
the bite the Moon takes out of it.

Look only at the paper, with your back to the Sun.

```figure
(still
  (circle 100 40 14 'warm)
  (ring 100 40 14 'ink 1)
  (rect 90 98 66 4 'ink)
  (rect 164 98 66 4 'ink)
  (text 84 104 "card" 'small 'right)
  (text 172 92 "pinhole" 'small))
(if (>= (said) 1)
  (begin
    (line 110 50 238 178 'grey 1)
    (rect 180 180 110 4 'grey)
    (text 235 200 "paper" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (circle 240 172 6 'warm)
    (circle 245 169 5 'paper)))
(if (>= (said) 3) (text 150 214 "look at the paper" 'small 'bold 'centre))
```

```sources
(source "NASA Science, Eclipse Safety")
```

---

## Why not every month?

There is a full moon and a new moon every month. So why is there not
an eclipse every month?

The Moon's orbit is tilted, about 5 degrees from Earth's path round the
Sun.

So in most months, the Moon passes a little above or below the
shadows.

Eclipses happen only when a new or full moon comes at a place where
the two paths cross.

```figure
(still
  (circle 40 110 18 'warm)
  (ring 40 110 18 'ink 1)
  (poly '(180 96 180 124 300 116 300 104) 'grey)
  (circle 180 110 14 'paper)
  (ring 180 110 14 'ink 1.5)
  (text 24 214 "not to scale" 'small))
(if (>= (said) 1)
  (begin
    (line 120 134 290 86 'cool 1.5)
    (text 296 60 "tilted orbit" 'small 'right)))
(if (= (said) 2)
  (begin
    (circle 290 86 6 'paper)
    (ring 290 86 6 'ink 1.5)
    (text 296 170 "misses the shadow" 'small 'right)))
(if (>= (said) 3)
  (begin
    (circle 205 110 6 'ink)
    (text 296 170 "lined up: eclipse" 'small 'bold 'right)))
```

---

## In short

A lunar eclipse comes at full moon. It is safe to watch.

A solar eclipse comes at new moon.

Never look at the Sun. Use a solar viewer or a pinhole.

```figure
(still
  (circle 40 70 12 'warm)
  (poly '(170 60 170 80 290 75 290 65) 'grey)
  (circle 170 70 10 'paper)
  (ring 170 70 10 'ink 1.5)
  (circle 270 70 5 'ink)
  (text 160 106 "lunar: full moon" 'small 'centre))
(if (>= (said) 1)
  (begin
    (circle 40 150 12 'warm)
    (circle 110 150 5 'paper)
    (ring 110 150 5 'ink 1.5)
    (poly '(110 146 110 154 160 151 160 149) 'ink)
    (circle 170 150 10 'paper)
    (ring 170 150 10 'ink 1.5)
    (text 160 186 "solar: new moon" 'small 'centre)))
(if (>= (said) 2) (text 160 212 "solar viewer or pinhole only" 'small 'bold 'centre))
```

```sources
(source "NASA Science, Eclipses: lunar and solar eclipses")
```
