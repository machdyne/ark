# Potatoes, tomatoes, squash and herbs

```lesson
(objective "Grow potatoes, tomatoes, squash and herbs, and know which parts not to eat.")
(minutes 30)
(keywords "tuber" "seed potato" "herb")
```

You can grow 4 more crops, and keep safe from the parts you must not eat.

A potato is not a root. It is a **tuber**: a swollen part of an underground stem, packed with stored food. Potatoes form on stems under the soil.

```check
(choice
  (ask "What is a potato?")
  (right "A tuber: a swollen underground stem")
  (wrong "A root"
    "It grows underground, so many people think so. But a potato is a swollen stem, a tuber. It even has buds: the eyes.")
  (wrong "A fruit"
    "A fruit grows from a flower and holds seeds. A potato grows on underground stems, not from a flower.")
  (hint "It is a part of the stem, under the soil."))
```

---

## Planting potatoes

You grow potatoes from potatoes. A **seed potato** is a potato, or a piece of one, planted to grow a new plant. Each piece needs at least 1 eye, the bud that sprouts.

Buy seed potatoes from a garden store. Potatoes from a food store may be treated to stop sprouting, and can carry diseases.

Potatoes are a cool-season crop. Plant them in early spring.

```sources
(source "University of Minnesota Extension, vegetable gardening guides: growing potatoes")
```

```check
(choice
  (ask "Which part of a seed potato sprouts into a new plant?")
  (right "An eye")
  (wrong "The skin"
    "The skin protects the potato. The eyes are the buds that sprout.")
  (wrong "Any part, even a piece with no eye"
    "A piece with no eye has no bud, so it cannot sprout. Each piece needs at least 1 eye.")
  (hint "The eyes are buds."))
```

---

## Do not eat these

```warn
(warn "Poisonous plant parts" "Do not eat potato leaves, stems or berries, or green potatoes. Do not eat tomato leaves or stems, or rhubarb leaves. They are poisonous. If a potato has gone green, do not eat it. Wash your hands after handling these plants.")
```

Potatoes turn green when light reaches them. So as the plants grow, pull soil up around the stems. Keep the potatoes under the soil, in the dark.

```sources
(source "University of Minnesota Extension, vegetable gardening guides: growing potatoes")
```

```check
(choice
  (ask "You dig up a potato with a green patch on it. What should you do?")
  (right "Not eat it")
  (wrong "Eat it: green means fresh"
    "Green on a potato is a warning, not a sign of freshness. Do not eat green potatoes.")
  (wrong "Cook it well: cooking makes it safe"
    "Cooking does not make a green potato safe. Do not eat it, and keep the others covered with soil so they stay in the dark.")
  (hint "Read the warning again."))
```

---

## Tomatoes

Tomatoes are a warm-season crop. Most gardeners plant young tomato plants, not seeds, after the last frost of spring.

Give them full sun and a stake or cage. You can plant a tomato deep, with some of its stem under the soil. New roots grow along the buried stem.

```sources
(source "University of Minnesota Extension, vegetable gardening guides: growing tomatoes")
```

```check
(choice
  (ask "When should you plant tomatoes outside?")
  (right "After the last frost of spring, in full sun")
  (wrong "In early spring, with the peas"
    "Peas can stand a light frost, but tomatoes cannot. Tomatoes are a warm-season crop.")
  (wrong "In the shade, to keep them cool"
    "Tomatoes are grown for fruit and need full sun.")
  (hint "Is a tomato a cool-season or a warm-season crop?"))
```

---

## Squash

Squash is a warm-season crop with big leaves. Many kinds spread over a lot of ground, so give them room.

A squash plant has 2 kinds of flowers. Insects such as bees must visit both kinds for squash to form. A later lesson shows why.

```sources
(source "University of Minnesota Extension, vegetable gardening guides: growing squash")
```

```check
(choice
  (ask "A squash plant has lots of flowers, but no squash grow. What might be missing?")
  (right "Bees visiting the flowers")
  (wrong "More shade"
    "Squash needs full sun. Without bees visiting both kinds of flowers, few squash form.")
  (wrong "Frost"
    "Frost kills squash. The plant needs bees to visit its flowers.")
  (hint "Who must visit the flowers?"))
```

