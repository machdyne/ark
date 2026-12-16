# Star patterns

```lesson
(objective "Say what a constellation and an asterism are, and find the Big Dipper.")
(minutes 20)
(keywords "constellation" "asterism" "Big Dipper" "Ursa Major")
```

For thousands of years, people have joined the bright stars into
patterns with names. The patterns help you find your way round the sky.

Today astronomers split the whole sky into 88 areas. Each area is a
**constellation**, with a name such as Leo, the Lion. A constellation is
the area of sky and all the stars in it, not only its pattern.

```sources
(source "International Astronomical Union, The Constellations (iau.org): the 88 constellations, their names and boundaries")
```

```check
(number
  (ask "How many constellations does the whole sky have, by the astronomers' list?")
  (answer 88)
  (wrong-if 12 "12 is the number of months, or of zodiac signs in horoscopes. The astronomers' list splits the whole sky into 88 constellations.")
  (hint "It is a number between 80 and 90."))
```

---

## The Big Dipper

The best-known star pattern in the north is the **Big Dipper**. It has 7
bright stars: 4 make a bowl, and 3 make a bent handle. A dipper is a
cup with a long handle, for scooping water. In Britain and Ireland the
same stars are called the Plough.

```figure
(define named (toggle 'names "Bowl and handle" #t))
(define p (sk-chart sk-dipper sk-dipper-l 12.4 56 160 112 7))
(if named
  (begin
    (label 236 160 "bowl")
    (label 110 160 "handle")))
(caption "The Big Dipper, as star charts show it: north at the top.")
```

```sources
(source "The Bright Star Catalogue, 5th revised edition (Hoffleit and Warren, Yale University Observatory, 1991): positions and brightness of the stars drawn")
```

```check
(number
  (ask "How many bright stars make the Big Dipper?")
  (answer 7) (from "4+3")
  (hint "Count the bowl, then the handle.")
  (hint "4 in the bowl and 3 in the handle."))
```

---

## A pattern inside a constellation

The Big Dipper is not one of the 88 constellations. It is the brightest
part of a big constellation called **Ursa Major**, the Great Bear. The
Dipper's bowl is part of the bear's body, and its handle is the bear's
tail.

A well-known star pattern that is not a whole constellation is an
**asterism**. The Big Dipper is an asterism.

```check
(choice
  (ask "Why is the Big Dipper called an asterism, not a constellation?")
  (right "It is a pattern of stars inside a constellation, Ursa Major")
  (wrong "It has too few stars to be a star pattern"
    "7 stars make a fine pattern. It is an asterism because it is only part of the constellation Ursa Major.")
  (wrong "Its stars are too faint"
    "The Big Dipper's stars are some of the brightest in the north. It is an asterism because it is part of a bigger constellation.")
  (hint "Is the Big Dipper the whole of a constellation, or part of one?"))
```

---

## When to look

The Big Dipper is close to Polaris, so it turns round it in a big
circle. On spring evenings it is high up in the north. On autumn
evenings it is low in the north.

North of about latitude 41 degrees north, all 7 of its stars are
circumpolar. Near and south of the equator, it is low or hidden for
much of the year.

```check
(choice
  (ask "You live at latitude 50 degrees north. Can you see the Big Dipper on a clear night in any season?")
  (right "Yes: there its stars are circumpolar, so they never set")
  (wrong "No: it can be seen only in spring"
    "In spring evenings it is highest. But at 50 degrees north its stars never set, so it is up on every clear night.")
  (hint "Is 50 degrees north farther north than 41 degrees north?"))
```

---

## Working it out

```example
(example
  (problem "It is an autumn evening, and you live in the north. Where do you look for the Big Dipper?")
  (step "The Big Dipper turns round Polaris, in the northern sky.")
  (step "On autumn evenings, it is in the low part of its circle.")
  (step (choice (ask "So where do you look?")
    (right "Low in the north")
    (wrong "High overhead" "That is where it is on spring evenings. In autumn it is in the low part of its circle round Polaris.")))
  (answer "Low in the north, below Polaris."))
```

