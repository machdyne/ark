# Organic matter and compost

```lesson
(objective "Explain what organic matter and compost do for any soil.")
(minutes 20)
(keywords "organic matter" "compost")
```

You can explain why gardeners add rotted leaves and scraps to almost any soil.

**Organic matter** is anything in soil that was once alive: dead leaves, old roots, grass, and animal droppings. As it rots, it turns dark and crumbly.

Good garden soil has a lot of it. It makes the top of the soil darker.

```check
(choice
  (ask "Which of these is organic matter?")
  (right "Dead leaves rotting on the ground")
  (wrong "Sand"
    "Sand is tiny pieces of rock. Rock was never alive, so it is not organic matter.")
  (wrong "A stone"
    "A stone is rock, and was never alive. Organic matter comes from things that lived.")
  (hint "Organic matter was once alive."))
```

---

## What it does

Organic matter helps every kind of soil:

- In sandy soil, it holds water and nutrients like a sponge.
- In clay soil, it opens the soil up, so water drains and air gets in.
- As it rots, it slowly gives nutrients to plants.

```sources
(source "Colorado State University Extension, Colorado Master Gardener notes on soil")
```

```check
(choice
  (ask "How does organic matter help a sandy soil?")
  (right "It holds water and nutrients that would wash away")
  (wrong "It makes the soil drain even faster"
    "Sandy soil already drains too fast. Organic matter soaks up water like a sponge and holds it.")
  (wrong "It turns the sand into clay"
    "Sand stays sand. Organic matter fills in around it and holds water there.")
  (hint "What is the problem with sandy soil? Organic matter fixes it."))
```

---

## Clay soil

Clay particles pack tightly together. Bits of organic matter get between them. They make gaps for air and water.

So the same thing helps both: sandy soil holds more water, and clay soil drains better.

```check
(choice
  (ask "How does organic matter help a clay soil?")
  (right "It opens gaps, so water drains and air gets in")
  (wrong "It makes the clay hold even more water"
    "Clay already holds too much water. Organic matter opens it up, so extra water drains away.")
  (wrong "It does not help clay at all"
    "It helps clay a lot. It gets between the tight particles and makes room for air and water.")
  (hint "Clay packs tight. What does it need?"))
```

---

## Compost

**Compost** is plant scraps and other organic matter that have rotted until they are dark and crumbly. Good compost smells like earth, not bad.

You can make compost at home, from kitchen scraps and garden waste. The next lesson shows how.

Gardeners spread compost about 1 to 2 inches (2.5 to 5 cm) thick. Then they mix it into the top of the soil.

```sources
(source "University of Minnesota Extension, gardening guides: composting")
```

```check
(choice
  (ask "What is compost?")
  (right "Plant scraps rotted until they are dark and crumbly")
  (wrong "A kind of sand"
    "Sand is rock. Compost is organic matter: things that were once alive, rotted down.")
  (wrong "A chemical made in a factory"
    "Compost is made from scraps, by rotting. You can make it yourself at home.")
  (hint "It is a kind of organic matter."))
```

---

## Helpers in the soil

Earthworms eat organic matter and leave it mixed into the soil. Their tunnels let air and water in.

Many tiny living things in soil also feed on organic matter. Most are too small to see.

```check
(choice
  (ask "You find lots of earthworms in a garden bed. What does that tell you?")
  (right "The soil probably has plenty of organic matter")
  (wrong "The soil is bad and the worms must go"
    "Earthworms are helpers. They mix organic matter in and make tunnels for air and water.")
  (wrong "The soil is pure sand"
    "Worms need organic matter to eat. Pure sand has very little of it.")
  (hint "What do earthworms eat?"))
```

---

## A worked example

```example
(example
  (problem "Tess has clay soil. After rain it stays soggy for days. What can she do?")
  (step "Clay packs tight, so water cannot drain.")
  (step "Organic matter opens gaps in clay.")
  (step "So she can mix compost into the top of the soil.")
  (answer "Mix compost into the clay so it drains better."))
```

---

## Now you finish one

Raj has sandy soil. His plants droop a day after he waters them.

```check
(choice
  (ask "What should Raj add to his soil?")
  (right "Compost")
  (wrong "More sand"
    "More sand would make it drain even faster. Compost holds water like a sponge.")
  (wrong "Nothing: sandy soil cannot be helped"
    "Sandy soil can be helped a lot. Compost holds the water and nutrients that run out of it.")
  (hint "Which helps soil hold water?"))
```

---

## Practice

```check
(choice
  (several)
  (ask "Which of these does adding compost do? Choose all that are right.")
  (right "Helps sandy soil hold water")
  (right "Helps clay soil drain")
  (right "Gives plants nutrients slowly")
  (wrong "Turns clay into sand"
    "Compost does not change the rock particles. It fills in around them and changes how the soil works.")
  (hint "It helps both sandy soil and clay soil, in different ways."))
```

