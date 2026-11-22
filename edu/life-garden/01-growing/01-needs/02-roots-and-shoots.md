# Roots and shoots

```lesson
(objective "Say what roots, stems and leaves each do for the plant.")
(minutes 20)
(keywords "shoot (of a plant)" "root hair")
```

You can say what each part of a plant does.

A plant has 2 halves. The roots grow down into the soil. The **shoot** is all of the plant above them: the stem, the leaves and any flowers.

```figure
(gd-ground 0 140 320 70)
(gd-sprout 150 140 4 4)
(line 196 72 206 72 'ink 1)
(line 206 72 206 136 'ink 1)
(text 214 110 "shoot" 'body 'bold)
(gd-ln 196 146 206 146 1)
(gd-ln 206 146 206 176 1)
(gd-tag 214 166 "roots")
(caption "Shoot above, roots below.")
```

```check
(choice
  (ask "Which parts belong to the shoot?")
  (right "The stem, the leaves and the flowers")
  (wrong "The roots"
    "The roots are the other half of the plant, under the soil. The shoot is everything above them.")
  (wrong "Only the flowers"
    "Flowers are part of the shoot, but so are the stem and the leaves. The shoot is the whole part above the roots.")
  (hint "The shoot is the half that grows up, toward the light."))
```

---

## Roots

Roots hold the plant in the ground. They also take in water and nutrients.

Near the tip of each root are many tiny hairs. Each **root hair** is thinner than a hair on your head. Root hairs take in most of the water.

They break easily. So when you move a plant, keep soil around its roots.

```sources
(source "University of Minnesota Extension, gardening guides")
```

```check
(choice
  (ask "Why should you keep soil around the roots when you move a plant?")
  (right "So the tiny root hairs are not torn off")
  (wrong "So the plant can eat the soil"
    "Plants make their own food in their leaves. The soil protects the delicate root hairs, which take in water.")
  (wrong "It does not matter: roots are tough"
    "Thick roots can be tough, but root hairs are tiny and tear easily. Without them, the plant cannot take in much water.")
  (hint "Which part of the root takes in most of the water?"))
```

---

## Stems

The stem holds the leaves up to the light.

Inside it are thin tubes, like straws. Some carry water and nutrients up from the roots. Others carry sugar from the leaves to the rest of the plant.

```check
(choice
  (ask "Water goes into the roots. How does it reach the leaves?")
  (right "Up through tubes in the stem")
  (wrong "The leaves take it from the soil"
    "Leaves are up in the air, far from the soil. Water comes up through the stem's tubes.")
  (wrong "It falls on them as rain"
    "Leaves may get wet in rain, but they take in little water that way. Most comes from the roots, up the stem.")
  (hint "The stem joins the roots to the leaves."))
```

---

## Leaves

Leaves make the plant's food by photosynthesis. Most are flat and wide, so they catch a lot of light.

A plant with most of its leaves eaten makes much less food. It grows slowly.

```check
(choice
  (ask "Why are most leaves flat and wide?")
  (right "To catch as much light as they can")
  (wrong "To hold water like a cup"
    "Leaves do not store rain. Their flat shape spreads them out to catch light for making food.")
  (wrong "To keep the roots warm"
    "Leaves are far from the roots. Their wide shape is for catching light.")
  (hint "What do leaves need to make food?"))
```

---

## A worked example

We eat different parts of different plants.

```example
(example
  (problem "Which part of the plant is a carrot?")
  (step "A carrot grows down into the soil.")
  (step "It is long and points down, and thin roots grow from its sides.")
  (step "So the carrot is a root. It stores food for the plant.")
  (answer "A carrot is a root."))
```

---

## Now you finish one

When you eat lettuce, you eat the big green parts that grow up from the middle of the plant.

```check
(choice
  (ask "Which part of the plant is the lettuce you eat?")
  (right "Leaves")
  (wrong "Roots"
    "Lettuce roots stay in the soil, and you do not eat them. The green parts you eat are leaves.")
  (wrong "Flowers"
    "Lettuce only flowers when it gets old, and then it tastes bitter. The parts you eat are leaves.")
  (hint "The big flat green parts catch light. What are they?"))
```

---

## Practice

```check
(text
  (ask "Type the name for the tiny hairs near a root's tip that take in water.")
  (accept "root hair") (accept "root hairs") (accept "root-hairs") (accept "root-hair")
  (hint "They are on the roots, and they are very thin.")
  (hint "root h..."))
```

```check
(choice
  (ask "A rabbit eats every leaf off a young bean plant. Why does the plant struggle?")
  (right "It has nothing left to make food with")
  (wrong "It can no longer take in water"
    "The roots still take in water. But with no leaves, the plant cannot make food from light.")
  (wrong "Its shoot can no longer grow down"
    "Shoots grow up, not down. The trouble is that the leaves, which make the food, are gone.")
  (hint "What do leaves do?"))
```

---

```check
(choice
  (ask "A plant stands in strong wind and does not blow over. Which part holds it in place?")
  (right "The roots")
  (wrong "The leaves"
    "Leaves catch the wind; they do not hold the plant down. The roots grip the soil.")
  (wrong "The flowers"
    "Flowers make seeds. The roots anchor the plant in the ground.")
  (hint "Which part grips the soil?"))
```

Roots hold the plant and take in water, the stem carries it up, and the leaves make the food.
