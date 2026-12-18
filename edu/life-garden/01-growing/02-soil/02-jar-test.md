# The jar test

```lesson
(objective "Do a jar test and read its layers.")
(minutes 25)
(keywords "jar test" "loam")
```

You can find out what your soil is made of, with a jar and some water.

A **jar test** lets soil settle in water. The particles sink in layers, biggest first. Then you can see how much sand, silt and clay your soil has.

Here is how:

1. Fill a clear jar with a lid about 1/3 full of soil. Pick out stones and roots.
2. Add water until the jar is about 2/3 full.
3. Close the lid tightly and shake hard for a few minutes.
4. Set it down where it can stay still.

```sources
(source "Colorado State University Extension, Colorado Master Gardener notes: estimating soil texture")
```

```check
(choice
  (ask "Why do you shake the jar hard?")
  (right "To break the soil apart, so every particle floats free")
  (wrong "To make the water warm"
    "Shaking does not warm the water much. It breaks up lumps, so each particle can sink at its own speed.")
  (wrong "To mix in air for the roots"
    "There are no roots in the jar. Shaking separates the particles so they settle in layers.")
  (hint "The particles need to sink one by one, not stuck in lumps."))
```

---

## Watching it settle

Choose a time to see the jar.

```figure
(define t (choice 'time '("1 minute" "2 hours" "2 days") "After"))
(define sand 0.3)
(define silt (if (>= t 1) 0.16 0))
(define clay (if (>= t 2) 0.12 0))
(define top (- 210 (* 170 (+ sand silt clay))))
(gd-jar 70 40 100 170 sand silt clay)
(if (< t 2) (rect 72 56 96 (- top 57) 'grey))
(if (< t 2) (text 182 (+ 18 (/ (+ top 54) 2)) "(cloudy)" 'small))
(caption (if (= t 0) "Sand sinks first." (if (= t 1) "Silt settles on the sand." "Clay settles last.")))
```

- Sand sinks to the bottom in about a minute.
- Silt settles on top of it within a few hours.
- Clay is so small it can take a day or more. Until then, the water stays cloudy.

```sources
(source "Colorado State University Extension, Colorado Master Gardener notes: estimating soil texture")
```

```check
(choice
  (ask "Which layer ends up at the bottom of the jar?")
  (right "Sand")
  (wrong "Clay"
    "Clay is the smallest and sinks slowest, so it settles last, on top. Sand is biggest and sinks first.")
  (wrong "Silt"
    "Silt is the middle layer. The biggest particles sink first and end up at the bottom.")
  (hint "Which particles are biggest? They sink fastest."))
```

---

## Reading the layers

When the water is clear, measure each layer with a ruler. Compare each layer with the whole height of the soil.

```check
(number
  (ask "In a jar, the sand layer is 2 inches thick, silt is 1 inch and clay is 1 inch. How tall is all the soil, in inches?")
  (answer 4) (from "2 + 1 + 1") (unit "inches")
  (wrong-if 2 "That is only the sand. Add the silt and clay layers on top.")
  (hint "Add the 3 layers together."))
```

```check
(fraction
  (ask "What fraction of that soil is sand?")
  (answer 1 2) (equivalent)
  (from "2/4")
  (wrong-if (1 4) "1/4 is one of the thin layers. Sand is 2 inches out of 4.")
  (hint "Sand is 2 inches. The whole soil is 4 inches."))
```

---

## Loam

**Loam** is a soil with some sand, some silt and some clay, with none of them taking over. It drains well but still holds water and nutrients.

Many gardeners call loam the best soil for vegetables. A soil that is mostly sand, or mostly clay, needs more help.

```sources
(source "USDA Natural Resources Conservation Service, Soil Survey Manual: soil texture classes")
```

```check
(choice
  (ask "Which jar shows a loam?")
  (right "Some of each layer, none much thicker than the others")
  (wrong "Almost all sand, with a thin layer of silt"
    "That soil is mostly sand, so it is sandy. Loam has a fair share of each kind.")
  (wrong "Almost all clay, with a little sand"
    "That soil is mostly clay. Loam is a mix where no one kind takes over.")
  (hint "Loam is a mix with no one kind taking over."))
```

---

## A worked example

```example
(example
  (problem "A jar has 6 inches of soil. The sand layer is 3 inches. Is the soil sandy?")
  (step "Sand is 3 inches out of 6.")
  (step "That is 3/6, which is 1/2: half the soil is sand.")
  (step "Half is a lot, but the other half is silt and clay.")
  (answer "It has a lot of sand, but it is not mostly sand."))
```

---

## Now you finish one

A jar has 5 inches of soil. The clay layer is 4 inches.

