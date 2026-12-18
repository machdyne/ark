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

# Lecture

## Never at the Sun

First, the most important rule. Never point binoculars or a telescope at
the Sun.

They gather the Sun's light. They can blind you at once, even for a
moment, and even near sunset.

Eclipse glasses do not make them safe.

Keep them pointed well away from the Sun. Put them away until it has
set.

```figure
(define sy (if (>= (said) 3) 200 140))
(circle 240 sy 16 'warm)
(ring 240 sy 16 'ink 1)
(rect 20 170 280 45 'paper)
(rect 20 170 280 6 'earth)
(line 20 170 300 170 'ink 1.5)
(frame 72 90 16 26 'ink 1.5)
(frame 96 90 16 26 'ink 1.5)
(line 88 98 96 98 'ink 1.5)
(text 160 40 "never at the Sun" 'body 'bold 'centre)
(if (< (said) 3)
  (begin
    (line 62 80 122 126 'ink 3)
    (line 122 80 62 126 'ink 3)))
(if (= (said) 1) (text 160 200 "it can blind you at once" 'small 'centre))
(if (= (said) 2) (text 160 200 "eclipse glasses: still no" 'small 'centre))
(if (>= (said) 3) (text 160 200 "wait until it has set" 'small 'bold 'centre))
```

---

## Binoculars first

The best first tool for stargazing is a pair of binoculars.

You look through them with both eyes.

And they show far more stars than your eyes alone.

```figure
(define (field cx cy n)
  (for-range 1 n
    (lambda (i)
      (let ((x (+ cx (* 44 (sin (* i 12.9898)))))
            (y (+ cy (* 44 (sin (* i 78.233))))))
        (circle x y (if (= (modulo i 7) 0) 2.2 1.2) 'ink)))))
(still
  (ring 90 110 55 'ink 1.5)
  (field 90 110 9)
  (text 90 190 "your eyes" 'small 'centre)
  (text 24 36 "a sketch" 'small))
(if (>= (said) 1)
  (begin
    (frame 136 30 16 26 'ink 1.5)
    (frame 160 30 16 26 'ink 1.5)
    (line 152 38 160 38 'ink 1.5)))
(if (>= (said) 2)
  (begin
    (ring 230 110 55 'ink 1.5)
    (field 230 110 45)
    (text 230 190 "binoculars" 'small 'bold 'centre)))
```

---

## A wide view

Binoculars show a wide patch of sky. So they are easy to aim at what you
want.

A telescope's view is narrow. It is harder to find things in it.

Binoculars do not make things look bigger than a telescope can. Their
wide view is what makes them a good start.

```figure
(still
  (sk-chart sk-dipper sk-dipper-l 12.4 56 160 100 4)
  (text 24 36 "the Big Dipper" 'small)
  (text 24 214 "not to scale" 'small))
(define m (sk-xy (list-ref sk-dipper 5) 12.4 56 160 100 4))
(ring (car m) (cadr m) 50 'ink 1.5)
(text 296 190 "binoculars: wide" 'small 'right)
(if (>= (said) 1)
  (begin
    (ring (car m) (cadr m) 10 'ink 2)
    (text 296 206 "telescope: narrow" 'small 'bold 'right)))
(if (>= (said) 2) (text 296 60 "easy to aim" 'small 'bold 'right))
```

---

## Two numbers

Binoculars have two numbers on them, such as 7x50. You say it "seven by
fifty".

The first number is the magnification. It is how many times closer
things look.

So 7x makes things look 7 times closer.

```figure
(still (text 160 80 "7 x 50" 'big 'bold 'centre))
(if (>= (said) 1)
  (begin
    (line 128 88 142 88 'ink 2)
    (text 135 112 "magnification" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (line 60 190 60 176 'ink 1.5)
    (circle 60 172 5 'plant)
    (arrow 80 170 150 170 'ink 1.5)
    (line 230 196 230 156 'ink 3)
    (circle 230 142 18 'plant)
    (ring 230 142 18 'ink 1)
    (text 115 160 "7 times closer" 'small 'centre)))
```

---

## The second number

The second number is the width of each big front lens, in millimeters.
So 50 millimeters is about 2 inches.

Wider lenses gather more light. So you see fainter stars.

Do not mix them up. In 10x50, the magnification is 10, not 50. The 50
is the lens.

```figure
(still
  (ring 110 100 30 'ink 2)
  (ring 210 100 30 'ink 2)
  (line 140 100 180 100 'ink 3)
  (arrow 80 150 140 150 'ink 1)
  (arrow 140 150 80 150 'ink 1)
  (text 110 170 "50 mm" 'small 'bold 'centre))
(if (>= (said) 1)
  (begin
    (for-each (lambda (y) (arrow 40 y 78 y 'warm 1.5)) '(86 100 114))
    (text 210 160 "more light" 'small 'centre)))
(if (>= (said) 2) (text 160 206 "10x50: magnification 10" 'small 'bold 'centre))
```

---

## Hold them steady

Your hands shake a little. Binoculars make the shaking bigger too.

So lean on a wall or a car. Or sit in a chair, with your elbows on your
knees. Or fix the binoculars to a tripod.

The higher the magnification, the more the view shakes. So 15x70
binoculars are harder to hold steady than 7x50.

