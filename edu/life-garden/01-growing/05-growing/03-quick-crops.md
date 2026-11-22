# Beans, peas, lettuce and radishes

```lesson
(objective "Grow beans, peas, lettuce and radishes, and tell cool-season crops from warm-season crops.")
(minutes 25)
(keywords "cool-season crop" "warm-season crop")
```

You can grow 4 easy crops, each in its right season.

Crops are of 2 kinds, by the weather they like.

A **cool-season crop** grows best in the cool weather of spring and fall. Most can stand a light frost. Peas, lettuce and radishes are cool-season crops.

A **warm-season crop** needs warm soil and warm air. Frost kills it. Beans are a warm-season crop.

```sources
(source "University of Minnesota Extension, vegetable gardening guides")
```

```check
(choice
  (ask "Which of these is a cool-season crop?")
  (right "Peas")
  (wrong "Beans"
    "Beans are a warm-season crop: frost kills them, and their seeds rot in cold soil.")
  (wrong "Neither: all crops need summer heat"
    "Many crops grow best when it is cool. Peas, lettuce and radishes do well in spring and fall.")
  (hint "Which one can stand a light frost?"))
```

---

## Peas

Sow peas early in spring, as soon as the soil is dry enough to dig. They like it cool.

Give them a trellis to climb. Pick the pods often: the more you pick, the more the plants make. In hot weather they stop making pods.

```sources
(source "University of Minnesota Extension, vegetable gardening guides: growing peas")
```

```check
(choice
  (ask "When should you sow peas?")
  (right "Early in spring, while the weather is still cool")
  (wrong "In the hottest part of summer"
    "Peas are a cool-season crop. In hot weather they stop making pods.")
  (wrong "Only after the soil is hot"
    "That is for warm-season crops like beans. Peas go in early, while it is cool.")
  (hint "Peas are a cool-season crop."))
```

---

## Lettuce and radishes

Lettuce grows fast in cool weather. You can pick the outer leaves and let the middle keep growing. In hot weather, lettuce sends up a tall flower stalk and its leaves turn bitter.

Radishes are among the fastest crops. Many kinds are ready about 4 weeks after sowing. The packet gives the number of days.

Sow a little of each every 2 weeks in spring, for a steady supply.

```sources
(source "University of Minnesota Extension, vegetable gardening guides")
```

```check
(number
  (ask "A radish packet says 28 days to harvest. You sow on the 1st of the month. On which day of the month can you start picking?")
  (answer 29) (from "1 + 28")
  (wrong-if 28 "Count on from the 1st: day 1 plus 28 days is the 29th.")
  (hint "Start at 1 and add 28."))
```

---

## Beans

Sow beans after the last frost of spring, when the soil feels warm. In cold, wet soil, bean seeds often rot.

Bush beans need no support. Pole beans need poles or strings. Pick beans while the pods are young and tender.

```sources
(source "University of Minnesota Extension, vegetable gardening guides: growing beans")
```

```check
(choice
  (ask "Why wait until the soil is warm to sow beans?")
  (right "In cold, wet soil, bean seeds often rot")
  (wrong "Beans need darkness, and warm soil is darker"
    "Soil color is not the reason. Beans are a warm-season crop: cold, wet soil makes the seeds rot.")
  (wrong "Beans are a cool-season crop"
    "Beans are a warm-season crop. They need warm soil, and frost kills them.")
  (hint "Beans are a warm-season crop."))
```

---

## A worked example

```example
(example
  (problem "It is early spring. The soil is cool, and light frosts still come some nights. Which of peas and beans should you sow now?")
  (step "Peas are a cool-season crop. They can stand a light frost.")
  (step "Beans are a warm-season crop. Frost kills them, and their seeds rot in cold soil.")
  (step "So sow the peas now, and the beans later.")
  (answer "Sow peas now. Wait for warm soil to sow beans."))
```

---

## Now you finish one

It is the middle of a hot summer.

```check
(choice
  (ask "Which of these is the best crop to sow now?")
  (right "Bush beans")
  (wrong "Lettuce"
    "Lettuce is a cool-season crop. In summer heat it flowers and turns bitter. Sow it in spring or late summer for fall.")
  (wrong "Peas"
    "Peas are a cool-season crop and stop making pods in hot weather.")
  (hint "Which one is a warm-season crop?"))
```

---

## Practice

```check
(choice
  (several)
  (ask "Which are cool-season crops? Choose all that are right.")
  (right "Lettuce")
  (right "Radishes")
  (right "Peas")
  (wrong "Beans"
    "Beans need warm soil and are killed by frost: a warm-season crop.")
  (hint "Three of them grow best in spring and fall."))
```

```check
(choice
  (ask "Your lettuce has grown a tall stalk, and the leaves taste bitter. What happened?")
  (right "The weather got too hot")
  (wrong "It got too little water at night"
    "The stalk and bitter taste come from heat. Lettuce is a cool-season crop.")
  (wrong "It was sown too deep"
    "Depth affects sprouting, not this. Hot weather makes lettuce flower and turn bitter.")
  (hint "Lettuce is a cool-season crop."))
```

Peas, lettuce and radishes are cool-season crops for spring and fall; beans are a warm-season crop, sown after the last frost.
