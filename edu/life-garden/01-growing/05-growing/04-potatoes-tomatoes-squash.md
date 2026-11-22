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