---

## Herbs

An **herb** is a plant whose leaves or seeds give food flavor.

- Basil is a warm-season herb. Frost kills it.
- Parsley grows well in cool weather.
- Chives come back every year.
- Mint spreads fast underground. Grow it in a pot, or it takes over the bed.

Herbs grow well in pots on a sunny step.

```sources
(source "University of Minnesota Extension, gardening guides")
```

```check
(choice
  (ask "Why do many gardeners grow mint in a pot?")
  (right "It spreads fast underground and takes over a bed")
  (wrong "It needs no light"
    "Mint likes light like most herbs. A pot keeps its spreading stems in one place.")
  (wrong "It is poisonous in the ground"
    "Mint is not poisonous. The pot keeps it from spreading through the bed.")
  (hint "What does mint do underground?"))
```

---

## A worked example

```example
(example
  (problem "Pat's potato plants are 8 inches (20 cm) tall. A few potatoes poke out of the soil. What should Pat do?")
  (step "Light turns potatoes green.")
  (step "Green potatoes are poisonous.")
  (step "So Pat pulls soil up around the stems, to cover the potatoes.")
  (answer "Cover the potatoes with soil, so they stay in the dark."))
```

---

## Practice

```check
(choice
  (several)
  (ask "Which of these must you NOT eat? Choose all that are right.")
  (right "Potato leaves")
  (right "Green potatoes")
  (right "Tomato leaves")
  (right "Rhubarb leaves")
  (wrong "Ripe red tomatoes"
    "Ripe tomato fruit is food. It is the leaves and stems of the tomato plant you must not eat.")
  (hint "Leaves of potato, tomato and rhubarb, and green potatoes."))
```

```check
(text
  (ask "Type the word for a swollen underground stem, like a potato.")
  (accept "tuber") (accept "tubers")
  (hint "It starts with t.")
  (hint "tu..."))
```

```check
(choice
  (ask "Which of these is a warm-season crop?")
  (right "Squash")
  (wrong "Potatoes"
    "Potatoes are planted in early spring: a cool-season crop.")
  (wrong "Parsley"
    "Parsley grows well in cool weather. Squash needs warmth and is killed by frost.")
  (hint "Which one is killed by frost?"))
```

Plant seed potatoes in early spring and keep them covered. Plant tomatoes and squash after the last frost. Never eat potato, tomato or rhubarb leaves, or green potatoes.

# Lecture

## A potato is a stem

A potato grows underground, so many people think it is a root. It is not.

A potato is a tuber. That is a swollen part of an underground stem, packed with stored food.

Potatoes form on stems under the soil, around the plant.

A tuber even has buds. They are the eyes on a potato's skin.

```figure
(still
  (gd-ground 0 110 320 110)
  (line 160 110 160 50 'ink 2)
  (gd-leaf 160 60 30 -1 'plant)
  (gd-leaf 160 84 30 1 'plant))
(if (>= (said) 1)
  (begin
    (gd-ln 160 110 160 130 2)
    (gd-ln 160 130 100 160 1.5)
    (gd-ln 160 130 220 166 1.5)
    (gd-oval 100 166 20 13 'paper)
    (gd-oval 100 166 18 11 'accent)
    (gd-oval 220 172 20 13 'paper)
    (gd-oval 220 172 18 11 'accent)
    (gd-tag 240 140 "tuber")))
(if (>= (said) 2) (gd-tag 24 210 "on underground stems"))
(if (>= (said) 3)
  (begin
    (dot 94 162 'ink) (dot 108 170 'ink)
    (dot 214 168 'ink) (dot 228 176 'ink)
    (text 220 60 "eyes are buds" 'small 'centre)))
```

---

## Seed potatoes

You grow potatoes from potatoes. A seed potato is a potato, or a piece of one, planted to grow a new plant.

Each piece needs at least one eye: the bud that sprouts. A piece with no eye cannot sprout.

Buy seed potatoes from a garden store. Potatoes from a food store may be treated to stop sprouting, and can carry diseases.

Potatoes are a cool-season crop. Plant them in early spring.