```check
(choice
  (ask "What kind of soil is it?")
  (right "A clay soil" (true "4/5 > 1/2"))
  (wrong "A loam"
    "Loam has a fair share of each. Here clay is 4 inches out of 5: it takes over.")
  (wrong "A sandy soil"
    "The sand is at most 1 inch out of 5. Most of this soil is clay.")
  (hint "Clay is 4 inches out of 5. Is that most of the soil?"))
```

---

## Practice

```check
(choice
  (ask "You look at your jar after 10 minutes. The water is still cloudy. What should you do?")
  (right "Wait a day or more for the clay to settle")
  (wrong "Shake it again"
    "Shaking starts it all over. The cloudiness is clay, which settles slowly. Wait.")
  (wrong "Decide the soil has no clay"
    "Cloudy water means clay is still floating. Wait until the water is clear, then measure.")
  (hint "Which particles sink slowest?"))
```

```check
(text
  (ask "Type the name of a soil with some sand, some silt and some clay, and none of them taking over.")
  (accept "loam")
  (hint "It is 4 letters long.")
  (hint "l..m"))
```

A jar test lets soil settle in layers, sand at the bottom and clay on top, so you can see your soil's texture.

# Lecture

## Three sizes

Soil is made of tiny bits, called particles. They come in three main sizes.

Sand is the biggest. Rub it between your fingers and it feels gritty. Silt is smaller, and feels smooth. Clay is the smallest of all.

How much of each does your soil have? A jar test can show you. All you need is a jar and some water.

```figure
(still
  (circle 80 110 20 'warm)
  (ring 80 110 20 'ink 1.5)
  (circle 160 110 9 'cool)
  (ring 160 110 9 'ink 1.5)
  (circle 240 110 3 'ink))
(if (>= (said) 1)
  (begin
    (text 80 160 "sand" 'body 'centre)
    (text 160 160 "silt" 'body 'centre)
    (text 240 160 "clay" 'body 'centre)
    (text 160 54 "big to small" 'small 'centre)))
(if (>= (said) 2) (text 160 204 "a jar and water" 'body 'bold 'centre))
```

---

## Setting it up

Take a clear jar with a lid. Fill it about one third full of soil.

Pick out any stones and roots. They are not what you want to measure.

Now add water, until the jar is about two thirds full.

Close the lid tightly. Then wash your hands, because you have been handling soil.

```figure
(still (frame 110 50 100 160 'ink 2))
(rect 112 158 96 50 'earth)
(text 230 186 "soil" 'small)
(if (= (said) 1)
  (begin
    (circle 140 170 6 'grey)
    (ring 140 170 6 'ink 1)
    (arrow 146 164 222 122 'ink 1.5)
    (text 226 118 "stones out" 'small)))
(if (>= (said) 2)
  (begin
    (rect 112 104 96 53 'cool)
    (line 112 104 208 104 'ink 1)
    (text 230 134 "water" 'small)))
(if (>= (said) 3)
  (begin
    (rect 106 42 108 8 'ink)
    (text 80 46 "lid on" 'small 'right)))
```

---

## Shake it

Now shake the jar hard, for a few minutes.

Why so hard? Soil sticks together in lumps. Shaking breaks the lumps apart, so every particle floats free in the water.

Then set the jar down where it can stay still. Leave it alone.

```figure
(define dx (if (<= (said) 1) (* 8 (sin (* 12 (seconds)))) 0))
(frame (+ 110 dx) 50 100 160 'ink 2)
(rect (+ 106 dx) 42 108 8 'ink)
(rect (+ 112 dx) 104 96 104 'grey)
(for-each (lambda (p) (circle (+ (car p) dx) (cadr p) 3 'ink))
  '((130 130) (170 150) (150 180) (190 120) (124 196) (184 190)))
(if (>= (said) 1) (text 300 120 "lumps break" 'small 'right))
(if (>= (said) 2) (text 300 190 "keep still" 'small 'bold 'right))
```

---

## Layers form

Watch what happens. In about a minute, the sand has sunk to the bottom. The water above it is still cloudy.

After a few hours, the silt has settled on top of the sand.

Clay is so small, it can take a day or more to settle. It ends up on top.

Until then, the water stays cloudy. So be patient. Wait until the water is clear.

```figure
(define sand (if (= (said) 0) (* 0.3 (clamp (/ (seconds) 3) 0 1)) 0.3))
(define silt (if (>= (said) 1) 0.16 0))
(define clay (if (>= (said) 2) 0.12 0))
(define top (- 210 (* 170 (+ sand silt clay))))
(gd-jar 70 40 100 170 sand silt clay)
(if (< (said) 2)
  (begin (rect 72 56 96 (- top 57) 'grey) (gd-tag 94 94 "cloudy")))
(if (>= (said) 3) (gd-tag 100 94 "clear"))
(text 250 40 (if (= (said) 0) "1 minute" (if (= (said) 1) "a few hours" "a day or more")) 'small 'bold 'centre)
```

---

