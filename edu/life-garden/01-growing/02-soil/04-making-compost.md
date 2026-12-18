# Making compost

```lesson
(objective "Build a compost pile from greens and browns, keep it damp and turn it.")
(minutes 25)
(keywords "decompose" "greens (in compost)" "browns (in compost)")
```

You can build a compost pile and keep it working.

To **decompose** is to rot and break down into smaller and smaller bits. In a compost pile, tiny living things, too small to see, do this work. Worms and bugs help.

Those tiny living things need 4 things: food, water, air and time.

```check
(choice
  (ask "What makes the scraps in a compost pile decompose?")
  (right "Tiny living things that feed on them")
  (wrong "The sun melting them"
    "Sun does not melt leaves and peels. Tiny living things eat them and break them down.")
  (wrong "Rain washing them away"
    "Rain keeps the pile damp, but it does not wash the scraps away. Living things break them down.")
  (hint "Compost needs food, water, air and time. Who needs food?"))
```

---

## Greens and browns

The pile needs 2 kinds of scraps.

**Greens** are fresh, moist scraps: fruit and vegetable peels, fresh grass clippings, coffee grounds, plant trimmings. They are not always green in color.

**Browns** are dry, dead scraps: dry leaves, straw, small twigs, shredded paper and cardboard.

Many guides say to use more browns than greens.

```sources
(source "University of Minnesota Extension, gardening guides: composting")
```

```check
(choice
  (ask "Is a pile of dry autumn leaves greens or browns?")
  (right "Browns")
  (wrong "Greens"
    "Greens are fresh and moist. Dry, dead leaves are browns, whatever their color.")
  (hint "Is it fresh and moist, or dry and dead?"))
```

```check
(choice
  (ask "Is a brown banana peel greens or browns?")
  (right "Greens")
  (wrong "Browns"
    "It looks brown, but it is a fresh, moist food scrap. Fresh, moist scraps are greens.")
  (hint "Ignore the color. Is it moist and fresh, or dry?"))
```

---

## What to leave out

Some things do not belong in a home compost pile:

- meat, fish, bones, milk, cheese and oily food: they smell and bring rats and other animals;
- dog and cat droppings: they can carry germs;
- sick plants, and plants with ripe seeds, which can spread.

```sources
(source "University of Minnesota Extension, gardening guides: composting")
```

```check
(choice
  (ask "Which of these should you leave out of a home compost pile?")
  (right "Leftover chicken")
  (wrong "Apple cores"
    "Apple cores are fruit scraps: good greens for compost.")
  (wrong "Shredded newspaper"
    "Shredded paper is a good brown.")
  (hint "Which one would smell and bring animals?"))
```

---

## Building the pile

```warn
(warn "Gloves and clean hands" "Compost and soil have germs in them. Wear gloves when you work with compost, and wash your hands with soap afterwards.")
```

Lay the scraps in layers: browns, then greens, then browns again. Each time you add greens, cover them with browns.

Keep the pile as damp as a sponge that has been squeezed out. Add water if it is dry.

```figure
(gd-pile 70 210 140 '((b 26) (g 14) (b 26) (g 14) (b 26) (g 14) (b 22)))
(text 140 40 "a compost pile" 'body 'centre)
(caption "Layers of browns and greens")
```

```check
(choice
  (ask "You squeeze a handful of the pile. It is dry and dusty. What should you do?")
  (right "Add water")
  (wrong "Add more dry leaves"
    "Dry leaves would make it drier. The tiny living things need water: aim for a squeezed-out sponge.")
  (wrong "Nothing: compost should be dry"
    "The living things that make compost need water. A dry pile hardly rots at all.")
  (hint "Compost needs food, water, air and time. Which is missing?"))
```

---

## Turning

Turning the pile means mixing it with a garden fork, moving the outside to the middle. Turning lets air in, and the pile rots faster.

Compost is ready when it is dark and crumbly, smells like earth, and you can no longer tell what the scraps were. That can take from a few months to a year or more.

