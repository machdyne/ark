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

# Lecture

## Keep them out

A good way to deal with pests is to stop them before they reach your plants.

A barrier is something pests cannot get through. It keeps them off the plants, with no poison at all.

```figure
(define (bug x y)
  (circle x y 5 'ink)
  (line (- x 7) (- y 4) (- x 2) (- y 1) 'ink 1)
  (line (+ x 7) (- y 4) (+ x 2) (- y 1) 'ink 1))
(still
  (gd-ground 0 180 320 40)
  (gd-sprout 200 180 6 4))
(define f (modulo (/ (seconds) 2) 1))
(define bx (if (>= (said) 1) (- 140 (* 50 (abs (- (* 2 f) 1)))) (+ 60 (* 100 f))))
(bug bx 130)
(if (>= (said) 1)
  (begin
    (rect 146 70 8 110 'grey)
    (frame 146 70 8 110 'ink 1)
    (text 150 56 "a barrier" 'small 'bold 'centre)
    (gd-tag 116 214 "no poison")))
```

---

## A row cover

A row cover is a very light, thin cloth. You lay it over a row of plants.

Light, air and rain all get through it. So the plants keep growing underneath.

But flying insects do not get through. They stay outside.

```figure
(define t (seconds))
(still
  (gd-ground 0 170 320 50)
  (for-range 0 3 (lambda (i)
    (let ((x (+ 70 (* i 90))))
      (gd-ln x 170 x 150 2)
      (gd-leaf x 154 22 -1 'plant)
      (gd-leaf x 154 22 1 'plant))))
  (path '(20 170 40 120 90 96 160 90 230 96 280 120 300 170) 'ink 2)
  (gd-tag 120 214 "row cover"))
(if (>= (said) 1)
  (begin
    (for-range 0 3
      (lambda (i)
        (let ((y (+ 40 (modulo (+ (* 40 t) (* 30 i)) 110))))
          (line (+ 160 (* 40 i)) y (+ 156 (* 40 i)) (+ y 10) 'ink 1.5))))
    (text 24 54 "light, air, rain" 'small)))
(if (>= (said) 2)
  (let ((x (+ 160 (* 60 (sin (* 1.2 t))))))
    (circle x 70 5 'ink)
    (line (- x 7) 66 (- x 2) 69 'ink 1)
    (line (+ x 7) 66 (+ x 2) 69 'ink 1)
    (text 300 44 "kept out" 'small 'bold 'right)))
```

---

## Edges and flowers

Hold the edges of the cover down with soil, stones or boards. Then insects cannot crawl in underneath.

But remember: squash needs insects to visit its flowers.

So when squash starts to flower, take the cover off. Then the bees can reach the flowers.

```figure
(still (gd-ground 0 170 320 50))
(if (< (said) 2)
  (begin
    (path '(20 170 40 120 90 96 160 90 230 96 280 120 300 170) 'ink 2)
    (rect 10 160 20 10 'grey) (frame 10 160 20 10 'ink 1)
    (rect 290 160 20 10 'grey) (frame 290 160 20 10 'ink 1)
    (gd-tag 40 210 "edges held down")))
(gd-ln 160 170 160 140 2)
(gd-leaf 160 146 30 -1 'plant)
(gd-leaf 160 146 30 1 'plant)
(if (>= (said) 1)
  (begin
    (circle 186 140 9 'accent)
    (ring 186 140 9 'ink 1)
    (text 220 130 "flower" 'small)))
(if (>= (said) 2)
  (let ((x (+ 230 (* 30 (sin (* 2 (seconds)))))))
    (gd-oval x 100 7 5 'paper)
    (gd-oval x 100 6 4 'ink)
    (gd-tag 40 210 "cover off")))
```

---

## A collar

A collar is a ring of cardboard around a seedling's stem, pushed a little way into the soil.

Some caterpillars cut seedlings off, right at the soil. The collar blocks them.

