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

# Lecture

## Two halves

A plant has two halves. One half grows down. The other half grows up.

The roots grow down into the soil. They are the half you do not usually see.

The shoot is everything above the roots. That means the stem, the leaves and any flowers.

Each part has its own job. Let's look at them one at a time.

```figure
(still
  (gd-ground 0 140 320 80)
  (gd-sprout 150 140 4 4))
(if (= (said) 0)
  (begin
    (arrow 80 130 80 76 'ink 1.5)
    (line 80 150 80 200 'paper 4)
    (arrow 80 150 80 200 'ink 1.5)))
(if (>= (said) 1)
  (begin
    (gd-ln 196 146 206 146 1)
    (gd-ln 206 146 206 176 1)
    (gd-tag 214 166 "roots")))
(if (>= (said) 2)
  (begin
    (line 196 64 206 64 'ink 1)
    (line 206 64 206 136 'ink 1)
    (text 214 104 "shoot" 'body 'bold)))
(if (>= (said) 3) (text 160 40 "each part has a job" 'small 'centre))
```

---

## Roots hold on

Roots have two jobs. The first job is to hold the plant in the ground.

Wind pushes on the shoot. But the roots grip the soil, so the plant stays up.

The second job is to take in water from the soil, and the nutrients that are in it.

```figure
(still
  (gd-ground 0 140 320 80)
  (gd-sprout 160 140 4 4))
(define t (seconds))
(if (>= (said) 1)
  (begin
    (for-range 0 3
      (lambda (i)
        (let ((x (+ 20 (modulo (+ (* 50 t) (* 30 i)) 80))) (y (+ 70 (* 20 i))))
          (arrow x y (+ x 22) y 'ink 1.5))))
    (text 30 54 "wind" 'small)
    (gd-tag 200 200 "roots grip")))
(if (>= (said) 2)
  (begin
    (for-range 0 3
      (lambda (i)
        (let ((y (- 176 (modulo (+ (* 25 t) (* 25 i)) 76))))
          (circle 160 y 4 'paper)
          (ring 160 y 4 'ink 1))))
    (gd-tag 40 200 "water in")))
```

---

## Root hairs

Look very closely at the tip of a root. It is covered in tiny hairs.

Each root hair is thinner than a hair on your head. The root hairs take in most of the water.

There are a great many of them. Together they touch lots of soil, so they can soak up lots of water.

But root hairs break easily. So when you move a plant, keep soil around its roots. Then the root hairs stay safe.

```figure
(still
  (poly '(148 30 172 30 166 176 154 176) 'earth)
  (path '(148 30 154 176 166 176 172 30) 'ink 1.5)
  (for-range 0 8
    (lambda (i)
      (let ((y (+ 96 (* 10 i))))
        (line 152 y 132 (- y 6) 'ink 1)
        (line 168 y 188 (- y 6) 'ink 1))))
  (text 160 200 "root tip" 'small 'centre)
  (arrow 222 112 194 118 'ink 1)
  (text 226 116 "root hairs" 'small))
(if (>= (said) 1)
  (begin
    (text 20 50 "thinner than" 'small)
    (text 20 66 "your hair" 'small)))
(if (>= (said) 2)
  (for-each (lambda (p) (dot (car p) (cadr p) 'ink))
    '((126 104) (196 98) (124 136) (194 140) (138 172) (184 170) (198 160))))
(if (>= (said) 3)
  (begin
    (text 200 50 "they break" 'small 'bold)
    (text 200 66 "easily" 'small 'bold)))
```

---

## Stems

The stem joins the roots to the leaves. It holds the leaves up to the light.

Inside the stem are thin tubes, like drinking straws.

Some tubes carry water and nutrients up from the roots.

Other tubes carry sugar from the leaves to the rest of the plant, even down to the roots.

```figure
(still
  (frame 110 40 100 160 'ink 2)
  (text 160 215 "inside a stem" 'small 'centre))
(define t (seconds))
(if (>= (said) 1)
  (begin
    (frame 128 40 22 160 'ink 1)
    (frame 170 40 22 160 'ink 1)))
(if (>= (said) 2)
  (begin
    (for-range 0 4
      (lambda (i)
        (let ((y (- 192 (modulo (+ (* 30 t) (* 38 i)) 148))))
          (ring 139 y 4 'ink 1))))
    (text 36 110 "water" 'small)
    (arrow 54 170 54 122 'ink 1.5)))
(if (>= (said) 3)
  (begin
    (for-range 0 4
      (lambda (i)
        (let ((y (+ 48 (modulo (+ (* 30 t) (* 38 i)) 148))))
          (circle 181 y 4 'warm))))
    (text 228 110 "sugar" 'small)
    (arrow 246 122 246 170 'ink 1.5)))
```

---

## Leaves

