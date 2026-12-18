# Helpers

```lesson
(objective "Explain how ladybugs and bees help a garden, and how to keep them.")
(minutes 20)
(keywords "pollen" "pollination" "pollinator")
```

You can tell how some animals help your garden, and how to keep them around.

Some animals eat pests. Ladybugs, also called lady beetles, eat aphids. So do young ladybugs.

A young ladybug does not look like its parents. It is long and spiky, often dark with orange spots. Gardeners who do not know it sometimes squash it by mistake.

```sources
(source "University of Minnesota Extension, yard and garden insects: lady beetles")
```

```check
(choice
  (ask "You see ladybugs on a plant covered in aphids. What should you do?")
  (right "Leave them: they eat the aphids")
  (wrong "Remove them: they are pests too"
    "Ladybugs eat aphids. They are helpers, not pests.")
  (wrong "Spray the plant to kill everything"
    "A spray that kills the aphids can kill the ladybugs too, and they were doing the work for you.")
  (hint "What do ladybugs eat?"))
```

---

## More helpers

Spiders, ground beetles and many birds eat pests too. Toads eat slugs.

Sprays that kill pests often kill these helpers as well. Then pests can come back with no one to eat them.

```check
(choice
  (ask "Why can spraying to kill pests make things worse later?")
  (right "It can kill the helpers that eat pests")
  (wrong "It makes plants grow too fast"
    "The trouble is not growth. Sprays can kill helpers too, so pests come back with nothing to eat them.")
  (wrong "It never makes things worse"
    "It can. Killing the helpers leaves the garden open to the next wave of pests.")
  (hint "Who else lives on the plants?"))
```

---

## Bees and flowers

Flowers make **pollen**, a fine powder, often yellow. **Pollination** is when pollen gets from one flower part to another, or one flower to another. In most plants, fruit and seeds form only after pollination.

A squash plant has 2 kinds of flowers. One kind makes pollen. The other kind has a tiny squash at its base. Pollen must get from the first kind to the second.

```figure
(define (petals x y)
  (for-range 0 5 (lambda (i)
    (circle (+ x (list-ref '(0 19 12 -12 -19) i)) (+ y (list-ref '(-20 -6 16 16 -6) i)) 12 'accent)))
  (circle x y 10 'paper)
  (ring x y 10 'ink 1.5))
(petals 70 90)
(dot-array 64 84 3 3 6 'ink)
(text 70 140 "makes pollen" 'small 'centre)
(petals 250 90)
(gd-oval 250 132 20 9 'good)
(text 250 166 "tiny squash" 'small 'centre)
(arrow 96 70 222 70 'ink 1.5)
(text 160 60 "bee carries pollen" 'small 'centre)
(caption "The 2 kinds of squash flower")
```

```check
(choice
  (ask "A squash plant has a flower with a tiny squash at its base. No pollen reaches it. What happens?")
  (right "The tiny squash does not grow, and shrivels")
  (wrong "It grows into a big squash anyway"
    "Without pollination, the tiny squash does not grow. It shrivels and drops off.")
  (wrong "It turns into the other kind of flower"
    "Flowers do not change kind. Without pollen, the tiny squash shrivels.")
  (hint "What must happen for fruit to form?"))
```

---

## Pollinators

A **pollinator** is an animal that carries pollen from flower to flower. Bees are the best known. Butterflies, moths, flies and some beetles are pollinators too.

To keep pollinators in your garden, grow flowers that bloom at different times. Do not spray poisons on plants in flower.

```sources
(source "USDA Forest Service, pollinator pages")
```

```check
(choice
  (ask "What does a pollinator do?")
  (right "Carries pollen from flower to flower")
  (wrong "Eats aphids"
    "Eating aphids is what ladybugs do. A pollinator carries pollen between flowers.")
  (wrong "Makes the flowers"
    "Plants make their own flowers. Pollinators carry pollen between them.")
  (hint "The word has pollen in it."))
```

---

## A worked example

```example
(example
  (problem "Eli's squash plants flower a lot, but few squash grow. He sees very few bees. What could help?")
  (step "Squash needs pollinators to carry pollen between its 2 kinds of flower.")
  (step "Few bees means little pollination.")
  (step "Flowers nearby, and no sprays, bring more bees.")
  (answer "Grow more flowers nearby and avoid sprays, to bring bees."))
```

---

## Now you finish one

Eli's squash is under a row cover. It has started to flower.

```check
(choice
  (ask "Why might few squash grow?")
  (right "The cover keeps the pollinators out")
  (wrong "The cover gives too much light"
    "A row cover lets light through, but not too much. The problem is that bees cannot reach the flowers.")
  (wrong "Squash never grows under a cover"
    "Squash grows well under a cover until it flowers. Then bees must get in.")
  (hint "Who needs to reach the flowers?"))
```

---

## Practice

```check
(text
  (ask "Type the word for carrying pollen to a flower so fruit and seeds can form.")
  (accept "pollination") (accept "pollinate") (accept "pollinating") (accept "pollinated")
  (hint "It starts with pollen.")
  (hint "pollin..."))
```

