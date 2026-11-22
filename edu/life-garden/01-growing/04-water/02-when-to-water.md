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
