# Conductors and insulators

```lesson
(objective "Explain conductors, insulators and semiconductors by how freely electrons move in them.")
(standards "HS-PS2-6")
(minutes 20)
(keywords "conductor (of electricity)" "insulator (of electricity)" "semiconductor")
```

You can explain why charge flows through some materials and not others,
from how their electrons are held.

In a metal, each atom lets go of one or more of its outer electrons.
These **free electrons** wander through the whole piece of metal, not
tied to any one atom. A material in which charge can move easily is a
**conductor**. Metals such as copper, aluminum and silver are good
conductors.

Switch the figure between a metal and a plastic, and watch the
electrons.

```figure
(define k (choice 'mat '("Metal" "Plastic") "Material"))
(still
  (frame 30 30 260 160 'ink 1.5)
  (for-range 0 20
    (lambda (i) (circle (+ 56 (* 52 (modulo i 5))) (+ 56 (* 36 (quotient i 5))) 9 'grey)))
  (caption "Grey: atoms. Dots: electrons. Slowed down a great deal."))
(define t (seconds))
(define (fr u) (- u (floor u)))
(for-range 0 12
  (lambda (i)
    (if (= k 0)
        (dot (+ 36 (* 248 (fr (+ (* i 0.37) (* t (+ 0.03 (* 0.006 (modulo i 5))) (if (odd? i) 1 -1))))))
             (+ 74 (* 36 (modulo i 4)) (* 7 (sin (+ i (* 1.3 t)))))
             'ink)
        (let ((ax (+ 56 (* 52 (modulo (* i 3) 5)))) (ay (+ 56 (* 36 (modulo i 4)))))
          (dot (+ ax (* 13 (cos (+ i (* 2 t))))) (+ ay (* 13 (sin (+ i (* 2 t))))) 'ink)))))
(label 160 210 (if (= k 0) "free electrons wander everywhere" "each electron stays by its atom") 'small 'bold)
```

```sources
(source "OpenStax, Physics (2020), chapter 18, Static Electricity")
```

```check
(choice
  (ask "Why does copper conduct electric charge well?")
  (right "Some of its electrons are free to move through the whole metal")
  (wrong "Its atoms move along the wire"
    "The atoms of a solid metal stay in their places. It is the free electrons that move through the metal.")
  (wrong "It is full of extra positive charge"
    "A copper wire is normally neutral. It conducts because some of its electrons are free to move, not because it is charged.")
  (hint "Look at the metal in the figure. What moves, and what stays put?"))
```

---

## Insulators

In plastic, rubber, glass, dry wood and dry air, every electron is held
tightly by its own atom. Charge cannot move through the material. Such a
material is an **insulator**.

That is why a rubbed balloon stays charged: the extra electrons stay
where the rubbing put them. On a metal, charge spreads out over the
whole surface at once.

```check
(choice
  (ask "You rub one end of a plastic rod. Where is the charge a moment later?")
  (right "Still at the end you rubbed")
  (wrong "Spread evenly over the whole rod"
    "That is what happens on a metal, a conductor. In plastic the electrons are held by their atoms, so the charge stays put.")
  (wrong "Gone into the air at once"
    "Dry air is an insulator too. The charge stays on the rod for a long time, especially in dry weather.")
  (hint "Plastic is an insulator. Can charge move through it?"))
```

---

## Semiconductors

A **semiconductor**, such as silicon, conducts better than an insulator
and much worse than a metal. Few of its electrons are free at room
temperature, but more break free when it is warmed or when light falls
on it.

Adding a tiny amount of another element to silicon also changes how well
it conducts. That control is why semiconductors are used to make
computer chips and light-emitting diodes (LEDs).

```sources
(source "OpenStax, Physics (2020), chapter 18, Static Electricity")
(source "Feynman, Leighton and Sands, The Feynman Lectures on Physics, Volume III (1965), chapter 14, Semiconductors")
```

```check
(choice
  (ask "A piece of silicon is warmed. What happens to how well it conducts?")
  (right "It conducts better: more electrons are freed")
  (wrong "It conducts worse, like a metal"
    "A metal does conduct a little worse when hot. In a semiconductor, heat frees more electrons, and that matters more.")
  (wrong "Nothing changes"
    "A semiconductor is sensitive to heat and light. Warming it frees more electrons to carry charge.")
  (hint "What does warming do to the number of free electrons in a semiconductor?"))
```

