# When to water

```lesson
(objective "Decide when to water by feeling the soil, and water deeply at the base of the plant.")
(minutes 20)
(keywords "wilt")
```

You can tell when your garden needs water, and water it well.

The surest way to know is to feel the soil. Push a finger into the soil, about 1 to 2 inches (2.5 to 5 cm) deep.

- Dry at that depth: water now.
- Still damp: wait, and check again tomorrow.

The top of the soil can look dry when it is damp underneath.

```sources
(source "University of Minnesota Extension, vegetable gardening guides")
```

```check
(choice
  (ask "The top of the soil looks dry and pale. 2 inches down, it feels cool and damp. What should you do?")
  (right "Wait and check again tomorrow")
  (wrong "Water at once: the soil looks dry"
    "The top dries first. Where the roots are, the soil is still damp, so it does not need water yet.")
  (wrong "Never water again: it is damp"
    "It is damp today. Check again tomorrow, and water when it is dry 1 to 2 inches down.")
  (hint "What matters is how the soil feels down where the roots are."))
```

---

## Wilting

To **wilt** is to droop and go limp. A plant wilts when it is losing water faster than its roots can take it in.

Wilted plants need water soon. If they stay wilted too long, they can die.

But on a hot afternoon, some plants, like squash, wilt even in damp soil. By evening they perk up. So feel the soil before you water.

```check
(choice
  (ask "At 3 in the afternoon on a hot day, your squash plants wilt. The soil 2 inches down is damp. What is most likely?")
  (right "The heat makes them lose water fast; they should perk up by evening")
  (wrong "They need a lot more water right now"
    "The soil is still damp, so water is there. Squash often wilt in afternoon heat and recover by evening.")
  (wrong "They are dying and should be pulled up"
    "A short wilt in the heat is normal for squash. Check again in the evening.")
  (hint "The soil is damp. What else can make a plant lose water fast?"))
```

---

## Water deeply

Water slowly, so it soaks in deep. Deep watering once or twice a week is better than a little every day.

Choose a way to water and see where the roots grow.

```figure
(define deep (toggle 'deep "Deep watering" #t))
(define w (if deep 120 28))
(gd-ground 0 60 320 150)
(rect 0 61 320 w 'sky)
(line 0 (+ 61 w) 320 (+ 61 w) 'ink 1)
(gd-tag 200 (+ 66 (/ w 2)) "wet soil")
(define rl (if deep 110 26))
(gd-ln 110 40 110 60 2)
(gd-leaf 110 44 26 -1 'plant)
(gd-leaf 110 44 26 1 'plant)
(gd-ln 110 60 110 (+ 60 rl) 1.5)
(gd-ln 110 60 (- 110 (* 0.4 rl)) (+ 60 (* 0.8 rl)) 1)
(gd-ln 110 60 (+ 110 (* 0.4 rl)) (+ 60 (* 0.8 rl)) 1)
(caption (if deep "Deep water: deep roots" "A little each day: shallow roots"))
```

Roots grow where the water is. Shallow watering keeps roots near the top, where the soil dries out first. Deep watering grows deep roots that find water longer.

```sources
(source "University of Minnesota Extension, vegetable gardening guides")
```

```check
(choice
  (ask "Why is deep watering once or twice a week better than a sprinkle every day?")
  (right "Roots grow deep, where the soil stays damp longer")
  (wrong "It uses no water at all"
    "Deep watering still uses water. The gain is deep roots, which cope better when the top dries out.")
  (wrong "Daily sprinkles drown the plants"
    "A light sprinkle wets only the top of the soil. The roots stay shallow, where it dries first.")
  (hint "Turn the toggle on and off. Where do the roots grow?"))
```

---

## At the base, in the morning

Water the soil at the base of the plant, not the leaves. Leaves that stay wet a long time can catch plant diseases.

Morning is a good time. Less water is lost to the heat, and leaves dry off during the day.

```sources
(source "University of Minnesota Extension, vegetable gardening guides")
```

