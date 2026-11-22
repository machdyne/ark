# Making compost

```lesson
(objective "Build a compost pile from greens and browns, keep it damp and turn it.")
(minutes 25)
(keywords "decompose" "greens (in compost)" "browns (in compost)")
```

You can build a compost pile and keep it working.

To **decompose** is to rot and break down into smaller and smaller bits. In a compost pile, tiny living things, too small to see, do this work. Worms and bugs help.

Those tiny living things need 4 things: food, water, air and time.

```check
(choice
  (ask "What makes the scraps in a compost pile decompose?")
  (right "Tiny living things that feed on them")
  (wrong "The sun melting them"
    "Sun does not melt leaves and peels. Tiny living things eat them and break them down.")
  (wrong "Rain washing them away"
    "Rain keeps the pile damp, but it does not wash the scraps away. Living things break them down.")
  (hint "Compost needs food, water, air and time. Who needs food?"))
```

---

## Greens and browns

The pile needs 2 kinds of scraps.

**Greens** are fresh, moist scraps: fruit and vegetable peels, fresh grass clippings, coffee grounds, plant trimmings. They are not always green in color.

**Browns** are dry, dead scraps: dry leaves, straw, small twigs, shredded paper and cardboard.

Many guides say to use more browns than greens.

```sources
(source "University of Minnesota Extension, gardening guides: composting")
```

```check
(choice
  (ask "Is a pile of dry autumn leaves greens or browns?")
  (right "Browns")
  (wrong "Greens"
    "Greens are fresh and moist. Dry, dead leaves are browns, whatever their color.")
  (hint "Is it fresh and moist, or dry and dead?"))
```

```check
(choice
  (ask "Is a brown banana peel greens or browns?")
  (right "Greens")
  (wrong "Browns"
    "It looks brown, but it is a fresh, moist food scrap. Fresh, moist scraps are greens.")
  (hint "Ignore the color. Is it moist and fresh, or dry?"))
```

---

## What to leave out

Some things do not belong in a home compost pile:

- meat, fish, bones, milk, cheese and oily food: they smell and bring rats and other animals;
- dog and cat droppings: they can carry germs;
- sick plants, and plants with ripe seeds, which can spread.

```sources
(source "University of Minnesota Extension, gardening guides: composting")
```

```check
(choice
  (ask "Which of these should you leave out of a home compost pile?")
  (right "Leftover chicken")
  (wrong "Apple cores"
    "Apple cores are fruit scraps: good greens for compost.")
  (wrong "Shredded newspaper"
    "Shredded paper is a good brown.")
  (hint "Which one would smell and bring animals?"))
```

---

## Building the pile

```warn
(warn "Gloves and clean hands" "Compost and soil have germs in them. Wear gloves when you work with compost, and wash your hands with soap afterwards.")
```

Lay the scraps in layers: browns, then greens, then browns again. Each time you add greens, cover them with browns.

Keep the pile as damp as a sponge that has been squeezed out. Add water if it is dry.

```figure
(gd-pile 70 210 140 '((b 26) (g 14) (b 26) (g 14) (b 26) (g 14) (b 22)))
(text 140 40 "a compost pile" 'body 'centre)
(caption "Layers of browns and greens")
```

```check
(choice
  (ask "You squeeze a handful of the pile. It is dry and dusty. What should you do?")
  (right "Add water")
  (wrong "Add more dry leaves"
    "Dry leaves would make it drier. The tiny living things need water: aim for a squeezed-out sponge.")
  (wrong "Nothing: compost should be dry"
    "The living things that make compost need water. A dry pile hardly rots at all.")
  (hint "Compost needs food, water, air and time. Which is missing?"))
```

---

## Turning

Turning the pile means mixing it with a garden fork, moving the outside to the middle. Turning lets air in, and the pile rots faster.

Compost is ready when it is dark and crumbly, smells like earth, and you can no longer tell what the scraps were. That can take from a few months to a year or more.

```sources
(source "University of Minnesota Extension, gardening guides: composting")
```

```check
(choice
  (ask "A pile smells bad and is slimy and wet. What can you do?")
  (right "Mix in browns and turn it to let air in")
  (wrong "Add more greens"
    "Greens are moist, so they make it wetter. Browns soak up water, and turning brings in air.")
  (wrong "Pour on more water"
    "It is already too wet. Water fills the gaps where air should be.")
  (hint "A slimy pile has too much water and too little air."))
```

---

## A worked example

```example
(example
  (problem "Your guide says 2 buckets of browns for each bucket of greens. You have 2 buckets of greens. How many buckets of browns do you need?")
  (step "Each bucket of greens needs 2 buckets of browns.")
  (step "You have 2 buckets of greens.")
  (step "2 times 2 is 4.")
  (answer "4 buckets of browns."))
```

---

## Now you finish one

```check
(number
  (ask "The same guide: 2 buckets of browns for each bucket of greens. You have 3 buckets of greens. How many buckets of browns do you need?")
  (answer 6) (from "2 * 3") (unit "buckets")
  (wrong-if 5 "That adds 2 and 3. Each bucket of greens needs 2 buckets of browns: 3 times 2.")
  (wrong-if 3 "That is the same as the greens. The guide says twice as many browns.")
  (hint "Each bucket of greens needs 2 of browns.")
  (hint "3 groups of 2."))
```

---

## Practice

```check
(choice
  (several)
  (ask "Which are greens? Choose all that are right.")
  (right "Carrot peels")
  (right "Fresh grass clippings")
  (right "Coffee grounds")
  (wrong "Straw"
    "Straw is dry and dead, so it is a brown.")
  (wrong "Cardboard"
    "Cardboard is dry, so it is a brown. Tear it into small pieces first.")
  (hint "Greens are fresh and moist."))
```

```check
(choice
  (ask "How can you tell compost is ready?")
  (right "It is dark and crumbly and smells like earth")
  (wrong "It is hot and you can still see the peels"
    "If you can still see the scraps, it is not done. Ready compost is dark and crumbly.")
  (wrong "It has been 1 week"
    "One week is far too short. Compost takes months.")
  (hint "Can you still tell what the scraps were?"))
```

A compost pile needs greens and browns in layers, kept damp and turned for air, until it is dark and crumbly.