```check
(choice
  (ask "It is a spring evening in the north. Where is the Big Dipper?")
  (right "High in the north, above Polaris")
  (wrong "Low in the north, below Polaris"
    "That is where it is on autumn evenings. In spring it is in the high part of its circle.")
  (hint "Spring evenings: high. Autumn evenings: low."))
```

---

## Practice

```check
(text
  (ask "What is the name of the constellation that holds the Big Dipper? (2 words)")
  (accept "Ursa Major") (accept "the Great Bear") (accept "Great Bear")
  (hint "Its name means the Great Bear.")
  (hint "Ursa ..."))
```

```check
(choice
  (ask "Which is true of a constellation?")
  (right "It is an area of the sky, with all the stars in it")
  (wrong "It is only the bright stars joined by lines"
    "The lines are a help for finding it. The constellation is the whole area of sky, with faint stars as well as bright ones.")
  (wrong "Its stars are all close together in space"
    "Stars in a pattern can be at very different distances. They only look close because they are in the same direction.")
  (hint "Think of how astronomers split up the whole sky."))
```

So: the sky is split into 88 constellations, and the Big Dipper is an
asterism in Ursa Major.

# Lecture

## Joining the dots

Look up on a clear, dark night. You see a sky full of stars, scattered
everywhere.

For thousands of years, people have joined the bright stars into
patterns, and given them names.

The patterns help you find your way round the sky. Once you know a few,
the sky starts to feel like a map.

```figure
(define pts (map (lambda (st) (sk-xy st 1.0 60 160 110 8)) sk-cas))
(still
  (for-each (lambda (p) (dot (car p) (cadr p) 'ink))
    '((40 50) (70 180) (120 40) (250 190) (290 60) (200 160) (60 110) (280 130) (110 200) (230 40))))
(sk-draw sk-cas (if (>= (said) 1) sk-cas-l '()) pts)
(if (>= (said) 2) (text 160 214 "a pattern helps you find your way" 'small 'centre))
```

---

## Eighty-eight areas

Today, astronomers split the whole sky into 88 areas. Each area is a
constellation.

Each one has a name, such as Leo, the Lion.

A constellation is the area of sky and all the stars in it, faint ones
too. It is not only the pattern of bright stars.

```figure
(still
  (frame 30 40 260 150 'ink 1.5)
  (line 100 40 100 120 'grey 1) (line 30 100 100 100 'grey 1)
  (line 100 120 120 120 'grey 1) (line 120 120 120 190 'grey 1)
  (line 190 40 190 90 'grey 1) (line 190 90 210 90 'grey 1)
  (line 210 90 210 190 'grey 1) (line 120 150 210 150 'grey 1)
  (line 210 130 290 130 'grey 1)
  (for-each (lambda (p) (dot (car p) (cadr p) 'ink))
    '((60 70) (80 150) (160 170) (250 80) (260 170) (150 60))))
(if (>= (said) 1)
  (begin
    (poly '(100 40 190 40 190 90 210 90 210 150 120 150 120 120 100 120) 'cool)
    (rect 140 88 40 18 'paper)
    (text 160 102 "Leo" 'small 'bold 'centre)))
(if (>= (said) 2)
  (begin
    (for-each (lambda (p) (circle (car p) (cadr p) 3 'paper) (ring (car p) (cadr p) 3 'ink 1))
      '((120 60) (176 70) (130 132) (196 128) (150 140)))
    (text 160 214 "the area, and every star in it" 'small 'centre)))
```

---

## The Big Dipper

The best-known star pattern in the north is the Big Dipper. It has 7
bright stars.

Four of them make a bowl.

Three make a bent handle.

A dipper is a cup with a long handle, for scooping water. In Britain and
Ireland, the same stars are called the Plough.