```sources
(source "University of Minnesota Extension, gardening guides: composting")
```

```check
(choice
  (ask "A pile smells bad and is slimy and wet. What can you do?")
  (right "Mix in browns and turn it to let air in")
  (wrong "Add more greens"
    "Greens are moist, so they make it wetter. Browns soak up water, and turning brings in air.")
  (wrong "Pour on more water"
    "It is already too wet. Water fills the gaps where air should be.")
  (hint "A slimy pile has too much water and too little air."))
```

---

## A worked example

```example
(example
  (problem "Your guide says 2 buckets of browns for each bucket of greens. You have 2 buckets of greens. How many buckets of browns do you need?")
  (step "Each bucket of greens needs 2 buckets of browns.")
  (step "You have 2 buckets of greens.")
  (step "2 times 2 is 4.")
  (answer "4 buckets of browns."))
```

---

## Now you finish one

```check
(number
  (ask "The same guide: 2 buckets of browns for each bucket of greens. You have 3 buckets of greens. How many buckets of browns do you need?")
  (answer 6) (from "2 * 3") (unit "buckets")
  (wrong-if 5 "That adds 2 and 3. Each bucket of greens needs 2 buckets of browns: 3 times 2.")
  (wrong-if 3 "That is the same as the greens. The guide says twice as many browns.")
  (hint "Each bucket of greens needs 2 of browns.")
  (hint "3 groups of 2."))
```

---

## Practice

```check
(choice
  (several)
  (ask "Which are greens? Choose all that are right.")
  (right "Carrot peels")
  (right "Fresh grass clippings")
  (right "Coffee grounds")
  (wrong "Straw"
    "Straw is dry and dead, so it is a brown.")
  (wrong "Cardboard"
    "Cardboard is dry, so it is a brown. Tear it into small pieces first.")
  (hint "Greens are fresh and moist."))
```

```check
(choice
  (ask "How can you tell compost is ready?")
  (right "It is dark and crumbly and smells like earth")
  (wrong "It is hot and you can still see the peels"
    "If you can still see the scraps, it is not done. Ready compost is dark and crumbly.")
  (wrong "It has been 1 week"
    "One week is far too short. Compost takes months.")
  (hint "Can you still tell what the scraps were?"))
```

A compost pile needs greens and browns in layers, kept damp and turned for air, until it is dark and crumbly.

# Lecture

## Tiny workers

A compost pile does not rot by magic. To decompose means to rot and break down, into smaller and smaller bits.

Tiny living things do this work. They are too small to see. Worms and bugs help them.

These tiny workers need four things: food, water, air and time. Your job is to give them all four.

```figure
(define st (if (= (said) 0) (floor (/ (modulo (seconds) 6) 2)) 2))
(if (= st 0) (gd-leaf 30 140 130 1 'plant))
(if (= st 1)
  (begin
    (gd-leaf 30 120 50 1 'plant)
    (gd-leaf 90 150 44 1 'plant)
    (gd-leaf 60 180 40 1 'plant)
    (gd-leaf 110 110 40 1 'plant)))
(if (= st 2)
  (for-range 0 24
    (lambda (k) (rect (+ 40 (* 18 (modulo k 6))) (+ 100 (* 18 (floor (/ k 6)))) 8 8 'earth))))
(if (>= (said) 1) (text 90 200 "tiny workers" 'small 'bold 'centre))
(if (>= (said) 2)
  (begin
    (text 230 70 "food" 'body)
    (text 230 100 "water" 'body)
    (text 230 130 "air" 'body)
    (text 230 160 "time" 'body)))
```

---

## Greens

The pile needs two kinds of scraps. They are called greens and browns.

Greens are fresh, moist scraps. Fruit and vegetable peels are greens. So are fresh grass clippings, coffee grounds, and plant trimmings.

Greens are not always green in color. A brown banana peel is still a green, because it is fresh and moist.

