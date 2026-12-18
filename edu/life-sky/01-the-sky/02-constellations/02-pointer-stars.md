# The pointer stars

```lesson
(objective "Use the pointer stars of the Big Dipper to find Polaris, and find Cassiopeia across from it.")
(minutes 20)
(keywords "pointer stars" "Cassiopeia")
```

The Big Dipper shows you the way to Polaris. Find the 2 stars at the end
of the bowl, away from the handle. They are the **pointer stars**,
called Merak and Dubhe.

Draw a line in your mind from Merak through Dubhe, and go on. About 5
times the gap between them, you reach Polaris. Move the slider: the
line works at any hour.

```figure
(define h (slider 'hour 0 24 9 "Hours later" 1))
(define cx 160) (define cy 114) (define s 2.4)
(define pq (sk-pxy (car sk-polaris) h cx cy s))
(define d (sk-pxy (car sk-dipper) h cx cy s))
(define m (sk-pxy (cadr sk-dipper) h cx cy s))
(line (car m) (cadr m) (car pq) (cadr pq) 'cool 1)
(sk-pchart sk-dipper sk-dipper-l h cx cy s)
(sk-pchart sk-polaris '() h cx cy s)
(text (if (< (car d) cx) (+ (car pq) 8) (- (car pq) 8)) (+ (cadr pq) 4) "Polaris" 'small 'bold (if (< (car d) cx) 'left 'right))
(define ux (- (car m) (car pq))) (define uy (- (cadr m) (cadr pq)))
(define ul (sqrt (+ (* ux ux) (* uy uy))))
(define nx (* 22 (/ (- uy) ul))) (define ny (* 22 (/ ux ul)))
(text (+ (car d) nx) (+ (cadr d) ny 4) "Dubhe" 'small 'centre)
(text (- (car m) nx) (+ (- (cadr m) ny) 4) "Merak" 'small 'centre)
(text 6 16 "Facing north" 'small)
(caption "Merak to Dubhe, then about 5 times as far: Polaris.")
```

```sources
(source "The Bright Star Catalogue, 5th revised edition (Hoffleit and Warren, Yale University Observatory, 1991): positions of the stars drawn")
```

```check
(choice
  (ask "Which 2 stars of the Big Dipper point to Polaris?")
  (right "The 2 at the end of the bowl, away from the handle")
  (wrong "The 2 at the end of the handle"
    "The handle curves away. The 2 stars at the outer end of the bowl make a straight line to Polaris.")
  (wrong "The 2 where the handle joins the bowl"
    "Those stars do not line up with Polaris. Use the 2 at the far end of the bowl.")
  (hint "Look at the line in the picture. Where does it start?"))
```

---

## How far with your fist

Merak and Dubhe are about 5 degrees apart: about half a fist at arm's
length. Dubhe to Polaris is about 29 degrees.

```check
(number
  (ask "Dubhe to Polaris is about 29 degrees. About how many fists is that, to the nearest whole fist?")
  (answer 3) (within 0.5) (from "29/10")
  (wrong-if 29 "29 is the number of degrees. Each fist covers about 10 degrees.")
  (hint "One fist is about 10 degrees.")
  (hint "29 divided by 10 is close to which whole number?"))
```

---

## Cassiopeia

On the other side of Polaris is a W of 5 stars. It is the constellation
**Cassiopeia**, named after a queen in Greek stories. It is about as far
from Polaris as the Big Dipper is.

As the sky turns, the W can look like an M. When the Big Dipper is low,
Cassiopeia is high, and the other way round.

```figure
(define h (slider 'hour 0 24 6 "Hours later" 1))
(define cx 160) (define cy 114) (define s 2.4)
(sk-pchart sk-dipper sk-dipper-l h cx cy s)
(sk-pchart sk-cas sk-cas-l h cx cy s)
(define pq (sk-pxy (car sk-polaris) h cx cy s))
(define c (sk-pxy (cadr sk-cas) h cx cy s))
(sk-pchart sk-polaris '() h cx cy s)
(text (+ (car pq) 8) (+ (cadr pq) 4) "Polaris" 'small 'bold)
(label (car c) (+ (cadr c) (if (> (cadr c) cy) 20 -12)) "Cassiopeia")
(text 6 16 "Facing north" 'small)
(caption "The Big Dipper and Cassiopeia, on either side of Polaris.")
```

