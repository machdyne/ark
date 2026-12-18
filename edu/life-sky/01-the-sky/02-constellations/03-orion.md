# Orion

```lesson
(objective "Find Orion and its belt, and follow the belt to Sirius.")
(minutes 20)
(keywords "Orion" "Betelgeuse" "Rigel" "Orion's Belt" "Sirius")
```

**Orion**, the Hunter, is one of the easiest constellations to find. It
is a big box of 4 bright stars with 3 stars in a row across the middle.
You can see it from almost everywhere on Earth, on evenings from about
December to March.

Two of its stars are very bright. **Betelgeuse** marks a shoulder. It
looks orange-red. **Rigel** marks a foot. It looks blue-white.

```figure
(define south (= 1 (choice 'view '("from the north" "from the south") "Seen")))
(define (f p) (if south (list (- 320 (car p)) (- 236 (cadr p))) p))
(define pts (map (lambda (st) (f (sk-xy st 6.0 -3 160 118 6))) sk-orion))
(sk-draw sk-orion sk-orion-l pts)
(define (at i) (list-ref pts i))
(text (- (car (at 0)) 10) (+ (cadr (at 0)) 4) "Betelgeuse" 'small 'right)
(text (+ (car (at 6)) 10) (+ (cadr (at 6)) 4) "Rigel" 'small)
(text (+ (car (at 2)) (if south -14 14)) (+ (cadr (at 2)) 4) "belt" 'small (if south 'right 'left))
(caption (if south "Seen from the south, Orion looks upside down." "Orion, seen from the north."))
```

```sources
(source "The Bright Star Catalogue, 5th revised edition (Hoffleit and Warren, Yale University Observatory, 1991): positions, brightness and colours of the stars drawn")
```

```check
(choice
  (ask "Which bright star of Orion looks orange-red?")
  (right "Betelgeuse")
  (wrong "Rigel"
    "Rigel looks blue-white. The orange-red one is Betelgeuse, at the shoulder.")
  (hint "It marks a shoulder."))
```

---

## The belt

Across the middle of Orion are 3 stars of about the same brightness, in
a short straight line. They are **Orion's Belt**. Few other places in
the sky have 3 bright stars in a row like this, so the belt is a good
first thing to look for.

From south of the equator, Orion looks upside down: Rigel is at the top
and Betelgeuse at the bottom. Use the buttons to see both views.

```check
(number
  (ask "How many stars make Orion's Belt?")
  (answer 3)
  (wrong-if 4 "4 bright stars make the box round Orion. The belt is the row of 3 across the middle.")
  (hint "They are in a short straight row."))
```

---

## Follow the belt to Sirius

Seen from the north, follow the belt's line down to the left, about 2
fists on. You reach **Sirius**, the brightest star in the night sky.

```figure
(define pts (map (lambda (st) (sk-xy st 6.0 -3 160 118 6)) sk-orion))
(define si (sk-xy (car sk-sirius) 6.0 -3 160 118 6))
(define a (list-ref pts 2))
(line (car a) (cadr a) (car si) (cadr si) 'cool 1)
(sk-draw sk-orion sk-orion-l pts)
(sk-star (car si) (cadr si) -1.5)
(text (- (car si) 10) (+ (cadr si) 4) "Sirius" 'small 'right 'bold)
(text (+ (car (list-ref pts 6)) 10) (+ (cadr (list-ref pts 6)) 4) "Rigel" 'small)
(text (- (car (list-ref pts 0)) 10) (+ (cadr (list-ref pts 0)) 4) "Betelgeuse" 'small 'right)
(caption "Seen from the north: the belt points to Sirius.")
```

```check
(choice
  (ask "Seen from the north, which way does Orion's Belt point to find Sirius?")
  (right "Down and to the left, about 2 fists")
  (wrong "Up and to the right"
    "That way the belt leads away from Sirius. Sirius is down and to the left of the belt.")
  (wrong "Straight up, through Betelgeuse"
    "Sirius is not along Orion's body. Follow the belt's own line, down to the left.")
  (hint "Look at the line in the picture."))
```

---

## Working it out

Sirius is brighter than any other star you can see at night.

```example
(example
  (problem "It is a January evening in the north. A very bright star is low in the southeast. Is it Sirius?")
  (step "Find Orion's Belt: 3 stars in a row.")
  (step "Follow the belt down to the left, about 2 fists.")
  (step (choice (ask "The line reaches the bright star. Is it Sirius?")
    (right "Yes")
    (wrong "No" "The belt points to Sirius, the brightest star in the night sky. A very bright star on that line is Sirius.")))
  (answer "Yes: the belt points to it, so it is Sirius."))
```

```check
(choice
  (ask "A friend says Orion can only be seen from the northern half of Earth. Is that right?")
  (right "No: it can be seen from almost everywhere, upside down in the south")
  (wrong "Yes: southern stargazers never see it"
    "Orion's Belt is almost straight overhead from Earth's equator. So people north and south of the equator both see Orion, upside down in the south.")
  (hint "Think of the two views in the first picture."))
```

---

## Practice

