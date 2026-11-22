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
