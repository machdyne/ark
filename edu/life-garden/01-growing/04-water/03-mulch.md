# Mulch

```lesson
(objective "Use mulch to keep water in the soil and weeds down.")
(minutes 20)
(keywords "mulch" "weed (plant)")
```

You can use a cover on the soil to save water and work.

**Mulch** is a layer of material spread on the soil around plants. Straw, shredded leaves, wood chips and dry grass clippings are all mulch.

Bare soil in the sun dries out fast. Mulch shades the soil, so the water in it lasts longer.

```figure
(define m (toggle 'mulch "Mulch" #t))
(gd-ground 0 120 320 90)
(if m (rect 0 106 320 14 'accent))
(if m (line 0 106 320 106 'ink 1.5))
(circle 290 30 14 'accent)
(ring 290 30 14 'ink 1.5)
(gd-ln 100 70 100 (if m 106 120) 2)
(gd-leaf 100 80 30 -1 'plant)
(gd-leaf 100 80 30 1 'plant)
(if m (gd-tag 160 160 "damp under the mulch")
      (begin (gd-tag 160 160 "top dries out fast")
             (for-range 0 4 (lambda (i)
               (let ((x (+ 170 (* i 34))))
                 (line x 120 x 104 'ink 1.5)
                 (gd-leaf x 106 9 -1 'good)
                 (gd-leaf x 106 9 1 'good))))))
(caption (if m "With mulch" "Bare soil"))
```

```sources
(source "University of Minnesota Extension, gardening guides")
```

```check
(choice
  (ask "How does mulch save water?")
  (right "It shades the soil, so less water dries out of it")
  (wrong "It makes water itself"
    "Mulch cannot make water. It keeps the water already in the soil from drying out so fast.")
  (wrong "It soaks up all the water so roots cannot get it"
    "A good mulch lets rain through to the soil. Then it slows the drying.")
  (hint "Turn the toggle off. What happens to bare soil in the sun?"))
```

---

## Fewer weeds

A **weed** is a plant growing where you do not want it. Weeds take water, light and nutrients from your crops.

Many weed seeds need light to sprout. Mulch keeps the light off them. The weeds that do come up are easier to pull.

```check
(choice
  (ask "Why do weeds harm a vegetable garden?")
  (right "They take water, light and nutrients that crops need")
  (wrong "They are poisonous to vegetables"
    "Most weeds do not poison crops. They crowd them and take the water, light and nutrients.")
  (wrong "They do no harm at all"
    "Weeds compete with crops. A crop crowded by weeds grows smaller.")
  (hint "Think of what every plant needs."))
```

---

## How to mulch

Spread organic mulch, like straw or shredded leaves, about 2 to 3 inches (5 to 8 cm) deep.

Leave a small gap around each stem. Mulch piled against a stem keeps it damp and can rot it.

Over time, organic mulch rots into the soil and adds organic matter.

```sources
(source "University of Minnesota Extension, gardening guides")
```

```check
(choice
  (ask "Where should mulch go around a tomato plant?")
  (right "On the soil around it, with a small gap at the stem")
  (wrong "Piled up high against the stem"
    "Mulch against the stem keeps it damp, and the stem can rot. Leave a small gap.")
  (wrong "On top of the leaves"
    "Leaves need light. Mulch goes on the soil, not on the plant.")
  (hint "Mulch covers the soil, not the plant."))
```

---

## Straw, not hay

Straw is the dry stalks of grain plants, with the seeds taken off. Hay is dried grass, and it is often full of seeds. Hay used as mulch can sow weeds in your garden.

Wood chips last a long time. They suit paths better than beds you dig every year.

```check
(choice
  (ask "Why do gardeners choose straw over hay for mulch?")
  (right "Hay often has seeds in it that grow into weeds")
  (wrong "Straw is green and hay is not"
    "Both are usually dry and pale. The difference is the seeds: hay often has them, so it brings weeds.")
  (wrong "Hay holds no water"
    "Both work as covers. Hay's problem is its seeds.")
  (hint "Which one is likely to have seeds in it?"))
```