```figure
(still
  (text 90 50 "greens" 'body 'bold 'centre)
  (text 230 50 "browns" 'body 'bold 'centre)
  (line 160 40 160 200 'ink 1))
(if (>= (said) 1)
  (begin
    (text 90 84 "fresh, moist" 'small 'bold 'centre)
    (text 90 112 "peels" 'small 'centre)
    (text 90 134 "grass clippings" 'small 'centre)
    (text 90 156 "coffee grounds" 'small 'centre)))
(if (>= (said) 2) (text 90 196 "banana peel too" 'small 'bold 'centre))
```

---

## Browns

Browns are dry, dead scraps. Dry leaves, straw, small twigs, shredded paper and cardboard are browns.

Again, ignore the color. Ask: is it fresh and moist, or dry and dead? Dry autumn leaves are browns, even when they are red or yellow.

Many guides say to use more browns than greens.

```figure
(still
  (text 90 50 "greens" 'body 'bold 'centre)
  (text 230 50 "browns" 'body 'bold 'centre)
  (line 160 40 160 200 'ink 1)
  (text 90 84 "fresh, moist" 'small 'bold 'centre))
(text 230 84 "dry, dead" 'small 'bold 'centre)
(text 230 112 "dry leaves" 'small 'centre)
(text 230 134 "straw, twigs" 'small 'centre)
(text 230 156 "paper, cardboard" 'small 'centre)
(if (>= (said) 1) (text 90 134 "fresh or dry?" 'small 'centre))
(if (>= (said) 2)
  (begin
    (rect 60 186 40 14 'plant)
    (rect 190 176 80 24 'earth)
    (frame 190 176 80 24 'ink 1)
    (frame 60 186 40 14 'ink 1)))
```

---

## What to leave out

Some things do not belong in a home compost pile.

Leave out meat, fish, bones, milk, cheese and oily food. They smell, and they bring rats and other animals.

Leave out dog and cat droppings. They can carry germs.

And leave out sick plants, and plants with ripe seeds. The sickness or the seeds can spread to your garden.

```figure
(define (no y) (line 40 (- y 10) 52 y 'bad 2) (line 52 (- y 10) 40 y 'bad 2))
(still (text 160 46 "leave out" 'body 'bold 'centre))
(if (>= (said) 1)
  (begin (no 90) (text 64 90 "meat, fish, milk, oily food" 'small)))
(if (>= (said) 2)
  (begin (no 130) (text 64 130 "dog and cat droppings" 'small)))
(if (>= (said) 3)
  (begin (no 170) (text 64 170 "sick plants, ripe seeds" 'small)))
```

---

## Building the pile

First, put on gloves. Compost and soil have germs in them. When you finish, wash your hands with soap.

Now lay the scraps in layers. Start with browns, then greens, then browns again.

Each time you add greens, cover them with browns. That helps keep smells and flies down.

Layer by layer, the pile grows.

```figure
(if (= (said) 0) (gd-tag 70 100 "gloves on, then wash"))
(if (= (said) 1) (gd-pile 70 200 140 '((b 30) (g 18) (b 30))))
(if (= (said) 2) (gd-pile 70 200 140 '((b 30) (g 18) (b 30) (g 18) (b 30))))
(if (>= (said) 3) (gd-pile 70 200 140 '((b 24) (g 14) (b 24) (g 14) (b 24) (g 14) (b 24))))
(if (>= (said) 1) (text 140 40 "a compost pile" 'body 'centre))
```

---

## Damp like a sponge

The tiny workers need water. Keep the pile as damp as a sponge that has been squeezed out.

With your gloves on, squeeze a handful. Is it dry and dusty? Then add water. A dry pile hardly rots at all.

Is it slimy, wet, and smelly? Then it has too much water. The water fills the gaps where air should be. Mix in some browns to soak it up.

