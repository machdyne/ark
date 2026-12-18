# The Southern Cross

```lesson
(objective "Find the Southern Cross and its pointers, and use them to find south.")
(minutes 20)
(keywords "Southern Cross" "Alpha Centauri")
```

South of the equator there is no bright pole star. Instead, stargazers use the
**Southern Cross** to find south. Its proper name is Crux. It is the
smallest of the 88 constellations, but its stars are bright. It is on
the flags of Australia and New Zealand.

4 bright stars make a cross, or a kite. A fifth, fainter star sits off
to one side.

```figure
(define pts (sk-chart sk-crux sk-crux-l 13.3 -61 160 104 10))
(define c (sk-chart sk-cen '() 13.3 -61 160 104 10))
(text (+ (car (list-ref pts 2)) 8) (- (cadr (list-ref pts 2)) 4) "top" 'tiny)
(text (+ (car (list-ref pts 0)) 8) (+ (cadr (list-ref pts 0)) 10) "foot" 'tiny)
(label (car (car c)) (+ (cadr (car c)) 20) "Alpha Centauri")
(label (car (cadr c)) (- (cadr (cadr c)) 12) "Beta Centauri")
(caption "Crux and its 2 pointers, facing south, the cross upright.")
```

```sources
(source "International Astronomical Union, The Constellations (iau.org): Crux, the smallest constellation")
(source "The Bright Star Catalogue, 5th revised edition (Hoffleit and Warren, Yale University Observatory, 1991): positions and brightness of the stars drawn")
```

```check
(choice
  (ask "Why do people in the south use the Southern Cross to find south, not a pole star?")
  (right "No bright star sits near the south end of Earth's axis")
  (wrong "The Southern Cross never moves"
    "The Southern Cross circles round the sky like other stars. It helps because it points to the place the sky turns round.")
  (wrong "Polaris is too faint to see there"
    "Polaris is below the horizon south of the equator, and no bright star takes its place.")
  (hint "Think about what is near the south end of Earth's axis, in the sky."))
```

---

## The pointers

Next to the cross are 2 very bright stars: **Alpha Centauri** and Beta
Centauri. They point to the cross, so they are its pointers.

There is a bigger, fainter cross of stars nearby, called the False
Cross. It has no bright pointers next to it. The pointers tell you that
you have the true one.

```check
(choice
  (ask "You see 2 cross-shaped groups of stars. How can you tell which is the Southern Cross?")
  (right "It is the smaller one, with 2 bright pointer stars beside it")
  (wrong "It is the bigger one"
    "The Southern Cross is the smallest constellation. The bigger cross nearby is the False Cross.")
  (wrong "It is the one higher in the sky"
    "Either cross can be higher, as the sky turns. Look for the 2 bright pointers beside the true cross.")
  (hint "Look for Alpha Centauri and Beta Centauri."))
```

---

## Finding south

The long bar of the cross runs from its top star to its foot star.
Follow that line past the foot, about 4 and a half times the cross's
length. You reach the south pole of the sky: the point the stars turn
round. Straight down from there to the horizon is south.

```figure
(define pts (sk-xy (caddr sk-crux) 13.3 -61 160 50 5))
(define ft (sk-xy (car sk-crux) 13.3 -61 160 50 5))
(define dx (- (car ft) (car pts))) (define dy (- (cadr ft) (cadr pts)))
(line (car ft) (cadr ft) (+ (car ft) (* 4.5 dx)) (+ (cadr ft) (* 4.5 dy)) 'cool 1)
(sk-chart sk-crux sk-crux-l 13.3 -61 160 50 5)
(ring (+ (car ft) (* 4.5 dx)) (+ (cadr ft) (* 4.5 dy)) 4 'ink 1)
(text (- (+ (car ft) (* 4.5 dx)) 10) (+ (cadr ft) (* 4.5 dy) 4) "south pole of the sky" 'small 'right)
(line 0 222 320 222 'ink 1.5)
(arrow (+ (car ft) (* 4.5 dx)) (+ (cadr ft) (* 4.5 dy) 8) (+ (car ft) (* 4.5 dx)) 220 'ink 1)
(text (+ (car ft) (* 4.5 dx) 6) 214 "South" 'small 'bold)
(text 6 14 "Seen facing south" 'small)
(caption "The pole's height above the horizon is not to scale.")
```

```check
(number
  (ask "The Southern Cross is about 6 degrees long. About how many degrees past the foot is the south pole of the sky?")
  (answer 27) (within 1) (from "4.5*6")
  (wrong-if 6 "6 degrees is the length of the cross. Go about 4 and a half times that length.")
  (hint "4 and a half times 6.")
  (hint "4 times 6 is 24, and half of 6 is 3."))
```

