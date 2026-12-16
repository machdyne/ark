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

# Lecture

## Five needs

You need food, water and air to grow. A plant is alive too, so it
needs things as well.

Watch this seed. It puts down a root, then a shoot, then leaves. To do
all that, it needs five things.

The five are light, water, air, soil, and nutrients. A nutrient is
something from the soil that helps a plant grow.

Take one away, and the plant grows badly, or it dies.

```figure
(still (gd-ground 0 160 320 60))
(define st (if (= (said) 0) 0
  (if (= (said) 1) (+ 1 (modulo (floor (/ (seconds) 1.2)) 4)) 4)))
(gd-sprout 110 160 12 st)
(if (>= (said) 2)
  (begin
    (text 210 60 "light" 'small)
    (text 210 80 "water" 'small)
    (text 210 100 "air" 'small)
    (text 210 120 "soil" 'small)
    (text 210 140 "nutrients" 'small)))
(if (>= (said) 3) (line 204 76 252 76 'ink 2))
```

---

## Light

Light comes first. Outdoors, it comes from the sun.

The leaves catch the light. That is why most leaves are wide and flat.
A plant on a windowsill even bends toward the window.

Keep a plant in the dark, and it grows pale, thin and floppy. That is
why most vegetables grow best in a sunny spot.

```figure
(still
  (gd-ground 0 160 320 60)
  (circle 40 44 14 'accent)
  (ring 40 44 14 'ink 1.5)
  (text 40 80 "sun" 'small 'centre)
  (gd-sprout 140 160 12 4))
(if (>= (said) 1)
  (begin
    (arrow 60 56 112 96 'ink 1.5)
    (text 140 50 "leaves catch it" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (frame 222 60 66 100 'ink 1.5)
    (line 255 160 255 88 'ink 1)
    (gd-leaf 255 90 12 -1 'grey)
    (gd-leaf 255 90 12 1 'grey)
    (text 255 48 "in the dark" 'small 'centre)))
```

---

## Water

Water comes from the soil. Rain or a watering can puts it there.

The roots soak it up. Then it moves up the stem, all the way to the
leaves.

Water also keeps a plant firm. Without it, the leaves go soft and hang
down. The plant droops.

```figure
(still
  (gd-ground 0 160 320 60)
  (gd-sprout 120 160 12 4)
  (text 120 56 "watered" 'small 'centre))
(define t (seconds))
(if (= (said) 0)
  (for-range 0 4
    (lambda (i)
      (let ((x (+ 60 (* 40 i))) (y (+ 40 (modulo (+ (* 50 t) (* 27 i)) 110))))
        (circle x y 3 'paper)
        (ring x y 3 'ink 1)))))
(if (>= (said) 1)
  (for-range 0 3
    (lambda (i)
      (let ((y (- 200 (modulo (+ (* 30 t) (* 40 i)) 120))))
        (circle 120 y 4 'paper)
        (ring 120 y 4 'ink 1)))))
(if (>= (said) 2)
  (begin
    (path '(250 160 250 116 262 98 276 102) 'ink 2)
    (poly '(262 100 254 112 256 128 266 112) 'plant)
    (poly '(276 102 282 116 280 132 274 116) 'plant)
    (text 262 76 "dry" 'small 'centre)))
```

---

## Air

Air is easy to forget, because you cannot see it. But a plant needs it
too.

A leaf has tiny holes, far too small to see. A gas from the air goes in
through them.

So a leaf is busy. It catches light from above, gets water from below,
and takes in air.

```figure
(still (gd-leaf 40 170 240 1 'plant))
(define holes '((100 150) (130 125) (170 115) (205 135) (235 108)))
(define t (seconds))
(if (>= (said) 1)
  (begin
    (for-each (lambda (h) (circle (car h) (cadr h) 4 'paper) (ring (car h) (cadr h) 4 'ink 1)) holes)
    (for-range 0 5
      (lambda (i)
        (let ((h (list-ref holes i)))
          (dot (car h) (+ (- (cadr h) 40) (modulo (+ (* 20 t) (* 7 i)) 36)) 'ink))))
    (text 40 50 "air" 'small)
    (gd-tag 150 212 "tiny holes")))
(if (>= (said) 2)
  (begin
    (text 280 44 "light" 'small 'right)
    (arrow 262 50 242 78 'ink 1.5)
    (line 40 170 28 214 'ink 2)
    (text 46 212 "water" 'small)))
```

---

## Making food

Here is the big idea. You eat food to grow. A plant does not eat. It
makes its own food.

In the leaves, light is used to turn water and air into sugar. The
sugar is the plant's food.

This is called photosynthesis. Photo means light. Synthesis means
putting together.

People often think a plant eats soil. It does not. A tree in a pot can
grow big, and the soil in the pot hardly goes down.