```check
(choice
  (several)
  (ask "Which of these help a garden? Choose all that are right.")
  (right "Ladybugs")
  (right "Bees")
  (right "Spiders")
  (wrong "Aphids"
    "Aphids suck plant juice. They are pests, and ladybugs eat them.")
  (hint "Three of them eat pests or carry pollen."))
```

Ladybugs, spiders and birds eat pests, and pollinators such as bees carry pollen so fruit can form: keep them with flowers and no sprays.

# Lecture

## Garden helpers

Not every small animal in a garden is a pest. Some of them eat pests.

Ladybugs, also called lady beetles, eat aphids. Aphids are tiny insects that suck the juice out of plants.

Young ladybugs eat aphids too. So a plant with ladybugs on it is getting help.

```figure
(define (ladybug x y)
  (circle x y 16 'warm)
  (ring x y 16 'ink 1.5)
  (line x (- y 16) x (+ y 16) 'ink 1.5)
  (circle x (- y 18) 6 'ink)
  (dot (- x 7) (+ y 2) 'ink)
  (dot (+ x 7) (+ y 6) 'ink))
(still
  (gd-leaf 30 170 260 1 'plant))
(define n (if (>= (said) 1) (- 8 (clamp (floor (seconds)) 0 6)) 8))
(for-range 0 n
  (lambda (i)
    (let ((x (+ 150 (* 16 (modulo i 4)))) (y (+ 120 (* 14 (floor (/ i 4))))))
      (circle x y 4 'paper)
      (circle x y 3 'good))))
(if (>= (said) 1)
  (begin
    (ladybug 110 118)
    (text 60 54 "ladybug" 'small 'centre)
    (text 250 54 "aphids" 'small 'centre)))
(if (>= (said) 2) (text 160 214 "a helper" 'body 'bold 'centre))
```

---

## A young ladybug

A young ladybug does not look like its parents at all.

It is long and spiky. It is often dark, with orange spots.

Gardeners who do not know it sometimes squash it by mistake. Now you will know it when you see it.

```figure
(still
  (circle 80 110 22 'warm)
  (ring 80 110 22 'ink 1.5)
  (line 80 88 80 132 'ink 1.5)
  (circle 80 84 8 'ink)
  (text 80 170 "grown-up" 'small 'centre))
(if (>= (said) 1)
  (begin
    (for-range 0 6
      (lambda (i)
        (let ((x (+ 170 (* 18 i))))
          (circle x 110 9 'ink)
          (line x 100 (- x 4) 92 'ink 1.5)
          (line x 120 (- x 4) 128 'ink 1.5))))
    (circle 206 110 3 'accent)
    (circle 224 110 3 'accent)
    (text 215 170 "young: long, spiky" 'small 'centre)))
(if (>= (said) 2) (text 160 214 "do not squash it" 'body 'bold 'centre))
```

---

## More helpers

Ladybugs are not the only ones. Spiders, ground beetles and many birds eat pests too.

Toads eat slugs.

So a garden full of helpers has a team working for you, day and night.

```figure
(define (spider x y)
  (circle x y 8 'ink)
  (for-range 0 4
    (lambda (i)
      (line x y (- x 20) (+ y -12 (* 8 i)) 'ink 1)
      (line x y (+ x 20) (+ y -12 (* 8 i)) 'ink 1))))
(spider 70 100)
(text 70 140 "spiders" 'small 'centre)
(path '(150 96 162 104 174 96 186 104 198 96) 'ink 2)
(text 174 140 "birds" 'small 'centre)
(text 260 100 "beetles" 'small 'centre)
(if (>= (said) 1)
  (begin
    (gd-oval 160 190 22 12 'good)
    (path (cons 175.6 (cons 181.5 (gd-ov 160 190 22 12 gd-oct))) 'ink 1)
    (text 196 194 "toads: slugs" 'small)))
(if (>= (said) 2) (text 160 46 "a team for you" 'body 'bold 'centre))
```

---

## When sprays backfire

Sprays that kill pests often kill these helpers as well.

Then the pests can come back, and there is no one left to eat them.

That is why gardeners who want helpers are careful with sprays.

```figure
(define (bars x p h)
  (rect x (- 180 p) 20 p 'bad)
  (frame x (- 180 p) 20 p 'ink 1)
  (rect (+ x 22) (- 180 h) 20 h 'good)
  (frame (+ x 22) (- 180 h) 20 h 'ink 1))
(still
  (line 30 180 290 180 'ink 1.5)
  (text 60 50 "pests" 'small)
  (rect 40 40 12 12 'bad)
  (text 180 50 "helpers" 'small)
  (rect 160 40 12 12 'good))
(bars 50 60 50)
(text 71 200 "before" 'small 'centre)
(bars 140 10 5)
(text 161 200 "sprayed" 'small 'centre)
(if (>= (said) 1) (begin (bars 230 100 5) (text 251 200 "later" 'small 'centre)))
```

---

## Pollen

Now for a different kind of helper. Flowers make pollen. It is a fine powder, often yellow.