---

## Using both

A power cord is copper wire inside a plastic coat. The copper carries
charge where it is needed; the plastic keeps it from reaching your
hand. Water with salts in it conducts, and so does your body, which is
mostly salty water.

```warn
(warn "Damaged cords" "Never touch or use a cord whose plastic coat is cracked or worn through to the metal: charge can flow from the bare wire through your body. Leave it unplugged and ask an adult to replace it.")
```

```check
(choice
  (ask "Why is the copper in a cord covered in plastic?")
  (right "Plastic is an insulator, so charge cannot flow from the wire into a person")
  (wrong "Plastic helps the charge flow faster"
    "Plastic holds its electrons tightly. It does not help charge flow; it stops charge from leaving the copper.")
  (wrong "Plastic is a semiconductor that controls the flow"
    "Plastic is an insulator. Semiconductors are materials like silicon.")
  (hint "Which material is the conductor, and which the insulator?"))
```

---

## Practice

```check
(choice (several)
  (ask "Which of these are good conductors? Choose every one.")
  (right "Aluminum foil")
  (right "Salt water")
  (wrong "A rubber band"
    "Rubber holds its electrons tightly. It is an insulator, used for gloves and coats on wires.")
  (wrong "Dry glass"
    "Glass is an insulator: its electrons are bound to their atoms.")
  (hint "Metals, and water with salts in it, let charge move."))
```

```check
(choice
  (ask "A material conducts a little, and conducts much better in bright light. What is it most likely to be?")
  (right "A semiconductor")
  (wrong "A metal"
    "A metal already conducts very well, with many free electrons; light hardly changes it.")
  (wrong "An insulator"
    "An insulator hardly conducts at all, even in light. A material that conducts a little and more in light is a semiconductor.")
  (hint "Which kind of material frees more electrons when light falls on it?"))
```

```check
(choice
  (ask "A charged metal sphere stands on a glass rod. Why does it keep its charge?")
  (right "Glass is an insulator, so the charge cannot flow away through the rod")
  (wrong "Metal is an insulator"
    "Metal is a conductor: the charge spreads over the whole sphere. It is the glass under it that stops the charge leaving.")
  (wrong "Charge never leaves an object"
    "Charge can flow away through any conductor that touches the object. Here the only support is glass, an insulator.")
  (hint "Which part touches the sphere, and is it a conductor or an insulator?"))
```

---

Conductors have free electrons, insulators hold theirs tightly, and
semiconductors free more electrons with heat, light or a little of
another element.

# Lecture

## Where does the charge go?

Rub one end of a plastic rod, and that end stays charged. The other end
stays neutral.

Give a metal ball some charge, and the charge is all over it at once.

The difference lies inside the materials: in how tightly their atoms
hold on to their electrons.

```figure
(still
  (rect 30 70 140 20 'grey)
  (frame 30 70 140 20 'ink 1.5)
  (text 100 60 "plastic" 'centre 'small))
(for-range 0 4 (lambda (i) (el-charge (+ 40 (* 12 i)) 80 -1 5)))
(if (>= (said) 1)
  (begin
    (circle 240 140 36 'grey)
    (ring 240 140 36 'ink 1.5)
    (text 240 200 "metal" 'centre 'small)
    (for-range 0 8
      (lambda (i)
        (let ((a (* i 0.785)))
          (el-charge (+ 240 (* 36 (cos a))) (- 140 (* 36 (sin a))) -1 5))))))
(if (>= (said) 2) (text 24 150 "it is in the atoms" 'small 'bold))
```

---

## Free electrons

In a metal, each atom lets go of one or more of its outer electrons.

These free electrons wander through the whole piece of metal. They
belong to no one atom.

A material in which charge moves easily is a conductor. Copper,
aluminum and silver are good conductors.

The atoms themselves stay in their places. Only the electrons move.

