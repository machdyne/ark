# Magnets and magnetic fields

```lesson
(objective "Describe magnetic poles and the magnetic field of a magnet and of Earth, with field lines and a compass.")
(standards "HS-PS3-5")
(minutes 25)
(keywords "magnetic pole" "magnetic field")
```

You can describe how magnets push and pull, and map the field around
one with a compass.

Every magnet has two **magnetic poles**, the places near its ends where
its pull is strongest: a north pole (N) and a south pole (S). Like
poles repel; unlike poles attract.

The poles always come in pairs. Cut a bar magnet in half, and each half
is a whole magnet with its own N and S. Nobody has ever found a lone N
or S pole.

```sources
(source "OpenStax, Physics (2020), chapter 20, Magnetism")
```

```check
(choice
  (ask "A bar magnet is broken in two, between its N and S ends. What do you get?")
  (right "Two magnets, each with an N and an S pole")
  (wrong "A lone N pole and a lone S pole"
    "Poles always come in pairs. Each piece becomes a whole magnet, with a new pole at the broken end.")
  (wrong "Two pieces that are no longer magnets"
    "Each piece is still a magnet. The new ends become poles, so each piece has an N and an S.")
  (hint "Has anyone ever found a lone N pole?"))
```

---

## The magnetic field

A magnet changes the space around it: other magnets and pieces of iron
there feel a force. That is its **magnetic field**. Its direction at a
point is the way the N end of a compass needle points there.

Outside a magnet, field lines run from its N pole round to its S pole.
They are closest together, and the field is strongest, near the poles.

Drag the compass around the magnet.

```figure
(define p (drag 'c 160 50 10))
(define x (car p))
(define y (cadr p))
(define (fld px py)
  (let* ((ax (- px 105)) (ay (- py 110)) (bx (- px 215)) (by (- py 110))
         (ra (+ 1 (* ax ax) (* ay ay))) (rb (+ 1 (* bx bx) (* by by)))
         (ka (/ 1 (* ra (sqrt ra)))) (kb (/ 1 (* rb (sqrt rb)))))
    (list (- (* ax ka) (* bx kb)) (- (* ay ka) (* by kb)))))
(define f (fld x y))
(define m (+ 0.0000001 (sqrt (+ (* (car f) (car f)) (* (cadr f) (cadr f))))))
(define ux (/ (car f) m))
(define uy (/ (cadr f) m))
(el-maglines 160 110 120 3 #f)
(el-magnet 160 110 120 #f)
(circle x y 14 'paper) (ring x y 14 'ink 1)
(poly (list (+ x (* 12 ux)) (+ y (* 12 uy)) (+ x (* -4 uy)) (+ y (* 4 ux)) (+ x (* 4 uy)) (- y (* 4 ux))) 'ink)
(line x y (- x (* 12 ux)) (- y (* 12 uy)) 'ink 1.5)
(caption "Compass: its dark end is its N end.")
```

```check
(choice
  (ask "A compass is placed just beyond the N end of a bar magnet, on its line. Which way does the compass's N end point?")
  (right "Away from the magnet")
  (wrong "Toward the magnet's N end"
    "Like poles repel: the magnet's N pole pushes the compass's N end away. Field lines leave an N pole.")
  (wrong "Along the magnet, toward its S end, through the magnet"
    "Outside the magnet, near the N pole, the field points out of the pole. Try it in the figure.")
  (hint "Field lines leave the N pole. Which way do they point just beyond it?"))
```

---

## Earth is a magnet

Earth has a magnetic field much like a bar magnet's. A compass's N end
points roughly toward the geographic North Pole. Since unlike poles
attract, the magnetic pole near the geographic North Pole is, in fact,
a magnetic S pole.

Earth's magnetic poles are not exactly at the geographic poles, and
they slowly move, so maps give the difference for each place.

```sources
(source "NOAA National Centers for Environmental Information, Geomagnetism: frequently asked questions")
(source "OpenStax, Physics (2020), chapter 20, Magnetism")
```