---

## A worked example

```example
(example
  (problem "Ben has 2 rows of beans. One has mulch, one does not. After a dry week, which row needs water first?")
  (step "Bare soil in the sun dries out fast.")
  (step "Mulch shades the soil and slows the drying.")
  (step "So the bare row dries out first.")
  (answer "The row with no mulch needs water first."))
```

---

## Now you finish one

Ben counts the weeds in each row after a month.

```check
(choice
  (ask "Which row is likely to have more weeds?")
  (right "The row with no mulch")
  (wrong "The row with mulch"
    "Mulch keeps light off weed seeds, so fewer sprout. The bare row gets more weeds.")
  (wrong "Both the same"
    "Mulch makes a real difference. Weed seeds in bare soil get the light many of them need.")
  (hint "Many weed seeds need light to sprout."))
```

---

## Practice

```check
(text
  (ask "Type the word for a layer of straw, leaves or wood chips spread on the soil.")
  (accept "mulch") (accept "mulching")
  (hint "It rhymes with gulch.")
  (hint "m...h"))
```

```check
(choice
  (ask "About how deep should a straw mulch be?")
  (right "About 2 to 3 inches")
  (wrong "A thin dusting, so you can still see the soil"
    "A thin layer lets light through to weed seeds and does little shading. About 2 to 3 inches works.")
  (wrong "About 1 foot"
    "That is far too deep. It could smother small plants. About 2 to 3 inches is enough.")
  (hint "Thick enough to cover the soil well, but not a deep pile."))
```

```check
(choice
  (several)
  (ask "Which things does mulch do? Choose all that are right.")
  (right "Keeps water in the soil")
  (right "Keeps weeds down")
  (right "Rots into organic matter, if it is organic")
  (wrong "Feeds the plants all the light they need"
    "Mulch covers the soil, not the leaves. It does nothing for the light.")
  (hint "Think of water, weeds and what straw turns into over time."))
```

Mulch, 2 to 3 inches of straw or leaves on the soil, keeps water in and weeds down.

# Lecture

## A cover for the soil

Mulch is a layer of material spread on the soil around plants.

Straw is mulch. So are shredded leaves, wood chips, and dry grass clippings.

Think of mulch as a sun hat for the soil. It covers the soil, not the plants.

```figure
(still
  (gd-ground 0 130 320 90)
  (gd-ln 160 80 160 130 2)
  (gd-leaf 160 90 30 -1 'plant)
  (gd-leaf 160 90 30 1 'plant))
(rect 0 116 150 14 'accent)
(rect 170 116 150 14 'accent)
(line 0 116 150 116 'ink 1.5)
(line 170 116 320 116 'ink 1.5)
(gd-tag 40 176 "mulch")
(if (>= (said) 1)
  (begin
    (text 30 44 "straw, leaves," 'small)
    (text 30 62 "wood chips, clippings" 'small)))
(if (>= (said) 2) (text 260 70 "a sun hat" 'small 'bold 'centre))
```

---

## Saving water

Bare soil in the sun dries out fast. The water escapes from the top, into the air.

Mulch shades the soil. So the water underneath lasts longer.

And rain still soaks through the mulch, down into the soil.

```figure
(define m (>= (said) 1))
(define t (seconds))
(still
  (gd-ground 0 120 320 100)
  (circle 280 44 14 'accent)
  (ring 280 44 14 'ink 1.5))
(if m (begin (rect 0 106 320 14 'accent) (line 0 106 320 106 'ink 1.5)))
(gd-ln 100 70 100 (if m 106 120) 2)
(gd-leaf 100 80 30 -1 'plant)
(gd-leaf 100 80 30 1 'plant)
(if (not m)
  (begin
    (for-range 0 4
      (lambda (i)
        (let ((y (- 116 (modulo (+ (* 20 t) (* 12 i)) 50))))
          (ring (+ 160 (* 24 i)) y 3 'ink 1))))
    (gd-tag 150 170 "top dries out fast")))
(if m (gd-tag 150 170 "damp under the mulch"))
(if (>= (said) 2)
  (for-range 0 4
    (lambda (i)
      (let ((y (+ 30 (modulo (+ (* 50 t) (* 20 i)) 90))))
        (line (+ 170 (* 30 i)) y (+ 166 (* 30 i)) (+ y 10) 'ink 1.5)))))
```

