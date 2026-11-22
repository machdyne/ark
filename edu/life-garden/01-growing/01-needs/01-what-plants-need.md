# What plants need

```lesson
(objective "Name the 5 things a plant needs: light, water, air, soil and nutrients, and say that a plant makes its own food from light.")
(minutes 20)
(keywords "photosynthesis" "nutrient")
```

You can name the 5 things every garden plant needs to grow.

A plant needs:

1. light,
2. water,
3. air,
4. soil (or something else to hold its roots),
5. a few things from the soil that help it grow.

Take one away, and the plant grows badly or dies.

```figure
(gd-ground 0 150 320 60)
(gd-sprout 160 150 12 4)
(circle 40 40 18 'accent)
(ring 40 40 18 'ink 1.5)
(arrow 64 52 128 80 'ink 1.5)
(text 64 34 "light" 'small)
(arrow 270 70 196 92 'ink 1.5)
(text 230 60 "air" 'small)
(gd-tag 222 192 "water")
(gd-ln 218 186 172 178 1.5)
(caption "Light, air and water reach the plant.")
```

```check
(choice
  (ask "Which of these does a garden plant NOT need?")
  (right "Darkness all day")
  (wrong "Water"
    "Every plant needs water. Without it, the plant droops and dies.")
  (wrong "Light"
    "Plants need light to grow. A plant kept in the dark goes pale and weak.")
  (wrong "Air"
    "Plants need air too. They take in a gas from the air through their leaves.")
  (hint "Think of a plant left in a dark cupboard."))
```

---

## A plant makes its own food

You eat food to grow. A plant does not eat. It makes its own food.

The leaves use light to turn water and air into sugar. This is called **photosynthesis**. The sugar is the plant's food.

The water comes up from the soil. The air goes in through tiny holes in the leaves.

```sources
(source "University of Minnesota Extension, gardening guides")
```

```check
(choice
  (ask "Where does a plant's food come from?")
  (right "The plant makes it in its leaves, using light")
  (wrong "The plant eats it from the soil"
    "Plants do not eat soil. A tree in a pot grows big, but the soil hardly goes down. The plant makes its food from light, water and air.")
  (wrong "The gardener feeds it"
    "A gardener can help the soil, but no one gives a plant its food. The plant makes sugar in its own leaves.")
  (hint "Which part of the plant catches the light?"))
```

---

## Help from the soil

Plants also need small amounts of things from the soil. A **nutrient** is one of these. The roots take nutrients in with water.

Nutrients are not the plant's food. The energy in food comes from light. The plant needs nutrients to build healthy leaves, stems and roots.

A plant short of a nutrient often has yellow or small leaves.

```sources
(source "University of Minnesota Extension, gardening guides")
```

```check
(choice
  (ask "How does a plant take in nutrients?")
  (right "Through its roots, with water from the soil")
  (wrong "Through its leaves, from the light"
    "Light gives the energy for food. Nutrients come from the soil, taken in by the roots with water.")
  (wrong "Through its flowers"
    "Flowers are for making seeds. The roots take in water and the nutrients in it.")
  (hint "Which part of the plant is in the soil?"))
```

---

## Roots need air too

Soil is full of tiny spaces. Some hold water, and some hold air.

Roots need that air. If soil stays soaked for days, the spaces fill with water. Then the roots cannot breathe, and they rot.

So more water is not always better.

```check
(choice
  (ask "A pot has no hole in the bottom. Water fills it up and stays. What happens to the roots?")
  (right "They get too little air and can rot")
  (wrong "They grow faster with so much water"
    "Water is good only up to a point. When it fills every space in the soil, the roots get no air and start to rot.")
  (wrong "Nothing, roots live under water"
    "Most garden plants are not water plants. Their roots need air from the spaces in the soil.")
  (hint "What fills the tiny spaces in the soil when it is soaked?"))
```

---

## A worked example

```example
(example
  (problem "Sam keeps a young bean plant in a dark cupboard for a week. It gets water. What happens?")
  (step "The plant has water, air and soil.")
  (step "It has no light, so its leaves cannot make food.")
  (step "It grows pale, thin and floppy, and then it dies.")
  (answer "Without light, the plant cannot make food, so it grows weak and pale."))
```

---

## Now you finish one

Mia puts a plant in a sunny window. She forgets to water it for 2 weeks in summer.

```check
(choice
  (ask "What is the plant missing?")
  (right "Water")
  (wrong "Light"
    "The window is sunny, so the plant has light. It is missing the water it needs to make food and stay firm.")
  (wrong "Nothing: sun is all a plant needs"
    "Sun is only 1 of the 5 needs. Without water, leaves cannot make food, and the plant droops.")
  (hint "Go through the 5 needs. Which one did Mia forget?"))
```

---

## Practice

```check
(text
  (ask "Type the word for how a plant uses light to make its food.")
  (accept "photosynthesis")
  (hint "It starts with photo, which means light.")
  (hint "photo...synthesis"))
```

```check
(choice
  (ask "A plant has small yellow leaves. It gets light, water and air. What could be wrong?")
  (right "The soil is short of a nutrient")
  (wrong "It has too much light"
    "Garden plants in sunny spots usually have green leaves. Small yellow leaves often mean a nutrient is missing from the soil.")
  (wrong "It needs to eat more soil"
    "Plants do not eat soil. They take nutrients from it, and here one may be missing.")
  (hint "The plant has 3 of its needs. What else does it take from the soil?"))
```

---

```check
(choice
  (several)
  (ask "Which 3 things does a leaf use to make sugar? Choose all that are right.")
  (right "Light")
  (right "Water")
  (right "Air")
  (wrong "Soil"
    "Soil holds the roots and gives nutrients and water. The sugar itself is made from light, water and air.")
  (hint "Light gives the energy. Which 2 things does it turn into sugar?"))
```

A plant needs light, water, air, soil and nutrients, and it makes its own food from light by photosynthesis.