```figure
(still (gd-leaf 90 140 140 1 'plant))
(if (>= (said) 1)
  (begin
    (text 40 50 "light" 'small)
    (arrow 66 56 128 100 'ink 1.5)
    (text 30 172 "water" 'small)
    (arrow 68 166 128 130 'ink 1.5)
    (text 280 60 "air" 'small 'right)
    (arrow 268 66 212 100 'ink 1.5)
    (arrow 204 108 238 136 'ink 1.5)
    (gd-tag 240 152 "sugar")))
(if (>= (said) 2) (text 170 198 "photosynthesis" 'body 'bold 'centre))
(if (>= (said) 3) (text 170 216 "not eaten from soil" 'small 'centre))
```

---

## Help from the soil

So what is the soil for? First, it holds the roots, so the plant stands
up.

Second, the soil has nutrients in it. The roots take them in with the
water.

Nutrients are not food. The energy in food comes from light. Nutrients
are more like building parts, for healthy leaves, stems and roots.

A plant needs only small amounts. But if one is short, the leaves are
often small and yellow.

```figure
(still
  (gd-ground 0 130 320 90)
  (gd-sprout 100 130 12 4))
(define t (seconds))
(if (= (said) 0) (gd-tag 150 204 "holds the roots"))
(if (>= (said) 1)
  (for-range 0 3
    (lambda (i)
      (let* ((f (modulo (+ (/ t 3) (/ i 3)) 1))
             (x0 (list-ref '(30 170 50) i))
             (y0 (list-ref '(200 196 160) i))
             (x (lerp x0 100 f))
             (y (lerp y0 166 f)))
        (rect x y 6 6 'paper)
        (frame x y 6 6 'ink 1)))))
(if (>= (said) 2) (text 230 40 "building parts" 'small 'centre))
(if (>= (said) 3)
  (begin
    (line 240 130 240 92 'ink 1.5)
    (gd-leaf 240 94 14 -1 'grey)
    (gd-leaf 240 94 14 1 'grey)
    (text 240 72 "small, yellow" 'small 'centre)))
```

---

## Roots need air too

Look very closely at soil. It is made of tiny bits, with spaces between
them.

Some spaces hold water. Some hold air. The roots need both.

If the soil stays soaked for days, water fills every space. The roots
cannot breathe, and they rot.

So more water is not always better. A pot needs a hole in the bottom,
so extra water can run out.

```figure
(still (text 160 36 "soil, close up" 'small 'centre))
(if (>= (said) 2) (rect 40 50 240 132 'cool))
(if (= (said) 1)
  (begin
    (circle 88 94 9 'cool)
    (circle 184 138 9 'cool)
    (circle 232 94 9 'cool)
    (circle 136 138 9 'cool)))
(for-range 0 15
  (lambda (k)
    (let ((x (+ 64 (* 48 (modulo k 5)))) (y (+ 72 (* 44 (floor (/ k 5))))))
      (circle x y 20 'earth)
      (ring x y 20 'ink 1))))
(if (= (said) 1)
  (begin
    (rect 60 200 12 12 'cool)
    (frame 60 200 12 12 'ink 1)
    (text 78 211 "water" 'small)
    (frame 170 200 12 12 'ink 1)
    (text 188 211 "air" 'small)))
(if (= (said) 2) (text 160 212 "soaked: no air for roots" 'small 'centre))
(if (>= (said) 3) (text 160 212 "let extra water drain out" 'small 'centre))
```

---

## A plant in a cupboard

Here is an example, slowly. Sam keeps a young bean plant in a dark
cupboard for a week. He gives it water. What happens?

Go through the five needs. Water: yes. Air: yes. Soil: yes, with
nutrients in it.

Light: no. Without light, the leaves cannot make food.

So the plant uses up what it had. It grows pale, thin and floppy, and
then it dies.

```figure
(still
  (frame 186 40 108 176 'ink 2)
  (gd-ground 190 170 100 44))
(if (>= (said) 1)
  (begin
    (text 30 64 "water: yes" 'small)
    (text 30 88 "air: yes" 'small)
    (text 30 112 "soil: yes" 'small)))
(if (>= (said) 2) (text 30 144 "light: no" 'body 'bold))
(if (< (said) 3)
  (gd-sprout 240 170 12 4)
  (begin
    (path '(240 170 240 110 252 96 264 100) 'ink 1)
    (gd-leaf 264 100 12 1 'grey)
    (gd-leaf 252 98 12 -1 'grey)
    (text 30 190 "pale, thin, floppy" 'small)))
```

---

## In short

A plant needs five things: light, water, air, soil, and nutrients.

It makes its own food in its leaves, from light, water and air. That is
photosynthesis.

Next come the questions. Each time, go through the five needs.

```figure
(still
  (gd-ground 0 170 320 50)
  (gd-sprout 160 170 12 4)
  (circle 40 40 12 'accent)
  (ring 40 40 12 'ink 1.5))
(text 30 76 "light" 'small)
(text 280 90 "air" 'small 'right)
(text 30 140 "water" 'small)
(gd-tag 40 204 "soil")
(gd-tag 200 204 "nutrients")
(if (>= (said) 1) (text 170 50 "photosynthesis" 'body 'bold 'centre))
```