```check
(text
  (ask "Type the 2 words for anything in soil that was once alive.")
  (accept "organic matter")
  (hint "The first word starts with o.")
  (hint "organic m..."))
```

Organic matter, such as compost, helps sandy soil hold water and helps clay soil drain, and it feeds the soil.

# Lecture

## Once alive

Gardeners talk a lot about organic matter. It means anything in the soil that was once alive.

Dead leaves are organic matter. So are old roots, grass, and animal droppings.

Sand and stones are not. They are bits of rock, and rock was never alive.

As organic matter rots, it turns dark and crumbly. Good garden soil has a lot of it. That is why the top of good soil looks darker.

```figure
(still
  (gd-ground 0 130 320 90)
  (text 160 40 "once alive" 'body 'bold 'centre))
(if (>= (said) 1)
  (begin
    (gd-leaf 40 100 36 1 'plant)
    (text 58 120 "leaf" 'small 'centre)
    (path '(130 116 130 90) 'ink 1.5)
    (path '(138 116 142 88) 'ink 1.5)
    (path '(146 116 152 92) 'ink 1.5)
    (text 140 76 "grass" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (circle 250 104 14 'grey)
    (ring 250 104 14 'ink 1.5)
    (text 250 80 "stone: no" 'small 'centre)))
(if (>= (said) 3)
  (begin
    (rect 0 131 320 22 'ink)
    (gd-tag 110 196 "dark and crumbly")))
```

---

## Sandy soil: a sponge

Sandy soil has big grains, with big gaps between them. Water runs straight through. It carries nutrients away with it.

Organic matter fills in around the grains. It soaks up water like a sponge, and it holds on.

So the roots have water for longer. And the nutrients stay where the roots can reach them.

```figure
(still
  (for-range 0 12
    (lambda (k)
      (let ((x (+ 70 (* 60 (modulo k 4)))) (y (+ 70 (* 50 (floor (/ k 4))))))
        (circle x y 20 'warm)
        (ring x y 20 'ink 1)))))
(define t (seconds))
(if (= (said) 0)
  (for-range 0 3
    (lambda (i)
      (let ((x (+ 100 (* 60 i))) (y (+ 40 (modulo (+ (* 60 t) (* 50 i)) 170))))
        (circle x y 4 'paper)
        (ring x y 4 'ink 1)))))
(if (>= (said) 1)
  (for-range 0 6
    (lambda (k)
      (let ((x (+ 100 (* 60 (modulo k 3)))) (y (+ 95 (* 50 (floor (/ k 3))))))
        (circle x y 12 'plant)
        (circle x y 4 'paper)
        (ring x y 4 'ink 1)))))
(if (>= (said) 2) (text 160 210 "holds water" 'body 'bold 'centre))
```

---

## Clay soil: opening up

Clay is the opposite. Its tiny bits pack tightly together. Water cannot drain away, and air cannot get in.

Bits of organic matter get between the clay. They make gaps.

Now water drains down through the gaps. And air gets in, for the roots.

```figure
(still
  (rect 60 60 200 120 'earth)
  (frame 60 60 200 120 'ink 1.5)
  (text 160 46 "clay, packed tight" 'small 'centre))
(define t (seconds))
(if (>= (said) 1)
  (for-range 0 3
    (lambda (i)
      (let ((x (+ 100 (* 60 i))))
        (rect (- x 7) 61 14 118 'paper)
        (circle (- x 11) 100 6 'plant)
        (circle (+ x 11) 140 6 'plant)))))
(if (= (said) 0)
  (for-range 0 3
    (lambda (i)
      (let ((x (+ 100 (* 60 i))))
        (circle x 52 4 'paper)
        (ring x 52 4 'ink 1)))))
(if (>= (said) 2)
  (begin
    (for-range 0 3
      (lambda (i)
        (let ((x (+ 100 (* 60 i))) (y (+ 64 (modulo (+ (* 40 t) (* 37 i)) 112))))
          (ring x y 4 'ink 1))))
    (text 160 208 "drains, air gets in" 'body 'bold 'centre)))
```

---

## One fix for both

So the same thing helps both kinds of soil. That is a little surprising.

Sandy soil holds more water. Clay soil drains better.

And there is more. As organic matter rots, it slowly gives nutrients to plants.

```figure
(still
  (text 90 60 "sandy soil" 'body 'centre)
  (text 230 60 "clay soil" 'body 'centre)
  (gd-ground 0 170 320 50))
(text 160 110 "+ organic matter" 'small 'bold 'centre)
(if (>= (said) 1)
  (begin
    (text 90 146 "holds more" 'small 'centre)
    (text 230 146 "drains better" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (for-range 0 4
      (lambda (i)
        (let ((x (+ 60 (* 64 i))) (y (- 210 (modulo (+ (* 10 (seconds)) (* 9 i)) 34))))
          (rect x y 6 6 'paper)
          (frame x y 6 6 'ink 1))))
    (text 160 36 "nutrients, slowly" 'small 'centre)))
```