## Why that order?

Why does sand go first? A big grain is heavy. It pushes down through the water fast.

A tiny clay bit is so light that the water holds it up for a long time. It drifts down slowly.

Think of dropping a pebble and a pinch of flour into water. The pebble drops at once. The flour hangs in a cloud.

```figure
(define t (modulo (seconds) 9))
(still
  (frame 40 50 240 150 'ink 1.5)
  (rect 42 52 236 146 'sky))
(define (fall x v r role)
  (let ((y (clamp (+ 64 (* v t)) 64 186)))
    (circle x y (+ r 2) 'paper)
    (circle x y r role)))
(fall 90 70 9 'warm)
(if (>= (said) 1) (fall 230 6 2 'ink))
(if (>= (said) 1) (fall 160 22 5 'cool))
(text 90 215 "sand" 'small 'centre)
(if (>= (said) 1) (begin (text 160 215 "silt" 'small 'centre) (text 230 215 "clay" 'small 'centre)))
(if (>= (said) 2) (text 160 40 "pebble fast, flour slow" 'small 'bold 'centre))
```

---

## Reading the layers

When the water is clear, measure each layer with a ruler.

Say the sand layer is two inches thick. The silt is one inch, and the clay is one inch.

Add them up. Two and one and one make four inches of soil in all.

Now compare. Sand is two inches out of four. That is a half.

```figure
(still (gd-jar 50 40 100 170 0.4 0.2 0.2))
(if (>= (said) 1)
  (begin
    (text 215 180 "2 in" 'small)
    (text 215 129 "1 in" 'small)
    (text 215 95 "1 in" 'small)))
(if (= (said) 2) (text 300 40 "4 in in all" 'small 'bold 'right))
(if (>= (said) 3) (text 300 40 "sand: 2 of 4" 'small 'bold 'right))
(if (>= (said) 3) (text 270 180 "half" 'small 'bold))
```

---

## Loam

Many gardeners hope for loam. Loam is a soil with some sand, some silt and some clay. None of them takes over.

Loam drains well, but it still holds water and nutrients. That is why many gardeners call it the best soil for vegetables.

A soil that is mostly sand, or mostly clay, needs more help.

```figure
(define (jar x s si c)
  (let* ((b 196) (s1 (- b (* 110 s))) (s2 (- s1 (* 110 si))) (s3 (- s2 (* 110 c))))
    (rect x s1 50 (- b s1) 'warm)
    (rect x s2 50 (- s1 s2) 'cool)
    (rect x s3 50 (- s2 s3) 'earth)
    (line x s1 (+ x 50) s1 'ink 1)
    (line x s2 (+ x 50) s2 'ink 1)
    (frame x 76 50 122 'ink 1.5)))
(still
  (rect 40 26 12 12 'warm) (frame 40 26 12 12 'ink 1) (text 58 37 "sand" 'small)
  (rect 130 26 12 12 'cool) (frame 130 26 12 12 'ink 1) (text 148 37 "silt" 'small)
  (rect 220 26 12 12 'earth) (frame 220 26 12 12 'ink 1) (text 238 37 "clay" 'small)
  (jar 135 0.3 0.3 0.25)
  (text 160 214 "loam" 'small 'bold 'centre))
(if (>= (said) 1) (text 160 64 "drains, holds" 'small 'centre))
(if (>= (said) 2)
  (begin
    (jar 40 0.85 0.05 0.03)
    (text 65 214 "sandy" 'small 'centre)
    (jar 230 0.08 0.05 0.75)
    (text 255 214 "clay" 'small 'centre)))
```

---

## An example, slowly

Here is an example. A jar has six inches of soil. The sand layer is three inches. Is the soil sandy?

Sand is three inches out of six. Three sixths is the same as one half. So half the soil is sand.

Half is a lot. But the other half is silt and clay.

So this soil has a lot of sand, but it is not mostly sand.

```figure
(still (frac-bar-at 40 90 240 44 6 0 'warm))
(if (>= (said) 1)
  (begin
    (frac-bar-at 40 90 240 44 6 3 'warm)
    (text 160 170 "3 of 6 = half" 'body 'centre)))
(if (>= (said) 2) (text 220 74 "silt and clay" 'small 'centre))
(if (>= (said) 3) (text 160 204 "not mostly sand" 'body 'bold 'centre))
```

---

## In short

A jar test is soil and water in a jar, shaken hard, then left still.

The biggest bits sink first. Sand ends up at the bottom, then silt, then clay on top. Clay can take a day or more.

Measure each layer, and compare it with the whole. Loam has some of each.

Now try the questions.

```figure
(still (gd-jar 70 40 100 170 0.3 0.16 0.12))
(if (>= (said) 1) (text 230 196 "big first" 'small 'bold))
(if (>= (said) 2) (text 230 60 "compare" 'small 'bold))
```
