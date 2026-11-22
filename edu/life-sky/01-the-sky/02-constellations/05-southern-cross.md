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