```check
(choice
  (ask "The Big Dipper is low in the north, near the horizon. Where is Cassiopeia?")
  (right "High up, on the other side of Polaris")
  (wrong "Low, next to the Big Dipper"
    "Cassiopeia is across Polaris from the Big Dipper. When one is low, the other is high.")
  (wrong "It has set for the night"
    "For much of the north, Cassiopeia is circumpolar. When the Dipper is low, Cassiopeia is high above Polaris.")
  (hint "Polaris is between them."))
```

---

## Working it out

```example
(example
  (problem "On an autumn evening the Big Dipper is low, behind trees. How can you find Polaris?")
  (step "Cassiopeia is across Polaris from the Big Dipper.")
  (step "When the Big Dipper is low, Cassiopeia is high: find the W.")
  (step "Polaris is about as far from Cassiopeia as it is from the Big Dipper, on the side toward the hidden Dipper.")
  (answer "Find Cassiopeia's W high up, then look about 3 fists from it, toward the north horizon."))
```

```check
(choice
  (ask "It is a spring evening and the Big Dipper is high overhead. Where is Cassiopeia?")
  (right "Low in the north, below Polaris")
  (wrong "High overhead, next to the Big Dipper"
    "They are on opposite sides of Polaris. If the Dipper is high, Cassiopeia is low.")
  (hint "When one is high, the other is low."))
```

---

## Practice

```check
(text
  (ask "Which constellation looks like a W or an M, across Polaris from the Big Dipper?")
  (accept "Cassiopeia")
  (hint "It is named after a queen.")
  (hint "It starts with C."))
```

```check
(choice
  (ask "Why does the pointer line still work after the sky has turned for 6 hours?")
  (right "All the stars turn together, so the pattern keeps its shape")
  (wrong "It does not: it works only at one time of night"
    "The whole sky turns as one. The pointers turn round Polaris, but the line still runs through it.")
  (wrong "Polaris moves to follow the pointers"
    "Polaris hardly moves at all. The pointers circle round it, and the line keeps passing through it.")
  (hint "Move the slider in the first picture and watch the line."))
```

So: follow the Big Dipper's pointer stars about 5 times their gap to
reach Polaris, and look across Polaris for Cassiopeia's W.

# Lecture

## A map in the sky

From north of the equator, the Big Dipper is a good place to start. It
is seven bright stars, in the northern sky.

Four of them make a bowl. Three make a curved handle.

The Dipper is like a map. It shows you the way to Polaris.

```figure
(still
  (sk-pchart sk-dipper sk-dipper-l 9 160 114 2.4)
  (text 24 214 "Facing north" 'small))
(if (>= (said) 1)
  (begin
    (text 236 40 "bowl" 'small)
    (text 262 104 "handle" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (sk-pchart sk-polaris '() 9 160 114 2.4)
    (text 150 118 "Polaris" 'small 'bold 'right)))
```

---

## The pointer stars

Find the two stars at the end of the bowl, away from the handle.

They are called the pointer stars. Their names are Merak and Dubhe.

These two are your guide.

```figure
(still
  (sk-pchart sk-dipper sk-dipper-l 9 160 114 2.4)
  (text 24 214 "Facing north" 'small))
(define d (sk-pxy (car sk-dipper) 9 160 114 2.4))
(define mk (sk-pxy (cadr sk-dipper) 9 160 114 2.4))
(ring (car d) (cadr d) 6 'ink 1)
(ring (car mk) (cadr mk) 6 'ink 1)
(if (>= (said) 1)
  (begin
    (text 186 56 "Dubhe" 'small 'right)
    (text 210 36 "Merak" 'small)))
```