```figure
(still
  (gd-oval 110 110 40 26 'accent)
  (line 110 84 110 136 'paper 4)
  (line 110 84 110 136 'ink 1.5))
(text 110 60 "a seed potato" 'small 'centre)
(if (>= (said) 1)
  (begin
    (circle 90 104 4 'ink)
    (circle 130 116 4 'ink)
    (gd-ln 130 116 150 80 2)
    (gd-leaf 150 82 14 1 'plant)
    (text 230 110 "1 eye or more" 'small 'centre)))
(if (>= (said) 2) (text 160 180 "from a garden store" 'body 'centre))
(if (>= (said) 3) (text 160 210 "early spring" 'small 'bold 'centre))
```

---

## Do not eat these

Now, something important for your safety. Some parts of these plants are poisonous.

Do not eat potato leaves, stems or berries. And do not eat green potatoes.

Do not eat tomato leaves or stems. And do not eat rhubarb leaves.

If a potato has gone green, do not eat it. Cooking does not make it safe.

And wash your hands after handling these plants.

```figure
(define (no y) (line 30 (- y 10) 42 y 'bad 2) (line 42 (- y 10) 30 y 'bad 2))
(still (text 160 46 "poisonous: do not eat" 'body 'bold 'centre))
(if (>= (said) 1) (begin (no 86) (text 54 86 "potato leaves, stems, berries" 'small)))
(if (>= (said) 1) (begin (no 112) (text 54 112 "green potatoes" 'small)))
(if (>= (said) 2) (begin (no 138) (text 54 138 "tomato leaves and stems" 'small)))
(if (>= (said) 2) (begin (no 164) (text 54 164 "rhubarb leaves" 'small)))
(if (>= (said) 3) (text 54 188 "cooking does not help" 'small 'bold))
(if (>= (said) 4) (gd-tag 90 214 "wash your hands"))
```

---

## Keep them in the dark

Potatoes turn green when light reaches them.

So as the plants grow, pull soil up around the stems.

That keeps the potatoes under the soil, in the dark. Then they stay safe to eat.

```figure
(still
  (gd-ground 0 150 320 70)
  (line 160 150 160 70 'ink 2)
  (gd-leaf 160 80 30 -1 'plant)
  (gd-leaf 160 104 30 1 'plant))
(gd-oval 210 150 20 13 'paper)
(gd-oval 210 150 18 11 'accent)
(if (< (said) 1)
  (begin
    (circle 280 50 14 'accent)
    (ring 280 50 14 'ink 1.5)
    (arrow 268 64 222 132 'ink 1.5)))
(if (>= (said) 1)
  (begin
    (poly '(90 150 140 118 180 118 250 150) 'earth)
    (path '(90 150 140 118 180 118 250 150) 'ink 2)))
(if (>= (said) 2) (gd-tag 24 206 "covered: in the dark"))
```

---

## Tomatoes

Tomatoes are a warm-season crop. Most gardeners plant young tomato plants, not seeds, after the last frost of spring.

Give them full sun, and a stake or a cage.

Here is a trick. You can plant a tomato deep, with some of its stem under the soil. New roots grow along the buried stem.

```figure
(still
  (gd-ground 0 120 320 100)
  (gd-ln 160 190 160 120 2)
  (line 160 120 160 50 'ink 2)
  (gd-leaf 160 60 24 -1 'plant)
  (gd-leaf 160 80 24 1 'plant)
  (gd-leaf 160 100 24 -1 'plant))
(if (>= (said) 1)
  (begin
    (rect 186 40 6 150 'earth)
    (frame 186 40 6 150 'ink 1)
    (circle 270 50 12 'accent)
    (ring 270 50 12 'ink 1.5)))
(if (>= (said) 2)
  (begin
    (for-range 0 4
      (lambda (i)
        (let ((y (+ 132 (* 16 i))))
          (gd-ln 160 y 144 (+ y 8) 1)
          (gd-ln 160 y 176 (+ y 8) 1))))
    (gd-tag 210 170 "new roots")))
```

---

## Squash

Squash is a warm-season crop with big leaves. Many kinds spread over a lot of ground, so give them room.

A squash plant has two kinds of flowers.

Insects such as bees must visit both kinds, or no squash form. A later lesson shows why.

