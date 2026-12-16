# Sand, silt and clay

```lesson
(objective "Tell sand, silt and clay apart by the size of their grains and how they feel.")
(minutes 20)
(keywords "particle" "silt" "soil texture")
```

You can tell sand, silt and clay apart by feel.

Most soil is made of tiny pieces of rock. A **particle** is a tiny piece of something. Soil also holds bits of dead plants, water and air.

The rock particles come in 3 sizes. From biggest to smallest, they are sand, **silt** and clay.

```figure
(circle 60 100 36 'warm)
(ring 60 100 36 'ink 1.5)
(circle 170 100 8 'cool)
(ring 170 100 8 'ink 1.5)
(dot-array 255 92 3 3 8 'ink)
(text 60 165 "sand" 'body 'centre 'bold)
(text 170 165 "silt" 'body 'centre 'bold)
(text 263 165 "clay" 'body 'centre 'bold)
(text 60 185 "biggest" 'small 'centre)
(text 170 185 "middle" 'small 'centre)
(text 263 185 "smallest" 'small 'centre)
(caption "Not to scale: the real gaps in size are bigger.")
```

```sources
(source "USDA Natural Resources Conservation Service, Soil Survey Manual: soil texture and the sizes of sand, silt and clay")
```

```check
(choice
  (ask "Which kind of particle is the smallest?")
  (right "Clay")
  (wrong "Sand"
    "Sand is the biggest. You can often see single grains of sand. Clay particles are far too small to see.")
  (wrong "Silt"
    "Silt is in the middle: smaller than sand, bigger than clay.")
  (hint "Biggest to smallest: sand, silt, ..."))
```

---

## How they feel

```warn
(warn "Wash your hands" "Soil has germs in it. Wash your hands with soap after you touch soil, and before you eat.")
```

You can tell them apart with your fingers. Wet a pinch of each and rub it.

- Sand feels gritty, like sugar. Water runs through it fast.
- Silt feels smooth and silky, like flour.
- Clay feels sticky when wet. It dries hard and holds water a long time.

```sources
(source "Colorado State University Extension, Colorado Master Gardener notes: estimating soil texture")
```

```check
(choice
  (ask "You rub a pinch of wet soil. It feels gritty, like sugar. What does it have a lot of?")
  (right "Sand")
  (wrong "Clay"
    "Clay feels sticky when wet, not gritty. Gritty means big grains: sand.")
  (wrong "Silt"
    "Silt feels smooth and silky, like flour. Gritty means sand.")
  (hint "Which particles are big enough to feel one by one?"))
```

---

## Soil texture

Most soils are a mix of all 3. **Soil texture** means how much sand, silt and clay a soil has.

A soil that is mostly sand is called sandy. A soil with a lot of clay is called a clay soil.

```check
(choice
  (ask "What does a soil's texture tell you?")
  (right "How much sand, silt and clay it has")
  (wrong "What color it is"
    "Color can be a clue, but texture is about the mix of particle sizes: sand, silt and clay.")
  (wrong "How many worms live in it"
    "Worms matter, but they are not texture. Texture is the mix of sand, silt and clay.")
  (hint "Texture is about the sizes of the rock particles."))
```

---

## Sandy soil and clay soil

Sandy soil drains fast. It warms up early in spring. But it dries out fast, and nutrients wash out of it.

Clay soil holds water and nutrients well. But it drains slowly, it can stay soggy, and it gets hard when dry.

```sources
(source "Colorado State University Extension, Colorado Master Gardener notes: soil texture")
```

```check
(choice
  (ask "A garden's soil dries out a day after rain. Which kind of soil is it most likely?")
  (right "Sandy soil")
  (wrong "Clay soil"
    "Clay holds water for a long time. Soil that dries out fast has big particles with big gaps: sand.")
  (wrong "Soil with no particles"
    "All soil is made of particles. Fast drying points to big sand particles.")
  (hint "Water runs fast through the big gaps between big particles."))
```

---

## A worked example

```example
(example
  (problem "Jo squeezes a ball of damp soil. It feels smooth and sticky, and it keeps its shape. What is it like?")
  (step "Sticky and keeping its shape points to clay.")
  (step "Clay holds a lot of water and drains slowly.")
  (step "So it may stay soggy after rain.")
  (answer "It is a clay soil. It holds water well but drains slowly."))
```

---

## Now you finish one

Kai squeezes damp soil. It falls apart at once and feels gritty.

```check
(choice
  (ask "What should Kai expect from this soil?")
  (right "It drains fast and dries out fast")
  (wrong "It stays soggy for days"
    "Gritty soil that falls apart is sandy. Sand has big gaps, so water runs out fast.")
  (wrong "It dries rock hard"
    "Clay dries hard. Sandy soil stays loose and crumbly when it dries.")
  (hint "Gritty and falling apart: which particle is that?"))
```

---

## Practice

```check
(text
  (ask "Type the name of the middle-sized particle, between sand and clay.")
  (accept "silt")
  (hint "It feels smooth, like flour.")
  (hint "It has 4 letters and starts with s."))
```