```figure
(define (sponge x role)
  (rect (- x 30) 100 60 40 role)
  (frame (- x 30) 100 60 40 'ink 1.5))
(sponge 160 'accent)
(text 160 170 "just right" 'small 'bold 'centre)
(if (>= (said) 1)
  (begin
    (sponge 60 'paper)
    (text 60 170 "dry: water" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (sponge 260 'cool)
    (ring 252 92 4 'ink 1)
    (ring 270 86 4 'ink 1)
    (text 260 170 "wet: browns" 'small 'centre)))
```

---

## Turning

Turning the pile means mixing it with a garden fork. You move the outside of the pile to the middle. Ask a grown-up to help with the fork.

Turning lets air in. With air, the tiny workers work faster. So the pile rots faster too.

That is also the fix for a slimy, smelly pile. Mix in browns, and turn it.

```figure
(still
  (poly '(60 190 110 110 210 110 260 190) 'earth)
  (line 40 190 280 190 'ink 2))
(define a (* 2 (seconds)))
(if (= (said) 0)
  (begin
    (arc 160 150 30 0 300 'ink 2)
    (circle (+ 160 (* 30 (cos a))) (- 150 (* 30 (sin a))) 5 'paper)
    (ring (+ 160 (* 30 (cos a))) (- 150 (* 30 (sin a))) 5 'ink 1.5)
    (text 160 80 "outside to middle" 'small 'centre)))
(if (>= (said) 1)
  (begin
    (for-range 0 3
      (lambda (i)
        (let ((y (+ 40 (modulo (+ (* 30 (seconds)) (* 20 i)) 60))))
          (arrow (+ 120 (* 40 i)) y (+ 120 (* 40 i)) (+ y 14) 'ink 1.5))))
    (text 290 60 "air in" 'small 'right)))
(if (>= (said) 2) (gd-tag 80 214 "slimy? browns, turn"))
```

---

## When is it ready?

Compost is ready when it is dark and crumbly, and smells like earth. You can no longer tell what the scraps were.

That takes time: from a few months to a year or more. One week is far too short.

```figure
(still
  (line 40 120 270 120 'ink 2)
  (text 40 146 "start" 'small 'centre)
  (text 270 146 "a year" 'small 'centre))
(poly '(200 100 230 70 260 70 290 100) 'ink)
(text 245 54 "dark, crumbly" 'small 'centre)
(if (>= (said) 1)
  (begin
    (circle 60 120 5 'bad)
    (text 60 180 "1 week: no" 'small 'centre)
    (gd-tag 150 196 "months")))
```

---

## Buckets, slowly

Here is an example. A guide says two buckets of browns for each bucket of greens. You have two buckets of greens. How many buckets of browns do you need?

Each bucket of greens needs two buckets of browns.

You have two buckets of greens. So that is two groups of two. Two times two is four. You need four buckets of browns.

```figure
(define (bucket x y role)
  (poly (list x y (+ x 30) y (+ x 26) (+ y 36) (+ x 4) (+ y 36)) role)
  (path (list x y (+ x 4) (+ y 36) (+ x 26) (+ y 36) (+ x 30) y) 'ink 1.5))
(still
  (bucket 50 70 'plant)
  (bucket 50 140 'plant)
  (text 65 56 "greens" 'small 'centre))
(if (>= (said) 1)
  (begin
    (bucket 150 70 'earth)
    (bucket 194 70 'earth)
    (text 194 56 "browns" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (bucket 150 140 'earth)
    (bucket 194 140 'earth)
    (text 160 210 "2 x 2 = 4" 'body 'bold 'centre)))
```

---

## In short

A compost pile is greens and browns in layers, with more browns than greens.

Keep it damp, like a squeezed-out sponge. Turn it for air. Then give it time.

Wear gloves, and wash your hands with soap afterwards.

Now try the questions.

```figure
(still (gd-pile 70 200 140 '((b 20) (g 14) (b 20) (g 14) (b 20))))
(text 140 40 "greens and browns" 'body 'centre)
(if (>= (said) 1) (text 140 66 "damp, turned, time" 'small 'centre))
(if (>= (said) 2) (text 140 92 "gloves, then wash" 'small 'bold 'centre))
```