```figure
(define t (seconds))
(define (view cx cy r a)
  (ring cx cy r 'ink 1.5)
  (sk-star (+ cx (* a (sin (* 13 t)))) (+ cy (* a (cos (* 17 t)))) 1)
  (sk-star (+ cx 20 (* a (sin (* 13 t)))) (+ cy -18 (* a (cos (* 17 t)))) 3))
(if (< (said) 2)
  (begin
    (view 160 105 60 (if (= (said) 0) 7 1))
    (text 160 200 (if (= (said) 0) "shaky" "braced: steady") 'small 'bold 'centre)))
(if (>= (said) 2)
  (begin
    (view 90 105 50 3)
    (view 230 105 50 8)
    (text 90 180 "7x50" 'small 'centre)
    (text 230 180 "15x70: more shake" 'small 'bold 'centre)))
```

---

## The Moon

What should you look at? Start with the Moon.

Its craters and mountains show best near the line between its light and
dark parts.

That is where the shadows are long.

At full moon, the Sun shines straight down on the face we see. The
craters cast almost no shadows, so they are hard to see.

```figure
(if (< (said) 3)
  (begin
    (sk-moon 160 105 60 90)
    (ring 170 72 5 'paper 1.5)
    (ring 168 100 6 'paper 1.5)
    (ring 172 128 4 'paper 1.5)
    (ring 167 148 5 'paper 1.5)))
(if (and (>= (said) 1) (< (said) 3))
  (begin
    (line 160 40 160 170 'cool 1.5)
    (text 160 196 "the light-dark line" 'small 'centre)))
(if (= (said) 2) (text 160 212 "long shadows" 'small 'bold 'centre))
(if (>= (said) 3)
  (begin
    (sk-moon 160 105 60 180)
    (text 160 196 "full moon: hardly any shadows" 'small 'centre)))
```

---

## Jupiter and a double star

Jupiter is a good target too. Steady binoculars can show up to four of
its moons, as tiny dots in a line.

And look for pairs of stars. In the Big Dipper's handle, the star Mizar
has a fainter partner, called Alcor.

Sharp eyes can see both. Binoculars show them easily.

```figure
(define alcor '(13.420 54.99 4.0))
(if (= (said) 0)
  (begin
    (circle 160 100 9 'paper)
    (ring 160 100 9 'ink 1.5)
    (circle 128 100 1.8 'ink)
    (circle 142 100 1.8 'ink)
    (circle 182 100 1.8 'ink)
    (circle 200 100 1.8 'ink)
    (text 160 130 "Jupiter and 4 moons" 'small 'centre)))
(if (= (said) 1)
  (let ((p (sk-chart sk-dipper sk-dipper-l 12.4 56 160 112 7))
        (pa (sk-xy alcor 12.4 56 160 112 7)))
    (sk-star (car pa) (cadr pa) 4.0)
    (ring (car (list-ref p 5)) (cadr (list-ref p 5)) 14 'ink 1)
    (text (car (list-ref p 5)) (- (cadr (list-ref p 5)) 22) "Mizar and Alcor" 'small 'centre)))
(if (>= (said) 2)
  (let ((pm (sk-xy (list-ref sk-dipper 5) 13.405 54.95 160 112 80))
        (pa (sk-xy alcor 13.405 54.95 160 112 80)))
    (ring 160 112 80 'ink 1.5)
    (sk-star (car pm) (cadr pm) 1.2)
    (sk-star (car pa) (cadr pa) 3.5)
    (text (+ (car pm) 10) (+ (cadr pm) 8) "Mizar" 'small)
    (text (- (car pa) 8) (- (cadr pa) 4) "Alcor" 'small 'right)
    (text 296 214 "in binoculars" 'small 'right)))
```

---

## Then a telescope

Later, you may want a telescope. It can show far more detail, such as
Saturn's rings.

But its view is narrow, so it is harder to aim.

Learn the sky with your eyes and binoculars first. Then a telescope is
much easier to use.

```figure
(define (ell cx cy rx ry)
  (let loop ((i 0) (acc '()))
    (if (> i 24) acc
      (loop (+ i 1)
            (cons (+ cx (* rx (cos (* i (/ pi 12)))))
                  (cons (+ cy (* ry (sin (* i (/ pi 12))))) acc))))))
(still
  (circle 160 90 22 'paper)
  (ring 160 90 22 'ink 1.5)
  (path (ell 160 90 46 10) 'ink 1.5)
  (text 160 140 "Saturn's rings" 'small 'centre))
(if (>= (said) 1) (text 160 166 "a narrow view: hard to aim" 'small 'centre))
(if (>= (said) 2) (text 160 200 "eyes, binoculars, then telescope" 'small 'bold 'centre))
```

---

## One worked slowly

Here is one, slowly. It is just after sunset. You want to see Jupiter's
moons with binoculars. What do you do first?

First, check that the Sun has fully set. Never point binoculars near the
Sun.

Next, find Jupiter by eye: a bright white point near the ecliptic.

Then brace the binoculars on something steady, and aim at Jupiter.

```figure
(still (text 160 40 "just after sunset" 'small 'bold 'centre))
(if (>= (said) 1) (text 40 80 "first: has the Sun fully set?" 'small))
(if (>= (said) 2) (text 40 120 "next: find Jupiter by eye" 'small))
(if (>= (said) 3) (text 40 160 "then: brace, and aim" 'small))
```

---

## In short

Start with binoculars. Their wide view is easy to aim.

In 7x50, the 7 is the magnification. The 50 is the lens width, in
millimeters.

Hold them steady. And never point them at the Sun.

```figure
(still
  (frame 136 60 20 32 'ink 1.5)
  (frame 164 60 20 32 'ink 1.5)
  (line 156 70 164 70 'ink 1.5))
(text 160 130 "wide view: easy to aim" 'small 'centre)
(if (>= (said) 1) (text 160 156 "7 = magnification, 50 = lens" 'small 'centre))
(if (>= (said) 2) (text 160 196 "steady, and never at the Sun" 'small 'bold 'centre))
```