```figure
(define t (seconds))
(define (fr u) (- u (floor u)))
(still
  (frame 30 40 260 150 'ink 1.5)
  (for-range 0 20
    (lambda (i) (circle (+ 56 (* 52 (modulo i 5))) (+ 62 (* 34 (quotient i 5))) 9 'grey))))
(if (>= (said) 1)
  (for-range 0 12
    (lambda (i)
      (dot (+ 36 (* 248 (fr (+ (* i 0.37) (* t (+ 0.03 (* 0.006 (modulo i 5))) (if (odd? i) 1 -1))))))
           (+ 78 (* 34 (modulo i 4)) (* 6 (sin (+ i (* 1.3 t)))))
           'ink))))
(if (>= (said) 2) (text 160 212 "a conductor: copper, aluminum, silver" 'centre 'small 'bold))
(if (>= (said) 3) (text 300 32 "atoms: grey, staying put" 'right 'tiny))
```

---

## Held tight

In plastic, rubber, glass, dry wood and dry air, each electron is held
tightly by its own atom.

Charge cannot move through such a material. It is an insulator.

So the rubbed end of a plastic rod stays charged. The extra electrons
stay right where the rubbing put them.

```figure
(define t (seconds))
(still
  (frame 30 40 260 150 'ink 1.5)
  (for-range 0 20
    (lambda (i) (circle (+ 56 (* 52 (modulo i 5))) (+ 62 (* 34 (quotient i 5))) 9 'grey))))
(for-range 0 12
  (lambda (i)
    (let ((ax (+ 56 (* 52 (modulo (* i 3) 5)))) (ay (+ 62 (* 34 (modulo i 4)))))
      (dot (+ ax (* 13 (cos (+ i (* 2 t))))) (+ ay (* 13 (sin (+ i (* 2 t))))) 'ink))))
(if (>= (said) 1) (text 160 212 "an insulator: each electron stays home" 'centre 'small 'bold))
```

---

## Spreading out

On a conductor, extra charge spreads out. Like charges repel, so extra
electrons push each other as far apart as they can.

They end up spread over the outer surface.

Stand a charged metal ball on a glass rod, and it keeps its charge. The
glass will not let the charge flow away.

```figure
(define f (min 1 (/ (seconds) 4)))
(still
  (circle 160 100 50 'grey)
  (ring 160 100 50 'ink 1.5))
(for-range 0 8
  (lambda (i)
    (let* ((a0 (+ 3.6 (* 0.12 i)))
           (a1 (* i 0.785))
           (a (+ a0 (* f (- a1 a0)))))
      (el-charge (+ 160 (* 44 (cos a))) (- 100 (* 44 (sin a))) -1 5))))
(if (>= (said) 1) (text 300 40 "spread over the surface" 'right 'small))
(if (>= (said) 2)
  (begin
    (rect 154 150 12 50 'paper)
    (frame 154 150 12 50 'ink 1.5)
    (line 120 200 200 200 'ink 2)
    (text 180 186 "glass" 'small)))
```

---

## Sharing, slowly

Here is one slowly. Metal ball A carries 40 extra electrons. It
touches ball B, the same size and neutral, which stands on glass.

The two balls now make one conductor. The extra electrons repel each
other, and spread over both.

The balls are the same, so they share equally: 20 each. Pull them
apart, and each carries minus 20 e.

The total is still minus 40 e. Charge was moved, not made.

Had ball B been plastic, almost nothing would have moved. The electrons
could not spread into it.

```figure
(still
  (ring 110 110 34 'ink 1.5)
  (ring 178 110 34 'ink 1.5)
  (text 110 170 "A" 'centre 'body 'bold)
  (text 178 170 "B" 'centre 'body 'bold))
(define n (if (>= (said) 2) 20 (if (= (said) 1) (min 20 (floor (* 4 (seconds)))) 0)))
(text 110 114 (string-append "-" (fmt (- 40 n) 0) " e") 'centre 'small 'bold)
(text 178 114 (if (= n 0) "0" (string-append "-" (fmt n 0) " e")) 'centre 'small 'bold)
(if (>= (said) 3) (text 160 200 "total: -40 e, before and after" 'centre 'small))
(if (>= (said) 4) (text 300 40 "plastic B: almost no flow" 'right 'small))
```

