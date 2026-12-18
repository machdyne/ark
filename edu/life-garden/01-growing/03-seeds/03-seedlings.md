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

# Lecture

## A seedling

A seedling is a young plant that has just grown from a seed. It is small and tender.

Watch one come up. First a root goes down. Then a shoot pushes up, and the first leaves open.

Those first leaves are called seed leaves. They are often round or plain.

```figure
(still (gd-ground 0 170 320 50))
(define st (if (= (said) 0) 0 (if (= (said) 1) (modulo (floor (/ (seconds) 1.2)) 4) 3)))
(gd-sprout 160 170 10 st)
(if (= (said) 0) (text 160 60 "small and tender" 'small 'centre))
(if (>= (said) 2)
  (begin
    (line 136 124 90 98 'ink 1)
    (text 90 90 "seed leaf" 'small 'right)))
```

---

## Inside the seed

The seed leaves were already inside the seed. They were part of the tiny plant waiting in there.

In a bean, the seed leaves are the two big halves. Split a soaked bean open, and you can see them.

They are full of stored food. That food feeds the seedling until its leaves can make food from light.

```figure
(gd-oval 120 120 60 40 (if (>= (said) 1) 'earth 'paper))
(path (cons 162.6 (cons 91.6 (gd-ov 120 120 60 40 gd-oct))) 'ink 2)
(gd-ln 120 80 120 160 1.5)
(gd-ln 118 104 106 96 2)
(if (= (said) 0) (text 160 60 "a tiny plant" 'small))
(if (>= (said) 1) (text 120 190 "two halves" 'small 'centre))
(if (>= (said) 2) (text 250 120 "stored food" 'small 'bold 'centre))
```

---

## True leaves

Next, more leaves grow from the tip of the shoot. Each one is a true leaf.

True leaves have the shape of the grown plant's leaves.

A tomato shows this well. Its seed leaves are long and plain. Its true leaves are jagged, like the leaves of a big tomato plant.

```figure
(still
  (gd-ground 0 170 320 50)
  (gd-sprout 110 170 10 4)
  (line 88 128 60 106 'ink 1)
  (text 20 100 "seed leaf" 'small))
(text 160 62 "true leaf" 'small)
(line 158 66 140 90 'ink 1)
(if (>= (said) 2)
  (begin
    (path '(210 140 230 120 240 126 250 108 262 116 272 98 284 104 292 90) 'ink 2)
    (path '(210 140 236 146 248 136 262 140 272 124 286 124 292 90) 'ink 2)
    (text 252 80 "jagged" 'small 'centre)))
```

---

## Light for seedlings

Seedlings sown indoors need a lot of light.

On a dim windowsill, they stretch toward the window. They grow tall, thin and floppy.

A strong seedling is short and sturdy, with a thick stem.

So give seedlings the brightest light you can. And turn the pots now and then, so they do not lean.

```figure
(define (pot x) (poly (list (- x 22) 170 (+ x 22) 170 (+ x 16) 200 (- x 16) 200) 'earth) (frame (- x 22) 166 44 4 'ink 1))
(still
  (frame 24 40 30 80 'ink 2)
  (line 39 40 39 120 'ink 1)
  (text 40 140 "window" 'small 'centre))
(if (>= (said) 1)
  (begin
    (pot 110)
    (path '(110 168 106 120 96 80 80 60) 'ink 1)
    (gd-leaf 80 60 12 -1 'grey)
    (gd-leaf 80 60 12 1 'grey)
    (text 110 214 "tall, thin" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (pot 230)
    (line 230 168 230 128 'ink 4)
    (gd-leaf 230 132 26 -1 'plant)
    (gd-leaf 230 132 26 1 'plant)
    (text 230 214 "short, sturdy" 'small 'centre)))
(if (>= (said) 3) (text 170 40 "brightest light, turn pots" 'small 'bold 'centre))
```

---

## Moving a seedling

To transplant means to dig up a plant and plant it somewhere else.

You might move a seedling from a tray into a bigger pot. Later, you might move it from the pot into the garden.

When is it ready for a bigger pot? Many guides say: once it has its first true leaves.

```figure
(still
  (frame 50 140 40 40 'ink 1.5)
  (rect 52 150 36 28 'earth)
  (poly '(190 120 270 120 258 200 202 200) 'earth)
  (frame 186 114 88 6 'ink 1))
(gd-sprout 70 150 4 (if (>= (said) 2) 4 3))
(if (>= (said) 1) (arrow 104 160 176 160 'ink 2))
(if (>= (said) 2) (text 230 60 "true leaves: ready" 'small 'bold 'centre))
```

---

## Hold it by a leaf

Lift the seedling with the soil still around its roots. That keeps the tiny root hairs safe.

Hold it gently by a leaf. Do not hold it by the stem.

Why? A seedling can grow a new leaf. But if its stem is crushed, it dies.

```figure
(still
  (gd-oval 160 180 30 18 'earth)
  (line 160 168 160 100 'ink 2)
  (gd-leaf 160 104 30 -1 'plant)
  (gd-leaf 160 104 30 1 'plant))
(text 160 214 "soil on the roots" 'small 'centre)
(if (>= (said) 1)
  (begin
    (gd-oval 184 92 8 6 'paper)
    (path (cons 189.7 (cons 87.7 (gd-ov 184 92 8 6 gd-oct))) 'ink 1.5)
    (text 220 60 "by a leaf" 'small 'bold)))
(if (>= (said) 2)
  (begin
    (line 153 130 167 144 'bad 3)
    (line 167 130 153 144 'bad 3)
    (text 146 140 "not the stem" 'small 'right)))
```

---

## A tray, slowly

Here is an example. A tray of tomato seedlings has seed leaves only. Should you move them into bigger pots yet?

Many guides say to wait for the first true leaves. These seedlings have seed leaves only.

So it is too early. Not yet: wait until the first true leaves open.

```figure
(still
  (frame 40 150 240 40 'ink 2)
  (rect 42 152 236 36 'earth))
(for-each (lambda (x) (gd-sprout x 152 4 3)) '(90 160 230))
(if (>= (said) 1) (text 160 50 "true leaves yet?" 'small 'centre))
(if (>= (said) 2) (text 160 214 "not yet: wait" 'body 'bold 'centre))
```

---

## In short

Seed leaves come first. They were already in the seed, full of stored food.

True leaves come next, with the grown plant's shape.

Give seedlings bright light, so they grow short and sturdy.

Once true leaves open, a seedling can move to a bigger pot. Lift it with its soil, and hold it by a leaf.

```figure
(still (gd-ground 0 170 320 50))
(gd-sprout 160 170 10 (if (>= (said) 1) 4 3))
(text 70 110 "seed leaves" 'small 'centre)
(if (>= (said) 1) (text 250 80 "true leaves" 'small 'centre))
(if (>= (said) 2) (text 160 40 "bright light" 'small 'centre))
(if (>= (said) 3) (text 160 210 "hold by a leaf" 'small 'bold 'centre))
```