```check
(text
  (ask "What is the name of the brightest star in the night sky?")
  (accept "Sirius")
  (wrong-if "Polaris" "Polaris is famous for staying still, not for being bright. The brightest star in the night sky is Sirius.")
  (hint "Orion's Belt points to it.")
  (hint "It starts with S."))
```

```check
(choice
  (ask "Seen from the north, which star is at the bottom right of Orion?")
  (right "Rigel")
  (wrong "Betelgeuse"
    "Betelgeuse is at the top left, a shoulder. Rigel, a foot, is at the bottom right.")
  (wrong "Sirius"
    "Sirius is not in Orion. It is outside the box, down to the left of the belt.")
  (hint "The blue-white star marks a foot."))
```

So: find Orion by its belt of 3 stars, and follow the belt to Sirius.

# Lecture

## The Hunter

Orion, the Hunter, is one of the easiest star patterns to find.

Look for a big box of four bright stars.

Across the middle of the box are three stars in a row.

```figure
(still (sk-chart sk-orion sk-orion-l 5.6 0 160 118 6))
(define pts (map (lambda (st) (sk-xy st 5.6 0 160 118 6)) sk-orion))
(define (ringat i) (ring (car (list-ref pts i)) (cadr (list-ref pts i)) 7 'ink 1))
(if (>= (said) 1)
  (begin
    (ringat 0) (ringat 1) (ringat 5) (ringat 6)
    (text 160 214 "a box of four" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (ringat 2) (ringat 3) (ringat 4)
    (text 182 124 "three in a row" 'small 'bold)))
```

---

## Two bright stars

Two of Orion's stars are very bright. Betelgeuse marks a shoulder. It
looks orange-red.

Rigel marks a foot. It looks blue-white.

The colour tells you something. A blue-white star is hotter than an
orange-red one.

```figure
(still (sk-chart sk-orion sk-orion-l 5.6 0 160 118 6))
(text 121 77 "Betelgeuse" 'small 'bold 'right)
(text 121 93 "orange-red" 'small 'right)
(if (>= (said) 1)
  (begin
    (text 202 171 "Rigel" 'small 'bold)
    (text 202 187 "blue-white" 'small)))
(if (>= (said) 2)
  (begin
    (text 121 109 "cooler" 'small 'right)
    (text 202 203 "hotter" 'small 'bold)))
```

```sources
(source "NASA Science, Stars")
```

---

## The belt

The three stars across the middle are Orion's Belt. They are about the
same brightness, in a short, straight line.

Few other places in the sky have three bright stars in a row like this.

So the belt is a good first thing to look for. Find it, and the rest of
Orion is round it.

```figure
(still (sk-chart sk-orion sk-orion-l 5.6 0 160 118 6))
(define pts (map (lambda (st) (sk-xy st 5.6 0 160 118 6)) sk-orion))
(define a (list-ref pts 2))
(define b (list-ref pts 4))
(ring (car a) (cadr a) 6 'ink 1)
(ring (car (list-ref pts 3)) (cadr (list-ref pts 3)) 6 'ink 1)
(ring (car b) (cadr b) 6 'ink 1)
(text 182 124 "Orion's Belt" 'small 'bold)
(if (>= (said) 1) (text 160 214 "three in a row: rare" 'small 'centre))
(if (>= (said) 2) (text 160 40 "find the belt first" 'small 'centre))
```

---

## Almost everywhere

You can see Orion from almost everywhere on Earth.

Its belt is almost straight overhead from Earth's equator. So people
north and south of the equator can both see it.

Look for it on evenings from about December to March.

```figure
(still
  (ring 90 130 55 'ink 1.5)
  (line 35 130 145 130 'ink 1)
  (text 90 150 "equator" 'small 'centre)
  (sk-chart sk-orion sk-orion-l 5.6 0 250 125 2.5)
  (text 250 90 "Orion" 'small 'bold 'centre))
(if (>= (said) 1)
  (begin
    (arrow 147 130 225 126 'ink 1.5)
    (text 160 50 "overhead at the equator" 'small 'centre)))
(if (>= (said) 2) (text 160 214 "evenings, about Dec to March" 'small 'centre))
```

---

## Upside down in the south

Here is Orion seen from north of the equator. Betelgeuse is at the top.
Rigel is at the bottom.

From south of the equator, Orion looks upside down. Rigel is at the
top, and Betelgeuse is at the bottom.

It is the same Orion. You are on the other side of the world, so you
see it the other way up.

```figure
(define lp (map (lambda (st) (sk-xy st 5.6 0 90 116 3.2)) sk-orion))
(sk-draw sk-orion sk-orion-l lp)
(text 75 72 "Betelgeuse" 'small 'centre)
(text 107 166 "Rigel" 'small 'centre)
(text 90 200 "from the north" 'small 'bold 'centre)
(if (>= (said) 1)
  (begin
    (sk-draw sk-orion sk-orion-l
      (map (lambda (p) (list (- 320 (car p)) (- 232 (cadr p))))
           (map (lambda (st) (sk-xy st 5.6 0 90 116 3.2)) sk-orion)))
    (text 213 72 "Rigel" 'small 'centre)
    (text 245 166 "Betelgeuse" 'small 'centre)
    (text 230 200 "from the south" 'small 'bold 'centre)))
(if (>= (said) 2) (text 160 40 "upside down" 'body 'bold 'centre))
```