---

## In between

Between the two are semiconductors, such as silicon.

At room temperature, few of a semiconductor's electrons are free. Warm
it, or shine light on it, and more break free, so it conducts better.

Adding a tiny amount of another element also changes how well it
conducts. That control is what makes computer chips, LEDs and solar
cells possible.

```figure
(define t (seconds))
(define (fr u) (- u (floor u)))
(define w (if (>= (said) 1) (- 0.5 (* 0.5 (cos (/ (* 2 pi t) 8)))) 0))
(define n (+ 2 (floor (* 8 w))))
(still
  (frame 30 40 260 150 'ink 1.5)
  (for-range 0 20
    (lambda (i) (circle (+ 56 (* 52 (modulo i 5))) (+ 62 (* 34 (quotient i 5))) 9 'grey))))
(for-range 0 n
  (lambda (i)
    (dot (+ 36 (* 248 (fr (+ (* i 0.37) (* t 0.04 (if (odd? i) 1 -1))))))
         (+ 78 (* 34 (modulo i 4)))
         'ink)))
(text 160 32 "silicon" 'centre 'small 'bold)
(if (>= (said) 1) (text 160 210 (string-append "free electrons: " (fmt n 0) "  (warmer: more)") 'centre 'small))
(if (>= (said) 2) (text 300 32 "chips, LEDs" 'right 'tiny))
```

---

## You conduct, too

Water with salts in it conducts, and your body is mostly salty water.
So you are a conductor too.

Walk across a carpet in dry weather, then reach for a metal doorknob.
A small spark jumps, as charge rushes between you and the metal.

Reach for a wooden door instead, and you feel nothing. Dry wood is an
insulator.

```figure
(still
  (circle 220 110 14 'grey)
  (ring 220 110 14 'ink 1.5)
  (rect 234 104 40 12 'grey)
  (text 240 150 "metal knob" 'centre 'small))
(define x (+ 60 (* 30 (min 1 (/ (mc-mod (seconds) 3) 2)))))
(line 30 110 (+ x 70) 110 'ink 6)
(if (and (>= (said) 1) (> (mc-mod (seconds) 3) 2))
  (path (list (+ x 72) 110 (+ x 80) 104 (+ x 88) 116 (+ x 96) 106 206 110) 'ink 2))
(if (>= (said) 0) (text 24 60 "salty water: a conductor" 'small))
(if (>= (said) 2) (text 160 200 "dry wood: no spark" 'centre 'small 'bold))
```

---

## Using both, safely

A power cord uses both kinds. Copper inside carries the charge where it
is needed. A plastic coat keeps it from reaching your hand.

So never touch or use a cord whose plastic coat is cracked, or worn
through to the metal. Charge could flow from the bare wire through your
body. Leave it unplugged, and have it replaced.

And keep plugs, sockets and switches away from water and wet hands.

```figure
(still
  (circle 100 110 40 'paper)
  (ring 100 110 40 'ink 2)
  (circle 100 110 20 'grey)
  (ring 100 110 20 'ink 1)
  (text 100 176 "copper inside" 'centre 'small)
  (text 100 192 "plastic coat" 'centre 'small))
(if (>= (said) 1)
  (begin
    (line 180 110 290 110 'ink 6)
    (rect 226 104 22 12 'paper)
    (line 226 110 248 110 'grey 3)
    (text 237 140 "worn: do not use" 'centre 'small 'bold)))
(if (>= (said) 2) (text 300 40 "keep away from water" 'right 'small 'bold))
```

---

## In short

Conductors, like metals, have free electrons, so charge moves easily
through them.

Insulators, like plastic, glass and rubber, hold their electrons tight.

Semiconductors, like silicon, conduct a little, and more with heat,
light or a trace of another element. Now you practice.

```figure
(text 40 70 "conductor" 'body 'bold)
(text 170 70 "free electrons" 'small)
(if (>= (said) 1)
  (begin (text 40 110 "insulator" 'body 'bold) (text 170 110 "held tight" 'small)))
(if (>= (said) 2)
  (begin (text 40 150 "semiconductor" 'body 'bold) (text 170 150 "more when warm" 'small)))
```