---

## Where and when

From the southern half of Earth, the Southern Cross is up on many
nights. From far south, it never sets. North of the equator, all of it
rises only south of about latitude 27 degrees north, and then it stays
low in the south.

It is highest on evenings from about April to June.

```check
(choice
  (ask "You live at latitude 45 degrees north. Can you see the Southern Cross?")
  (right "No: from that far north it never rises")
  (wrong "Yes: it can be seen from everywhere"
    "The Southern Cross is far south in the sky. It rises only south of about 27 degrees north.")
  (hint "Is 45 degrees north farther north than 27 degrees north?"))
```

---

## Working it out

```example
(example
  (problem "You are in the south at night. How do you find which way is south?")
  (step "Find the 2 bright pointers, Alpha and Beta Centauri.")
  (step "Next to them, find the small cross.")
  (step "Follow the long bar past the foot, about 4 and a half lengths.")
  (step (choice (ask "Now which way is south?")
    (right "Straight down from that point to the horizon")
    (wrong "Straight down from the cross's foot" "The cross circles round the pole of the sky, so it is often to one side. Go down from the pole point, not the cross.")))
  (answer "Down from the south pole of the sky to the horizon."))
```

```check
(choice
  (ask "Which two stars point to the Southern Cross?")
  (right "Alpha Centauri and Beta Centauri")
  (wrong "Merak and Dubhe" "Merak and Dubhe are the pointers in the Big Dipper. They point to Polaris, in the north.")
  (wrong "Betelgeuse and Rigel" "Those are in Orion. The Southern Cross's pointers are Alpha and Beta Centauri.")
  (hint "Both are in the constellation Centaurus."))
```

---

## Practice

```check
(text
  (ask "What is the proper name of the constellation called the Southern Cross?")
  (accept "Crux")
  (hint "It is a short Latin word for a cross.")
  (hint "C _ _ x"))
```

So: find the Southern Cross by its 2 bright pointers, and follow its
long bar to find south.

# Lecture

## No pole star in the south

In the north, Polaris marks the pole of the sky. But south of the
equator, Polaris is below the horizon.

And there is no bright star near the south end of Earth's axis.

So southern stargazers use a star pattern instead: the Southern Cross.
It helps them find south.

```figure
(still
  (rect 20 196 280 6 'earth)
  (line 20 196 300 196 'ink 1.5)
  (text 24 36 "facing south" 'small)
  (for-each (lambda (p) (sk-star (car p) (cadr p) 3.5))
    '((60 120) (230 100) (205 150) (90 150) (270 80) (120 100) (250 170))))
(if (>= (said) 1)
  (begin
    (ring 149 168 6 'ink 1)
    (text 149 186 "no bright star" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (sk-chart sk-crux sk-crux-l 13.3 -61 135 52 4)
    (sk-chart sk-cen '() 13.3 -61 135 52 4)
    (text 180 60 "Southern Cross" 'small 'bold)))
```

---

## Crux

This is the Southern Cross, close up. Its proper name is Crux.

It is the smallest of the 88 constellations. But its stars are bright.

It is on the flags of Australia and New Zealand.

```figure
(still
  (sk-chart sk-crux sk-crux-l 12.5 -60.5 160 110 10)
  (text 210 64 "Crux" 'body 'bold))
(if (>= (said) 1) (text 160 180 "the smallest of 88" 'small 'centre))
(if (>= (said) 2) (text 160 200 "on two flags" 'small 'centre))
```

```sources
(source "International Astronomical Union, The Constellations")
```

---

## A cross or a kite

Four bright stars make a cross. Some people see a kite.

The top star and the foot star make the long bar of the cross.

A fifth star, fainter, sits off to one side.

```figure
(still (sk-chart sk-crux sk-crux-l 12.5 -60.5 160 110 10))
(define p (map (lambda (st) (sk-xy st 12.5 -60.5 160 110 10)) sk-crux))
(define (at i) (list-ref p i))
(path (list (car (at 2)) (cadr (at 2)) (car (at 3)) (cadr (at 3))
            (car (at 0)) (cadr (at 0)) (car (at 1)) (cadr (at 1))
            (car (at 2)) (cadr (at 2))) 'grey 1)
(if (>= (said) 1)
  (begin
    (line (car (at 2)) (cadr (at 2)) (car (at 0)) (cadr (at 0)) 'ink 3)
    (text 168 70 "top" 'small 'bold)
    (text 174 142 "foot" 'small 'bold)))
(if (>= (said) 2)
  (begin
    (ring (car (at 4)) (cadr (at 4)) 6 'ink 1)
    (text 184 116 "fainter" 'small)))
```

---

## The pointers