---

## Follow the line

Now draw a line in your mind. Start at Merak, and go through Dubhe.

Keep going. Take the gap between the two pointers, and go about five
times that far.

There you reach Polaris, the pole star.

```figure
(still
  (sk-pchart sk-dipper sk-dipper-l 9 160 114 2.4)
  (sk-pchart sk-polaris '() 9 160 114 2.4)
  (text 24 214 "Facing north" 'small)
  (text 186 56 "Dubhe" 'small 'right)
  (text 210 36 "Merak" 'small))
(define d (sk-pxy (car sk-dipper) 9 160 114 2.4))
(define mk (sk-pxy (cadr sk-dipper) 9 160 114 2.4))
(define gx (- (car d) (car mk)))
(define gy (- (cadr d) (cadr mk)))
(define n
  (if (>= (said) 2) 5.3
    (if (>= (said) 1) (+ 1 (modulo (floor (seconds)) 5)) 0)))
(line (car mk) (cadr mk) (+ (car d) (* n gx)) (+ (cadr d) (* n gy)) 'cool 1.5)
(if (= (said) 1)
  (begin
    (for-range 1 6
      (lambda (k)
        (if (<= k n) (dot (+ (car d) (* k gx)) (+ (cadr d) (* k gy)) 'grey))))
    (text 296 214 (string-append "gaps: " (fmt n 0)) 'small 'bold 'right)))
(if (>= (said) 2)
  (begin
    (text 150 118 "Polaris" 'small 'bold 'right)
    (text 296 214 "about 5 gaps" 'small 'bold 'right)))
```

---

## At any hour

The sky turns all night. Does the trick still work later on?

Yes. All the stars turn together, so the pattern keeps its shape.

The pointers swing round Polaris. But their line still runs right
through it.

```figure
(still (text 24 214 "Facing north" 'small))
(define h (+ 9 (* 1.5 (seconds))))
(define pq (sk-pxy (car sk-polaris) h 160 116 2.2))
(define d (sk-pxy (car sk-dipper) h 160 116 2.2))
(define mk (sk-pxy (cadr sk-dipper) h 160 116 2.2))
(if (>= (said) 2) (line (car mk) (cadr mk) (car pq) (cadr pq) 'cool 1.5))
(sk-pchart sk-dipper sk-dipper-l h 160 116 2.2)
(sk-pchart sk-polaris '() h 160 116 2.2)
(text (if (< (car d) 160) (+ (car pq) 8) (- (car pq) 8)) (+ (cadr pq) 4) "Polaris"
      'small 'bold (if (< (car d) 160) 'left 'right))
(if (>= (said) 1) (text 296 214 "same shape" 'small 'right))
```

---

## The wrong stars

A common mistake is to use the wrong two stars.

The handle curves away. A line through its end stars misses Polaris.

Use the two at the far end of the bowl, away from the handle. Only they
point the way.

```figure
(still
  (sk-pchart sk-dipper sk-dipper-l 9 160 114 2.4)
  (sk-pchart sk-polaris '() 9 160 114 2.4)
  (text 150 118 "Polaris" 'small 'bold 'right)
  (text 24 214 "Facing north" 'small))
(define pq (sk-pxy (car sk-polaris) 9 160 114 2.4))
(define d (sk-pxy (car sk-dipper) 9 160 114 2.4))
(define mk (sk-pxy (cadr sk-dipper) 9 160 114 2.4))
(define mz (sk-pxy (list-ref sk-dipper 5) 9 160 114 2.4))
(define ak (sk-pxy (list-ref sk-dipper 6) 9 160 114 2.4))
(if (= (said) 1)
  (begin
    (line (car ak) (cadr ak)
          (+ (car mz) (* 4 (- (car mz) (car ak)))) (+ (cadr mz) (* 4 (- (cadr mz) (cadr ak))))
          'grey 1.5)
    (text 168 58 "misses" 'small 'right)))
(if (>= (said) 2)
  (begin
    (ring (car d) (cadr d) 6 'ink 1)
    (ring (car mk) (cadr mk) 6 'ink 1)
    (line (car mk) (cadr mk) (car pq) (cadr pq) 'cool 1.5)
    (text 210 36 "use these" 'small 'bold)))
```