```figure
(still
  (gd-ground 0 150 320 70)
  (gd-sprout 160 150 6 4)
  (rect 148 136 24 22 'paper)
  (frame 148 136 24 22 'ink 1.5))
(gd-tag 200 120 "collar")
(if (>= (said) 1)
  (let ((x (- 140 (* 60 (abs (- (* 2 (modulo (/ (seconds) 4) 1)) 1))))))
    (for-range 0 5 (lambda (i) (circle (- x (* 7 i)) 150 4 'good)))
    (text 70 120 "caterpillar" 'small 'centre)))
```

---

## Netting and fences

Netting over the plants keeps birds off. Birds come from above.

A fence around the garden keeps out rabbits and other big animals.

So match the barrier to the pest. Ask: where does it come from, and how big is it?

```figure
(still (gd-ground 0 170 320 50))
(path '(30 170 50 110 90 90 130 110 150 170) 'ink 1.5)
(for-range 0 4 (lambda (i) (line (+ 50 (* 20 i)) 100 (+ 50 (* 20 i)) 170 'ink 1)))
(line 40 130 140 130 'ink 1)
(text 90 74 "netting" 'small 'centre)
(if (>= (said) 1)
  (begin
    (for-range 0 4 (lambda (i) (rect (+ 190 (* 30 i)) 110 4 60 'ink)))
    (line 190 120 284 120 'ink 1.5)
    (line 190 150 284 150 'ink 1.5)
    (text 238 94 "a fence" 'small 'centre)))
(if (>= (said) 2) (text 160 40 "where from? how big?" 'small 'bold 'centre))
```

---

## Companion planting

Companion planting means growing some plants together, because gardeners think they help each other.

For example, many gardeners grow flowers, such as marigolds, among their vegetables.

Many gardeners find this gives them fewer pests.

But it does not always work. Results differ from garden to garden. It is less sure than a barrier.

```figure
(define (flower x) (line x 170 x 140 'ink 1.5) (circle x 136 8 'accent) (ring x 136 8 'ink 1))
(still
  (gd-ground 0 170 320 50)
  (for-each (lambda (x) (gd-sprout x 170 6 4)) '(60 160 260)))
(if (>= (said) 1)
  (begin
    (flower 110)
    (flower 210)
    (text 160 54 "marigolds" 'small 'centre)))
(if (>= (said) 3) (gd-tag 90 210 "less sure than a barrier"))
```

---

## Cut-off cabbages, slowly

Here is an example. Last year, something cut your young cabbage plants off at the soil, overnight. What barrier could help this year?

Look at the clue. The plants were cut right at the soil.

Some caterpillars cut seedlings off right there.

So put a cardboard collar around each seedling's stem. That blocks them.

```figure
(still (gd-ground 0 160 320 60))
(if (< (said) 3)
  (for-each (lambda (x) (gd-ln x 160 x 152 2)) '(80 160 240))
  (for-each (lambda (x)
    (gd-sprout x 160 6 4)
    (rect (- x 10) 146 20 22 'paper)
    (frame (- x 10) 146 20 22 'ink 1.5)) '(80 160 240)))
(if (= (said) 1) (text 160 110 "cut at the soil" 'small 'bold 'centre))
(if (= (said) 2) (text 160 110 "a caterpillar?" 'small 'bold 'centre))
(if (>= (said) 3) (gd-tag 100 210 "a collar each"))
```

---

## In short

A barrier keeps pests off, with no poison.

A row cover keeps out flying insects. Take it off when squash flowers.

A collar stops caterpillars at the stem. Netting stops birds, and a fence stops rabbits.

Companion planting helps in some gardens, but it is less sure. Now try the questions.

```figure
(text 160 50 "barriers: no poison" 'body 'bold 'centre)
(if (>= (said) 1) (text 160 90 "row cover: insects" 'small 'centre))
(if (>= (said) 2)
  (begin
    (text 160 116 "collar: caterpillars" 'small 'centre)
    (text 160 142 "netting: birds" 'small 'centre)
    (text 160 168 "fence: rabbits" 'small 'centre)))
(if (>= (said) 3) (text 160 206 "companions: less sure" 'small 'centre))
```