```check
(choice
  (ask "Which is the best way to water tomato plants?")
  (right "In the morning, on the soil around the base")
  (wrong "In the evening, over the leaves"
    "Leaves watered in the evening stay wet all night, and that can spread diseases. Water the soil in the morning.")
  (wrong "At noon, over the whole plant"
    "At noon more water is lost to the heat, and wet leaves are not needed. Water the soil, in the morning.")
  (hint "Where do the roots take in water? When do leaves dry fastest?"))
```

---

## A worked example

```example
(example
  (problem "Ivy checks her beans on Monday morning. The soil is dry 2 inches down, and the leaves droop. What should she do?")
  (step "Dry 2 inches down means the roots are short of water.")
  (step "Drooping leaves mean the plants are wilting.")
  (step "So she waters now: slowly, at the base, until the soil is wet deep down.")
  (answer "Water now, deeply, at the base of the plants."))
```

---

## Now you finish one

On Wednesday morning, Ivy feels the soil again. It is still damp 2 inches down. The beans stand up straight.

```check
(choice
  (ask "What should Ivy do on Wednesday?")
  (right "Not water today, and check again tomorrow")
  (wrong "Water a little, just in case"
    "The soil is still damp where the roots are. Extra water now only keeps the top wet and the roots shallow.")
  (wrong "Water deeply again"
    "The soil is still damp, and the beans are fine. Wait until it is dry 1 to 2 inches down.")
  (hint "Use the finger test."))
```

---

## Practice

```check
(text
  (ask "Type the word for a plant drooping and going limp from lack of water.")
  (accept "wilt") (accept "wilting") (accept "wilted") (accept "wilts")
  (hint "It starts with w.")
  (hint "w..t"))
```

```check
(choice
  (ask "How deep should you push your finger to test the soil?")
  (right "About 1 to 2 inches")
  (wrong "Just touch the surface"
    "The surface dries first and can fool you. Feel 1 to 2 inches down, nearer the roots.")
  (wrong "About 1 foot"
    "That is far deeper than a finger can go. About 1 to 2 inches is enough.")
  (hint "About as deep as the first joint or two of your finger."))
```

Feel the soil 1 to 2 inches down. When it is dry, water deeply at the base of the plants, in the morning if you can.

# Lecture

## The finger test

How do you know when to water? The surest way is to feel the soil.

Push a finger into the soil, about one to two inches deep. That is about two and a half to five centimeters: the first joint or two of your finger.

Is it dry down there? Then water now. Is it still damp? Then wait, and check again tomorrow.

When you are done, wash your hands.

```figure
(define d (if (= (said) 0) 0 (* 60 (clamp (/ (seconds) 2) 0 1))))
(still
  (gd-ground 0 100 320 120)
  (gd-ln 60 100 60 160 1)
  (gd-ln 60 130 70 130 1)
  (gd-ln 60 160 70 160 1)
  (gd-tag 78 135 "1 in")
  (gd-tag 78 165 "2 in"))
(rect 152 40 16 (+ 60 d) 'paper)
(frame 152 40 16 (+ 60 d) 'ink 1.5)
(if (>= (said) 2)
  (begin
    (text 200 60 "dry: water" 'small 'bold)
    (text 200 80 "damp: wait" 'small 'bold)))
(if (>= (said) 3) (gd-tag 190 204 "wash hands"))
```

---

## Looks can fool you

The top of the soil can look dry and pale, while it is still damp underneath.

The top dries first, because the sun and wind reach it.

What matters is the soil down where the roots are. So always feel, do not just look.

```figure
(still
  (gd-ground 0 100 320 120)
  (rect 0 101 320 20 'grey)
  (line 0 121 320 121 'ink 1))
(gd-tag 40 116 "looks dry")
(rect 0 122 320 96 'cool)
(gd-tag 40 170 "damp")
(if (>= (said) 1)
  (begin
    (circle 270 50 14 'accent)
    (ring 270 50 14 'ink 1.5)
    (text 240 54 "sun, wind" 'small 'right)))
(if (>= (said) 2)
  (begin
    (gd-ln 200 100 200 150 1.5)
    (gd-ln 200 120 188 140 1)
    (gd-ln 200 126 212 146 1)
    (gd-tag 220 170 "roots")))
```