---

## With your fist

How far is it? Merak and Dubhe are about 5 degrees apart. That is
about half a fist, at arm's length.

From Dubhe to Polaris is about 29 degrees.

Each fist is about 10 degrees. So 29 degrees is close to three fists.

Careful: that is three fists, not 29 fists. 29 is the number of
degrees.

```figure
(still
  (sk-pchart sk-dipper sk-dipper-l 9 160 114 2.4)
  (sk-pchart sk-polaris '() 9 160 114 2.4)
  (text 150 118 "Polaris" 'small 'bold 'right)
  (text 24 214 "Facing north" 'small))
(define pq (sk-pxy (car sk-polaris) 9 160 114 2.4))
(define d (sk-pxy (car sk-dipper) 9 160 114 2.4))
(define mk (sk-pxy (cadr sk-dipper) 9 160 114 2.4))
(define fx (* (/ 10 29) (- (car pq) (car d))))
(define fy (* (/ 10 29) (- (cadr pq) (cadr d))))
(line (car mk) (cadr mk) (car pq) (cadr pq) 'cool 1)
(ring (/ (+ (car d) (car mk)) 2) (/ (+ (cadr d) (cadr mk)) 2) 9 'ink 1)
(text 296 36 "about half a fist" 'small 'right)
(if (>= (said) 1) (text 296 110 "29 degrees" 'small 'right))
(if (>= (said) 2)
  (begin
    (for-range 0 3
      (lambda (k)
        (ring (+ (car d) (* (+ k 0.5) fx)) (+ (cadr d) (* (+ k 0.5) fy)) 11 'ink 1)))
    (text 296 130 "about 3 fists" 'small 'bold 'right)))
(if (>= (said) 3) (text 200 214 "not 29 fists" 'small 'bold 'centre))
```

---

## Cassiopeia

Now look on the other side of Polaris. There you find a W of five stars.

It is the constellation Cassiopeia. It is named after a queen in Greek
stories.

Cassiopeia is about as far from Polaris as the Big Dipper is.

```figure
(still
  (sk-pchart sk-dipper sk-dipper-l 9 160 114 2.4)
  (sk-pchart sk-cas sk-cas-l 9 160 114 2.4)
  (sk-pchart sk-polaris '() 9 160 114 2.4)
  (text 170 118 "Polaris" 'small 'bold)
  (text 236 112 "Big Dipper" 'small 'centre)
  (text 24 214 "Facing north" 'small))
(if (>= (said) 1) (text 100 186 "Cassiopeia" 'small 'bold 'centre))
(if (>= (said) 2)
  (let ((pq (sk-pxy (car sk-polaris) 9 160 114 2.4))
        (d (sk-pxy (car sk-dipper) 9 160 114 2.4))
        (c (sk-pxy (list-ref sk-cas 2) 9 160 114 2.4)))
    (line (car pq) (cadr pq) (car d) (cadr d) 'grey 1.5)
    (line (car pq) (cadr pq) (car c) (cadr c) 'grey 1.5)))
```

---

## A W or an M

As the sky turns, the W can look like an M.

And the two take turns. When the Big Dipper is low, Cassiopeia is high.

When the Dipper is high, Cassiopeia is low. Polaris is always between
them.

