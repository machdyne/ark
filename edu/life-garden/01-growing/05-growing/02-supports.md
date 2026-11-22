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
