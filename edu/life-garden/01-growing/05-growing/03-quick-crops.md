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

# Lecture

## Two kinds of crops

Crops come in two kinds, sorted by the weather they like.

A cool-season crop grows best in the cool weather of spring and fall. Most can stand a light frost.

Peas, lettuce and radishes are cool-season crops.

A warm-season crop needs warm soil and warm air. Frost kills it. Beans are a warm-season crop.

```figure
(still (line 160 50 160 200 'ink 1))
(if (>= (said) 1)
  (begin
    (text 85 60 "cool season" 'body 'bold 'centre)
    (path '(70 90 100 90) 'ink 1.5)
    (path '(85 76 85 104) 'ink 1.5)
    (path '(75 80 95 100) 'ink 1.5)
    (path '(95 80 75 100) 'ink 1.5)
    (text 85 130 "light frost: OK" 'small 'centre)))
(if (>= (said) 2) (text 85 170 "peas, lettuce," 'small 'centre))
(if (>= (said) 2) (text 85 188 "radishes" 'small 'centre))
(if (>= (said) 3)
  (begin
    (text 235 60 "warm season" 'body 'bold 'centre)
    (circle 235 90 12 'accent)
    (ring 235 90 12 'ink 1.5)
    (text 235 130 "frost kills it" 'small 'centre)
    (text 235 170 "beans" 'small 'centre)))
```

---

## Through the year

Picture a year in the garden. Spring and fall are cool. Summer is warm.

Cool-season crops fit into spring and fall.

Warm-season crops fit into summer, between the last frost of spring and the first frost of fall.

```figure
(define ss '("spring" "summer" "fall" "winter"))
(still
  (for-range 0 4
    (lambda (i)
      (frame (+ 90 (* 50 i)) 80 50 30 'ink 1)
      (text (+ 115 (* 50 i)) 100 (list-ref ss i) 'small 'centre))))
(if (>= (said) 1)
  (begin
    (text 30 144 "cool" 'small)
    (rect 92 132 46 16 'cool)
    (rect 192 132 46 16 'cool)))
(if (>= (said) 2)
  (begin
    (text 30 184 "warm" 'small)
    (rect 142 172 46 16 'warm)))
```

---

## Peas

Peas are a cool-season crop. Sow them early in spring, as soon as the soil is dry enough to dig.

Give them a trellis to climb.

Pick the pods often. The more you pick, the more pods the plants make.

When the weather turns hot, peas stop making pods. Their season is over.

```figure
(define (pod x y) (gd-oval x y 5 12 'good) (path (list x (- y 12) x (+ y 12)) 'ink 1))
(still (gd-ground 0 200 320 20))
(if (>= (said) 1)
  (begin
    (for-range 0 4 (lambda (i) (line (+ 100 (* 30 i)) 50 (+ 100 (* 30 i)) 200 'ink 1)))
    (for-range 0 4 (lambda (j) (line 100 (+ 50 (* j 40)) 190 (+ 50 (* j 40)) 'ink 1)))))
(path '(160 200 156 170 166 140 158 110 164 80) 'ink 3)
(gd-leaf 156 170 22 -1 'plant)
(gd-leaf 166 140 22 1 'plant)
(gd-leaf 158 110 20 -1 'plant)
(if (= (said) 0) (text 160 44 "early spring" 'small 'bold 'centre))
(if (>= (said) 2)
  (begin
    (pod 190 120)
    (pod 132 150)
    (if (> (modulo (seconds) 3) 1.5) (pod 186 160))
    (text 256 120 "pick often" 'small 'centre)))
(if (>= (said) 3) (text 256 70 "hot: no pods" 'small 'centre))
```

---

## Lettuce

Lettuce grows fast in cool weather.

You can pick the outer leaves, and let the middle keep growing. Then one plant feeds you for weeks.

But in hot weather, lettuce sends up a tall flower stalk. Its leaves turn bitter.

```figure
(still (gd-ground 0 170 320 50))
(if (< (said) 1)
  (begin
    (gd-leaf 160 170 60 -1 'plant)
    (gd-leaf 160 170 60 1 'plant)))
(gd-leaf 160 164 40 -1 'good)
(gd-leaf 160 164 40 1 'good)
(gd-leaf 160 158 26 -1 'plant)
(gd-leaf 160 158 26 1 'plant)
(if (= (said) 1) (text 160 70 "pick the outer leaves" 'small 'centre))
(if (>= (said) 2)
  (begin
    (line 160 150 160 60 'ink 2)
    (gd-leaf 160 110 16 1 'plant)
    (circle 160 56 5 'accent)
    (ring 160 56 5 'ink 1)
    (text 240 80 "hot: bitter" 'small 'centre)))
```