```check
(choice
  (ask "Why does the N end of a compass point north?")
  (right "Earth's magnetic pole in the north is a magnetic S pole, which attracts it")
  (wrong "Earth's magnetic pole in the north is a magnetic N pole, which attracts it"
    "Like poles repel. For the compass's N end to be pulled north, the magnetic pole there must be an S pole.")
  (wrong "The North Pole is made of iron"
    "Earth's field comes from deep inside the planet, not from iron at the pole. It acts like a huge bar magnet.")
  (hint "Like poles repel; unlike poles attract."))
```

---

## What magnets attract

A magnet attracts iron, steel, nickel and cobalt, even when they are
not magnets themselves. It does not attract copper, aluminum, plastic,
wood or paper.

```check
(choice (several)
  (ask "Which of these does a magnet attract? Choose every one.")
  (right "An iron nail")
  (right "A steel paper clip")
  (wrong "An aluminum can"
    "Aluminum is a metal, but not a magnetic one. Only iron, steel, nickel and cobalt and some of their alloys are attracted.")
  (wrong "A copper wire"
    "Copper conducts electricity well, but a magnet does not attract it.")
  (hint "Steel is mostly iron."))
```

---

## Practice

```check
(choice
  (ask "Two bar magnets lie end to end, with an S pole facing an S pole. What happens?")
  (right "They push apart")
  (wrong "They pull together"
    "S and S are like poles, and like poles repel.")
  (hint "Like poles repel; unlike poles attract."))
```

```check
(choice
  (ask "On a drawing of a magnet's field lines, where is the field strongest?")
  (right "Near the poles, where the lines crowd together")
  (wrong "In the middle of the magnet's side, far from the poles"
    "The lines are spread out beside the middle of the magnet. They crowd together near the poles, where the field is strongest.")
  (wrong "Far from the magnet, where the lines are longest"
    "Long lines do not mean a strong field. The closer the lines, the stronger the field.")
  (hint "Where are the lines closest together?"))
```

```check
(choice
  (ask "Outside a magnet, which way do its field lines run?")
  (right "From the N pole round to the S pole")
  (wrong "From the S pole round to the N pole"
    "By definition, the field points the way a compass's N end points, which is away from the magnet's N pole and toward its S pole.")
  (hint "The field points where a compass's N end points."))
```

---

A magnet has N and S poles that never come apart; its magnetic field
runs from N to S outside it, a compass follows the field, and Earth is
a giant magnet.

# Lecture

## Two poles

Every magnet has two poles, the places near its ends where its pull is
strongest. One is called north, N, and the other south, S.

Bring two magnets together. Unlike poles, N and S, attract: the magnets
snap together.

Like poles, N and N or S and S, repel: the magnets push apart. You can
feel the push in your hands.

```figure
(define f (min 1 (/ (mc-mod (seconds) 4) 2)))
(el-magnet 80 80 100 #f)
(if (= (said) 0)
  (begin
    (text 55 130 "north" 'centre 'small)
    (text 105 130 "south" 'centre 'small)))
(if (>= (said) 1)
  (begin
    (el-magnet (- 250 (* 68 f f)) 80 100 #f)
    (text 300 40 "S and N: attract" 'right 'small 'bold)))
(if (>= (said) 2)
  (begin
    (el-magnet 80 170 100 #f)
    (el-magnet (+ 182 (* 68 (- 1 (* (- 1 f) (- 1 f))))) 170 100 #t)
    (text 300 216 "S and S: repel" 'right 'small 'bold)))
```

---

## Always in pairs

Poles always come in pairs. Cut a bar magnet in half, between its N and
S ends.

You do not get a lone N and a lone S. Each half is a whole magnet, with
its own N and S. New poles appear at the cut.

Cut again, and every piece still has two poles. Nobody has ever found a
lone pole.

