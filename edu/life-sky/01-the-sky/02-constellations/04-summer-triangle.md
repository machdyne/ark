# The Summer Triangle

```lesson
(objective "Find the Summer Triangle of Vega, Deneb and Altair.")
(minutes 15)
(keywords "Summer Triangle" "Vega" "Deneb" "Altair")
```

On summer evenings in the north, 3 bright stars make a big triangle
high in the sky. It is the **Summer Triangle**. It is an asterism: each
of its stars is in a different constellation.

- **Vega**, the brightest of the 3, is in Lyra, the Lyre (a small harp).
- **Deneb** is in Cygnus, the Swan.
- **Altair** is in Aquila, the Eagle.

```figure
(define named (toggle 'names "Constellations" #f))
(define p (sk-chart sk-tri sk-tri-l 19.6 27 160 112 4.5))
(define (at i) (list-ref p i))
(text (+ (car (at 0)) 10) (+ (cadr (at 0)) 4) (if named "Vega (Lyra)" "Vega") 'small 'bold)
(text (- (car (at 1)) 10) (+ (cadr (at 1)) 4) (if named "Deneb (Cygnus)" "Deneb") 'small 'bold 'right)
(text (+ (car (at 2)) 10) (+ (cadr (at 2)) 4) (if named "Altair (Aquila)" "Altair") 'small 'bold)
(caption "The Summer Triangle, as star charts show it: north at the top.")
```

```sources
(source "The Bright Star Catalogue, 5th revised edition (Hoffleit and Warren, Yale University Observatory, 1991): positions and brightness of the stars drawn")
(source "International Astronomical Union, The Constellations (iau.org): Lyra, Cygnus and Aquila")
```

```check
(choice
  (ask "Why is the Summer Triangle called an asterism?")
  (right "Its 3 stars come from 3 different constellations")
  (wrong "It is one of the 88 constellations"
    "It is not on the list of 88. Its stars belong to Lyra, Cygnus and Aquila, so it is an asterism.")
  (wrong "It has only 3 stars"
    "Some asterisms have more stars. It is an asterism because it is a pattern made from parts of other constellations.")
  (hint "Look at the names in brackets: switch on Constellations."))
```

---

## The shape

The triangle is long and thin at one end. Vega and Deneb are at the
short side, toward the north. Altair is at the far point, toward the
south.

Start with Vega: it is the brightest, and on summer evenings it is
nearly overhead in much of the north.

```check
(choice
  (ask "Which star is at the long, far point of the Summer Triangle?")
  (right "Altair")
  (wrong "Vega"
    "Vega is at one end of the short side, with Deneb. Altair is at the far point.")
  (wrong "Deneb"
    "Deneb is at the short side, with Vega. The far point is Altair.")
  (hint "Look at the picture: which star is far from the other two?"))
```

---

## When and where

In the north, the Summer Triangle is high up on evenings from about
July to September. It stays up in the west on autumn evenings.

South of the equator, it is in the northern sky, in the winter months
there. The farther south you are, the lower it is. From far south, Deneb
stays below the horizon.

```check
(choice
  (ask "You live in the south, far from the equator. On a July evening, where do you look for Vega?")
  (right "Low in the northern sky")
  (wrong "High overhead"
    "Vega is high overhead from the north. From far south, it is low in the northern sky.")
  (wrong "Low in the southern sky"
    "Vega is a northern star. From the south, you look north to see it.")
  (hint "From the south, northern stars are low in the north."))
```

---

## Working it out

```example
(example
  (problem "It is an August evening in the north. Three bright stars are high up. How do you know which is Vega?")
  (step "Vega is the brightest of the 3.")
  (step "Vega is at the short side of the triangle, with Deneb.")
  (answer "The brightest one, at the short side, nearest overhead."))
```

```check
(choice
  (ask "You found Vega. The other star at the short side of the triangle is fainter. Which star is that?")
  (right "Deneb")
  (wrong "Altair" "Altair is at the far point, not the short side.")
  (wrong "Sirius" "Sirius is near Orion, on winter evenings in the north. It is not in the Summer Triangle.")
  (hint "The short side has Vega and one more star."))
```

---

## Practice

```check
(text
  (ask "Which star of the Summer Triangle is the brightest?")
  (accept "Vega")
  (hint "It is in Lyra, the Lyre.")
  (hint "It starts with V."))
```

