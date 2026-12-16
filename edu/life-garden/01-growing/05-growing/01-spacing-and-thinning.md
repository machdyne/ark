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

# Lecture

## Room to grow

Plants need room to grow. Spacing is how far apart you set them.

Each crop needs its own spacing, and the seed packet tells you. It might
say 12 inches apart. That is about 30 centimeters.

Big plants need more room. Small plants need less.

```figure
(still
  (circle 90 100 34 'plant) (ring 90 100 34 'ink 1.5)
  (circle 230 100 34 'plant) (ring 230 100 34 'ink 1.5))
(if (>= (said) 1)
  (begin
    (arrow 160 100 128 100 'ink 1.5)
    (arrow 160 100 192 100 'ink 1.5)
    (text 160 50 "12 inches" 'small 'bold 'centre)))
(if (>= (said) 2)
  (begin
    (for-range 0 9
      (lambda (i)
        (circle (+ 60 (* 25 i)) 176 8 'plant)
        (ring (+ 60 (* 25 i)) 176 8 'ink 1)))
    (text 160 212 "small plants: less room" 'small 'centre)))
```

---

## Too close

Why not plant them close together, and get more?

Plants set too close fight for the same light, water and nutrients.

There is not enough for all of them. So they all grow small.

That is the mistake to avoid. More plants does not mean more food.

```figure
(still
  (frame 30 50 120 120 'ink 1.5)
  (frame 170 50 120 120 'ink 1.5))
(define big (if (>= (said) 2) 24 10))
(for-each (lambda (p) (circle (car p) (cadr p) big 'plant) (ring (car p) (cadr p) big 'ink 1))
  '((60 80) (120 80) (60 140) (120 140)))
(for-range 0 25
  (lambda (k)
    (let ((x (+ 182 (* 24 (modulo k 5)))) (y (+ 62 (* 24 (floor (/ k 5))))))
      (circle x y 8 'plant)
      (ring x y 8 'ink 1))))
(if (>= (said) 1) (text 160 36 "light, water, nutrients" 'small 'centre))
(if (>= (said) 2)
  (begin
    (text 90 194 "room" 'small 'centre)
    (text 230 194 "crowded" 'small 'centre)))
(if (>= (said) 3) (text 160 216 "more plants, not more food" 'small 'bold 'centre))
```

---

## Wet leaves

There is one more problem. Air cannot move between crowded plants.

So after rain, the leaves stay wet for a long time. Wet leaves catch
diseases more easily.

With room between them, air moves through, and the leaves dry off.

```figure
(still
  (gd-ground 0 170 320 50)
  (gd-sprout 130 170 10 4)
  (gd-sprout 160 170 10 4)
  (gd-sprout 190 170 10 4)
  (gd-sprout 220 170 10 4)
  (text 40 90 "air" 'small))
(define t (seconds))
(if (< (said) 2)
  (let ((x (+ 24 (* 50 (/ (modulo t 2) 2)))))
    (arrow x 110 (+ x 20) 110 'ink 1.5)))
(if (>= (said) 1)
  (begin
    (for-each (lambda (p) (circle (car p) (cadr p) 3 'paper) (ring (car p) (cadr p) 3 'ink 1))
      '((118 112) (150 120) (176 108) (206 116) (236 110)))
    (text 180 50 "leaves stay wet" 'small 'centre)))
(if (>= (said) 2) (text 180 212 "room lets air through" 'small 'centre))
```

---

## A bed seen from above

Here is a square bed, seen from above. Each side is 24 inches, or 2
feet.

Say the packet says 12 inches apart. Then 24 divided by 12 is 2. So 2
plants fit along each side.

That makes 2 rows of 2: 4 plants in all.

Now try 4 inches apart. Then 24 divided by 4 is 6. There are 6 rows of
6: 36 plants, each much smaller.

Here is a mistake to avoid. The number along one side is not the number
in the whole bed. Multiply the rows by the plants in each row.

```figure
(still
  (frame 30 24 192 192 'ink 2)
  (text 266 200 "24 in a side" 'tiny 'centre))
(define s (if (>= (said) 3) 4 12))
(define n (/ 24 s))
(define rows (if (= (said) 1) 1 n))
(if (>= (said) 1)
  (for-range 0 n
    (lambda (i)
      (for-range 0 rows
        (lambda (j)
          (circle (+ 30 (* 8 s (+ i 0.5))) (+ 24 (* 8 s (+ j 0.5))) (* 8 s 0.4) 'plant))))))
(if (>= (said) 1)
  (begin
    (text 266 60 (string-append (fmt s 0) " in") 'small 'bold 'centre)
    (text 266 76 "apart" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (text 266 120 (fmt (* n n) 0) 'big 'centre 'bold)
    (text 266 140 "plants" 'small 'centre)))
(if (>= (said) 4) (text 266 170 (string-append (fmt n 0) " x " (fmt n 0)) 'small 'bold 'centre))
```

---

## Along a row

Rows work the same way. Divide the length of the row by the spacing.

Say a row is 24 inches long, and the spacing is 4 inches. Each plant
gets its own piece of row, 4 inches long.