Next to the cross are two very bright stars. They are Alpha Centauri
and Beta Centauri.

Follow them, and they point to the cross. So they are called its
pointers.

So first find the two bright pointers. Then look next to them for the
small cross.

```figure
(still
  (sk-chart sk-crux sk-crux-l 13.3 -61 175 104 10)
  (sk-chart sk-cen '() 13.3 -61 175 104 10))
(define c (map (lambda (st) (sk-xy st 13.3 -61 175 104 10)) sk-cen))
(define a (car c))
(define b (cadr c))
(text (car a) (+ (cadr a) 20) "Alpha Centauri" 'small 'centre)
(text (car b) (- (cadr b) 12) "Beta Centauri" 'small 'centre)
(if (>= (said) 1)
  (arrow (+ (car b) 8) (- (cadr b) 1)
         (+ (car a) (* 3.0 (- (car b) (car a)))) (+ (cadr a) (* 3.0 (- (cadr b) (cadr a))))
         'ink 1.5))
(if (>= (said) 2) (text 236 150 "then the cross" 'small 'bold 'centre))
```

---

## The False Cross

Watch out. Nearby there is a bigger, fainter cross of stars. It is
called the False Cross.

It has no bright pointers next to it.

So the pointers tell you that you have the true one. It is the smaller
cross, with two bright stars beside it.

Do not go by which cross is higher. As the sky turns, either one can be
higher.

```figure
(still
  (path '(70 75 70 145) 'grey 1)
  (path '(45 108 95 112) 'grey 1)
  (sk-star 70 75 2.5) (sk-star 70 145 2.5) (sk-star 45 108 2.5) (sk-star 95 112 2.5)
  (sk-chart sk-crux sk-crux-l 13.3 -61 200 110 5)
  (sk-chart sk-cen '() 13.3 -61 200 110 5)
  (text 70 170 "False Cross" 'small 'centre)
  (text 232 150 "Southern Cross" 'small 'centre)
  (text 296 36 "a sketch" 'small 'right))
(if (>= (said) 1) (text 70 186 "no pointers" 'small 'bold 'centre))
(if (>= (said) 2)
  (begin
    (ring 161 110 18 'ink 1)
    (text 161 86 "pointers" 'small 'bold 'centre)))
(if (>= (said) 3) (text 160 212 "higher? that does not tell" 'small 'centre))
```

---

## Finding south

Now use the cross to find south. The long bar runs from the top star to
the foot star.

Follow that line on, past the foot. Go about four and a half times the
cross's length.

There you reach the south pole of the sky. It is the point the stars
turn round.

Now drop straight down from there to the horizon. That way is south.

```figure
(still
  (rect 20 196 280 6 'earth)
  (line 20 196 300 196 'ink 1.5)
  (sk-chart sk-crux sk-crux-l 13.3 -61 135 52 4)
  (sk-chart sk-cen '() 13.3 -61 135 52 4)
  (text 24 36 "facing south" 'small)
  (text 296 36 "not to scale" 'small 'right))
(define p (map (lambda (st) (sk-xy st 13.3 -61 135 52 4)) sk-crux))
(define ft (car p))
(define tp (caddr p))
(define dx (- (car ft) (car tp)))
(define dy (- (cadr ft) (cadr tp)))
(define px (+ (car ft) (* 4.5 dx)))
(define py (+ (cadr ft) (* 4.5 dy)))
(line (car tp) (cadr tp) (car ft) (cadr ft) 'ink 3)
(if (>= (said) 1)
  (begin
    (line (car ft) (cadr ft) px py 'cool 1.5)
    (for-range 1 5 (lambda (k) (dot (+ (car ft) (* k dx)) (+ (cadr ft) (* k dy)) 'grey)))))
(if (>= (said) 2)
  (begin
    (ring px py 5 'ink 1.5)
    (text 136 160 "south pole" 'small 'bold 'right)
    (text 136 176 "of the sky" 'small 'bold 'right)))
(if (>= (said) 3)
  (begin
    (arrow px (+ py 7) px 194 'ink 1.5)
    (text px 214 "South" 'small 'bold 'centre)))
```

---

## The numbers, slowly

Here are the numbers, slowly. The Southern Cross is about 6 degrees
long.

Take four and a half times 6. Four times 6 is 24. Half of 6 is 3.
Together, that makes 27 degrees.

That is a little less than three fists.

A common slip is to answer 6. But 6 degrees is the length of the cross
itself.

