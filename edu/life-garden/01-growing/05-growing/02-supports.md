# Supports

```lesson
(objective "Give climbing and tall plants a stake, a cage or a trellis.")
(minutes 20)
(keywords "stake (for plants)" "trellis" "tendril")
```

You can hold up the plants that need it.

Some plants grow tall or climb. Without help they flop over. Their fruit lies on the wet ground and can rot.

A **stake** is a strong pole pushed into the ground beside a plant. You tie the stem to it loosely, with soft string or strips of cloth.

Tomato plants are often grown on stakes, or inside wire cages.

```sources
(source "University of Minnesota Extension, vegetable gardening guides: growing tomatoes")
```

```check
(choice
  (ask "How should you tie a tomato stem to a stake?")
  (right "Loosely, with something soft")
  (wrong "Tightly, with thin wire"
    "Thin wire cuts into the stem as it grows thicker. Use soft ties, loosely.")
  (wrong "You do not tie it; it holds on by itself"
    "Tomatoes do not grip a stake on their own. You tie the stem to it as it grows.")
  (hint "The stem keeps getting thicker."))
```

---

## Put it in early

Push in stakes and cages when you plant, or soon after. Pushed in later, they can stab through roots you cannot see.

```check
(choice
  (ask "Your tomatoes are 3 feet (90 cm) tall and flopping. You push a stake in right next to the stem. What might go wrong?")
  (right "The stake may cut through the roots")
  (wrong "Nothing: stakes can go in at any time"
    "By then the roots spread wide under the soil. A stake pushed in near the stem can cut them.")
  (wrong "The plant will stop making fruit for good"
    "A stake does not stop fruit. The risk is damage to the roots under the soil.")
  (hint "What is spreading out under the soil by now?"))
```

---

## Climbers and a trellis

A **trellis** is a frame of string, netting or wire that climbing plants grow up.

Peas climb with tendrils. A **tendril** is a thin, curly part that wraps around whatever it touches.

Pole beans climb another way: the whole stem twists around a pole or string.

```figure
(for-range 0 7 (lambda (i) (line (+ 70 (* i 30)) 30 (+ 70 (* i 30)) 200 'ink 1)))
(for-range 0 6 (lambda (j) (line 70 (+ 30 (* j 34)) 250 (+ 30 (* j 34)) 'ink 1)))
(gd-ground 0 200 320 14)
(path '(160 200 156 170 166 140 158 110 164 80 160 50) 'ink 3)
(gd-leaf 156 170 26 -1 'plant)
(gd-leaf 166 140 26 1 'plant)
(gd-leaf 158 110 24 -1 'plant)
(gd-leaf 164 80 22 1 'plant)
(path '(166 140 180 136 190 134) 'ink 1.5)
(ring 192 138 4 'ink 1.5)
(path '(158 110 140 104 130 102) 'ink 1.5)
(ring 128 106 4 'ink 1.5)
(gd-tag 210 128 "tendril")
(gd-tag 30 20 "trellis")
(caption "A pea climbing a trellis")
```

```check
(choice
  (ask "How does a pea plant hold on to a trellis?")
  (right "Its tendrils wrap around the strings")
  (wrong "Its roots climb up the trellis"
    "Roots stay in the soil. Peas hold on with tendrils, thin curly parts that wrap around the strings.")
  (wrong "The gardener glues it on"
    "No glue needed. The tendrils curl around anything they touch.")
  (hint "Look at the thin curly parts in the figure."))
```

---

## Which needs what

- Tall tomatoes: a stake or a cage.
- Peas: a trellis of netting or string for their tendrils.
- Pole beans: poles or strings to twist around.
- Bush beans grow short and bushy, and need no support.

```sources
(source "University of Minnesota Extension, vegetable gardening guides")
```

```check
(choice
  (ask "A packet says \"bush beans\". What support do they need?")
  (right "None: they grow short and bushy")
  (wrong "A tall trellis"
    "Bush beans stay short. Pole beans are the ones that climb.")
  (wrong "A stake for each plant"
    "Bush beans hold themselves up. They do not need stakes.")
  (hint "The name says how they grow."))
```

---

## A worked example

```example
(example
  (problem "Zoe is planting pole beans. What support do they need, and when should it go in?")
  (step "Pole beans climb by twisting their stems around something.")
  (step "So they need poles or strings.")
  (step "Supports go in at planting, so they do not cut roots later.")
  (answer "Poles or strings, put in when she plants the beans."))
```

---

## Now you finish one

Zoe also plants peas along a fence made of wide boards, with nothing thin to hold on to.

```check
(choice
  (ask "What should she add?")
  (right "Netting or string for the tendrils to wrap around")
  (wrong "Nothing: peas can climb flat boards"
    "Tendrils need something thin to wrap around. A flat board gives them nothing to grab.")
  (wrong "A thick post for each pea"
    "Thick posts are too wide for tendrils to wrap around. Netting or string works.")
  (hint "Tendrils wrap around thin things."))
```

---

## Practice