---

## Wilting

To wilt is to droop and go limp.

A plant wilts when it loses water faster than its roots can take it in. Water leaves through the leaves, into the air.

Wilted plants need water soon. If they stay wilted too long, they can die.

```figure
(define (droop x y)
  (path (list x y x (- y 44) (+ x 12) (- y 62) (+ x 26) (- y 58)) 'ink 2)
  (poly (list (+ x 12) (- y 60) (+ x 4) (- y 48) (+ x 6) (- y 32) (+ x 16) (- y 48)) 'plant)
  (poly (list (+ x 26) (- y 58) (+ x 32) (- y 44) (+ x 30) (- y 28) (+ x 24) (- y 44)) 'plant))
(still
  (gd-ground 0 170 320 50)
  (droop 150 170))
(text 160 64 "wilted" 'body 'bold 'centre)
(if (>= (said) 1)
  (for-range 0 3
    (lambda (i)
      (let ((y (- 120 (modulo (+ (* 20 (seconds)) (* 14 i)) 40))))
        (ring (+ 190 (* 10 i)) y 3 'ink 1)))))
(if (>= (said) 1) (text 260 100 "out" 'small 'centre))
(if (>= (said) 2) (gd-tag 40 210 "water soon"))
```

---

## A hot afternoon

But here is a trap. On a hot afternoon, some plants, like squash, wilt even in damp soil.

The heat makes them lose water fast, faster than the roots can keep up. By evening, they perk up again.

So feel the soil before you water. If it is damp, wait for the evening and look again.

```figure
(define (droop x y)
  (path (list x y x (- y 44) (+ x 12) (- y 62) (+ x 26) (- y 58)) 'ink 2)
  (poly (list (+ x 12) (- y 60) (+ x 4) (- y 48) (+ x 6) (- y 32) (+ x 16) (- y 48)) 'plant)
  (poly (list (+ x 26) (- y 58) (+ x 32) (- y 44) (+ x 30) (- y 28) (+ x 24) (- y 44)) 'plant))
(still
  (gd-ground 0 170 320 50)
  (rect 0 171 320 46 'cool)
  (gd-tag 40 206 "damp soil"))
(if (= (said) 0)
  (begin
    (droop 150 170)
    (circle 250 50 14 'accent)
    (ring 250 50 14 'ink 1.5)
    (text 250 90 "3 pm, hot" 'small 'centre)))
(if (>= (said) 1)
  (begin
    (line 160 170 160 110 'ink 2)
    (gd-leaf 160 112 26 -1 'plant)
    (gd-leaf 160 112 26 1 'plant)
    (circle 250 50 12 'accent)
    (circle 258 44 11 'paper)
    (text 250 90 "evening" 'small 'centre)))
(if (>= (said) 2) (text 110 54 "feel first" 'body 'bold 'centre))
```

---

## Water deeply

When you do water, water slowly, so it soaks in deep.

Deep watering once or twice a week is better than a little every day.

Why? Because roots grow where the water is.

A little each day wets only the top. So the roots stay shallow, where the soil dries out first.

Deep watering grows deep roots. They find water for longer, even when the top is dry.

```figure
(define deep (not (= (said) 3)))
(define w (if deep 120 28))
(define rl (if deep 110 26))
(still (gd-ground 0 60 320 150))
(rect 0 61 320 w 'sky)
(line 0 (+ 61 w) 320 (+ 61 w) 'ink 1)
(gd-tag 200 (+ 66 (/ w 2)) "wet soil")
(gd-ln 70 40 70 60 2)
(gd-leaf 70 44 26 -1 'plant)
(gd-leaf 70 44 26 1 'plant)
(if (>= (said) 2)
  (begin
    (gd-ln 70 60 70 (+ 60 rl) 1.5)
    (gd-ln 70 60 (- 70 (* 0.4 rl)) (+ 60 (* 0.8 rl)) 1)
    (gd-ln 70 60 (+ 70 (* 0.4 rl)) (+ 60 (* 0.8 rl)) 1)))
(text 300 36 (if deep "deep, once or twice a week" "a little every day") 'small 'bold 'right)
```