```figure
(still (text 24 214 "Facing north" 'small))
(define h (+ 9 (* 1.2 (seconds))))
(sk-pchart sk-dipper sk-dipper-l h 160 124 2.0)
(sk-pchart sk-cas sk-cas-l h 160 124 2.0)
(sk-pchart sk-polaris '() h 160 124 2.0)
(define c (sk-pxy (list-ref sk-cas 2) h 160 124 2.0))
(define g (sk-pxy (list-ref sk-dipper 3) h 160 124 2.0))
(text (+ 160 (* 0.6 (- (car c) 160))) (+ 128 (* 0.6 (- (cadr c) 124))) "Cassiopeia" 'small 'centre)
(if (>= (said) 1)
  (text (+ 160 (* 0.55 (- (car g) 160))) (+ 128 (* 0.55 (- (cadr g) 124))) "Big Dipper" 'small 'centre))
(if (>= (said) 2) (text 160 144 "Polaris" 'small 'bold 'centre))
```

---

## One worked slowly

Here is one, slowly. On an autumn evening, the Big Dipper is low in the
north. Trees hide it. How can you find Polaris?

Remember, Cassiopeia is across Polaris from the Dipper. When the Dipper
is low, Cassiopeia is high. So look up, and find the W.

Polaris is about as far from the W as it is from the Dipper. That is
about three fists.

So from the W, go about three fists down, toward the northern horizon.
There is Polaris.

```figure
(still
  (sk-pchart sk-dipper sk-dipper-l 23 160 110 2.0)
  (sk-pchart sk-cas sk-cas-l 23 160 110 2.0)
  (sk-pchart sk-polaris '() 23 160 110 2.0)
  (circle 118 166 22 'paper) (circle 118 166 22 'plant) (ring 118 166 22 'ink 1)
  (circle 158 160 26 'paper) (circle 158 160 26 'plant) (ring 158 160 26 'ink 1)
  (circle 198 168 20 'paper) (circle 198 168 20 'plant) (ring 198 168 20 'ink 1)
  (rect 20 185 280 6 'earth)
  (line 20 185 300 185 'ink 1.5)
  (text 24 36 "an autumn evening" 'small)
  (text 160 210 "north" 'small 'centre))
(define pq (sk-pxy (car sk-polaris) 23 160 110 2.0))
(define c (sk-pxy (list-ref sk-cas 2) 23 160 110 2.0))
(text 296 140 "Dipper hidden" 'small 'right)
(if (>= (said) 1) (text 222 56 "Cassiopeia" 'small 'bold))
(if (= (said) 2)
  (begin
    (line (car c) (cadr c) (car pq) (cadr pq) 'grey 1)
    (text 296 90 "about 3 fists" 'small 'right)))
(if (>= (said) 3)
  (begin
    (arrow (- (car c) 4) (+ (cadr c) 8) (+ (car pq) 2) (- (cadr pq) 6) 'ink 1.5)
    (text 296 90 "about 3 fists" 'small 'right)
    (text 150 114 "Polaris" 'small 'bold 'right)))
```

---

## In short

Find the Big Dipper's pointer stars, Merak and Dubhe.

Go from Merak through Dubhe, about five times their gap. There is
Polaris.

Then look across Polaris for Cassiopeia's W.

```figure
(still
  (sk-pchart sk-dipper sk-dipper-l 9 160 114 2.4)
  (sk-pchart sk-cas sk-cas-l 9 160 114 2.4)
  (sk-pchart sk-polaris '() 9 160 114 2.4)
  (text 170 118 "Polaris" 'small 'bold)
  (text 24 214 "Facing north" 'small))
(define pq (sk-pxy (car sk-polaris) 9 160 114 2.4))
(define d (sk-pxy (car sk-dipper) 9 160 114 2.4))
(define mk (sk-pxy (cadr sk-dipper) 9 160 114 2.4))
(ring (car d) (cadr d) 6 'ink 1)
(ring (car mk) (cadr mk) 6 'ink 1)
(text 210 36 "pointers" 'small)
(if (>= (said) 1) (line (car mk) (cadr mk) (car pq) (cadr pq) 'cool 1.5))
(if (>= (said) 2) (text 100 186 "Cassiopeia" 'small 'bold 'centre))
```

```sources
(source "The Bright Star Catalogue, 5th revised edition (Hoffleit and Warren, 1991)")
```