```check
(choice
  (ask "Which soil holds nutrients best?")
  (right "Clay soil")
  (wrong "Sandy soil"
    "Water runs fast through sand and carries nutrients away with it. Clay holds on to them.")
  (wrong "They all hold nutrients the same"
    "They differ a lot. Clay holds nutrients well, and sand lets them wash out.")
  (hint "Which soil holds water longest?"))
```

Soil is a mix of sand, silt and clay; its texture tells you how fast it drains and how well it holds water.

# Lecture

## What is in soil?

Pick up a handful of garden soil and look closely. What is it made of?

Most of it is tiny pieces of rock. A tiny piece of something is called
a particle.

Soil also holds bits of dead plants, and water, and air.

```figure
(still
  (text 160 36 "a handful of soil, close up" 'small 'centre)
  (frame 40 46 240 150 'ink 1.5))
(if (>= (said) 1)
  (begin
    (for-each (lambda (p) (circle (car p) (cadr p) 20 'warm) (ring (car p) (cadr p) 20 'ink 1))
      '((80 84) (150 120) (230 90) (110 162) (214 164)))
    (for-each (lambda (p) (circle (car p) (cadr p) 7 'cool) (ring (car p) (cadr p) 7 'ink 1))
      '((128 72) (184 76) (62 128) (182 150) (256 134) (150 178)))
    (for-each (lambda (p) (dot (car p) (cadr p) 'ink))
      '((100 120) (106 126) (196 120) (250 170) (60 176) (264 64)))))
(if (= (said) 1) (text 160 216 "tiny bits of rock" 'small 'centre))
(if (>= (said) 2)
  (begin
    (gd-leaf 54 66 22 1 'earth)
    (gd-leaf 262 186 18 -1 'earth)
    (circle 124 100 5 'cool)
    (circle 196 104 5 'cool)
    (text 160 216 "plus plant bits, water, air" 'small 'centre)))
```

---

## Three sizes

The rock particles come in three sizes.

The biggest is sand. You can often see one grain of sand on its own.

In the middle is silt.

The smallest is clay. One clay particle is far too small to see.

This drawing is not to scale. The real gaps in size are much bigger.

```figure
(if (>= (said) 1)
  (begin
    (circle 60 100 36 'warm)
    (ring 60 100 36 'ink 1.5)
    (text 60 165 "sand" 'body 'centre 'bold)
    (text 60 185 "biggest" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (circle 170 100 8 'cool)
    (ring 170 100 8 'ink 1.5)
    (text 170 165 "silt" 'body 'centre 'bold)
    (text 170 185 "middle" 'small 'centre)))
(if (>= (said) 3)
  (begin
    (dot-array 255 92 3 3 8 'ink)
    (text 263 165 "clay" 'body 'centre 'bold)
    (text 263 185 "smallest" 'small 'centre)))
(if (>= (said) 4) (text 160 214 "not to scale" 'small 'centre))
```

---

## The feel test

You can tell them apart with your fingers. Here is how.

Wet a pinch of soil. Then rub it between your finger and thumb.

Soil has germs in it. So when you finish, wash your hands with soap.
Always wash them before you eat, too.

```figure
(define t (seconds))
(define m (if (>= (said) 1) (* 8 (sin (* 4 t))) 0))
(gd-oval (+ 150 m) 96 64 18 'grey)
(gd-oval (- 170 m) 140 64 18 'grey)
(text 250 72 "finger" 'small)
(text 250 172 "thumb" 'small)
(if (>= (said) 1)
  (begin
    (dot 150 118 'ink) (dot 160 120 'ink) (dot 170 117 'ink) (dot 178 119 'ink)
    (text 60 72 "wet pinch" 'small 'centre)))
(if (>= (said) 2) (text 160 210 "then wash with soap" 'body 'bold 'centre))
```

---

## Gritty, silky, sticky

Sand feels gritty, like sugar. The grains are big enough to feel one by
one.

Silt feels smooth and silky, like flour.

Clay feels sticky when it is wet. It dries hard, and it holds water for
a long time.

```figure
(still
  (circle 60 150 24 'warm) (ring 60 150 24 'ink 1.5)
  (circle 160 150 8 'cool) (ring 160 150 8 'ink 1.5)
  (dot-array 252 142 3 3 8 'ink)
  (text 60 56 "sand" 'body 'bold 'centre)
  (text 160 56 "silt" 'body 'bold 'centre)
  (text 260 56 "clay" 'body 'bold 'centre))
(text 60 82 "gritty" 'small 'centre)
(text 60 100 "like sugar" 'small 'centre)
(if (>= (said) 1)
  (begin
    (text 160 82 "silky" 'small 'centre)
    (text 160 100 "like flour" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (text 260 82 "sticky" 'small 'centre)
    (text 260 100 "dries hard" 'small 'centre)))
```

---

## Soil texture

Most soils are a mix of all three.

Soil texture means how much sand, silt and clay a soil has.

A soil that is mostly sand is called sandy. A soil with a lot of clay
is called a clay soil.

Texture is not the color of the soil, and it is not the worms in it. It
is only the mix of sizes.

