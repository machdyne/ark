# Waves

```lesson
(objective "Describe a wave as a disturbance that carries energy through a medium without carrying the medium along.")
(standards "HS-PS4-1")
(minutes 20)
(keywords "wave" "medium (of a wave)" "mechanical wave")
```

You learn what a wave is: what moves along it, and what does not.

Tie one end of a long rope to a post and shake the other end up and
down. A disturbance runs along the rope to the post, yet each piece of
rope only moves up and down. A **wave** is a disturbance that travels
from place to place, carrying energy, without carrying matter along
with it.

The matter a wave travels through is its **medium**: here, the rope.
Watch the three marked points of the rope.

```figure
(still
  (wv-wall 300 60 180)
  (for-each (lambda (x) (line x 75 x 165 'grey 1)) '(80 160 240)))
(define ph (* 0.5 (seconds)))
(wv-wave 20 300 120 30 140 ph 46 'ink 2)
(for-each (lambda (x) (circle x (wv-y x 20 120 30 140 ph) 5 'warm)) '(80 160 240))
(arrow 120 40 200 40 'ink 1.5)
(text 160 30 "the wave moves this way" 'centre 'small)
(caption "Real time. The marked points move only up and down.")
```

```sources
(source "OpenStax, College Physics 2e (2022), section 16.9, Waves")
```

```check
(choice
  (ask "A wave travels along a rope from your hand to a post. What travels from your hand to the post?")
  (right "Energy, carried by the disturbance")
  (wrong "The rope itself, moving toward the post"
    "Watch a marked point: it moves up and down and stays where it was. The rope does not travel; the disturbance does.")
  (wrong "Nothing: the rope only moves up and down"
    "Something does travel: the disturbance, and the energy with it. That energy could shake the post.")
  (hint "Watch one marked point. Does it ever reach the post?"))
```

---

## Waves need something to travel through

A wave on a rope, a ripple on a pond and sound in air each need matter
to travel through. A wave that needs a medium is a
**mechanical wave**. Its energy passes from each part of the medium to
the next, like a push passed down a line of people.

A mechanical wave cannot cross empty space: with no medium, there is
nothing to pass the disturbance along. Light is different, and the
light unit of this part shows why.

```check
(choice
  (ask "Which of these is a mechanical wave?")
  (right "A ripple spreading across a pond")
  (wrong "A ball thrown across a field"
    "The ball carries its own matter along with it. A wave carries energy while its medium stays where it is.")
  (wrong "A car driving down a road"
    "The car itself travels. In a wave, the medium only moves about its place.")
  (hint "Which one passes energy through matter that stays in place?"))
```

---

## A duck on a pond

A duck floats on a pond as ripples pass under it. The duck bobs up and
down and a little back and forth, but the ripples do not carry it to
the shore. The water at each place moves about its own position, just
as the rope does.

```check
(choice
  (ask "Ripples pass a floating leaf. What happens to the leaf?")
  (right "It bobs about its place, and the ripples pass on")
  (wrong "It is carried along with the ripples to the edge"
    "The ripples carry energy, not water. The water under the leaf moves about its place, so the leaf does too.")
  (wrong "It stays perfectly still while the ripples pass under it"
    "The water under the leaf moves up and down as each ripple passes, so the leaf moves too, about its place.")
  (hint "Think about the marked points on the rope."))
```

---

## Practice

```check
(choice
  (ask "In a stadium, fans stand and sit in turn, and a 'wave' runs around the stadium. What is the medium?")
  (right "The fans")
  (wrong "The air in the stadium"
    "The disturbance is the standing and sitting of the fans. They pass it from one to the next, so they are the medium.")
  (wrong "There is none: the wave moves by itself"
    "The disturbance only exists in the people who stand and sit. Without them, nothing would travel.")
  (hint "What does the disturbance travel through?"))
```

```check
(choice
  (ask "An astronaut on a spacewalk bangs a tool against a metal handrail of her space station. Her partner floats a few meters away, touching nothing. Does the partner hear the bang?")
  (right "No: sound is a mechanical wave and cannot cross empty space")
  (wrong "Yes, but more quietly"
    "Sound in air grows quieter with distance, but in empty space there is no air at all to carry it. No medium, no sound.")
  (wrong "Yes, because sound travels farther with no air in the way"
    "The air is not in the way of sound; it is what carries sound. Without a medium the disturbance has nothing to travel in.")
  (hint "What does sound need to travel?"))
```

So: a wave carries energy through a medium, while the medium itself
only moves about its place.

# Lecture

## A flick of a rope

Tie one end of a long rope to a post. Then give the other end a single
flick, up and down.

A bump runs along the rope, all the way to the post.

But watch the marked points. Each one rises as the bump passes, then
falls back. None of them travels toward the post.

