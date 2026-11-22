# Inside a seed

```lesson
(objective "Name the parts of a seed and what a seed needs to germinate.")
(minutes 20)
(keywords "seed coat" "embryo (of a seed)" "germinate" "germination")
```

You can name the parts of a seed and what it needs to start growing.

A seed is a tiny plant in a box, with a packed lunch.

- The **seed coat** is the seed's tough outer skin. It keeps the inside safe and dry.
- Inside is the **embryo**: a tiny young plant. It has a tiny root and shoot.
- The embryo has stored food. The food feeds it until its first leaves can make food.

```figure
(gd-oval 150 120 100 66 'ink)
(gd-oval 150 120 94 60 'paper)
(gd-oval 150 120 88 54 'cool)
(gd-oval 108 104 18 12 'paper)
(gd-oval 108 104 14 8 'ink)
(line 26 60 54 80 'ink 1)
(text 10 52 "seed coat" 'small)
(line 92 104 60 150 'ink 1)
(gd-tag 14 200 "tiny root and shoot")
(line 60 150 50 188 'ink 1)
(gd-tag 200 210 "stored food")
(line 200 198 180 150 'ink 1)
(caption "A bean seed, cut open (drawn larger).")
```

```check
(choice
  (ask "What does the stored food in a seed do?")
  (right "It feeds the young plant until its leaves can make food")
  (wrong "It feeds the soil"
    "The food stays with the young plant. It is a packed lunch for the embryo, not for the soil.")
  (wrong "It is only there to make the seed heavy"
    "The stored food has a job: it feeds the embryo while it has no leaves yet.")
  (hint "Before it has leaves, how can the young plant get food?"))
```

---

## Try it

Soak a dry bean in water overnight. Then peel off its skin and gently split it in 2.

The 2 big halves are full of stored food. On one half, near the edge, is the tiny root and shoot. You may see the tiny shape of leaves on it.

```check
(choice
  (ask "You peel the skin off a soaked bean. Which part did you peel off?")
  (right "The seed coat")
  (wrong "The embryo"
    "The embryo is the young plant inside. The skin you peel off is the seed coat that protects it.")
  (wrong "The stored food"
    "The stored food is in the 2 big halves inside. The thin skin outside is the seed coat.")
  (hint "Which part is the tough outer skin?"))
```

---

## Waking up

A dry seed rests. It can wait months or years. Seed packets give a date to use them by.

To **germinate** is for a seed to start to grow. **Germination** needs 3 things:

- water, soaked up through the seed coat;
- warmth: each kind of seed has temperatures it likes;
- air.

Many seeds germinate in the dark, under the soil.

```sources
(source "University of Minnesota Extension, vegetable gardening guides: starting seeds indoors")
```

```check
(choice
  (several)
  (ask "What does a seed need to germinate? Choose all that are right.")
  (right "Water")
  (right "Warmth")
  (right "Air")
  (wrong "Nutrients from the soil"
    "A seed carries its own stored food. That is why seeds can sprout on a wet paper towel.")
  (hint "There are 3. A seed brings its own food."))
```

---

## Root first

Move the slider to watch a bean germinate.

```figure
(define s (slider 'stage 0 3 0 "Stage" 1))
(gd-ground 0 120 320 95)
(gd-sprout 160 120 24 s)
(text 20 30 (if (= s 0) "a soaked seed" (if (= s 1) "the root comes out first" (if (= s 2) "the shoot grows up" "first leaves in the light"))) 'body)
(caption "A bean seed in the soil.")
```

The root comes out first and grows down. Then the shoot grows up toward the light.

```check
(choice
  (ask "Which part comes out of the seed first?")
  (right "The root")
  (wrong "The leaves"
    "Leaves come later, once the shoot reaches the light. The root comes out first.")
  (wrong "A flower"
    "Flowers come much later, on a grown plant. The root comes out first.")
  (hint "Move the slider to stage 1."))
```

---

## Too cold, too wet

If the soil is too cold, many seeds germinate slowly or not at all. In cold, soggy soil they may rot.

That is why seed packets say when to plant. Some seeds like cool soil. Others wait for warm soil.

```check
(choice
  (ask "Beans were planted in cold, wet soil. After 3 weeks, nothing has come up. Why?")
  (right "The soil was too cold, so they did not germinate and may have rotted")
  (wrong "They needed more light under the soil"
    "Many seeds germinate in the dark. The trouble here is cold, wet soil.")
  (wrong "Bean seeds cannot grow in soil"
    "Beans grow well in soil once it is warm. The cold was the problem.")
  (hint "Germination needs water, air and the right warmth."))
```

---

## A worked example

```example
(example
  (problem "Lin puts bean seeds on a dry paper towel in a warm room. Nothing happens. Why?")
  (step "Germination needs water, warmth and air.")
  (step "The room is warm, and there is air.")
  (step "The towel is dry, so the seeds get no water.")
  (answer "They have no water, so they do not germinate."))
```

---

## Now you finish one

Max puts seeds in a jar, fills it to the top with water and closes the lid. A week later, none have sprouted.

```check
(choice
  (ask "What were the seeds missing?")
  (right "Air")
  (wrong "Water"
    "They had lots of water. Under water, with the lid on, they had no air.")
  (wrong "Light"
    "Many seeds sprout in the dark. These had water but no air.")
  (hint "Go through the 3 needs. The jar was full of water."))
```

---

## Practice

```check
(text
  (ask "Type the word for a seed starting to grow.")
  (accept "germinate") (accept "germination") (accept "germinating") (accept "sprout") (accept "sprouting")
  (hint "It starts with g.")
  (hint "germ..."))
```

```check
(choice
  (ask "What is the embryo of a seed?")
  (right "A tiny young plant inside the seed")
  (wrong "The seed's outer skin"
    "The outer skin is the seed coat. The embryo is the tiny plant it protects.")
  (wrong "The hard shell of a nut"
    "A shell, like the outer skin of a seed, only protects what is inside. The embryo is the young plant itself.")
  (hint "It has a tiny root and shoot."))
```

A seed holds a tiny embryo and its food inside a seed coat, and it germinates with water, warmth and air.
