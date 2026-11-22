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