```figure
(define p (map (lambda (st) (sk-xy st 12.4 56 160 112 7)) sk-dipper))
(still (sk-draw sk-dipper '() p))
(define (j a b) (line (car (list-ref p a)) (cadr (list-ref p a)) (car (list-ref p b)) (cadr (list-ref p b)) 'grey 1))
(if (>= (said) 1)
  (begin (j 0 1) (j 1 2) (j 2 3) (j 3 0) (label 210 160 "bowl")))
(if (>= (said) 2)
  (begin (j 3 4) (j 4 5) (j 5 6) (label 110 160 "handle")))
(if (>= (said) 3) (text 160 206 "also called the Plough" 'small 'centre))
```

---

## Part of a bear

Here is a surprise. The Big Dipper is not one of the 88 constellations.

It is the brightest part of a big constellation called Ursa Major, the
Great Bear. The bowl is part of the bear's body. The handle is the
bear's tail.

A well-known star pattern that is not a whole constellation is called an
asterism. So the Big Dipper is an asterism.

```figure
(still (sk-chart sk-dipper sk-dipper-l 12.4 56 160 112 7))
(if (>= (said) 1)
  (begin
    (path '(168 104 176 60 230 58 262 56 284 66 290 84 272 92 256 92 254 124 264 152 248 156 238 132 196 136 190 160 174 160 170 134 168 104) 'grey 1)
    (text 230 44 "Ursa Major" 'small 'centre)))
(if (>= (said) 2) (text 160 206 "the Dipper: an asterism" 'small 'bold 'centre))
```

---

## Near and far

Here is a mistake people make. They think the stars in a pattern are
close together in space.

They are not. Stars in a pattern can be at very different distances
from us.

They only look close, because they are in the same direction from us.

```figure
(still
  (line 270 50 270 190 'ink 1)
  (text 282 206 "sky" 'small 'centre)
  (dot 270 75 'ink) (dot 270 94 'ink) (dot 270 172 'ink)
  (path '(270 75 270 94 270 172) 'grey 1))
(if (>= (said) 1)
  (begin
    (circle 90 118 4 'ink)
    (circle 150 150 4 'ink)
    (circle 230 100 4 'ink)
    (text 90 104 "near" 'small 'centre)
    (text 230 124 "far" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (line 40 130 270 75 'grey 1)
    (line 40 130 270 172 'grey 1)
    (line 40 130 270 94 'grey 1)
    (circle 36 130 6 'ink)
    (text 40 160 "you" 'small 'centre)))
```

---

## The pointer stars

The Big Dipper helps you find another star. Look at the two stars at the
end of the bowl, away from the handle.

They are called the pointer stars. Follow the line from them, and you
come to Polaris, the North Star.

Polaris is almost straight above Earth's North Pole. So as the sky
turns, Polaris seems to stay nearly still.

Polaris is not the brightest star. But it is usually easy to spot.

```figure
(define p (sk-pchart sk-dipper sk-dipper-l 12.4 160 160 3))
(define pol (sk-pchart sk-polaris '() 12.4 160 160 3))
(define mer (list-ref p 1))
(define dub (list-ref p 0))
(define po (car pol))
(if (>= (said) 0)
  (begin
    (ring (car mer) (cadr mer) 7 'ink 1)
    (ring (car dub) (cadr dub) 7 'ink 1)))
(if (>= (said) 1)
  (begin
    (arrow (car dub) (cadr dub) (lerp (car dub) (car po) 0.88) (lerp (cadr dub) (cadr po) 0.88) 'ink 1.5)
    (text 106 70 "pointers" 'small 'right)
    (text (car po) 186 "Polaris" 'small 'bold 'centre)))
(if (>= (said) 2) (text 240 186 "nearly still" 'small 'centre))
```

---

## Round and round

The Big Dipper is close to Polaris. So it turns round Polaris in a big
circle.

On spring evenings, it is high up in the north, above Polaris.

On autumn evenings, it is low in the north, below Polaris.