```check
(text
  (ask "Type the word for a thin, curly part a pea plant uses to hold on.")
  (accept "tendril") (accept "tendrils")
  (hint "It starts with t.")
  (hint "ten..."))
```

```check
(text
  (ask "Type the word for a frame of string, netting or wire that climbing plants grow up.")
  (accept "trellis") (accept "trellises")  (hint "It starts with t, like tendril.")
  (hint "trel..."))
```

Tall plants get a stake or cage and climbers a trellis or pole, all put in at planting time.

# Lecture

## Flopping over

Some plants grow tall, or climb. Without help, they flop over.

Then their fruit lies on the wet ground, and it can rot.

So gardeners give these plants something to lean on. That is called a support.

```figure
(still (gd-ground 0 180 320 40))
(if (< (said) 2)
  (begin
    (path '(120 180 124 140 150 120 190 118 230 130) 'ink 3)
    (gd-leaf 150 120 22 -1 'plant)
    (gd-leaf 190 118 22 1 'plant)
    (circle 232 170 9 'warm)
    (ring 232 170 9 'ink 1)
    (circle 210 172 8 'warm)
    (ring 210 172 8 'ink 1))
  (begin
    (rect 172 60 6 120 'earth)
    (frame 172 60 6 120 'ink 1)
    (line 160 180 160 70 'ink 3)
    (gd-leaf 160 150 22 -1 'plant)
    (gd-leaf 160 120 22 -1 'plant)
    (gd-leaf 160 90 22 -1 'plant)
    (circle 150 136 8 'warm)
    (ring 150 136 8 'ink 1)
    (text 230 100 "held up" 'small 'centre)))
(if (= (said) 1) (gd-tag 200 210 "rots"))
```

---

## A stake

A stake is a strong pole, pushed into the ground beside a plant.

You tie the stem to it loosely, with soft string or strips of cloth.

Why loosely, and why soft? The stem keeps getting thicker as it grows. A tight tie, or thin wire, would cut into it.

Tomato plants are often grown on stakes, or inside wire cages.

```figure
(define sw (if (= (said) 2) (+ 3 (* 3 (clamp (/ (seconds) 4) 0 1))) 3))
(still
  (gd-ground 0 190 320 30)
  (rect 112 40 8 150 'earth)
  (frame 112 40 8 150 'ink 1))
(line 104 190 104 50 'ink sw)
(gd-leaf 104 160 22 -1 'plant)
(gd-leaf 104 110 22 -1 'plant)
(text 140 36 "stake" 'small)
(if (>= (said) 1)
  (begin
    (ring 110 140 9 'ink 1)
    (ring 110 90 9 'ink 1)
    (text 140 94 "loose, soft ties" 'small)))
(if (>= (said) 2) (text 140 140 "stems thicken" 'small))
(if (>= (said) 3)
  (begin
    (frame 236 110 54 80 'ink 1.5)
    (line 236 136 290 136 'ink 1)
    (line 236 163 290 163 'ink 1)
    (line 263 110 263 190 'ink 1)
    (text 263 214 "a cage" 'small 'centre)))
```

---

## Put it in early

Push in stakes and cages when you plant, or soon after. Ask a grown-up to help you push them in.

Why so early? Under the soil, the roots spread wider as the plant grows.

A stake pushed in later can stab through roots you cannot see.

```figure
(define r (if (= (said) 0) 16 60))
(still (gd-ground 0 100 320 120))
(gd-ln 160 50 160 100 2)
(gd-leaf 160 60 24 -1 'plant)
(gd-leaf 160 60 24 1 'plant)
(gd-ln 160 100 160 (+ 110 r) 1.5)
(gd-ln 160 104 (- 160 (* 1.6 r)) (+ 104 r) 1)
(gd-ln 160 104 (+ 160 (* 1.6 r)) (+ 104 r) 1)
(gd-ln 160 110 (- 160 r) (+ 140 r) 1)
(gd-ln 160 110 (+ 160 r) (+ 140 r) 1)
(if (= (said) 0)
  (begin
    (rect 194 30 6 120 'earth)
    (frame 194 30 6 120 'ink 1)
    (text 244 40 "at planting" 'small 'centre)))
(if (>= (said) 1) (text 250 60 "roots spread" 'small 'centre))
(if (>= (said) 2)
  (begin
    (rect 200 50 6 120 'earth)
    (frame 200 50 6 120 'ink 1)
    (line 214 150 230 166 'bad 3)
    (line 230 150 214 166 'bad 3)
    (gd-tag 40 210 "later: cuts roots")))
```

---

## A trellis

A trellis is a frame of string, netting or wire that climbing plants grow up.

The plants climb up toward the light, instead of sprawling on the ground. Their fruit stays clean and dry, and is easy to pick.