---

## At the base

Water the soil at the base of the plant, not the leaves. The roots take in the water, so put it where the roots are.

Leaves that stay wet for a long time can catch plant diseases.

```figure
(still
  (gd-ground 0 170 320 50)
  (gd-sprout 170 170 6 4)
  (poly '(40 70 90 70 96 120 34 120) 'grey)
  (frame 40 70 50 50 'ink 1.5)
  (line 90 100 130 140 'ink 3))
(for-range 0 3
  (lambda (i)
    (let ((f (modulo (+ (/ (seconds) 1.2) (/ i 3)) 1)))
      (ring (lerp 134 160 f) (lerp 144 168 f) 3 'ink 1))))
(text 160 214 "at the base" 'small 'bold 'centre)
(if (>= (said) 1)
  (begin
    (line 186 80 202 96 'bad 3)
    (line 202 80 186 96 'bad 3)
    (text 246 60 "not the leaves" 'small 'centre)))
```

---

## In the morning

Morning is a good time to water.

Less water is lost to the heat, because the day is still cool.

And any leaves that get splashed dry off during the day. Leaves watered in the evening can stay wet all night.

```figure
(still
  (gd-ground 0 170 320 50)
  (gd-sprout 160 170 6 4))
(circle 50 130 14 'accent)
(ring 50 130 14 'ink 1.5)
(text 50 104 "morning" 'small 'centre)
(if (>= (said) 1) (text 250 64 "still cool" 'small 'centre))
(if (>= (said) 2) (text 236 80 "leaves dry by day" 'small 'centre))
```

---

## Ivy's beans, slowly

Here is an example. Ivy checks her beans on Monday morning. The soil is dry two inches down, and the leaves droop. What should she do?

Dry two inches down means the roots are short of water.

Drooping leaves mean the plants are wilting.

So she waters now. She waters slowly, at the base, until the soil is wet deep down. Soon the beans stand up again.

```figure
(define (droop x y)
  (path (list x y x (- y 44) (+ x 12) (- y 62) (+ x 26) (- y 58)) 'ink 2)
  (poly (list (+ x 12) (- y 60) (+ x 4) (- y 48) (+ x 6) (- y 32) (+ x 16) (- y 48)) 'plant)
  (poly (list (+ x 26) (- y 58) (+ x 32) (- y 44) (+ x 30) (- y 28) (+ x 24) (- y 44)) 'plant))
(still (gd-ground 0 150 320 70))
(if (< (said) 3)
  (droop 150 150)
  (begin
    (rect 0 151 320 60 'sky)
    (line 160 150 160 90 'ink 2)
    (gd-leaf 160 92 26 -1 'plant)
    (gd-leaf 160 92 26 1 'plant)))
(if (>= (said) 1) (gd-tag 30 200 "dry 2 in down"))
(if (>= (said) 2) (text 260 60 "wilting" 'small 'centre))
(if (>= (said) 3) (text 160 54 "water deep, at the base" 'small 'bold 'centre))
```

---

## In short

Feel the soil one to two inches down. Dry? Water. Damp? Wait and check again tomorrow.

When you water, water slowly and deeply, once or twice a week. Deep water grows deep roots.

Water the soil at the base, in the morning if you can.

Now try the questions.

```figure
(text 160 60 "feel 1 to 2 inches down" 'body 'centre)
(if (>= (said) 1) (text 160 100 "slowly and deeply" 'body 'centre))
(if (>= (said) 2) (text 160 140 "at the base, in the morning" 'body 'centre))
```