---

## Radishes

Radishes are among the fastest crops. Many kinds are ready about four weeks after sowing.

The packet gives the number of days to harvest.

To find the day, count on from the day you sow. Say you sow on the third, and the packet says 25 days. Three and 25 make 28. Start picking on the 28th.

```figure
(still
  (gd-ground 0 120 320 100)
  (poly '(144 124 176 124 168 160 160 176 152 160) 'warm)
  (path '(144 124 152 160 160 176 168 160 176 124) 'ink 1.5)
  (line 160 120 160 90 'ink 1.5)
  (gd-leaf 160 96 22 -1 'plant)
  (gd-leaf 160 96 22 1 'plant))
(text 160 54 "about 4 weeks" 'body 'bold 'centre)
(if (>= (said) 1) (gd-tag 30 206 "the packet says"))
(if (>= (said) 2) (gd-tag 190 206 "3 + 25 = 28"))
```

---

## A steady supply

Lettuce and radishes grow fast, but they do not keep long in the ground. So here is a trick.

Sow a little of each every two weeks in spring. Then, as one sowing is eaten, the next one is ready.

```figure
(still
  (line 40 180 280 180 'ink 1.5)
  (text 160 204 "spring, in weeks" 'small 'centre))
(define n (if (= (said) 0) 1 3))
(for-range 0 n
  (lambda (i)
    (let ((x (+ 40 (* 60 i))) (y (- 150 (* 34 i))))
      (rect x y 110 20 'good)
      (frame x y 110 20 'ink 1)
      (text (+ x 6) (- y 6) (string-append "sowing " (fmt (+ i 1) 0)) 'small))))
```

---

## Beans

Beans are a warm-season crop. Sow them after the last frost of spring, when the soil feels warm.

Why wait? In cold, wet soil, bean seeds often rot.

Bush beans need no support. Pole beans need poles or strings.

Pick the beans while the pods are young and tender.

```figure
(still (gd-ground 0 150 320 70))
(if (= (said) 0)
  (begin
    (circle 270 50 14 'accent)
    (ring 270 50 14 'ink 1.5)
    (gd-tag 30 206 "warm soil")
    (gd-sprout 160 150 8 4)))
(if (= (said) 1)
  (begin
    (rect 0 151 320 60 'cool)
    (gd-seed 160 170 9 6)
    (gd-tag 30 206 "cold, wet: rots")))
(if (>= (said) 2)
  (begin
    (gd-sprout 90 150 8 4)
    (text 90 50 "bush" 'small 'centre)
    (rect 227 40 6 110 'earth)
    (frame 227 40 6 110 'ink 1)
    (path '(230 150 240 130 220 110 240 90 230 70) 'ink 2)
    (text 270 50 "pole" 'small 'centre)))
(if (>= (said) 3)
  (begin
    (gd-oval 112 120 4 14 'good)
    (text 160 206 "pick young" 'small 'bold 'centre)))
```

---

## Early spring, slowly

Here is an example. It is early spring. The soil is cool, and light frosts still come some nights. Should you sow peas or beans now?

Peas are a cool-season crop. They can stand a light frost.

Beans are a warm-season crop. Frost kills them, and their seeds rot in cold soil.

So sow the peas now. Sow the beans later, when the soil is warm.

```figure
(still
  (line 160 70 160 200 'ink 1)
  (text 85 80 "peas" 'body 'bold 'centre)
  (text 235 80 "beans" 'body 'bold 'centre))
(text 160 44 "early spring, cool" 'small 'centre)
(if (>= (said) 1) (text 85 120 "light frost: OK" 'small 'centre))
(if (>= (said) 2) (text 235 120 "frost kills" 'small 'centre))
(if (>= (said) 3)
  (begin
    (text 85 170 "now" 'big 'bold 'centre)
    (text 235 170 "later" 'big 'bold 'centre)))
```

---

## In short

Cool-season crops, like peas, lettuce and radishes, grow best in spring and fall.

Warm-season crops, like beans, need warm soil. Sow them after the last frost.

Sow fast crops a little at a time, and pick often.

Now try the questions.

```figure
(text 160 60 "cool: peas, lettuce, radishes" 'small 'bold 'centre)
(if (>= (said) 1) (text 160 100 "warm: beans" 'small 'bold 'centre))
(if (>= (said) 2) (text 160 140 "a little, often" 'small 'centre))
```
