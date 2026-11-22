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