Leaves make the plant's food. They do it by photosynthesis, using light.

Most leaves are flat and wide. That way, they catch a lot of light.

So leaves matter a lot. If most of a plant's leaves are eaten, it makes much less food. Then it grows slowly.

```figure
(still (gd-leaf 40 170 240 1 'plant))
(text 160 212 "photosynthesis" 'body 'bold 'centre)
(if (>= (said) 1)
  (begin
    (circle 40 50 14 'accent)
    (ring 40 50 14 'ink 1.5)
    (arrow 58 62 110 110 'ink 1.5)
    (arrow 64 52 150 90 'ink 1.5)
    (text 300 50 "flat and wide" 'small 'right)))
(if (>= (said) 2)
  (begin
    (circle 130 126 18 'paper)
    (ring 130 126 18 'ink 1)
    (circle 214 112 14 'paper)
    (ring 214 112 14 'ink 1)
    (text 300 150 "less food" 'small 'right)))
```

---

## Working together

Now put the parts together. Water goes in at the root hairs.

It moves up the tubes in the stem, all the way to the leaves.

The leaves use light to make sugar. Then the sugar travels to the rest of the plant.

Every part needs the others. No roots, no water. No leaves, no food.

```figure
(still
  (gd-ground 0 150 320 70)
  (gd-sprout 160 150 4 4)
  (gd-tag 200 198 "root hairs"))
(define f (modulo (/ (seconds) 3) 1))
(if (>= (said) 1)
  (begin
    (circle 160 (lerp 184 100 f) 4 'paper)
    (ring 160 (lerp 184 100 f) 4 'ink 1)
    (text 20 64 "water up" 'small)))
(if (>= (said) 2)
  (begin
    (circle 280 44 12 'accent)
    (ring 280 44 12 'ink 1.5)
    (circle 160 (lerp 100 184 f) 4 'warm)
    (text 20 84 "sugar around" 'small)))
(if (>= (said) 3) (text 150 40 "every part helps" 'small 'bold 'centre))
```

---

## A carrot

We eat different parts of different plants. Which part is a carrot?

A carrot grows down into the soil. It is long, and it points down.

Thin roots grow from its sides. So the carrot is a root.

It stores food for the plant. That stored food is what you eat.

```figure
(still
  (gd-ground 0 90 320 130)
  (poly '(146 92 174 92 160 196) 'warm)
  (path '(146 92 160 196 174 92) 'paper 4)
  (path '(146 92 160 196 174 92) 'ink 1.5)
  (line 160 90 160 58 'ink 1.5)
  (gd-leaf 160 88 30 -1 'plant)
  (gd-leaf 160 88 30 1 'plant)
  (gd-leaf 160 62 22 -1 'plant)
  (gd-leaf 160 62 22 1 'plant))
(if (>= (said) 1)
  (begin
    (line 210 110 210 176 'paper 4)
    (arrow 210 110 210 176 'ink 1.5)
    (gd-tag 222 150 "long, down")))
(if (>= (said) 2)
  (begin
    (gd-ln 155 130 134 140 1)
    (gd-ln 164 150 186 160 1)
    (gd-ln 157 170 138 180 1)
    (gd-tag 40 150 "a root")))
(if (>= (said) 3) (gd-tag 40 196 "stores food"))
```

---

## Lettuce

Lettuce is different. The big green parts you eat grow up from the middle of the plant.

They are flat and wide, and they catch light. So when you eat lettuce, you eat leaves.

Next time you eat a meal, ask about each vegetable. Is it a root, a stem, or a leaf?

```figure
(still
  (gd-ground 0 160 320 60)
  (gd-leaf 160 160 64 -1 'plant)
  (gd-leaf 160 160 64 1 'plant)
  (gd-leaf 160 154 46 -1 'good)
  (gd-leaf 160 154 46 1 'good)
  (gd-leaf 160 148 30 -1 'plant)
  (gd-leaf 160 148 30 1 'plant))
(if (>= (said) 1)
  (begin
    (text 160 80 "leaves" 'body 'bold 'centre)
    (arrow 160 86 160 130 'ink 1.5)))
(if (>= (said) 2) (text 160 46 "root? stem? leaf?" 'small 'centre))
```

---

## In short

Roots hold the plant in the ground. They take in water, mostly through their root hairs.

The stem holds the leaves up. Its tubes carry water up and sugar around.

The leaves make the food.

Now try the questions. For each one, ask: what does this part do?

```figure
(still
  (gd-ground 0 150 320 70)
  (gd-sprout 110 150 4 4))
(gd-tag 180 196 "roots: water")
(if (>= (said) 1) (text 180 124 "stem: carries" 'small))
(if (>= (said) 2) (text 180 90 "leaves: food" 'small))
(if (>= (said) 3) (text 160 40 "what does it do?" 'small 'bold 'centre))
```
