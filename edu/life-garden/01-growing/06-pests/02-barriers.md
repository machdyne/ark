# Barriers

```lesson
(objective "Keep pests off with barriers, and know what gardeners say about companion planting.")
(minutes 20)
(keywords "row cover" "companion planting")
```

You can keep pests away from crops before they arrive.

A barrier is something pests cannot get through. It keeps them off the plants, with no poison.

A **row cover** is a very light, thin cloth laid over a row of plants. Light, air and rain get through it. Flying insects do not.

```figure
(define on (toggle 'cover "Row cover" #t))
(gd-ground 0 170 320 40)
(for-range 0 3 (lambda (i)
  (let ((x (+ 70 (* i 90))))
    (gd-ln x 170 x 150 2)
    (gd-leaf x 154 22 -1 'plant)
    (gd-leaf x 154 22 1 'plant))))
(if on (path '(20 170 40 120 90 96 160 90 230 96 280 120 300 170) 'ink 2))
(if on (gd-tag 120 82 "row cover"))
(define ix (if on 160 160))
(define iy (if on 56 140))
(circle ix iy 5 'ink)
(line (- ix 7) (- iy 4) (- ix 2) (- iy 1) 'ink 1)
(line (+ ix 7) (- iy 4) (+ ix 2) (- iy 1) 'ink 1)
(text 180 (if on 50 128) (if on "kept out" "on the plants") 'small)
(caption (if on "Covered: insects stay out" "Bare: insects land on the plants"))
```

```sources
(source "University of Minnesota Extension, yard and garden insect guides")
```

```check
(choice
  (ask "Why can plants grow under a row cover?")
  (right "Light, air and rain get through the thin cloth")
  (wrong "They cannot: a row cover is only for winter"
    "Plants grow well under a light row cover. It lets light, air and rain through.")
  (wrong "The cover feeds them"
    "The cover does not feed plants. It is thin enough to let light, air and rain reach them.")
  (hint "What does the cloth let through?"))
```

---

## When to take it off

Hold the edges of a row cover down with soil, stones or boards, so insects cannot crawl under.

Squash needs insects to visit its flowers. So take the cover off when squash starts to flower.

```check
(choice
  (ask "Your squash plants under a row cover are starting to flower. What should you do?")
  (right "Take the cover off, so bees can reach the flowers")
  (wrong "Leave it on: the flowers need protection"
    "The cover keeps bees out too. Without their visits, few squash form.")
  (wrong "Cut the flowers off"
    "The squash grow from the flowers. Take the cover off instead.")
  (hint "What do squash flowers need?"))
```

---

## Other barriers

- A collar: a ring of cardboard around a seedling's stem, pushed into the soil. It stops caterpillars that cut seedlings off at the soil.
- Netting keeps birds off.
- A fence keeps out rabbits and other big animals.

```check
(choice
  (ask "Birds keep eating your ripe strawberries. Which barrier fits?")
  (right "Netting over the plants")
  (wrong "A cardboard collar"
    "A collar guards a stem at the soil. It cannot stop birds from above. Netting does.")
  (wrong "A strong jet of water"
    "Water knocks off aphids. For birds, a barrier of netting works.")
  (hint "Birds come from above."))
```

---

## Companion planting

**Companion planting** means growing some plants together because gardeners think they help each other. For example, many gardeners grow flowers, such as marigolds, among their vegetables.

Many gardeners find that this gives them fewer pests. It does not always work, and results differ from garden to garden. It is less sure than a barrier.

```check
(choice
  (ask "Which is the fairest thing to say about companion planting?")
  (right "Many gardeners find it helps, but it does not always work")
  (wrong "It always stops every pest"
    "No method stops every pest. Gardeners' results with companion planting differ from garden to garden.")
  (wrong "It is the same as a row cover"
    "A row cover is a barrier insects cannot pass. Companion planting is plants grown together, with less sure results.")
  (hint "Think of what gardeners find, and how sure that is."))
```

---

## A worked example

```example
(example
  (problem "Last year something cut your young cabbage plants off at the soil, overnight. What barrier could help this year?")
  (step "The plants were cut at the soil.")
  (step "Some caterpillars cut seedlings off right there.")
  (step "A cardboard collar around each stem blocks them.")
  (answer "Put a cardboard collar around each seedling's stem."))
```

---

## Now you finish one

Rabbits ate your bean plants down to the ground.

```check
(choice
  (ask "Which barrier fits?")
  (right "A fence around the garden")
  (wrong "A row cover"
    "A thin row cover keeps out insects, but a rabbit can push under or chew through it. A fence keeps rabbits out.")
  (wrong "Cardboard collars"
    "Collars guard stems from caterpillars in the soil. They will not stop a hungry rabbit.")
  (hint "Rabbits are big animals."))
```

---

## Practice

```check
(text
  (ask "Type the 2 words for a light cloth laid over plants to keep insects off.")
  (accept "row cover") (accept "row covers") (accept "rowcover")
  (hint "It covers a row.")
  (hint "row c..."))
```

```check
(choice
  (several)
  (ask "Which of these are barriers? Choose all that are right.")
  (right "A row cover")
  (right "A fence")
  (right "Netting")
  (wrong "Marigolds planted among the beans"
    "That is companion planting. A barrier is something a pest cannot get through.")
  (hint "A barrier is something pests cannot get through."))
```

Barriers such as row covers, collars, netting and fences keep pests off without poison; companion planting helps in some gardens, not all.