```figure
(define g (min 1 (/ (seconds) 2)))
(el-magnet 160 50 200 #f)
(line 160 30 160 70 'bad 1.5)
(if (>= (said) 1)
  (begin
    (el-magnet (- 108 (* 10 g)) 125 100 #f)
    (el-magnet (+ 212 (* 10 g)) 125 100 #f)))
(if (>= (said) 2)
  (begin
    (el-magnet 50 200 50 #f)
    (el-magnet 125 200 50 #f)
    (el-magnet 200 200 50 #f)
    (el-magnet 275 200 50 #f)))
```

---

## The magnetic field

A magnet changes the space around it. Other magnets and pieces of iron
there feel a force. We call that the magnet's magnetic field.

A compass is a tiny magnet that is free to turn. Its N end swings to
point along the field.

So the direction of the field at a point is the way a compass's N end
points there.

```figure
(define (fld px py)
  (let* ((ax (- px 105)) (ay (- py 110)) (bx (- px 215)) (by (- py 110))
         (ra (+ 1 (* ax ax) (* ay ay))) (rb (+ 1 (* bx bx) (* by by)))
         (ka (/ 1 (* ra (sqrt ra)))) (kb (/ 1 (* rb (sqrt rb)))))
    (list (- (* ax ka) (* bx kb)) (- (* ay ka) (* by kb)))))
(define (compass x y ux uy)
  (circle x y 12 'paper) (ring x y 12 'ink 1)
  (poly (list (+ x (* 10 ux)) (+ y (* 10 uy)) (+ x (* -3 uy)) (+ y (* 3 ux)) (+ x (* 3 uy)) (- y (* 3 ux))) 'ink)
  (line x y (- x (* 10 ux)) (- y (* 10 uy)) 'ink 1.5))
(el-magnet 160 110 120 #f)
(if (>= (said) 1)
  (for-range 0 (min 8 (+ 1 (floor (* 2 (seconds)))))
    (lambda (i)
      (let* ((a (* i (/ pi 4))) (x (+ 160 (* 115 (cos a)))) (y (- 110 (* 72 (sin a))))
             (f (fld x y)) (m (+ 0.0000001 (sqrt (+ (* (car f) (car f)) (* (cadr f) (cadr f)))))))
        (compass x y (/ (car f) m) (/ (cadr f) m))))))
(if (>= (said) 2) (text 160 226 "field direction: where N points" 'centre 'small 'bold))
```

---

## Field lines

Join up the compass directions, and you get field lines.

Outside the magnet, the field lines run from its N pole, round to its S
pole.

Where the lines crowd together, near the poles, the field is strongest.
Where they spread out, it is weaker.

A common mistake is to think long lines mean a strong field. It is how
close together the lines are that tells you.

```figure
(define s (* pi (/ (mc-mod (seconds) 3) 3)))
(el-maglines 160 110 120 3 #f)
(el-magnet 160 110 120 #f)
(if (>= (said) 1)
  (begin
    (circle (- 160 (* 60 (cos s))) (- 110 (+ 4 (* 24 (sin s)))) 4 'warm)
    (text 300 230 "N round to S" 'right 'small)))
(if (>= (said) 2)
  (begin
    (ring 100 110 24 'warm 2)
    (text 45 114 "strong" 'centre 'small 'bold)
    (text 280 30 "weaker" 'centre 'small)))
(if (>= (said) 3) (text 20 230 "close lines: strong" 'small 'bold))
```

---

## An example, slowly

Here is an example. A compass sits just beyond the N end of a bar
magnet, on its line. Which way does the compass's N end point?

Think of the poles. The magnet's N pole and the compass's N end are like
poles, so they repel. The compass's N end is pushed away.

Or think of the field lines. They leave an N pole. Just beyond it, they
point straight out, away from the magnet.

Both ways give the same answer: the compass's N end points away from
the magnet.