How many 4s are in 24? Six. So 6 plants fit.

Watch the units. If the row is in feet, change it to inches first. One
foot is 12 inches.

```figure
(still (text 160 70 "24 inches" 'small 'centre))
(line 40 80 280 80 'ink 1)
(if (>= (said) 1)
  (begin
    (gd-row 40 100 6 40 '())
    (text 60 144 "4 in" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (for-range 0 6
      (lambda (i)
        (circle (+ 60 (* 40 i)) 111 8 'plant)
        (ring (+ 60 (* 40 i)) 111 8 'ink 1)))
    (text 160 176 "24 / 4 = 6 plants" 'body 'bold 'centre)))
(if (>= (said) 3) (text 160 204 "1 foot = 12 inches" 'small 'centre))
```

---

## Thinning

Some seeds are tiny, like carrot seeds. They are hard to sow one at a
time, so they often come up much too close.

Then you thin them. Thinning means taking out the extra seedlings, so
the ones left are at the right spacing.

Packets often say something like thin to 2 inches apart.

```figure
(define (sd x)
  (line x 150 x 134 'ink 1.5)
  (gd-leaf x 136 10 -1 'plant)
  (gd-leaf x 136 10 1 'plant))
(still (gd-ground 0 150 320 70))
(define keep '(40 88 133 178 226 274))
(for-each sd keep)
(if (= (said) 0)
  (for-each sd '(52 61 75 98 110 121 145 155 166 190 204 213 240 252 262)))
(if (>= (said) 1) (text 160 60 "the extras are gone" 'small 'centre))
(if (>= (said) 2)
  (begin
    (arrow 110 112 90 112 'ink 1)
    (arrow 110 112 131 112 'ink 1)
    (text 110 100 "2 in" 'small 'bold 'centre)))
```

---

## Snip, do not pull

How do you take them out? Snip each extra seedling at the soil, with
small scissors. Handle the scissors with care.

Why not pull them? The seedlings are very close. Under the soil, their
roots touch and tangle.

Pull one, and you can tear the roots of the one you want to keep. A
snipped seedling does not grow back, and its neighbor stays safe.

```figure
(still
  (gd-ground 0 130 320 90)
  (line 140 130 140 96 'ink 2)
  (gd-leaf 140 98 18 -1 'plant)
  (gd-leaf 140 98 18 1 'plant))
(if (< (said) 2)
  (begin
    (line 170 130 170 96 'ink 2)
    (gd-leaf 170 98 18 -1 'plant)
    (gd-leaf 170 98 18 1 'plant))
  (gd-ln 170 130 170 124 2))
(if (= (said) 0)
  (begin
    (line 158 120 182 132 'ink 2)
    (line 158 132 182 120 'ink 2)
    (text 250 100 "snip" 'small 'centre)))
(if (>= (said) 1)
  (begin
    (gd-ln 140 130 150 172 1)
    (gd-ln 140 140 178 160 1)
    (gd-ln 170 130 160 174 1)
    (gd-ln 170 138 130 160 1)
    (gd-tag 220 160 "roots")))
(if (>= (said) 2) (gd-tag 100 206 "roots stay safe"))
```

---

## Carrots, slowly

Here is an example. A row of carrots is 12 inches long. The packet says
thin to 2 inches apart. How many carrots do you keep?

Keep one carrot for each 2 inches of row.

Twelve divided by 2 is 6. So you keep 6 carrots, about 2 inches apart.

All the other seedlings in that row get snipped.

```figure
(still (text 160 70 "a row 12 inches long" 'small 'centre))
(if (>= (said) 1)
  (begin
    (gd-row 40 100 6 40 '("2 in" "2 in" "2 in" "2 in" "2 in" "2 in"))))
(if (>= (said) 2)
  (begin
    (for-range 0 6
      (lambda (i)
        (let ((x (+ 60 (* 40 i))))
          (line x 98 x 86 'ink 1.5)
          (gd-leaf x 88 9 -1 'plant)
          (gd-leaf x 88 9 1 'plant))))
    (text 160 170 "12 / 2 = 6 to keep" 'body 'bold 'centre)))
(if (>= (said) 3) (text 160 200 "snip the rest" 'small 'centre))
```

---

## In short

Give each crop the spacing on its packet.

Too close, and plants fight for light, water and nutrients. They grow
small, and they catch diseases.

If seedlings come up crowded, thin them. Snip the extras at the soil.

```figure
(still (gd-ground 0 150 320 70))
(for-range 0 6
  (lambda (i)
    (let ((x (+ 40 (* 48 i))))
      (line x 150 x 128 'ink 1.5)
      (gd-leaf x 130 14 -1 'plant)
      (gd-leaf x 130 14 1 'plant))))
(text 160 60 "the packet's spacing" 'small 'bold 'centre)
(if (>= (said) 1) (text 160 84 "too close: small and sick" 'small 'centre))
(if (>= (said) 2)
  (for-range 0 5
    (lambda (i) (gd-ln (+ 64 (* 48 i)) 150 (+ 64 (* 48 i)) 146 1.5))))
(if (>= (said) 2) (gd-tag 100 200 "extras snipped"))
```
