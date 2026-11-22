# Binoculars first

```lesson
(objective "Use binoculars before a telescope, and never point either at the Sun.")
(minutes 20)
(keywords "magnification")
```

```warn
(warn "Never point binoculars or a telescope at the Sun"
  "They gather the Sun's light and can blind you at once, even for a moment, and even near sunset. Eclipse glasses do not make them safe. Keep them pointed well away from the Sun, and put them away until it has set.")
```

The best first tool for stargazing is a pair of binoculars. They show a
wide patch of sky, so they are easy to aim. You use both eyes. And they
show far more stars than your eyes alone.

```check
(choice
  (ask "Why are binoculars a good first tool, before a telescope?")
  (right "They show a wide view, so they are easy to aim at what you want")
  (wrong "They make things look bigger than any telescope"
    "Telescopes can make things look much bigger. Binoculars win because their wide view is easy to aim.")
  (wrong "They are safe to point at the Sun"
    "No binoculars are safe to point at the Sun. They can blind you at once.")
  (hint "Think about how hard it is to find something in a narrow view."))
```

---

## What the numbers mean

Binoculars have 2 numbers, such as 7x50 (say "7 by 50").

- The first is the **magnification**: how many times closer things
  look. 7x makes things look 7 times closer.
- The second is the width of each big front lens, in millimeters: 50 mm
  is about 2 inches. Wider lenses gather more light, so you see fainter
  stars.

```check
(number
  (ask "A pair of binoculars is marked 10x50. What is its magnification?")
  (answer 10)
  (wrong-if 50 "50 is the width of the front lenses, in millimeters. The magnification is the first number.")
  (hint "The magnification is the first number."))
```

```check
(number
  (ask "Binoculars marked 8x42. How wide is each front lens, in millimeters?")
  (answer 42) (unit "mm")
  (wrong-if 8 "8 is the magnification. The width of the front lenses is the second number.")
  (hint "The second number."))
```

---

## Hold them steady

Your hands shake a little, and binoculars make the shaking bigger too.
Lean on a wall or a car, sit in a chair with your elbows on your knees,
or fix the binoculars to a tripod. The higher the magnification, the
more the view shakes.

```check
(choice
  (ask "Which binoculars are harder to hold steady by hand: 7x50 or 15x70?")
  (right "15x70: higher magnification makes the shaking bigger too")
  (wrong "7x50: smaller binoculars always shake more"
    "The shaking is magnified along with the view. 15 times magnification makes it more than twice as big as 7 times.")
  (hint "Which has the higher first number?"))
```

---

## What to look at

- The Moon: its craters and mountains show best near the line between
  its light and dark parts, not at full moon.
- Jupiter: up to 4 of its moons, as tiny dots in a line.
- Many more stars, and pairs of stars. In the Big Dipper's handle,
  Mizar has a fainter partner, Alcor. Sharp eyes can see both; binoculars
  show them easily.

```figure
(define b (toggle 'bino "Close up" #f))
(define alcor '(13.420 54.99 4.0))
(if b
  (let ((pm (sk-xy (list-ref sk-dipper 5) 13.405 54.95 160 112 80))
        (pa (sk-xy alcor 13.405 54.95 160 112 80)))
    (ring 160 112 96 'ink 1.5)
    (sk-star (car pm) (cadr pm) 1.2)
    (sk-star (car pa) (cadr pa) 3.5)
    (text (+ (car pm) 10) (+ (cadr pm) 8) "Mizar" 'small)
    (text (- (car pa) 8) (- (cadr pa) 4) "Alcor" 'small 'right)
    (caption "Mizar and Alcor, close up."))
  (let ((p (sk-chart sk-dipper sk-dipper-l 12.4 56 160 112 7))
        (pa (sk-xy alcor 12.4 56 160 112 7)))
    (sk-star (car pa) (cadr pa) 4.0)
    (ring (car (list-ref p 5)) (cadr (list-ref p 5)) 14 'ink 1)
    (text (car (list-ref p 5)) (- (cadr (list-ref p 5)) 22) "Mizar and Alcor" 'small 'centre)
    (caption "The Big Dipper, north at the top.")))
```

```check
(choice
  (ask "When are the Moon's craters easiest to see with binoculars?")
  (right "Near the line between the Moon's light and dark parts, as at a half moon")
  (wrong "At full moon, when the whole face is lit"
    "At full moon the Sun shines straight down on the face we see, so craters cast almost no shadows. Near the light-dark line the shadows are long.")
  (hint "Craters show best where they cast long shadows."))
```

---

## Then a telescope

A telescope can show far more detail, such as Saturn's rings. But its
view is narrow, so it is harder to aim. Learn the sky with your eyes and
binoculars first; then a telescope is much easier to use.

```check
(choice
  (ask "You want to see Saturn's rings. What do you need?")
  (right "A telescope")
  (wrong "Binoculars"
    "Binoculars show Saturn as little more than a dot. Its rings need the higher magnification of a telescope.")
  (wrong "Only your eyes, on a dark night"
    "To the eye, Saturn is a pale yellow point. The rings need a telescope.")
  (hint "Which tool shows the most detail?"))
```

---

## Working it out

```example
(example
  (problem "It is just after sunset. You want to look for Jupiter's moons with binoculars. What do you do first?")
  (step "Check the Sun has fully set: never point binoculars near the Sun.")
  (step "Find Jupiter by eye: a bright white point near the ecliptic.")
  (step "Brace the binoculars on something steady, then aim at Jupiter.")
  (answer "Wait for the Sun to set, find Jupiter by eye, then hold the binoculars steady."))
```

```check
(choice
  (ask "The Sun is still up, low in the west. Your friend wants to scan the western sky with binoculars for Venus. What do you say?")
  (right "Wait until the Sun has fully set: binoculars near the Sun can blind you")
  (wrong "Go ahead, as long as you look quickly"
    "Even a moment of sunlight through binoculars can harm the eyes for good. Wait until the Sun has set.")
  (wrong "Go ahead, wearing sunglasses"
    "Sunglasses do not make binoculars safe. Never point them near the Sun.")
  (hint "Read the warning again."))
```

---

## Practice

```check
(text
  (ask "In 7x50, what does the 7 tell you?")
  (accept "magnification") (accept "the magnification") (accept "how many times closer")
  (wrong-if "lens" "The width of the lens is the second number, 50. The first number is the magnification.")
  (hint "It is how many times closer things look.")
  (hint "m..."))
```

So: start with binoculars, read their 2 numbers, hold them steady, and
never point them at the Sun.