---

## Compost

Compost is plant scraps and other organic matter, rotted until it is dark and crumbly.

Good compost smells like earth. It should not smell bad.

You can make compost at home, from kitchen scraps and garden waste. The next lesson shows you how.

```figure
(still
  (poly '(170 180 200 120 250 104 290 180) 'earth)
  (line 160 180 300 180 'ink 2)
  (text 230 204 "compost" 'small 'bold 'centre))
(if (>= (said) 1) (text 230 80 "smells like earth" 'small 'centre))
(if (>= (said) 2)
  (begin
    (circle 60 130 14 'warm)
    (ring 60 130 14 'ink 1)
    (gd-leaf 70 160 30 1 'plant)
    (text 70 204 "scraps" 'small 'centre)
    (arrow 110 150 160 150 'ink 1.5)))
```

---

## Spreading it

Gardeners spread compost on top of the soil, about one to two inches thick. That is about two and a half to five centimeters.

Then they mix it into the top of the soil. Roots grow there, so that is where it helps most.

When you finish, wash your hands. You have been handling soil.

```figure
(still (gd-ground 0 150 320 70))
(if (= (said) 0)
  (begin
    (rect 40 132 240 18 'ink)
    (line 40 132 280 132 'ink 2)
    (text 160 116 "1 to 2 inches" 'small 'bold 'centre)))
(if (>= (said) 1)
  (begin
    (for-range 0 16
      (lambda (k)
        (rect (+ 44 (* 15 k)) (+ 156 (* 9 (modulo k 3))) 8 5 'ink)))
    (text 160 116 "mixed into the top" 'small 'bold 'centre)))
(if (>= (said) 2) (gd-tag 100 206 "wash your hands"))
```

---

## Helpers in the soil

You are not the only one who mixes the soil. Earthworms eat organic matter. They leave it mixed into the soil.

As they move, worms dig tunnels. The tunnels let air and water in.

Many tiny living things in the soil also feed on organic matter. Most are too small to see.

So finding lots of earthworms is a good sign. The soil probably has plenty of organic matter.

```figure
(still (gd-ground 0 70 320 150))
(define t (seconds))
(define hx (+ 60 (modulo (* 20 t) 200)))
(if (>= (said) 1) (line 60 140 hx 140 'paper 6))
(for-range 0 6
  (lambda (i)
    (let ((x (- hx (* 7 i))))
      (circle x (+ 140 (* 3 (sin (+ (* 4 t) i)))) 7 'paper)
      (circle x (+ 140 (* 3 (sin (+ (* 4 t) i)))) 5 'warm))))
(text 160 54 "an earthworm" 'small 'centre)
(if (>= (said) 1) (gd-tag 40 196 "tunnel: air, water"))
(if (>= (said) 2)
  (for-each (lambda (p) (dot (car p) (cadr p) 'paper))
    '((50 100) (90 180) (150 104) (210 176) (260 100) (290 160))))
(if (>= (said) 3) (gd-tag 200 196 "good sign"))
```

---

## A soggy bed, slowly

Here is an example. Tess has clay soil. After rain, her bed stays soggy for days. What can she do?

Think it through. Clay packs tight, so the water cannot drain.

Organic matter opens gaps in clay.

So she can mix compost into the top of her soil. Then the water drains away.

```figure
(still (gd-ground 0 140 320 80))
(if (<= (said) 2)
  (begin
    (rect 70 132 180 8 'cool)
    (line 70 132 250 132 'ink 1)
    (text 160 116 "soggy for days" 'small 'centre)))
(if (>= (said) 1) (gd-tag 30 190 "clay: tight"))
(if (= (said) 2) (gd-tag 190 190 "gaps help"))
(if (>= (said) 3)
  (begin
    (for-range 0 14 (lambda (k) (rect (+ 70 (* 13 k)) (+ 146 (* 8 (modulo k 3))) 7 5 'ink)))
    (gd-tag 190 190 "compost in")
    (text 160 116 "drains" 'small 'bold 'centre)))
```

---

## In short

Organic matter is anything in soil that was once alive. Compost is organic matter, rotted dark and crumbly.

It helps sandy soil hold water. It helps clay soil drain.

And it feeds plants slowly, and feeds the worms.

Now try the questions.

```figure
(text 160 60 "once alive: organic matter" 'small 'bold 'centre)
(if (>= (said) 1)
  (begin
    (text 160 100 "sandy: holds water" 'body 'centre)
    (text 160 130 "clay: drains" 'body 'centre)))
(if (>= (said) 2) (text 160 170 "feeds plants and worms" 'body 'centre))
```
