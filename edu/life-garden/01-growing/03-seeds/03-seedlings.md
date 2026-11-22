# Seedlings

```lesson
(objective "Tell seed leaves from true leaves and know when a seedling can be transplanted.")
(minutes 20)
(keywords "seedling" "seed leaf" "true leaf" "transplant")
```

You can tell when a young plant is ready to move.

A **seedling** is a young plant that has just grown from a seed. It is small and tender.

The first leaves a seedling opens are often round or plain. Each is a **seed leaf**. They were already in the seed, as part of the embryo. In a bean, they are the 2 big halves full of stored food.

```figure
(gd-ground 0 170 320 45)
(gd-sprout 160 170 10 4)
(line 128 120 70 98 'ink 1)
(text 16 92 "seed leaf" 'small)
(line 194 104 236 70 'ink 1)
(text 214 62 "true leaf" 'small)
(caption "Seed leaves below, true leaves above.")
```

```check
(choice
  (ask "A seedling has just come up. It has 2 small, round leaves. What are they?")
  (right "Seed leaves")
  (wrong "Its grown-up leaves"
    "The first leaves are seed leaves. They often look quite different from the leaves of the grown plant.")
  (wrong "Flowers"
    "Flowers come much later. The first leaves to open are seed leaves.")
  (hint "Which leaves were already inside the seed?"))
```

---

## True leaves

The next leaves grow from the tip of the shoot. Each is a **true leaf**. True leaves have the shape of the grown plant's leaves.

A tomato's seed leaves are long and plain. Its true leaves are jagged, like a grown tomato plant's leaves.

```check
(choice
  (ask "How can you tell a true leaf from a seed leaf?")
  (right "A true leaf has the shape of the grown plant's leaves")
  (wrong "A true leaf is always round"
    "Seed leaves are often the round ones. True leaves look like the grown plant's leaves, whatever shape that is.")
  (wrong "A true leaf comes first"
    "Seed leaves come first. True leaves open after them, from the tip of the shoot.")
  (hint "Which leaves look like the grown plant's leaves?"))
```

---

## Light for seedlings

Seedlings sown indoors need a lot of light. On a dim windowsill, they stretch toward the window. They grow tall, thin and floppy.

A strong seedling is short and sturdy, with a thick stem. Give seedlings the brightest light you can, and turn pots so they do not lean.

```sources
(source "University of Minnesota Extension, vegetable gardening guides: starting seeds indoors")
```

```check
(choice
  (ask "Your seedlings are very tall, thin and leaning toward the window. What do they need?")
  (right "More light")
  (wrong "More water"
    "Water will not make them sturdy. They are stretching to reach light, so they need more of it.")
  (wrong "Nothing: tall means healthy"
    "Tall and thin is not healthy for a seedling. It is stretching because it has too little light.")
  (hint "Why would a plant lean toward a window?"))
```

---

## Moving a seedling

To **transplant** is to dig up a plant and plant it somewhere else: from a tray into a bigger pot, or from a pot into the garden.

Many guides say a seedling can move to a bigger pot once it has its first true leaves. Lift it with the soil around its roots. Hold it by a leaf, not by the stem. A seedling can grow new leaves, but a crushed stem kills it.

```sources
(source "University of Minnesota Extension, vegetable gardening guides: starting seeds indoors")
```

```check
(choice
  (ask "How should you hold a seedling when you transplant it?")
  (right "By a leaf, with soil around its roots")
  (wrong "By the stem, because it is strongest"
    "A seedling's stem is soft. If it is crushed, the seedling dies. A seedling can lose a leaf and grow new ones.")
  (wrong "By the roots, shaking off the soil"
    "Shaking off soil tears the tiny root hairs. Keep the soil around the roots.")
  (hint "Which part can the seedling replace if it is hurt?"))
```

---

## A worked example

```example
(example
  (problem "A tray of tomato seedlings has seed leaves only. Should you transplant them into bigger pots yet?")
  (step "Many guides say to wait for the first true leaves.")
  (step "These seedlings have seed leaves only.")
  (step "So it is too early: wait for true leaves.")
  (answer "Not yet. Wait until the first true leaves open."))
```

---

## Now you finish one

A week later, each tomato seedling has 2 seed leaves and 2 jagged true leaves.

```check
(choice
  (ask "Can they move to bigger pots now?")
  (right "Yes: they have their first true leaves")
  (wrong "No: they must flower first"
    "Plants are moved long before they flower. True leaves are the sign that a seedling can move to a bigger pot.")
  (wrong "No: the seed leaves must fall off first"
    "The seed leaves do not need to fall off. The first true leaves are the sign.")
  (hint "What sign were you waiting for?"))
```

---

## Practice

```check
(text
  (ask "Type the word for a young plant that has just grown from a seed.")
  (accept "seedling") (accept "seedlings")
  (hint "It starts with seed.")
  (hint "seed..."))
```

```check
(text
  (ask "Type the word for moving a plant from one place to plant it in another.")
  (accept "transplant") (accept "transplanting") (accept "transplanted")
  (hint "It starts with trans, which means across.")
  (hint "trans..."))
```

```check
(choice
  (ask "Which seedling is the strongest?")
  (right "Short and sturdy, with a thick stem")
  (wrong "Very tall and thin"
    "Tall and thin usually means it stretched for light. Short and sturdy is stronger.")
  (wrong "Pale and floppy"
    "Pale and floppy means too little light. A strong seedling is sturdy and green.")
  (hint "Think of a seedling that got plenty of light."))
```

Seed leaves come first and true leaves next; a seedling with true leaves can be transplanted, held by a leaf.
