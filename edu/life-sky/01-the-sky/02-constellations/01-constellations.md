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