---

## Follow the belt to Sirius

Orion also shows the way to another star. Seen from the north, start at
the belt.

Follow the belt's line down to the left. Go on about two fists.

You reach Sirius. It is the brightest star in the night sky.

```figure
(still
  (sk-chart sk-orion sk-orion-l 6.0 -3 160 118 6)
  (text 157 59 "Betelgeuse" 'small 'right)
  (text 237 153 "Rigel" 'small))
(define pts (map (lambda (st) (sk-xy st 6.0 -3 160 118 6)) sk-orion))
(define si (sk-xy (car sk-sirius) 6.0 -3 160 118 6))
(define a (list-ref pts 2))
(ring (car (list-ref pts 3)) (cadr (list-ref pts 3)) 14 'ink 1)
(if (>= (said) 1)
  (begin
    (line (car a) (cadr a) (car si) (cadr si) 'cool 1.5)
    (text 130 150 "about 2 fists" 'small 'right)))
(if (>= (said) 2)
  (begin
    (sk-star (car si) (cadr si) -1.5)
    (text 85 204 "Sirius" 'small 'bold 'right)))
```

---

## Easy mix-ups

Watch the direction. Up and to the right, the belt leads away from
Sirius.

And Sirius is not along Orion's body. Follow the belt's own line.

One more mix-up. Polaris is famous for staying still, not for being
bright. Sirius is the bright one.

```figure
(still (sk-chart sk-orion sk-orion-l 6.0 -3 160 118 6))
(define pts (map (lambda (st) (sk-xy st 6.0 -3 160 118 6)) sk-orion))
(define si (sk-xy (car sk-sirius) 6.0 -3 160 118 6))
(define a (list-ref pts 2))
(define m (list-ref pts 3))
(define bg (list-ref pts 0))
(if (>= (said) 0)
  (begin
    (line (car a) (cadr a) 246 61 'grey 1.5)
    (text 254 58 "away" 'small)))
(if (>= (said) 1)
  (begin
    (line (car m) (cadr m) (car bg) (cadr bg) 'grey 1.5)
    (text 160 40 "not this way" 'small 'right)))
(if (>= (said) 2)
  (begin
    (line (car a) (cadr a) (car si) (cadr si) 'cool 1.5)
    (sk-star (car si) (cadr si) -1.5)
    (text 85 204 "Sirius" 'small 'bold 'right)
    (text 110 214 "brightest" 'small 'bold)))
```

---

## One worked slowly

Here is one, slowly. It is a January evening, north of the equator. A
very bright star is low in the southeast. Is it Sirius?

First, find Orion's Belt: three stars in a row.

Then follow the belt down to the left, about two fists.

The line reaches the bright star. The belt points to Sirius, so yes:
it is Sirius.

```figure
(still
  (rect 20 192 280 6 'earth)
  (line 20 192 300 192 'ink 1.5)
  (text 95 212 "southeast" 'small 'centre))
(define pts (map (lambda (st) (sk-xy st 6.0 -3 160 100 6)) sk-orion))
(define si (sk-xy (car sk-sirius) 6.0 -3 160 100 6))
(define a (list-ref pts 2))
(sk-star (car si) (cadr si) -1.5)
(if (< (said) 3) (text 112 186 "?" 'body 'bold))
(if (>= (said) 1)
  (begin
    (sk-draw sk-orion sk-orion-l pts)
    (ring (car (list-ref pts 3)) (cadr (list-ref pts 3)) 14 'ink 1)))
(if (>= (said) 2) (line (car a) (cadr a) (car si) (cadr si) 'cool 1.5))
(if (>= (said) 3) (text 85 186 "Sirius" 'small 'bold 'right))
```

---

## In short

Orion is a box of four stars, with a belt of three.

Betelgeuse is orange-red. Rigel is blue-white.

The belt points to Sirius.

```figure
(still (sk-chart sk-orion sk-orion-l 6.0 -3 160 118 6))
(define pts (map (lambda (st) (sk-xy st 6.0 -3 160 118 6)) sk-orion))
(define si (sk-xy (car sk-sirius) 6.0 -3 160 118 6))
(define a (list-ref pts 2))
(ring (car (list-ref pts 3)) (cadr (list-ref pts 3)) 14 'ink 1)
(if (>= (said) 1)
  (begin
    (text 157 59 "Betelgeuse" 'small 'right)
    (text 237 153 "Rigel" 'small)))
(if (>= (said) 2)
  (begin
    (line (car a) (cadr a) (car si) (cadr si) 'cool 1.5)
    (sk-star (car si) (cadr si) -1.5)
    (text 85 204 "Sirius" 'small 'bold 'right)))
```

```sources
(source "The Bright Star Catalogue, 5th revised edition (Hoffleit and Warren, 1991)")
```
