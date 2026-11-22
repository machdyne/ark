# Sand, silt and clay

```lesson
(objective "Tell sand, silt and clay apart by the size of their grains and how they feel.")
(minutes 20)
(keywords "particle" "silt" "soil texture")
```

You can tell sand, silt and clay apart by feel.

Most soil is made of tiny pieces of rock. A **particle** is a tiny piece of something. Soil also holds bits of dead plants, water and air.

The rock particles come in 3 sizes. From biggest to smallest, they are sand, **silt** and clay.

```figure
(circle 60 100 36 'warm)
(ring 60 100 36 'ink 1.5)
(circle 170 100 8 'cool)
(ring 170 100 8 'ink 1.5)
(dot-array 255 92 3 3 8 'ink)
(text 60 165 "sand" 'body 'centre 'bold)
(text 170 165 "silt" 'body 'centre 'bold)
(text 263 165 "clay" 'body 'centre 'bold)
(text 60 185 "biggest" 'small 'centre)
(text 170 185 "middle" 'small 'centre)
(text 263 185 "smallest" 'small 'centre)
(caption "Not to scale: the real gaps in size are bigger.")
```

```sources
(source "USDA Natural Resources Conservation Service, Soil Survey Manual: soil texture and the sizes of sand, silt and clay")
```

```check
(choice
  (ask "Which kind of particle is the smallest?")
  (right "Clay")
  (wrong "Sand"
    "Sand is the biggest. You can often see single grains of sand. Clay particles are far too small to see.")
  (wrong "Silt"
    "Silt is in the middle: smaller than sand, bigger than clay.")
  (hint "Biggest to smallest: sand, silt, ..."))
```

---

## How they feel

```warn
(warn "Wash your hands" "Soil has germs in it. Wash your hands with soap after you touch soil, and before you eat.")
```

You can tell them apart with your fingers. Wet a pinch of each and rub it.

- Sand feels gritty, like sugar. Water runs through it fast.
- Silt feels smooth and silky, like flour.
- Clay feels sticky when wet. It dries hard and holds water a long time.

```sources
(source "Colorado State University Extension, Colorado Master Gardener notes: estimating soil texture")
```

```check
(choice
  (ask "You rub a pinch of wet soil. It feels gritty, like sugar. What does it have a lot of?")
  (right "Sand")
  (wrong "Clay"
    "Clay feels sticky when wet, not gritty. Gritty means big grains: sand.")
  (wrong "Silt"
    "Silt feels smooth and silky, like flour. Gritty means sand.")
  (hint "Which particles are big enough to feel one by one?"))
```

---

## Soil texture

Most soils are a mix of all 3. **Soil texture** means how much sand, silt and clay a soil has.

A soil that is mostly sand is called sandy. A soil with a lot of clay is called a clay soil.

```check
(choice
  (ask "What does a soil's texture tell you?")
  (right "How much sand, silt and clay it has")
  (wrong "What color it is"
    "Color can be a clue, but texture is about the mix of particle sizes: sand, silt and clay.")
  (wrong "How many worms live in it"
    "Worms matter, but they are not texture. Texture is the mix of sand, silt and clay.")
  (hint "Texture is about the sizes of the rock particles."))
```

---

## Sandy soil and clay soil

Sandy soil drains fast. It warms up early in spring. But it dries out fast, and nutrients wash out of it.

Clay soil holds water and nutrients well. But it drains slowly, it can stay soggy, and it gets hard when dry.

```sources
(source "Colorado State University Extension, Colorado Master Gardener notes: soil texture")
```

```check
(choice
  (ask "A garden's soil dries out a day after rain. Which kind of soil is it most likely?")
  (right "Sandy soil")
  (wrong "Clay soil"
    "Clay holds water for a long time. Soil that dries out fast has big particles with big gaps: sand.")
  (wrong "Soil with no particles"
    "All soil is made of particles. Fast drying points to big sand particles.")
  (hint "Water runs fast through the big gaps between big particles."))
```

---

## A worked example

```example
(example
  (problem "Jo squeezes a ball of damp soil. It feels smooth and sticky, and it keeps its shape. What is it like?")
  (step "Sticky and keeping its shape points to clay.")
  (step "Clay holds a lot of water and drains slowly.")
  (step "So it may stay soggy after rain.")
  (answer "It is a clay soil. It holds water well but drains slowly."))
```

---

## Now you finish one

Kai squeezes damp soil. It falls apart at once and feels gritty.

```check
(choice
  (ask "What should Kai expect from this soil?")
  (right "It drains fast and dries out fast")
  (wrong "It stays soggy for days"
    "Gritty soil that falls apart is sandy. Sand has big gaps, so water runs out fast.")
  (wrong "It dries rock hard"
    "Clay dries hard. Sandy soil stays loose and crumbly when it dries.")
  (hint "Gritty and falling apart: which particle is that?"))
```

---

## Practice

```check
(text
  (ask "Type the name of the middle-sized particle, between sand and clay.")
  (accept "silt")
  (hint "It feels smooth, like flour.")
  (hint "It has 4 letters and starts with s."))
```

```check
(choice
  (ask "Which soil holds nutrients best?")
  (right "Clay soil")
  (wrong "Sandy soil"
    "Water runs fast through sand and carries nutrients away with it. Clay holds on to them.")
  (wrong "They all hold nutrients the same"
    "They differ a lot. Clay holds nutrients well, and sand lets them wash out.")
  (hint "Which soil holds water longest?"))
```

Soil is a mix of sand, silt and clay; its texture tells you how fast it drains and how well it holds water.