```figure
(still
  (rect 40 110 48 14 'grey)
  (frame 40 110 48 14 'ink 1)
  (text 64 140 "6" 'small 'centre))
(if (>= (said) 1)
  (begin
    (for-range 1 4
      (lambda (k)
        (rect (+ 40 (* 48 k)) 110 48 14 'grey)
        (frame (+ 40 (* 48 k)) 110 48 14 'ink 1)
        (text (+ 64 (* 48 k)) 140 "6" 'small 'centre)))
    (frame 232 110 24 14 'ink 1)
    (text 244 140 "3" 'small 'centre)
    (text 160 170 "24 + 3 = 27 degrees" 'body 'bold 'centre)))
(if (>= (said) 2)
  (begin
    (frame 40 80 80 16 'ink 1)
    (frame 120 80 80 16 'ink 1)
    (frame 200 80 80 16 'grey 1)
    (text 160 66 "three fists = 30 degrees" 'small 'centre)))
(if (>= (said) 3) (text 160 200 "not 6: that is the cross" 'small 'centre))
```

---

## Down from the pole

One more mistake. Do not go straight down from the cross's foot.

The cross circles round the pole of the sky, like all the stars. So it
is often off to one side.

Always go down from the pole point, not from the cross.

```figure
(still
  (rect 20 200 280 6 'earth)
  (line 20 200 300 200 'ink 1.5)
  (text 296 36 "a sketch" 'small 'right))
(define raw (map (lambda (st) (sk-xy st 13.3 -61 0 0 2.5)) sk-crux))
(define ac (car raw))
(define gc (caddr raw))
(define px (+ (car ac) (* 4.5 (- (car ac) (car gc)))))
(define py (+ (cadr ac) (* 4.5 (- (cadr ac) (cadr gc)))))
(define a (* 0.4 (seconds)))
(define cs (cos a))
(define sn (sin a))
(define (rot q)
  (let ((x (- (car q) px)) (y (- (cadr q) py)))
    (list (+ 160 (- (* cs x) (* sn y))) (+ 110 (+ (* sn x) (* cs y))))))
(define pts (map rot raw))
(define ft (car pts))
(define tp (caddr pts))
(line (car tp) (cadr tp) 160 110 'cool 1)
(sk-draw sk-crux sk-crux-l pts)
(ring 160 110 4 'ink 1)
(if (and (= (said) 0) (< (cadr ft) 190))
  (begin
    (arrow (car ft) (+ (cadr ft) 6) (car ft) 198 'grey 1.5)
    (text 24 36 "not from the foot" 'small)))
(if (>= (said) 2)
  (begin
    (arrow 160 116 160 198 'ink 1.5)
    (text 160 214 "south" 'small 'bold 'centre)))
```

---

## Where and when

From the southern half of Earth, the Southern Cross is up on many
nights. From far south, it never sets.

North of the equator, all of it rises only south of about latitude 27
degrees north. Even then, it stays low in the south.

So from 45 degrees north, you never see it. That is too far north.

It is highest on evenings from about April to June.

```figure
(still
  (ring 110 120 70 'ink 1.5)
  (line 40 120 180 120 'ink 1)
  (text 110 136 "equator" 'small 'centre)
  (text 110 160 "southern half" 'small 'bold 'centre))
(if (>= (said) 1)
  (begin
    (line 48 88 172 88 'cool 1.5)
    (text 186 92 "27 degrees N" 'small)))
(if (>= (said) 2)
  (begin
    (circle 159 71 4 'ink)
    (text 172 66 "45 N: never" 'small 'bold)))
(if (>= (said) 3) (text 160 214 "highest: April to June evenings" 'small 'centre))
```

---

## In short

In the south, use the Southern Cross.

Its two bright pointers lead you to it.

Follow its long bar, then drop straight down. That is south.

```figure
(still
  (rect 20 196 280 6 'earth)
  (line 20 196 300 196 'ink 1.5)
  (sk-chart sk-crux sk-crux-l 13.3 -61 135 52 4)
  (sk-chart sk-cen '() 13.3 -61 135 52 4)
  (text 24 36 "facing south" 'small))
(define p (map (lambda (st) (sk-xy st 13.3 -61 135 52 4)) sk-crux))
(define ft (car p))
(define tp (caddr p))
(define px (+ (car ft) (* 4.5 (- (car ft) (car tp)))))
(define py (+ (cadr ft) (* 4.5 (- (cadr ft) (cadr tp)))))
(if (>= (said) 1) (text 104 76 "pointers" 'small 'centre))
(if (>= (said) 2)
  (begin
    (line (car tp) (cadr tp) px py 'cool 1.5)
    (ring px py 5 'ink 1.5)
    (arrow px (+ py 7) px 194 'ink 1.5)
    (text px 214 "South" 'small 'bold 'centre)))
```

```sources
(source "The Bright Star Catalogue, 5th revised edition (Hoffleit and Warren, 1991)")
```