```figure
(still
  (wv-wall 300 60 180)
  (for-each (lambda (x) (line x 75 x 165 'grey 1)) '(80 160 240)))
(define c (- (* 80 (mc-mod (seconds) 4)) 20))
(define (py x) (- 140 (* 40 (exp (- (* (/ (- x c) 22) (/ (- x c) 22)))))))
(let loop ((i 40) (acc '()))
  (if (< i 0)
      (path acc 'ink 2)
      (let ((x (+ 20 (* 7 i))))
        (loop (- i 1) (cons x (cons (py x) acc))))))
(if (>= (said) 1)
  (begin
    (arrow 120 40 200 40 'ink 1.5)
    (text 160 30 "the bump moves this way" 'centre 'small)))
(if (>= (said) 2)
  (for-each (lambda (x) (circle x (py x) 5 'warm)) '(80 160 240)))
```

---

## What a wave is

That is a wave: a disturbance that travels from place to place.

It carries energy with it. When the bump reaches the post, it can shake
the post.

But it does not carry the rope along. Every piece of rope stays where
it was, and only moves up and down.

```figure
(still (wv-wall 300 60 180))
(define ph (* 0.5 (seconds)))
(wv-wave 20 300 120 30 140 ph 46 'ink 2)
(text 160 30 "a disturbance that travels" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (arrow 200 196 290 196 'warm 2.5)
    (text 245 186 "energy" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (for-each (lambda (x) (line x 75 x 165 'grey 1)) '(80 160 240))
    (for-each (lambda (x) (circle x (wv-y x 20 120 30 140 ph) 5 'warm)) '(80 160 240))
    (text 160 226 "the rope stays where it was" 'centre 'small 'bold)))
```

---

## The medium

The matter a wave travels through is called its medium. For this wave,
the medium is the rope.

For a ripple on a pond, the medium is the water. For sound, it is
usually the air.

A wave that needs a medium is called a mechanical wave.

```figure
(define t (seconds))
(text 160 30 "the medium" 'centre 'big 'bold)
(wv-wave 20 110 100 10 45 t 16 'ink 1.5)
(text 65 150 "rope" 'centre 'small)
(if (>= (said) 1)
  (begin
    (for-range 0 3
      (lambda (i) (ring 165 100 (+ 4 (mc-mod (+ (* 20 t) (* 20 i)) 60)) 'ink 1)))
    (text 165 180 "water" 'centre 'small)
    (rect 232 90 10 20 'grey)
    (frame 232 90 10 20 'ink 1)
    (for-range 0 3
      (lambda (i) (arc 242 100 (+ 6 (mc-mod (+ (* 20 t) (* 16 i)) 48)) -40 40 'ink 1)))
    (text 262 180 "air" 'centre 'small)))
(if (>= (said) 2) (text 160 216 "needs a medium: a mechanical wave" 'centre 'small 'bold))
```

---

## Passing it on

How does the energy get through? Each part of the medium pushes on the
part next to it.

Think of a line of people, each standing close behind the next. Give
the last person a shove. The shove is passed along, person to person,
all the way to the front.

Each person only sways a little, and comes back. Only the shove travels
the whole line.

```figure
(define c (if (>= (said) 1) (- (* 60 (mc-mod (seconds) 6)) 20) -100))
(text 160 40 "each part pushes the next" 'centre 'body 'bold)
(for-range 0 10
  (lambda (i)
    (let* ((x (+ 40 (* 26 i)))
           (d (* 12 (exp (- (* (/ (- x c) 20) (/ (- x c) 20)))))))
      (circle (+ x d) 110 6 'ink)
      (line (+ x d) 116 x 150 'ink 2)
      (line x 150 (- x 5) 170 'ink 2)
      (line x 150 (+ x 5) 170 'ink 2))))
(if (>= (said) 1) (text 40 200 "shove" 'centre 'small))
(if (>= (said) 2) (text 160 220 "each one sways and comes back" 'centre 'small 'bold))
```

---

## No medium, no wave

So a mechanical wave cannot cross empty space. With no medium, there
is nothing to pass the disturbance along.

An astronaut on a spacewalk bangs a tool on a metal handrail. Her
partner floats a few meters away, touching nothing. The partner hears
nothing at all.

The sound can travel in the metal of the rail. But between the rail
and the partner, there is no air to carry it.

Light is different: it reaches us across empty space from the Sun. The
light unit of this part shows why.

```figure
(still
  (line 30 160 170 160 'ink 3)
  (circle 90 116 7 'paper)
  (ring 90 116 7 'ink 1.5)
  (line 90 123 90 145 'ink 2)
  (line 90 145 84 160 'ink 2)
  (line 90 145 96 160 'ink 2)
  (line 90 130 72 150 'ink 2)
  (circle 250 100 7 'paper)
  (ring 250 100 7 'ink 1.5)
  (line 250 107 250 129 'ink 2)
  (line 250 129 244 144 'ink 2)
  (line 250 129 256 144 'ink 2)
  (line 250 114 238 124 'ink 2)
  (line 250 114 262 124 'ink 2))
(define t (seconds))
(text 160 30 (if (>= (said) 3) "light needs no medium" "empty space") 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (if (< (mc-mod t 1.5) 0.4)
      (begin
        (line 64 150 56 140 'ink 1)
        (line 70 146 70 134 'ink 1)
        (line 76 150 84 140 'ink 1)))
    (text 250 168 "hears nothing" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (arrow 72 172 160 172 'cool 1.5)
    (text 100 188 "sound in the metal" 'centre 'tiny)
    (text 210 84 "no air" 'centre 'small 'bold)))
(if (>= (said) 3)
  (begin
    (circle 300 60 10 'accent)
    (ring 300 60 10 'ink 1)
    (arrow 288 66 262 92 'ink 1)))
```