```figure
(still
  (for-range 0 7 (lambda (i) (line (+ 70 (* i 30)) 50 (+ 70 (* i 30)) 200 'ink 1)))
  (for-range 0 5 (lambda (j) (line 70 (+ 50 (* j 34)) 250 (+ 50 (* j 34)) 'ink 1)))
  (gd-ground 0 200 320 20))
(text 160 36 "a trellis" 'small 'bold 'centre)
(if (>= (said) 1)
  (begin
    (path '(160 200 156 170 166 140 158 110 164 80) 'ink 3)
    (gd-leaf 156 170 26 -1 'plant)
    (gd-leaf 166 140 26 1 'plant)
    (gd-leaf 158 110 24 -1 'plant)))
```

---

## Tendrils

Peas climb with tendrils. A tendril is a thin, curly part that wraps around whatever it touches.

Tendrils need something thin to wrap around, like string or netting. A wide, flat board gives them nothing to grab.

```figure
(still
  (for-range 0 7 (lambda (i) (line (+ 70 (* i 30)) 50 (+ 70 (* i 30)) 200 'ink 1)))
  (for-range 0 5 (lambda (j) (line 70 (+ 50 (* j 34)) 250 (+ 50 (* j 34)) 'ink 1)))
  (gd-ground 0 200 320 20)
  (path '(160 200 156 170 166 140 158 110 164 80) 'ink 3)
  (gd-leaf 156 170 26 -1 'plant)
  (gd-leaf 166 140 26 1 'plant)
  (gd-leaf 158 110 24 -1 'plant))
(path '(166 140 180 136 190 134) 'ink 1.5)
(ring 192 138 4 'ink 1.5)
(path '(158 110 140 104 130 102) 'ink 1.5)
(ring 128 106 4 'ink 1.5)
(gd-tag 210 128 "tendril")
(if (>= (said) 1) (text 160 36 "thin things to grab" 'small 'bold 'centre))
```

---

## Twisting stems

Pole beans climb another way. The whole stem twists around a pole, or a string.

So pole beans need poles or strings. Tendrils are not needed for that.

```figure
(still
  (gd-ground 0 200 320 20)
  (rect 157 40 6 160 'earth)
  (frame 157 40 6 160 'ink 1))
(path '(160 200 172 186 148 170 172 154 148 138 172 122 148 106 172 90 160 76) 'ink 2.5)
(gd-leaf 172 154 22 1 'plant)
(gd-leaf 148 122 22 -1 'plant)
(gd-leaf 172 90 22 1 'plant)
(text 240 120 "twists round" 'small 'centre)
(if (>= (said) 1) (text 172 50 "a pole" 'small))
```

---

## Which needs what

Tall tomatoes need a stake or a cage.

Peas need a trellis of netting or string, for their tendrils.

Pole beans need poles or strings to twist around.

And bush beans grow short and bushy. They need no support at all. The name tells you how they grow.

```figure
(text 40 60 "tomatoes:" 'body 'bold)
(text 170 60 "stake or cage" 'body)
(if (>= (said) 1) (begin (text 40 96 "peas:" 'body 'bold) (text 170 96 "trellis" 'body)))
(if (>= (said) 2) (begin (text 40 132 "pole beans:" 'body 'bold) (text 170 132 "pole, string" 'body)))
(if (>= (said) 3) (begin (text 40 168 "bush beans:" 'body 'bold) (text 170 168 "nothing" 'body)))
```

---

## Zoe's beans, slowly

Here is an example. Zoe is planting pole beans. What support do they need? And when should it go in?

Pole beans climb by twisting their stems around something. So they need poles or strings.

Supports go in at planting time. Then they do not cut the roots later.

So Zoe puts in poles or strings on the day she plants the beans.

```figure
(still (gd-ground 0 190 320 30))
(for-each (lambda (x) (gd-seed x 196 5 3)) '(80 160 240))
(if (>= (said) 1)
  (for-each (lambda (x)
    (rect (- x 3) 60 6 130 'earth)
    (frame (- x 3) 60 6 130 'ink 1)) '(80 160 240)))
(if (>= (said) 2) (text 160 44 "at planting time" 'small 'bold 'centre))
(if (>= (said) 3) (gd-tag 110 214 "poles, day one"))
```

---

## In short

Tall plants and climbers need support, or they flop and their fruit can rot.

Tomatoes get a stake or a cage, tied loosely with something soft.

Peas get a trellis for their tendrils. Pole beans get poles or strings. Bush beans need nothing.

Put every support in at planting time. Now try the questions.

```figure
(still (gd-ground 0 190 320 30))
(rect 60 70 6 120 'earth)
(frame 60 70 6 120 'ink 1)
(text 63 214 "stake" 'small 'centre)
(if (>= (said) 2)
  (begin
    (frame 130 70 60 120 'ink 1)
    (line 130 110 190 110 'ink 1)
    (line 130 150 190 150 'ink 1)
    (line 160 70 160 190 'ink 1)
    (text 160 214 "trellis" 'small 'centre)
    (rect 247 70 6 120 'earth)
    (frame 247 70 6 120 'ink 1)
    (text 250 214 "pole" 'small 'centre)))
(if (>= (said) 3) (text 160 50 "in at planting" 'small 'bold 'centre))
```