```figure
(define (compass x y ux uy)
  (circle x y 14 'paper) (ring x y 14 'ink 1)
  (poly (list (+ x (* 12 ux)) (+ y (* 12 uy)) (+ x (* -4 uy)) (+ y (* 4 ux)) (+ x (* 4 uy)) (- y (* 4 ux))) 'ink)
  (line x y (- x (* 12 ux)) (- y (* 12 uy)) 'ink 1.5))
(define a (* 3 (seconds)))
(el-magnet 200 110 120 #f)
(if (= (said) 0)
  (begin
    (compass 70 110 (cos a) (sin a))
    (text 70 150 "?" 'centre 'big 'bold))
  (compass 70 110 -1 0))
(if (>= (said) 1) (text 100 60 "N and N: repel" 'centre 'small))
(if (>= (said) 2) (arrow 136 140 90 140 'ink 1.5))
(if (>= (said) 2) (text 113 160 "field" 'centre 'tiny))
(if (>= (said) 3) (text 160 214 "it points away from the magnet" 'centre 'small 'bold))
```

---

## Earth is a magnet

A compass works almost anywhere on Earth, far from any bar magnet. Why?

In 1600, the English physician William Gilbert argued that the Earth
itself is a great magnet. He shaped a ball of lodestone, a rock that is
naturally magnetic, and showed that compasses behave around it as they
do on Earth.

Earth's field is much like a bar magnet's. A compass's N end points
roughly toward the geographic North Pole.

```figure
(define (dline L side)
  (path (let loop ((i 16) (pts '()))
          (if (< i 0) pts
              (let* ((th (+ 0.3 (* i (/ (- pi 0.6) 16)))) (r (* L (sin th) (sin th))))
                (loop (- i 1) (cons (+ 160 (* side r (sin th))) (cons (- 120 (* r (cos th))) pts))))))
        'ink 1))
(if (>= (said) 1)
  (for-each (lambda (L) (dline L 1) (dline L -1)) '(70 100 135)))
(circle 160 120 50 'sky)
(ring 160 120 50 'ink 1.5)
(text 160 62 "N" 'centre 'small 'bold)
(define w (if (>= (said) 2) 0 (* 0.5 (sin (* 4 (seconds))))))
(circle 124 120 11 'paper) (ring 124 120 11 'ink 1)
(poly (list (+ 124 (* 9 (sin w))) (- 120 (* 9 (cos w))) (- 124 (* 3 (cos w))) (- 120 (* 3 (sin w)))
            (+ 124 (* 3 (cos w))) (+ 120 (* 3 (sin w)))) 'ink)
(if (>= (said) 1) (text 160 220 "William Gilbert, 1600" 'centre 'small))
(if (>= (said) 2) (text 160 26 "a compass points north" 'centre 'small 'bold))
```

---

## A magnetic S in the north

Here is a surprise. Unlike poles attract. So what pulls a compass's N
end north must be a magnetic S pole.

So the magnetic pole near the geographic North Pole is, in fact, a
magnetic S pole. And the one in the far south is a magnetic N pole.

The names come from the compass. The N end of a needle is its
north-seeking end.

```figure
(define (dline L side)
  (path (let loop ((i 16) (pts '()))
          (if (< i 0) pts
              (let* ((th (+ 0.3 (* i (/ (- pi 0.6) 16)))) (r (* L (sin th) (sin th))))
                (loop (- i 1) (cons (+ 160 (* side r (sin th))) (cons (- 120 (* r (cos th))) pts))))))
        'ink 1))
(still
  (for-each (lambda (L) (dline L 1) (dline L -1)
              (arrow (+ 160 L) 126 (+ 160 L) 114 'ink 1.5)
              (arrow (- 160 L) 126 (- 160 L) 114 'ink 1.5))
            '(70 100 135))
  (circle 160 120 50 'sky)
  (ring 160 120 50 'ink 1.5)
  (text 160 62 "N" 'centre 'small 'bold)
  (circle 124 120 11 'paper) (ring 124 120 11 'ink 1)
  (poly '(124 111 121 120 127 120) 'ink))
(define g (min 1 (/ (seconds) 2)))
(if (>= (said) 1)
  (begin
    (rect 153 95 14 25 'grey) (frame 153 95 14 50 'ink 1.5)
    (text 160 112 "S" 'centre 'small 'bold)
    (text 160 140 "N" 'centre 'small 'bold)
    (text 300 30 "magnetic S, in the north" 'right 'small 'bold)))
(if (= (said) 0) (text 300 30 "unlike poles attract" 'right 'small))
(if (>= (said) 2) (text 160 226 "N end = north-seeking end" 'centre 'small))
```