Pollination is when pollen gets from one part of a flower to another, or from one flower to another.

In most plants, fruit and seeds form only after pollination. No pollination, no fruit.

```figure
(define (petals x y)
  (for-range 0 5 (lambda (i)
    (circle (+ x (list-ref '(0 19 12 -12 -19) i)) (+ y (list-ref '(-20 -6 16 16 -6) i)) 12 'accent)))
  (circle x y 10 'paper)
  (ring x y 10 'ink 1.5))
(still (petals 100 110))
(dot-array 94 104 3 3 6 'ink)
(text 100 170 "pollen" 'small 'centre)
(if (>= (said) 1)
  (begin
    (petals 230 110)
    (let ((f (modulo (/ (seconds) 3) 1)))
      (dot (lerp 112 218 f) (- 100 (* 30 (sin (* pi f)))) 'ink))))
(if (>= (said) 2) (text 160 214 "then fruit and seeds" 'small 'bold 'centre))
```

---

## Squash flowers

Remember the squash. It has two kinds of flowers. One kind makes pollen.

The other kind has a tiny squash at its base.

Pollen must get from the first kind to the second. A bee carries it as it visits both.

With no pollen, the tiny squash does not grow. It shrivels and drops off.

```figure
(define (petals x y)
  (for-range 0 5 (lambda (i)
    (circle (+ x (list-ref '(0 19 12 -12 -19) i)) (+ y (list-ref '(-20 -6 16 16 -6) i)) 12 'accent)))
  (circle x y 10 'paper)
  (ring x y 10 'ink 1.5))
(still
  (petals 70 100)
  (dot-array 64 94 3 3 6 'ink)
  (text 70 150 "makes pollen" 'small 'centre))
(if (>= (said) 1)
  (begin
    (petals 250 100)
    (gd-oval 250 142 20 9 (if (>= (said) 3) 'grey 'good))
    (text 250 176 (if (>= (said) 3) "shrivels" "tiny squash") 'small 'centre)))
(if (= (said) 2)
  (let ((x (lerp 96 222 (modulo (/ (seconds) 3) 1))))
    (arrow 96 64 222 64 'ink 1.5)
    (gd-oval x 80 7 5 'paper)
    (gd-oval x 80 6 4 'ink)
    (text 160 50 "a bee carries it" 'small 'centre)))
```

---

## Pollinators

A pollinator is an animal that carries pollen from flower to flower.

Bees are the best known. Butterflies, moths, flies and some beetles are pollinators too.

To keep pollinators in your garden, grow flowers that bloom at different times. Then there is food for them all season.

And do not spray poisons on plants in flower.

```figure
(define (fl x y) (line x 190 x y 'ink 1.5) (circle x (- y 4) 8 'accent) (ring x (- y 4) 8 'ink 1))
(still
  (gd-ground 0 190 320 30)
  (text 160 50 "pollinators" 'body 'bold 'centre))
(if (>= (said) 1) (text 160 80 "bees, butterflies, moths, flies" 'small 'centre))
(if (>= (said) 2)
  (begin
    (fl 60 150) (fl 120 130) (fl 180 150) (fl 240 130)
    (gd-tag 40 214 "spring to fall")))
(if (>= (said) 3) (gd-tag 180 214 "no sprays"))
```

---

## Eli's squash, slowly

Here is an example. Eli's squash plants flower a lot, but few squash grow. He sees very few bees. What could help?

Squash needs pollinators to carry pollen between its two kinds of flower.

Few bees means little pollination.

More flowers nearby, and no sprays, bring more bees. So that is what Eli can do.

```figure
(define (fl x y) (line x 190 x y 'ink 1.5) (circle x (- y 4) 8 'accent) (ring x (- y 4) 8 'ink 1))
(still
  (gd-ground 0 190 320 30)
  (path '(40 186 120 180 200 184 280 180) 'ink 2)
  (gd-leaf 80 182 36 -1 'plant)
  (gd-leaf 240 182 36 1 'plant))
(circle 120 160 9 'accent) (ring 120 160 9 'ink 1)
(circle 200 164 9 'accent) (ring 200 164 9 'ink 1)
(if (= (said) 2) (text 160 60 "few bees" 'small 'bold 'centre))
(if (>= (said) 3)
  (begin
    (fl 40 120) (fl 280 120)
    (let ((x (+ 160 (* 60 (sin (* 1.5 (seconds)))))))
      (gd-oval x 110 7 5 'paper)
      (gd-oval x 110 6 4 'ink))
    (text 160 60 "flowers, no sprays" 'small 'bold 'centre)))
```

---

## In short

Ladybugs, spiders, beetles, birds and toads eat pests. Leave them be. Sprays can kill them too.

Pollinators, like bees, carry pollen so that fruit can form.

Keep them all with flowers through the season, and no sprays on plants in flower.

Now try the questions.

```figure
(text 160 60 "helpers eat pests" 'body 'centre)
(if (>= (said) 1) (text 160 100 "pollinators: fruit" 'body 'centre))
(if (>= (said) 2) (text 160 140 "flowers, no sprays" 'body 'bold 'centre))
```