```figure
(still
  (ring 160 120 55 'grey 1)
  (sk-pchart sk-polaris '() 0 160 120 1.6)
  (text 172 128 "Polaris" 'small))
(define lst (if (= (said) 0) (modulo (* 1.5 (seconds)) 24) (if (= (said) 1) 12.4 0.4)))
(sk-pchart sk-dipper sk-dipper-l lst 160 120 1.6)
(if (= (said) 1) (text 160 36 "spring evening: high" 'small 'centre))
(if (>= (said) 2) (text 160 214 "autumn evening: low" 'small 'centre))
```

---

## It never sets in the far north

Some stars never set. They are called circumpolar. They go round and
round Polaris, and stay above the horizon all night.

North of about latitude 41 degrees north, all 7 stars of the Big Dipper
are circumpolar. On any clear night, it is up.

Near the equator, and south of it, the Big Dipper is low, or hidden, for
much of the year.

```figure
(still
  (ring 160 120 55 'grey 1)
  (sk-pchart sk-polaris '() 0 160 120 1.6))
(define lst (modulo (* 2 (seconds)) 24))
(sk-pchart sk-dipper sk-dipper-l lst 160 120 1.6)
(define hy (if (>= (said) 2) 150 200))
(rect 0 hy 320 (- 240 hy) 'earth)
(line 0 hy 320 hy 'ink 1.5)
(if (= (said) 0) (text 160 36 "circumpolar: never sets" 'small 'centre))
(if (= (said) 1) (text 160 36 "far north: always up" 'small 'centre))
(if (>= (said) 2) (text 160 36 "farther south: it dips below" 'small 'centre))
```

---

## An autumn evening, slowly

Here is one worked slowly. It is an autumn evening, and you live in the
north. Where do you look for the Big Dipper?

The Big Dipper turns round Polaris, in the northern sky.

On autumn evenings, it is in the low part of its circle.

So look low in the north, below Polaris.

```figure
(still
  (rect 0 200 320 40 'earth)
  (line 0 200 320 200 'ink 1.5)
  (rect 136 203 48 15 'paper)
  (text 160 214 "North" 'small 'bold 'centre)
  (sk-pchart sk-polaris '() 0 160 100 1.6)
  (text 172 108 "Polaris" 'small))
(if (>= (said) 1) (ring 160 100 55 'grey 1))
(if (>= (said) 2) (sk-pchart sk-dipper sk-dipper-l 0.4 160 100 1.6))
(if (>= (said) 3) (text 60 180 "look here" 'small 'bold 'centre))
(if (>= (said) 3) (arrow 96 174 128 164 'ink 1.5))
```

---

## In short

The sky is split into 88 constellations. Each is an area of sky, with
all its stars.

The Big Dipper is an asterism: a pattern inside the constellation Ursa
Major.

Its pointer stars lead you to Polaris. And the Dipper turns round
Polaris, high on spring evenings and low on autumn ones.

```figure
(define p (sk-pchart sk-dipper sk-dipper-l 12.4 160 160 3))
(define po (car (sk-pchart sk-polaris '() 12.4 160 160 3)))
(define dub (list-ref p 0))
(text 160 214 "88 constellations" 'small 'centre)
(if (>= (said) 1) (text 252 84 "an asterism" 'small 'centre))
(if (>= (said) 2)
  (begin
    (arrow (car dub) (cadr dub) (lerp (car dub) (car po) 0.88) (lerp (cadr dub) (cadr po) 0.88) 'ink 1.5)
    (text (car po) 186 "Polaris" 'small 'bold 'centre)))
```

```sources
(source "NASA Science, What is the North Star and How Do You Find It? (science.nasa.gov): Polaris lies nearly above Earth's North Pole and stays almost still as the sky turns; the two pointer stars at the end of the Big Dipper's bowl point to it; it is not the brightest star but is usually easy to spot")
(source "The Bright Star Catalogue, 5th revised edition (Hoffleit and Warren, Yale University Observatory, 1991): positions and brightness of the stars drawn")
```