---

## Not quite north

Earth's magnetic poles are not exactly at the geographic poles. In most
places, a compass points somewhat east or west of true north, often
by several degrees.

And the magnetic poles slowly move, year by year. So maps give the
difference for each place, and it is updated.

```figure
(define d (deg->rad (+ 12 (* 4 (sin (/ (seconds) 2))))))
(still
  (ring 160 120 70 'ink 1.5)
  (arrow 160 120 160 40 'grey 1.5)
  (text 160 30 "true north" 'centre 'small))
(define ux (sin d))
(define uy (- (cos d)))
(poly (list (+ 160 (* 62 ux)) (+ 120 (* 62 uy)) (+ 160 (* -6 uy)) (+ 120 (* 6 ux)) (+ 160 (* 6 uy)) (- 120 (* 6 ux))) 'ink)
(line 160 120 (- 160 (* 50 ux)) (- 120 (* 50 uy)) 'ink 2)
(text (+ 172 (* 80 ux)) (+ 124 (* 80 uy)) "compass" 'small)
(if (>= (said) 0) (text 160 216 "the difference: often several degrees" 'centre 'small 'bold))
(if (>= (said) 1) (text 160 234 "it changes, year by year" 'centre 'small))
```

---

## What a magnet pulls

A magnet attracts iron, steel, nickel and cobalt, even when they are
not magnets themselves. Steel is mostly iron.

It does not attract copper, aluminum, plastic, wood or paper. Being a
metal is not enough: an aluminum can stays where it is.

That is why a fridge magnet sticks to a steel door, and why a magnet
can pick steel cans out of a pile of aluminum ones.

```figure
(define f (min 1 (/ (mc-mod (seconds) 6) 3)))
(define xm (- 250 (* 130 f f)))
(still (el-magnet 60 120 80 #f))
(line (- xm 16) 50 (+ xm 16) 50 'ink 2.5)
(line (+ xm 16) 45 (+ xm 16) 55 'ink 2.5)
(text xm 70 "iron nail" 'centre 'tiny)
(frame (- xm 12) 92 24 10 'ink 1.5)
(text xm 118 "steel clip" 'centre 'tiny)
(if (>= (said) 1)
  (begin
    (frame 238 140 24 34 'ink 1.5)
    (text 250 188 "aluminum can" 'centre 'tiny)
    (path '(230 210 240 202 250 210 260 202 270 210) 'ink 1.5)
    (text 250 226 "copper wire" 'centre 'tiny)))
(if (>= (said) 2) (text 20 230 "steel: yes" 'small 'bold))
```

---

## In short

A magnet has two poles, N and S, that never come apart. Like poles
repel; unlike poles attract.

Its field runs from N round to S outside it, strongest where the lines
crowd, near the poles. A compass's N end follows it.

And Earth is a giant magnet, with a magnetic S pole in the north. Next,
the practice.

```figure
(el-magnet 160 110 120 #f)
(if (>= (said) 1) (el-maglines 160 110 120 3 #f))
(text 160 228 (if (>= (said) 2) "Earth: a magnetic S in the north"
                  "like poles repel, unlike attract") 'centre 'small 'bold)
```

```sources
(source "William Gilbert, De Magnete (1600)")
(source "NOAA National Centers for Environmental Information, Geomagnetism: frequently asked questions")
```