---

## Weeds

A weed is a plant growing where you do not want it.

Weeds take water, light and nutrients from your crops. A crop crowded by weeds grows smaller.

A weed is not one special kind of plant. Even a tomato growing up in the middle of a path is a weed there.

```figure
(define (weed x) (line x 170 x 150 'ink 1.5) (gd-leaf x 152 10 -1 'good) (gd-leaf x 152 10 1 'good))
(still
  (gd-ground 0 170 320 50)
  (gd-sprout 160 170 6 4))
(text 160 62 "your crop" 'small 'centre)
(for-each weed '(60 90 230 260))
(if (= (said) 0) (gd-tag 40 206 "weeds"))
(if (>= (said) 1)
  (begin
    (arrow 120 130 90 146 'ink 1.5)
    (arrow 200 130 230 146 'ink 1.5)
    (gd-tag 40 206 "water, light, food")))
(if (>= (said) 2) (text 160 38 "a plant in the wrong place" 'small 'bold 'centre))
```

---

## Mulch stops weeds

Many weed seeds need light to sprout.

Mulch keeps the light off them. So fewer of them come up.

And the weeds that do come up are easier to pull.

```figure
(define (weed x) (line x 130 x 110 'ink 1.5) (gd-leaf x 112 10 -1 'good) (gd-leaf x 112 10 1 'good))
(still
  (gd-ground 0 130 320 90)
  (for-each (lambda (x) (gd-seed x 140 4 3)) '(40 80 120 200 240 280))
  (line 160 130 160 210 'ink 1)
  (text 80 190 "bare" 'small 'centre)
  (text 240 190 "mulch" 'small 'centre))
(circle 160 44 12 'accent)
(ring 160 44 12 'ink 1.5)
(arrow 140 56 90 108 'ink 1.5)
(if (>= (said) 1)
  (begin
    (rect 162 116 158 14 'accent)
    (line 162 116 320 116 'ink 1.5)
    (for-each weed '(40 80 120))))
(if (>= (said) 2) (begin (weed 240) (text 250 90 "easy to pull" 'small 'centre)))
```

---

## How deep?

Spread organic mulch, like straw or shredded leaves, about two to three inches deep. That is about five to eight centimeters.

A thin dusting is not enough. Light gets through to the weed seeds, and it hardly shades the soil.

But do not pile it a foot deep. That could smother small plants.

```figure
(still
  (gd-ground 0 160 320 60)
  (line 40 100 40 160 'ink 1)
  (line 40 100 50 100 'ink 1)
  (line 40 120 46 120 'ink 1)
  (line 40 140 50 140 'ink 1)
  (text 56 104 "3 in" 'small)
  (text 56 144 "1 in" 'small))
(rect 100 110 200 50 'accent)
(line 100 110 300 110 'ink 1.5)
(text 200 90 "2 to 3 inches" 'small 'bold 'centre)
(if (>= (said) 1) (gd-tag 140 200 "thin: too little"))
(if (>= (said) 2) (text 200 60 "a foot: too much" 'small 'centre))
```

---

## A gap at the stem

Leave a small gap around each stem.

Mulch piled up against a stem keeps it damp all the time. Then the stem can rot.

```figure
(still
  (gd-ground 0 170 320 50)
  (gd-ln 90 110 90 170 2)
  (gd-leaf 90 116 26 -1 'plant)
  (gd-leaf 90 116 26 1 'plant)
  (rect 30 156 52 14 'accent)
  (rect 98 156 52 14 'accent)
  (frame 30 156 52 14 'ink 1)
  (frame 98 156 52 14 'ink 1))
(text 90 70 "a small gap" 'small 'centre)
(if (>= (said) 1)
  (begin
    (poly '(180 170 230 136 280 170) 'accent)
    (path '(180 170 230 136 280 170) 'ink 1)
    (gd-ln 230 110 230 136 2)
    (gd-leaf 230 116 26 -1 'plant)
    (gd-leaf 230 116 26 1 'plant)
    (line 220 186 240 206 'bad 3)
    (line 240 186 220 206 'bad 3)
    (text 230 70 "piled up: rot" 'small 'centre)))
```

