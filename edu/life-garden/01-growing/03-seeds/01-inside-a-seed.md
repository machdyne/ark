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

# Lecture

## A plant in a box

A seed does not look like much. But it is alive.

Think of a seed as a tiny plant in a box, with a packed lunch.

Everything a new plant needs to get started is packed inside.

```figure
(gd-oval 160 110 84 58 'ink)
(gd-oval 160 110 78 52 (if (>= (said) 1) 'paper 'earth))
(if (>= (said) 1)
  (begin
    (line 120 130 120 96 'ink 2)
    (gd-leaf 120 98 16 -1 'plant)
    (gd-leaf 120 98 16 1 'plant)
    (gd-oval 196 112 30 28 'cool)
    (text 110 196 "tiny plant" 'small 'centre)
    (text 210 196 "packed lunch" 'small 'centre)))
(if (>= (said) 2) (text 160 36 "all packed inside" 'small 'bold 'centre))
```

---

## Three parts

A seed has three parts. On the outside is the seed coat. It is a tough
skin that keeps the inside safe and dry.

Inside is the embryo. That is the tiny young plant. It already has a
tiny root and a tiny shoot.

The rest is stored food. It feeds the embryo until its first leaves can
make food for it.

```figure
(gd-oval 150 120 100 66 'ink)
(gd-oval 150 120 94 60 'paper)
(if (>= (said) 1)
  (begin
    (gd-oval 150 120 88 54 'cool)
    (gd-oval 108 104 18 12 'paper)
    (gd-oval 108 104 14 8 'ink)
    (line 100 112 70 196 'ink 1)
    (gd-tag 30 210 "tiny root and shoot")))
(text 24 44 "seed coat" 'small)
(line 44 50 64 92 'ink 1)
(if (>= (said) 2)
  (begin
    (line 210 198 190 150 'ink 1)
    (gd-tag 200 210 "stored food")))
```

---

## Look inside a bean

You can see these parts yourself. Soak a dry bean in water overnight.

Next morning, peel off its skin. That skin is the seed coat.

Then gently split the bean in two. The two big halves are full of
stored food.

On one half, near the edge, is the tiny root and shoot. You may even
see the shape of tiny leaves.

```figure
(if (= (said) 0)
  (begin
    (rect 112 80 96 108 'cool)
    (frame 110 50 100 140 'ink 2)
    (gd-oval 160 160 30 20 'earth)
    (text 160 214 "overnight in water" 'small 'centre)))
(if (= (said) 1)
  (begin
    (gd-oval 150 120 70 46 'cool)
    (path '(232 80 250 100 256 130 246 158) 'ink 3)
    (text 250 62 "seed coat" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (gd-oval 96 120 56 38 'cool)
    (gd-oval 224 120 56 38 'cool)
    (text 160 50 "stored food" 'small 'centre)))
(if (>= (said) 3)
  (begin
    (gd-oval 188 112 14 8 'ink)
    (line 188 120 176 198 'ink 1)
    (text 160 212 "tiny root and shoot" 'small 'centre)))
```

---

## Resting

A dry seed rests. It is alive, but it is waiting.

It can wait like this for months, or even years.

But it cannot wait forever. That is why seed packets give a date to use
them by.

```figure
(still
  (frame 100 40 120 160 'ink 2)
  (text 160 80 "BEANS" 'body 'bold 'centre)
  (gd-oval 140 124 20 13 'earth)
  (gd-oval 182 132 20 13 'earth))
(if (>= (said) 1) (text 160 216 "months, even years" 'small 'centre))
(if (>= (said) 2) (text 160 180 "use by ..." 'small 'centre))
```

---

## Waking up

To germinate is for a seed to start to grow. It needs three things.

First, water. The seed soaks it up through its coat, and it swells.

Second, warmth. Each kind of seed has temperatures it likes.

Third, air.

Now notice what is not on the list. Light is not: many seeds
germinate in the dark, under the soil. And food is not: the seed brings
its own. That is why seeds can sprout on a wet paper towel.

```figure
(define big (>= (said) 1))
(gd-oval 160 110 (if big 42 34) (if big 30 24) 'ink)
(gd-oval 160 110 (if big 38 30) (if big 26 20) 'earth)
(if (>= (said) 1) (text 30 60 "water" 'small))
(if (>= (said) 2) (text 290 60 "warmth" 'small 'right))
(if (>= (said) 3) (text 30 190 "air" 'small))
(if (>= (said) 4)
  (begin
    (text 290 172 "no light needed" 'small 'right)
    (text 290 190 "brings its own food" 'small 'right)))
```

---

## Root first

Now watch a bean in the soil. The soaked seed swells.

The root comes out first, and it grows down. Now the young plant can
take in water and hold on.

Then the shoot grows up, toward the light.

Up in the light, the first leaves open. From now on, the leaves make the
plant's food.

```figure
(still (gd-ground 0 120 320 95))
(define s (min 3 (said)))
(gd-sprout 160 120 24 s)
(text 24 44 (if (= s 0) "a soaked seed" (if (= s 1) "the root comes first" (if (= s 2) "the shoot grows up" "first leaves in the light"))) 'body)
```

---

## Too cold, too wet

Warmth matters a lot. If the soil is too cold, many seeds germinate
slowly, or not at all.

In cold, soggy soil, they may even rot.

That is why seed packets say when to plant. Some seeds like cool soil.
Others, like beans, wait for warm soil.

```figure
(still
  (gd-ground 20 120 130 80)
  (gd-ground 170 120 130 80)
  (text 85 56 "cold, wet" 'body 'bold 'centre)
  (text 235 56 "warm" 'body 'bold 'centre))
(gd-sprout 235 120 12 3)
(if (= (said) 0) (gd-seed 85 150 6 4))
(if (>= (said) 1)
  (begin
    (circle 50 140 4 'cool) (circle 120 146 4 'cool) (circle 70 176 4 'cool)
    (gd-oval 85 150 8 6 'grey)
    (text 85 214 "may rot" 'small 'centre)))
(if (>= (said) 2) (text 160 36 "the packet says when" 'small 'centre))
```

---

## A dry towel

Here is an example, slowly. Lin puts bean seeds on a dry paper towel in
a warm room. Nothing happens. Why not?

Check the three needs. Warmth: yes, the room is warm. Air: yes.

Water: no. The towel is dry.

So the seeds cannot wake up. With the towel kept damp, they could.

```figure
(still
  (rect 30 160 260 24 'grey)
  (frame 30 160 260 24 'ink 1)
  (gd-seed 100 154 10 7)
  (gd-seed 160 154 10 7)
  (gd-seed 220 154 10 7))
(if (>= (said) 1)
  (begin
    (text 40 56 "warmth: yes" 'small)
    (text 40 78 "air: yes" 'small)))
(if (>= (said) 2) (text 40 106 "water: no" 'body 'bold))
(if (>= (said) 3) (text 160 212 "keep the towel damp" 'small 'centre))
```

---

## In short

A seed has a seed coat outside. Inside are the embryo and its stored
food.

It germinates when it has water, warmth and air.

The root comes first. Then the shoot, and then the first leaves.

```figure
(still
  (gd-ground 170 160 130 50)
  (text 30 60 "coat, embryo, food" 'small))
(if (>= (said) 1) (text 30 100 "water, warmth, air" 'small))
(if (>= (said) 2) (text 30 140 "root, shoot, leaves" 'small))
(gd-sprout 235 160 12 (if (>= (said) 2) 3 0))
```
