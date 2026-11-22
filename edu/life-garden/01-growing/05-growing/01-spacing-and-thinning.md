# Spacing and thinning

```lesson
(objective "Space plants as the packet says and thin seedlings to that spacing.")
(minutes 25)
(keywords "spacing (of plants)" "thinning (seedlings)")
```

You can give each plant the room it needs.

**Spacing** is how far apart plants are set. Each crop needs its own spacing. The seed packet tells you, for example "12 inches (30 cm) apart".

Plants set too close fight for light, water and nutrients. They all grow small. Air cannot move between them, so leaves stay wet and catch diseases.

```sources
(source "University of Minnesota Extension, vegetable gardening guides")
```

```check
(choice
  (ask "What happens when lettuce plants are set much too close?")
  (right "They crowd each other, and all of them grow small")
  (wrong "You get more lettuce, because there are more plants"
    "More plants does not mean more food. Crowded plants share the same light, water and nutrients, so each grows small.")
  (wrong "Nothing: plants do not mind being close"
    "Plants compete for light, water and nutrients. Crowded ones grow small and catch diseases more.")
  (hint "Each plant needs light, water and nutrients. What if they share?"))
```

---

## A bed seen from above

This bed is 2 feet (24 inches, about 60 cm) on each side. Choose a spacing to fill it.

```figure
(define c (choice 'sp '("3 in" "4 in" "6 in" "12 in") "Spacing"))
(define s (list-ref '(3 4 6 12) c))
(define n (/ 24 s))
(define u 8)
(define x0 30)
(define y0 24)
(frame x0 y0 192 192 'ink 2)
(for-range 0 n (lambda (i)
  (for-range 0 n (lambda (j)
    (circle (+ x0 (* u s (+ i 0.5))) (+ y0 (* u s (+ j 0.5))) (* u s 0.4) 'plant)))))
(text 272 110 (fmt (* n n) 0) 'big 'centre 'bold)
(text 272 130 "plants" 'small 'centre)
(caption "A bed 24 inches on each side")
```

```check
(number
  (ask "Set the spacing to 6 inches. How many plants fit in the bed?")
  (answer 16) (from "(24/6)^2") (unit "plants")
  (wrong-if 4 "4 is how many fit along one side. There are 4 rows of 4.")
  (wrong-if 24 "24 is the side in inches. Count the circles: 4 rows of 4.")
  (hint "24 inches divided by 6 is 4 along each side.")
  (hint "4 rows of 4 plants."))
```

---

## Along a row

To space plants along a row, divide the length of the row by the spacing.

```check
(number
  (ask "A row is 3 feet (36 inches) long. Bean plants are spaced 6 inches apart, each in its own 6-inch piece of row. How many plants fit?")
  (answer 6) (from "36 / 6") (unit "plants")
  (wrong-if 3 "3 is the length in feet. Use inches: 36 divided by 6.")
  (wrong-if 42 "That adds 36 and 6. Divide the row into 6-inch pieces: 36 divided by 6.")
  (hint "How many 6s are in 36?"))
```

---

## Thinning

Tiny seeds are hard to sow one at a time, so they often come up too close. Then you thin them.

**Thinning** means taking out the extra seedlings, so the ones left are at the right spacing. Packets often say "thin to 2 inches (5 cm) apart".

Snip the extra seedlings at the soil with small scissors. Pulling them can tear the roots of the ones you keep.

```sources
(source "University of Minnesota Extension, vegetable gardening guides")
```

```check
(choice
  (ask "Why do gardeners snip extra seedlings instead of pulling them?")
  (right "Pulling can disturb the roots of the seedlings left behind")
  (wrong "Snipped seedlings grow back"
    "A seedling snipped at the soil does not grow back. That is the point: it is gone, and its neighbors are not disturbed.")
  (wrong "Pulled seedlings poison the soil"
    "They do not poison anything. But their roots are tangled with the ones you keep, and pulling tears them.")
  (hint "The seedlings are very close. Their roots touch."))
```

---

## A worked example

```example
(example
  (problem "A row of carrots is 12 inches long. The packet says thin to 2 inches apart. How many carrots do you keep?")
  (step "Keep 1 carrot for each 2 inches of row.")
  (step "12 divided by 2 is 6.")
  (step "So keep 6 carrots, about 2 inches apart.")
  (answer "Keep 6 carrots."))
```

---

## Now you finish one

```check
(number
  (ask "A 12-inch row of radishes has 20 seedlings. Thin to 2 inches apart: keep 6. How many do you snip out?")
  (answer 14) (from "20 - 12/2") (unit "seedlings")
  (wrong-if 6 "6 is how many you keep. Take that from the 20 there are.")
  (wrong-if 10 "That is 20 divided by 2. You keep 6, so snip out 20 minus 6.")
  (hint "There are 20. You keep 6.")
  (hint "20 - 6"))
```

---

## Practice

```check
(choice
  (ask "A packet says \"thin to 4 inches apart\". When you thin, what are you doing?")
  (right "Removing extra seedlings so the rest are 4 inches apart")
  (wrong "Watering less, so the plants stay thin"
    "Thinning is about the number of plants, not water. Remove extras so the rest have room.")
  (wrong "Cutting the leaves off so the plants are thinner"
    "You keep the leaves on the plants you keep. Thinning removes whole extra seedlings.")
  (hint "Thinning makes the row less crowded."))
```

```check
(number
  (ask "Tomato plants are spaced 2 feet (24 inches) apart, each in its own 24-inch piece of row. How many fit in a row 8 feet (96 inches) long?")
  (answer 4) (from "96 / 24") (unit "plants")
  (wrong-if 48 "That is 96 divided by 2. Use the same units: 96 inches divided by 24 inches.")
  (hint "How many 2-foot pieces are in 8 feet?"))
```

Give each crop the spacing on its packet, and thin crowded seedlings to that spacing by snipping the extras.