```figure
(define (bar y a b)
  (rect 100 y (* 180 a) 24 'warm)
  (rect (+ 100 (* 180 a)) y (* 180 b) 24 'cool)
  (rect (+ 100 (* 180 (+ a b))) y (* 180 (- 1 a b)) 24 'earth)
  (frame 100 y 180 24 'ink 1.5))
(still
  (rect 50 34 12 12 'warm) (frame 50 34 12 12 'ink 1) (text 68 45 "sand" 'small)
  (rect 130 34 12 12 'cool) (frame 130 34 12 12 'ink 1) (text 148 45 "silt" 'small)
  (rect 210 34 12 12 'earth) (frame 210 34 12 12 'ink 1) (text 228 45 "clay" 'small))
(bar 70 0.4 0.4)
(text 90 87 "a mix" 'small 'right)
(if (>= (said) 2)
  (begin
    (bar 115 0.75 0.15)
    (text 90 132 "sandy" 'small 'right)
    (bar 160 0.25 0.25)
    (text 90 177 "clay soil" 'small 'right)))
(if (>= (said) 3) (text 160 214 "not color, not worms" 'small 'centre))
```

---

## Why the size matters

Why does the size matter? Think about the gaps between the particles.

Sand grains are big, so the gaps between them are big. Water runs
straight through.

Clay particles are tiny, and they pack close together. The gaps are
tiny too. So water moves through slowly, and much of it stays.

```figure
(still
  (for-range 0 16
    (lambda (k)
      (let ((x (+ 46 (* 28 (modulo k 4)))) (y (+ 70 (* 28 (floor (/ k 4))))))
        (circle x y 13 'warm)
        (ring x y 13 'ink 1))))
  (dot-array 176 60 14 14 8 'ink)
  (text 88 186 "sand" 'body 'bold 'centre)
  (text 228 186 "clay" 'body 'bold 'centre))
(define t (seconds))
(if (>= (said) 1)
  (let ((y (+ 50 (modulo (* 60 t) 130))))
    (circle 60 y 5 'paper)
    (ring 60 y 5 'ink 1.5)
    (text 88 208 "big gaps: fast" 'small 'centre)))
(if (>= (said) 2)
  (let ((y (+ 50 (modulo (* 8 t) 130))))
    (circle 228 y 5 'paper)
    (ring 228 y 5 'ink 1.5)
    (text 228 208 "tiny gaps: slow" 'small 'centre)))
```

---

## Sandy soil and clay soil

Sandy soil drains fast, and it warms up early in spring. Those are good
things.

But it dries out fast. And the water running through it carries
nutrients away.

Clay soil is the other way round. It holds water and nutrients well.

But it drains slowly. It can stay soggy, and it gets hard when it is
dry.

```figure
(still
  (line 160 36 160 160 'grey 1)
  (text 30 50 "sandy" 'body 'bold)
  (text 170 50 "clay" 'body 'bold))
(text 30 76 "+ drains fast" 'small)
(text 30 94 "+ warms early" 'small)
(if (>= (said) 1)
  (begin
    (text 30 120 "- dries out" 'small)
    (text 30 138 "- loses nutrients" 'small)))
(if (>= (said) 2)
  (begin
    (text 170 76 "+ holds water" 'small)
    (text 170 94 "+ holds nutrients" 'small)))
(if (>= (said) 3)
  (begin
    (text 170 120 "- drains slowly" 'small)
    (text 170 138 "- can stay soggy" 'small)
    (text 170 156 "- hard when dry" 'small)))
```

---

## A ball of soil

Here is a test you can do. Squeeze a ball of damp soil in your hand.

Jo's soil feels smooth and sticky. When Jo opens her hand, the ball
keeps its shape.

Sticky, and keeping its shape: that points to clay.

So Jo can expect a soil that holds water well. It drains slowly, and it
may stay soggy after rain.

```figure
(still
  (circle 160 110 40 'earth)
  (ring 160 110 40 'ink 2))
(if (>= (said) 1) (text 160 178 "smooth, sticky, holds shape" 'small 'centre))
(if (>= (said) 2) (text 160 50 "clay" 'big 'bold 'centre))
(if (>= (said) 3) (text 160 204 "drains slowly" 'small 'centre))
```

---

## In short

Soil is mostly tiny pieces of rock. From biggest to smallest, they are
sand, silt and clay.

Sand feels gritty, silt feels silky, and clay feels sticky.

The mix is the soil's texture. It tells you how fast the soil drains,
and how well it holds water.

```figure
(still
  (circle 60 100 30 'warm) (ring 60 100 30 'ink 1.5)
  (circle 170 100 8 'cool) (ring 170 100 8 'ink 1.5)
  (dot-array 255 92 3 3 8 'ink)
  (text 60 160 "sand" 'body 'centre 'bold)
  (text 170 160 "silt" 'body 'centre 'bold)
  (text 263 160 "clay" 'body 'centre 'bold))
(if (>= (said) 1)
  (begin
    (text 60 180 "gritty" 'small 'centre)
    (text 170 180 "silky" 'small 'centre)
    (text 263 180 "sticky" 'small 'centre)))
(if (>= (said) 2) (text 160 210 "the mix: soil texture" 'small 'bold 'centre))
```
