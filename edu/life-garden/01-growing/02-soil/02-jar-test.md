# The jar test

```lesson
(objective "Do a jar test and read its layers.")
(minutes 25)
(keywords "jar test" "loam")
```

You can find out what your soil is made of, with a jar and some water.

A **jar test** lets soil settle in water. The particles sink in layers, biggest first. Then you can see how much sand, silt and clay your soil has.

Here is how:

1. Fill a clear jar with a lid about 1/3 full of soil. Pick out stones and roots.
2. Add water until the jar is about 2/3 full.
3. Close the lid tightly and shake hard for a few minutes.
4. Set it down where it can stay still.

```sources
(source "Colorado State University Extension, Colorado Master Gardener notes: estimating soil texture")
```

```check
(choice
  (ask "Why do you shake the jar hard?")
  (right "To break the soil apart, so every particle floats free")
  (wrong "To make the water warm"
    "Shaking does not warm the water much. It breaks up lumps, so each particle can sink at its own speed.")
  (wrong "To mix in air for the roots"
    "There are no roots in the jar. Shaking separates the particles so they settle in layers.")
  (hint "The particles need to sink one by one, not stuck in lumps."))
```

---

## Watching it settle

Choose a time to see the jar.

```figure
(define t (choice 'time '("1 minute" "2 hours" "2 days") "After"))
(define sand 0.3)
(define silt (if (>= t 1) 0.16 0))
(define clay (if (>= t 2) 0.12 0))
(define top (- 210 (* 170 (+ sand silt clay))))
(gd-jar 70 40 100 170 sand silt clay)
(if (< t 2) (rect 72 56 96 (- top 57) 'grey))
(if (< t 2) (text 182 (+ 18 (/ (+ top 54) 2)) "(cloudy)" 'small))
(caption (if (= t 0) "Sand sinks first." (if (= t 1) "Silt settles on the sand." "Clay settles last.")))
```

- Sand sinks to the bottom in about a minute.
- Silt settles on top of it within a few hours.
- Clay is so small it can take a day or more. Until then, the water stays cloudy.

```sources
(source "Colorado State University Extension, Colorado Master Gardener notes: estimating soil texture")
```

```check
(choice
  (ask "Which layer ends up at the bottom of the jar?")
  (right "Sand")
  (wrong "Clay"
    "Clay is the smallest and sinks slowest, so it settles last, on top. Sand is biggest and sinks first.")
  (wrong "Silt"
    "Silt is the middle layer. The biggest particles sink first and end up at the bottom.")
  (hint "Which particles are biggest? They sink fastest."))
```

---

## Reading the layers

When the water is clear, measure each layer with a ruler. Compare each layer with the whole height of the soil.

```check
(number
  (ask "In a jar, the sand layer is 2 inches thick, silt is 1 inch and clay is 1 inch. How tall is all the soil, in inches?")
  (answer 4) (from "2 + 1 + 1") (unit "inches")
  (wrong-if 2 "That is only the sand. Add the silt and clay layers on top.")
  (hint "Add the 3 layers together."))
```

```check
(fraction
  (ask "What fraction of that soil is sand?")
  (answer 1 2) (equivalent)
  (from "2/4")
  (wrong-if (1 4) "1/4 is one of the thin layers. Sand is 2 inches out of 4.")
  (hint "Sand is 2 inches. The whole soil is 4 inches."))
```

---

## Loam

**Loam** is a soil with some sand, some silt and some clay, with none of them taking over. It drains well but still holds water and nutrients.

Many gardeners call loam the best soil for vegetables. A soil that is mostly sand, or mostly clay, needs more help.

```sources
(source "USDA Natural Resources Conservation Service, Soil Survey Manual: soil texture classes")
```

```check
(choice
  (ask "Which jar shows a loam?")
  (right "Some of each layer, none much thicker than the others")
  (wrong "Almost all sand, with a thin layer of silt"
    "That soil is mostly sand, so it is sandy. Loam has a fair share of each kind.")
  (wrong "Almost all clay, with a little sand"
    "That soil is mostly clay. Loam is a mix where no one kind takes over.")
  (hint "Loam is a mix with no one kind taking over."))
```

---

## A worked example

```example
(example
  (problem "A jar has 6 inches of soil. The sand layer is 3 inches. Is the soil sandy?")
  (step "Sand is 3 inches out of 6.")
  (step "That is 3/6, which is 1/2: half the soil is sand.")
  (step "Half is a lot, but the other half is silt and clay.")
  (answer "It has a lot of sand, but it is not mostly sand."))
```

---

## Now you finish one

A jar has 5 inches of soil. The clay layer is 4 inches.

```check
(choice
  (ask "What kind of soil is it?")
  (right "A clay soil" (true "4/5 > 1/2"))
  (wrong "A loam"
    "Loam has a fair share of each. Here clay is 4 inches out of 5: it takes over.")
  (wrong "A sandy soil"
    "The sand is at most 1 inch out of 5. Most of this soil is clay.")
  (hint "Clay is 4 inches out of 5. Is that most of the soil?"))
```

---

## Practice

```check
(choice
  (ask "You look at your jar after 10 minutes. The water is still cloudy. What should you do?")
  (right "Wait a day or more for the clay to settle")
  (wrong "Shake it again"
    "Shaking starts it all over. The cloudiness is clay, which settles slowly. Wait.")
  (wrong "Decide the soil has no clay"
    "Cloudy water means clay is still floating. Wait until the water is clear, then measure.")
  (hint "Which particles sink slowest?"))
```

```check
(text
  (ask "Type the name of a soil with some sand, some silt and some clay, and none of them taking over.")
  (accept "loam")
  (hint "It is 4 letters long.")
  (hint "l..m"))
```

A jar test lets soil settle in layers, sand at the bottom and clay on top, so you can see your soil's texture.