```figure
(still
  (gd-ground 0 180 320 40)
  (path '(40 176 100 170 160 174 220 168 280 174) 'ink 2)
  (gd-leaf 70 172 40 -1 'plant)
  (gd-leaf 130 172 40 1 'plant)
  (gd-leaf 250 172 40 1 'plant))
(if (= (said) 0) (text 160 60 "it spreads" 'small 'bold 'centre))
(if (>= (said) 1)
  (begin
    (circle 100 140 12 'accent)
    (ring 100 140 12 'ink 1)
    (circle 220 136 12 'accent)
    (ring 220 136 12 'ink 1)))
(if (>= (said) 2)
  (let* ((f (* 0.5 (+ 1 (sin (* 1.5 (seconds))))))
         (x (lerp 100 220 f))
         (y (- 120 (* 40 (sin (* pi f))))))
    (gd-oval x y 7 5 'paper)
    (gd-oval x y 6 4 'ink)
    (text 160 54 "a bee visits both" 'small 'centre)))
```

---

## Herbs

An herb is a plant whose leaves or seeds give food flavor.

Basil is a warm-season herb. Frost kills it. Parsley grows well in cool weather.

Chives come back every year.

Mint spreads fast underground. Grow it in a pot, or it takes over the whole bed.

Herbs grow well in pots on a sunny step.

```figure
(define (pot x)
  (poly (list (- x 24) 150 (+ x 24) 150 (+ x 18) 190 (- x 18) 190) 'earth)
  (frame (- x 26) 146 52 4 'ink 1)
  (line x 148 x 118 'ink 1.5)
  (gd-leaf x 124 16 -1 'plant)
  (gd-leaf x 124 16 1 'plant))
(text 160 50 "flavor from leaves" 'small 'centre)
(if (>= (said) 1) (begin (pot 60) (text 60 214 "basil" 'small 'centre) (pot 130) (text 130 214 "parsley" 'small 'centre)))
(if (>= (said) 2) (begin (pot 200) (text 200 214 "chives" 'small 'centre)))
(if (>= (said) 3) (begin (pot 264) (text 264 214 "mint" 'small 'bold 'centre)))
(if (>= (said) 4) (text 160 80 "a sunny step" 'small 'bold 'centre))
```

---

## Pat's potatoes, slowly

Here is an example. Pat's potato plants are eight inches tall. That is about 20 centimeters. A few potatoes poke out of the soil. What should Pat do?

Light turns potatoes green.

Green potatoes are poisonous.

So Pat pulls soil up around the stems, to cover the potatoes. They stay in the dark.

```figure
(still
  (gd-ground 0 150 320 70)
  (for-each (lambda (x)
    (line x 150 x 96 'ink 2)
    (gd-leaf x 104 20 -1 'plant)
    (gd-leaf x 116 20 1 'plant)) '(90 230)))
(gd-oval 120 150 16 10 'accent)
(gd-oval 260 150 16 10 'accent)
(if (>= (said) 1) (text 160 54 "light: green" 'small 'centre))
(if (>= (said) 2) (text 160 74 "green: poisonous" 'small 'bold 'centre))
(if (>= (said) 3)
  (begin
    (poly '(40 151 90 128 150 128 180 151) 'earth)
    (poly '(180 151 230 128 290 128 300 151) 'earth)
    (path '(40 151 90 128 150 128 180 151) 'ink 2)
    (path '(180 151 230 128 290 128 300 151) 'ink 2)))
```

---

## In short

A potato is a tuber, a swollen underground stem. Plant seed potatoes in early spring, and keep the potatoes covered with soil.

Plant tomatoes and squash after the last frost, in full sun.

Never eat potato, tomato or rhubarb leaves, or green potatoes. Wash your hands after handling these plants.

Now try the questions.

```figure
(text 160 60 "potato: a tuber" 'body 'centre)
(if (>= (said) 1) (text 160 100 "tomato, squash: after frost" 'small 'centre))
(if (>= (said) 2)
  (begin
    (text 160 146 "no potato, tomato" 'body 'bold 'centre)
    (text 160 170 "or rhubarb leaves," 'body 'bold 'centre)
    (text 160 194 "or green potatoes" 'body 'bold 'centre)))
```