---

## Straw, not hay

Straw is the dry stalks of grain plants, with the seeds taken off.

Hay is dried grass, and it is often full of seeds. Used as mulch, hay can sow weeds all over your garden.

Wood chips last a long time. They suit paths better than beds you dig every year.

```figure
(define (bundle x)
  (for-range 0 7 (lambda (i) (line (+ x (* 6 i)) 100 (+ x (* 6 i) 10) 170 'ink 1.5))))
(still
  (bundle 50)
  (text 80 200 "straw" 'small 'centre))
(if (>= (said) 1)
  (begin
    (bundle 190)
    (for-each (lambda (p) (circle (car p) (cadr p) 3 'ink)) '((196 96) (214 92) (232 98) (206 110) (226 112)))
    (text 220 200 "hay: seeds" 'small 'centre)))
(if (>= (said) 2) (text 160 54 "wood chips: paths" 'small 'bold 'centre))
```

---

## It feeds the soil

Over time, organic mulch rots down into the soil.

That adds organic matter. And you know what organic matter does. It helps sandy soil hold water, and it helps clay soil drain.

So each year, you add fresh mulch on top.

```figure
(define f (if (= (said) 0) (clamp (/ (seconds) 4) 0 1) 1))
(still (gd-ground 0 130 320 90))
(rect 0 (+ 116 (* 12 f)) 320 (- 14 (* 12 f)) 'accent)
(rect 0 131 320 (* 20 f) 'ink)
(if (>= (said) 1) (text 160 60 "organic matter" 'body 'bold 'centre))
(if (>= (said) 2) (text 160 90 "add fresh mulch" 'small 'centre))
```

---

## Ben's rows, slowly

Here is an example. Ben has two rows of beans. One row has mulch. The other does not. After a dry week, which row needs water first?

Bare soil in the sun dries out fast.

Mulch shades the soil, and slows the drying.

So the bare row dries out first. It needs water first.

```figure
(still
  (gd-ground 0 150 320 70)
  (line 160 150 160 210 'ink 1)
  (rect 170 136 140 14 'accent)
  (line 170 136 310 136 'ink 1.5)
  (text 80 60 "no mulch" 'small 'centre)
  (text 240 60 "mulch" 'small 'centre)
  (for-each (lambda (x)
    (line x 150 x 106 'ink 1.5)
    (gd-leaf x 110 16 -1 'plant)
    (gd-leaf x 110 16 1 'plant)) '(50 110 210 270)))
(if (>= (said) 1) (gd-tag 30 196 "dry"))
(if (>= (said) 2) (gd-tag 200 196 "damp"))
(if (>= (said) 3) (text 80 84 "water first" 'small 'bold 'centre))
```

---

## In short

Mulch is a layer of straw, leaves or wood chips on the soil.

It keeps water in, by shading the soil. It keeps weeds down, by keeping light off their seeds.

Spread it two to three inches deep, with a small gap at each stem. Use straw, not hay.

Now try the questions.

```figure
(still (gd-ground 0 170 320 50))
(rect 0 156 150 14 'accent)
(rect 170 156 150 14 'accent)
(line 0 156 150 156 'ink 1.5)
(line 170 156 320 156 'ink 1.5)
(gd-ln 160 110 160 170 2)
(gd-leaf 160 116 26 -1 'plant)
(gd-leaf 160 116 26 1 'plant)
(if (>= (said) 1) (text 160 54 "water in, weeds down" 'body 'centre))
(if (>= (said) 2) (text 160 80 "2 to 3 inches, a gap" 'small 'centre))
```