```check
(number
  (ask "How many constellations do the stars of the Summer Triangle belong to?")
  (answer 3)
  (wrong-if 1 "The triangle is not one constellation. Vega, Deneb and Altair are each in a different one.")
  (hint "Lyra, Cygnus, Aquila."))
```

So: the Summer Triangle is Vega, Deneb and Altair, high on northern
summer evenings.

# Lecture

## Three bright stars

On summer evenings in the north, look high up. You can find three bright
stars.

Join them with lines in your mind. They make a big triangle.

It is called the Summer Triangle.

```figure
(define p (map (lambda (st) (sk-xy st 19.6 27 160 118 4.2)) sk-tri))
(sk-draw sk-tri (if (>= (said) 1) sk-tri-l '()) p)
(if (>= (said) 2) (text 210 36 "the Summer Triangle" 'small 'bold 'centre))
```

---

## An asterism

The Summer Triangle is an asterism. That is a star pattern made from
parts of other constellations.

Each of its stars is in a different constellation. Vega is in Lyra, the
Lyre. A lyre is a small harp.

Deneb is in Cygnus, the Swan.

And Altair is in Aquila, the Eagle.

```figure
(still
  (sk-chart sk-tri sk-tri-l 19.6 27 160 118 4.2)
  (text 218 72 "Vega" 'small 'bold)
  (text 101 45 "Deneb" 'small 'bold 'right)
  (text 155 198 "Altair" 'small 'bold))
(if (>= (said) 1) (text 218 88 "Lyra" 'small))
(if (>= (said) 2) (text 101 61 "Cygnus" 'small 'right))
(if (>= (said) 3) (text 155 214 "Aquila" 'small))
```

```sources
(source "International Astronomical Union, The Constellations")
```

---

## Not a constellation

People sometimes think the Summer Triangle is one of the 88
constellations. It is not on that list.

And it is not an asterism just because it has three stars. Some
asterisms have more.

It is an asterism because it is made from parts of other
constellations.

```figure
(still
  (sk-chart sk-tri sk-tri-l 19.6 27 160 118 4.2)
  (ring 208 68 20 'grey 1)
  (ring 112 41 20 'grey 1)
  (ring 145 194 18 'grey 1)
  (text 234 72 "Lyra" 'small)
  (text 86 45 "Cygnus" 'small 'right)
  (text 170 198 "Aquila" 'small))
(text 24 130 "not in the 88" 'small)
(if (>= (said) 2)
  (begin
    (text 24 150 "parts of 3" 'small 'bold)
    (text 24 166 "constellations" 'small 'bold)))
```

---

## The shape

Look at the shape. The triangle is long and thin at one end.

Vega and Deneb are at the short side, toward the north.

Altair is at the far point, toward the south.

```figure
(still
  (sk-chart sk-tri sk-tri-l 19.6 27 160 118 4.2)
  (text 218 72 "Vega" 'small 'bold)
  (text 101 45 "Deneb" 'small 'bold 'right)
  (text 155 198 "Altair" 'small 'bold)
  (arrow 30 100 30 66 'ink 1.5)
  (text 40 84 "north" 'small))
(define p (map (lambda (st) (sk-xy st 19.6 27 160 118 4.2)) sk-tri))
(if (>= (said) 1)
  (begin
    (line (car (list-ref p 0)) (cadr (list-ref p 0)) (car (list-ref p 1)) (cadr (list-ref p 1)) 'ink 3)
    (text 160 36 "short side" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (ring (car (list-ref p 2)) (cadr (list-ref p 2)) 8 'ink 1)
    (text 155 214 "far point" 'small)))
```

---

## Start with Vega

Where do you start? Start with Vega. It is the brightest of the three.

On summer evenings, Vega is nearly overhead in much of the north.

So look up. A very bright star near the top of the sky is a good first
guess for Vega.

```figure
(if (= (said) 0)
  (begin
    (sk-chart sk-tri sk-tri-l 19.6 27 160 118 2.5)
    (text 199 91 "Vega" 'small 'bold)
    (text 199 107 "brightest" 'small)))
(if (>= (said) 1)
  (begin
    (rect 20 190 280 6 'earth)
    (line 20 190 300 190 'ink 1.5)
    (path (arc-points 160 190 130 0 180) 'grey 1)
    (text 160 48 "overhead" 'small 'centre)
    (sk-star 168 72 0)
    (text 178 76 "Vega" 'small 'bold)))
(if (>= (said) 2) (text 160 214 "look up" 'small 'bold 'centre))
```