---

## A duck on a pond

A duck floats on a pond as ripples pass under it.

The duck bobs up and down, and a little back and forth. But the
ripples do not carry it off to the shore.

The water at each place moves about its own position, just like the
rope. The duck simply rides on that water.

```figure
(still (text 160 30 "a duck on a pond" 'centre 'body 'bold))
(define ph (* 0.4 (seconds)))
(wv-wave 10 310 140 14 120 ph 40 'ink 2)
(define th (* 2 pi (- (/ 150 120) ph)))
(define dx (if (>= (said) 1) (* 7 (cos th)) 0))
(define dy (wv-y 160 10 140 14 120 ph))
(circle (+ 160 dx) (- dy 8) 9 'grey)
(ring (+ 160 dx) (- dy 8) 9 'ink 1)
(circle (+ 170 dx) (- dy 20) 5 'grey)
(ring (+ 170 dx) (- dy 20) 5 'ink 1)
(if (>= (said) 1)
  (begin
    (line 160 100 160 180 'grey 1)
    (text 310 200 "shore this way" 'right 'small)
    (arrow 250 210 300 210 'ink 1)))
(if (>= (said) 2) (text 160 232 "the water moves about its place" 'centre 'small 'bold))
```

---

## A wave made of people

Here is a wave made of people. In a stadium, fans stand up and sit
down in turn.

A wave runs all the way around the stadium. But every fan stays in
their own seat.

So what is the medium? The fans themselves. They pass the disturbance
from one to the next.

```figure
(define c (- (* 70 (mc-mod (seconds) 5)) 30))
(for-range 0 14
  (lambda (i)
    (let* ((x (+ 24 (* 21 i)))
           (s (exp (- (* (/ (- x c) 25) (/ (- x c) 25))))))
      (rect (- x 8) 170 16 6 'grey)
      (circle x (- 140 (* 30 s)) 6 'ink)
      (line x (- 146 (* 30 s)) x 170 'ink 2)
      (if (> s 0.5)
        (begin
          (line x (- 152 (* 30 s)) (- x 7) (- 132 (* 30 s)) 'ink 1.5)
          (line x (- 152 (* 30 s)) (+ x 7) (- 132 (* 30 s)) 'ink 1.5))))))
(if (and (>= (said) 1) (> c 20) (< c 300)) (arrow (- c 20) 70 (+ c 20) 70 'warm 2))
(if (>= (said) 1) (text 160 210 "every fan stays in their seat" 'centre 'small))
(if (>= (said) 2) (text 160 40 "the medium: the fans" 'centre 'body 'bold))
```

---

## Across a room

You meet this every time someone speaks to you.

The air by their mouth does not rush across the room into your ear.
Each bit of air nudges the next, and only the energy makes the trip.

That energy is enough to move your eardrum, and you hear.

```figure
(still
  (circle 30 120 16 'paper)
  (ring 30 120 16 'ink 1.5)
  (text 30 156 "speaker" 'centre 'tiny)
  (text 296 156 "ear" 'centre 'tiny))
(define t (seconds))
(for-range 0 18
  (lambda (i)
    (let* ((x0 (+ 60 (* 12 i)))
           (x (+ x0 (* 4 (sin (* 2 pi (- (/ x0 48) t)))))))
      (for-range 0 5
        (lambda (j)
          (dot x (+ 96 (* 12 j)) (if (and (>= (said) 1) (= i 8) (= j 2)) 'warm 'ink)))))))
(if (>= (said) 1) (text 160 60 "each bit of air nudges the next" 'centre 'small))
(if (>= (said) 2)
  (begin
    (line (+ 290 (* 3 (sin (* 2 pi (- (/ 290 48) t))))) 100
          (+ 290 (* 3 (sin (* 2 pi (- (/ 290 48) t))))) 140 'ink 3)
    (text 160 200 "the energy moves the eardrum" 'centre 'small 'bold)))
```

---

## In short

A wave is a disturbance that travels, carrying energy.

The matter it travels through is its medium. A mechanical wave needs
one, so it cannot cross empty space.

And the medium only moves about its place, while the energy moves on.
Now practice.

```figure
(define ph (* 0.5 (seconds)))
(wv-wave 20 300 130 24 140 ph 46 'ink 2)
(text 160 40 "a disturbance that carries energy" 'centre 'small 'bold)
(if (>= (said) 1) (text 160 200 "through a medium" 'centre 'body))
(if (>= (said) 2)
  (begin
    (line 160 96 160 164 'grey 1)
    (circle 160 (wv-y 160 20 130 24 140 ph) 5 'warm)
    (arrow 200 70 260 70 'ink 1.5)
    (text 230 60 "energy" 'centre 'small)))
```
