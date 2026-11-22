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