---

## When to look

In the north, the Summer Triangle is high up on evenings from about July
to September.

As the weeks go by, it rises earlier. So on autumn evenings it is still
up, lower in the west.

You met the reason before. Each month, a star rises about two hours
earlier, because Earth moves along its orbit.

```figure
(still
  (rect 20 190 280 6 'earth)
  (line 20 190 300 190 'ink 1.5)
  (text 24 212 "east" 'small)
  (text 160 212 "south" 'small 'centre)
  (text 296 212 "west" 'small 'right))
(if (= (said) 0)
  (begin
    (sk-chart sk-tri sk-tri-l 19.6 27 160 90 2.2)
    (text 24 36 "July to September" 'small 'bold)))
(if (>= (said) 1)
  (begin
    (sk-chart sk-tri sk-tri-l 19.6 27 240 140 2.2)
    (arrow 180 100 222 128 'grey 1.5)
    (text 24 52 "autumn: lower, in the west" 'small 'bold)))
```

---

## From the south

South of the equator, these stars are in the northern sky. They are up
in the winter months there.

The farther south you are, the lower they are.

From far south, Deneb stays below the horizon. Vega is low in the north.

```figure
(define dy (if (= (said) 0) -60 (if (= (said) 1) -30 0)))
(define p
  (map (lambda (st)
         (let ((q (sk-xy st 19.6 27 160 140 2.2)))
           (list (- 320 (car q)) (+ dy (- 280 (cadr q))))))
       sk-tri))
(sk-draw sk-tri sk-tri-l p)
(define (lab i name side)
  (if (< (cadr (list-ref p i)) 172)
    (text (+ (car (list-ref p i)) (if (eq? side 'left) -10 10)) (+ (cadr (list-ref p i)) 4)
          name 'small (if (eq? side 'left) 'right 'left))))
(lab 0 "Vega" 'left)
(lab 1 "Deneb" 'right)
(lab 2 "Altair" 'right)
(rect 20 175 280 25 'paper)
(rect 20 175 280 6 'earth)
(line 20 175 300 175 'ink 1.5)
(text 24 36 "facing north" 'small)
(text 296 36 "a sketch" 'small 'right)
(if (>= (said) 2) (text 160 212 "Deneb: below the horizon" 'small 'centre))
```

---

## One worked slowly

Here is one, slowly. It is an August evening in the north. Three bright
stars are high up. Which one is Vega?

First clue: Vega is the brightest of the three.

Second clue: Vega is at the short side of the triangle, with Deneb. It
is the one nearest overhead.

So the fainter star at the short side is Deneb. And the far point is
Altair.

```figure
(still (sk-chart sk-tri sk-tri-l 19.6 27 160 118 4.2))
(define p (map (lambda (st) (sk-xy st 19.6 27 160 118 4.2)) sk-tri))
(define v (list-ref p 0))
(if (= (said) 0) (text 218 72 "?" 'body 'bold))
(if (>= (said) 1)
  (begin
    (ring (car v) (cadr v) 9 'ink 1)
    (text 218 76 "brightest" 'small)))
(if (>= (said) 2)
  (begin
    (line (car v) (cadr v) (car (list-ref p 1)) (cadr (list-ref p 1)) 'ink 3)
    (text 218 92 "Vega" 'small 'bold)))
(if (>= (said) 3)
  (begin
    (text 101 45 "Deneb" 'small 'bold 'right)
    (text 155 198 "Altair" 'small 'bold)))
```

---

## In short

The Summer Triangle is Vega, Deneb and Altair.

Each star is in a different constellation.

Look high up on summer evenings in the north.

```figure
(still
  (sk-chart sk-tri sk-tri-l 19.6 27 160 118 4.2)
  (text 218 72 "Vega" 'small 'bold)
  (text 101 45 "Deneb" 'small 'bold 'right)
  (text 155 198 "Altair" 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 218 88 "Lyra" 'small)
    (text 101 61 "Cygnus" 'small 'right)
    (text 155 214 "Aquila" 'small)))
(if (>= (said) 2) (text 296 36 "northern summer" 'small 'bold 'right))
```

```sources
(source "The Bright Star Catalogue, 5th revised edition (Hoffleit and Warren, 1991)")
```
