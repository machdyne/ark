# Charging objects

```lesson
(objective "Explain charging by friction, contact and induction, polarization, and grounding.")
(standards "HS-PS3-5")
(minutes 25)
(keywords "charging by contact" "charging by induction" "polarization (of charge)" "grounding")
```

You can explain the ways an object becomes charged, and why a charged
object attracts a neutral one.

Every way of charging an object moves electrons; none makes charge.
The first way is **charging by friction**: rub two different materials
together, and electrons move from one to the other. One ends negative,
the other positive, by the same amount.

Which material takes the electrons depends on the pair. Rubbed on hair,
a rubber balloon takes electrons from the hair.

```sources
(source "OpenStax, Physics (2020), chapter 18, Static Electricity")
```

```check
(choice
  (ask "You rub a balloon on a wool sweater, and the balloon ends up negative. What charge does the sweater have?")
  (right "Positive, of the same size")
  (wrong "Negative, like the balloon"
    "The balloon's extra electrons came from the sweater. Losing electrons leaves the sweater positive.")
  (wrong "None: only the balloon is charged"
    "Charge is conserved. The electrons the balloon gained left the sweater, so the sweater is now positive.")
  (hint "Where did the balloon's extra electrons come from?"))
```

---

## Charging by contact

Touch a charged object to a neutral conductor, and some of the charge
spreads onto the conductor. Both end with charge of the same sign. This
is **charging by contact**.

Two metal spheres of the same size share the charge equally when they
touch, since the charges spread out to get as far apart as they can.

```check
(number
  (ask "Metal sphere A has a charge of +6 microcoulombs. It touches sphere B, the same size and neutral, and they are pulled apart. What is A's charge now, in microcoulombs?")
  (answer 3) (from "(6 + 0) / 2")
  (wrong-if 6 "Some of A's charge spreads onto B while they touch. Two equal spheres share the total equally.")
  (wrong-if 0 "A does not lose all its charge. The total, +6, is shared equally between the two spheres.")
  (hint "The total charge is +6 + 0. How is it shared between two equal spheres?"))
```

---

## Polarization

Bring a negative rod near a neutral metal sphere, without touching. The
rod pushes the sphere's free electrons to the far side. The near side is
left positive. This separation of charge is **polarization**.

The sphere is still neutral overall. But its positive side is closer to
the rod, and the force between charges is stronger when they are closer,
so the attraction wins: the rod pulls the sphere.

In an insulator, such as a wall, each atom's electrons shift only a
little. That is enough for a charged balloon to stick to the wall.

```figure
(define near (toggle 'near "Rod near" #t))
(define rx (if near 110 60))
(rect (- rx 50) 96 50 28 'grey)
(frame (- rx 50) 96 50 28 'ink 1)
(for-range 0 3 (lambda (i) (circle (+ rx -40 (* 15 i)) 110 6 'paper)
  (text (+ rx -40 (* 15 i)) 114 "-" 'centre 'small 'bold)))
(ring 200 110 46 'ink 1.5)
(define (sgn x y s) (text x (+ y 5) s 'centre 'body 'bold))
(if near
    (begin (sgn 166 90 "+") (sgn 160 110 "+") (sgn 166 130 "+")
           (sgn 234 90 "-") (sgn 240 110 "-") (sgn 234 130 "-")
           (arrow 150 160 120 160 'ink 2)
           (text 160 180 "pulled toward the rod" 'small 'centre))
    (begin (sgn 180 95 "+") (sgn 220 125 "+") (sgn 205 85 "+")
           (sgn 185 125 "-") (sgn 220 95 "-") (sgn 200 112 "-")))
(caption "A neutral metal sphere, and a negative rod.")
```

```check
(choice
  (ask "A negative rod is held near a neutral metal sphere. Which side of the sphere becomes positive?")
  (right "The side nearer the rod")
  (wrong "The side away from the rod"
    "The rod repels the sphere's electrons, pushing them to the far side. The far side becomes negative and the near side positive.")
  (wrong "Neither: the sphere stays neutral everywhere"
    "Overall it stays neutral, but its electrons are pushed away from the rod. So one side becomes positive and the other negative.")
  (hint "Like charges repel. Where do the sphere's electrons go?"))
```

---

## Grounding

Earth is so large that it can take or give any number of electrons
without its charge changing noticeably. Connecting an object to Earth
with a conductor is **grounding**. A grounded object loses its charge:
electrons flow to it or from it until it is neutral.

A lightning rod is grounded, and so is the metal case of many
appliances, so that charge flows to Earth and not through a person.

```sources
(source "OpenStax, Physics (2020), chapter 18, Static Electricity")
```

```check
(choice
  (ask "A positively charged metal sphere is grounded. What happens?")
  (right "Electrons flow from Earth onto the sphere until it is neutral")
  (wrong "Protons flow from the sphere into Earth"
    "In a metal, protons stay bound in their atoms. Electrons move instead: they flow up from Earth to cancel the positive charge.")
  (wrong "Nothing: Earth cannot take positive charge"
    "Earth can give electrons as easily as it takes them. They flow onto the sphere and make it neutral.")
  (hint "Only electrons move. Which way must they go to cancel a positive charge?"))
```

---

## Charging by induction

**Charging by induction** charges a conductor without touching it with
the charged object. Step through it with a negative rod:

1. Bring the rod near: the sphere polarizes.
2. Ground the far side: the pushed electrons flow away to Earth.
3. Remove the ground wire, with the rod still near.
4. Take the rod away: the positive charge left behind spreads out.

```figure
(define s (choice 'stage '("1" "2" "3" "4") "Stage"))
(define (sgn x y c) (text x (+ y 5) c 'centre 'body 'bold))
(if (< s 3)
    (begin (rect 20 96 50 28 'grey) (frame 20 96 50 28 'ink 1)
           (for-range 0 3 (lambda (i) (circle (+ 30 (* 15 i)) 110 6 'paper)
             (text (+ 30 (* 15 i)) 114 "-" 'centre 'small 'bold)))))
(ring 180 110 46 'ink 1.5)
(if (< s 3) (begin (sgn 146 90 "+") (sgn 140 110 "+") (sgn 146 130 "+"))
    (begin (sgn 180 74 "+") (sgn 140 125 "+") (sgn 220 125 "+")))
(if (= s 0) (begin (sgn 214 90 "-") (sgn 220 110 "-") (sgn 214 130 "-")))
(if (= s 1)
    (begin (path '(226 110 270 110 270 170) 'ink 1.5)
           (line 258 170 282 170 'ink 1.5) (line 262 176 278 176 'ink 1.5) (line 266 182 274 182 'ink 1.5)
           (arrow 250 104 266 104 'ink 1) (text 270 96 "electrons out" 'tiny 'centre)))
(caption (list-ref '("1: the rod polarizes the sphere." "2: grounded, its electrons leave."
                     "3: ground off; the + stays by the rod." "4: rod away; the sphere is +.") s))
```

```check
(choice
  (ask "A positive rod is used for charging by induction instead. What charge does the sphere end with?")
  (right "Negative")
  (wrong "Positive"
    "In charging by induction the sphere ends with the opposite sign to the rod. A positive rod pulls electrons up from Earth, and they stay.")
  (wrong "None"
    "Electrons came up from Earth while it was grounded, and the ground was cut before the rod left. So the sphere keeps them.")
  (hint "A positive rod attracts electrons. Which way do they flow through the ground wire?"))
```

---

## Practice

```check
(choice
  (ask "A charged balloon sticks to a neutral wall. Why?")
  (right "It polarizes the wall, and the opposite charges nearby attract it more than the like charges repel")
  (wrong "The wall is charged by friction"
    "Nothing rubbed the wall. The balloon's charge shifts the charges in the wall a little: that is polarization.")
  (wrong "Neutral things attract all charges equally"
    "A neutral object is attracted only because it is polarized: its opposite charge is pulled slightly closer to the balloon.")
  (hint "What does a charged object do to the charges in a neutral one nearby?"))
```

```check
(number
  (ask "Two equal metal spheres, with +8 and -2 microcoulombs, touch and are separated. What is each one's charge, in microcoulombs?")
  (answer 3) (from "(8 - 2) / 2")
  (wrong-if 5 "That adds 8 and 2. The second sphere's charge is negative: the total is 8 - 2 = 6.")
  (wrong-if 4 "That shares only the +8. The -2 cancels part of it first: the total is +6, shared by 2.")
  (hint "Add the charges with their signs, then share the total equally."))
```

```check
(choice
  (ask "In charging by contact with a negative rod, what charge does the metal sphere get?")
  (right "Negative, the same sign as the rod")
  (wrong "Positive, the opposite sign"
    "That is what induction gives. In contact, some of the rod's own electrons move onto the sphere, so it gets the rod's sign.")
  (hint "In contact, the rod's charge itself spreads onto the sphere."))
```

---

Friction and contact move charge onto or off an object, polarization
shifts it within one, grounding drains it to Earth, and induction uses
both to charge an object with the opposite sign.

# Lecture

## Moved, every time

There are several ways to charge an object. Every one of them moves
electrons. None of them makes charge.

The first way you have already seen: friction. Rub two different
materials together, and electrons move from one to the other.

Which one takes the electrons depends on the pair. Rubbed on hair, a
rubber balloon takes them. The balloon ends negative, and the hair
positive, by the same amount.

```figure
(still
  (frame 40 80 80 60 'ink 1.5)
  (text 80 70 "hair" 'centre 'small)
  (circle 230 110 34 'grey)
  (ring 230 110 34 'ink 1.5)
  (text 230 66 "balloon" 'centre 'small)
  (text 160 40 "electrons move; none are made" 'centre 'small 'bold))
(define k (mc-mod (* 1.5 (seconds)) 6))
(define f (- k (floor k)))
(if (and (>= (said) 1) (< k 5)) (el-charge (+ 120 (* 76 f)) 110 -1 6))
(if (>= (said) 2)
  (begin
    (text 80 170 "positive" 'centre 'small 'bold)
    (text 230 170 "negative" 'centre 'small 'bold)
    (text 160 200 "the pair decides who takes them" 'centre 'small)))
```

---

## Charging by contact

In the last lesson, two metal balls touched and shared extra
electrons. That is charging by contact.

Touch a negative rod to a neutral metal sphere, and some of the rod's
electrons spread onto it. The sphere ends negative: the same sign as
the rod.

Now let both spheres start charged. Sphere A has plus 10
microcoulombs, and an equal sphere B has minus 2.

They touch. First the charges partly cancel: the total is plus 8. Then
the two equal spheres share it, plus 4 each.

```figure
(if (< (said) 2)
  (begin
    (text 160 40 "charging by contact" 'centre 'body 'bold)
    (rect 56 100 60 20 'grey)
    (frame 56 100 60 20 'ink 1)
    (for-range 0 3 (lambda (i) (el-charge (+ 70 (* 16 i)) 110 -1 6)))
    (ring 150 110 34 'ink 1.5)
    (if (>= (said) 1)
      (begin
        (for-range 0 6
          (lambda (i)
            (let ((a (+ 0.5 (* 1.05 i))))
              (el-charge (+ 150 (* 24 (cos a))) (- 110 (* 24 (sin a))) -1 5))))
        (text 160 200 "the same sign as the rod" 'centre 'small 'bold))))
  (begin
    (ring 110 110 34 'ink 1.5)
    (ring 178 110 34 'ink 1.5)
    (text 110 170 "A" 'centre 'body 'bold)
    (text 178 170 "B" 'centre 'body 'bold)
    (text 160 40 "charges in microcoulombs" 'centre 'small)
    (text 110 116 (if (>= (said) 3) "+4" "+10") 'centre 'body 'bold)
    (text 178 116 (if (>= (said) 3) "+4" "-2") 'centre 'body 'bold)
    (if (>= (said) 3) (text 160 200 "total +8, shared: +4 each" 'centre 'small 'bold))))
```

---

## Polarization

Now bring a negative rod near a neutral metal sphere, without touching
it.

The rod repels the sphere's free electrons. They crowd to the far
side, which turns negative.

The near side is left short of electrons, so it is positive. This
separation of charge is called polarization.

The sphere is still neutral overall. Its charges have only moved.

```figure
(define sep (>= (said) 1))
(define rx (if sep 110 80))
(define (sgn x y s) (text x (+ y 5) s 'centre 'body 'bold))
(still (ring 200 110 46 'ink 1.5))
(rect (- rx 50) 96 50 28 'grey)
(frame (- rx 50) 96 50 28 'ink 1)
(for-range 0 3 (lambda (i) (el-charge (+ rx -40 (* 15 i)) 110 -1 6)))
(if sep
  (begin
    (sgn 166 90 "+") (sgn 160 110 "+") (sgn 166 130 "+")
    (sgn 234 90 "-") (sgn 240 110 "-") (sgn 234 130 "-")
    (arrow 200 176 250 176 'ink 1.5)
    (text 225 196 "electrons pushed away" 'centre 'small))
  (begin
    (sgn 180 95 "+") (sgn 220 125 "+") (sgn 205 85 "+")
    (sgn 185 125 "-") (sgn 220 95 "-") (sgn 200 112 "-")))
(if (>= (said) 2) (text 160 40 "polarization" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 214 "still neutral overall" 'centre 'small 'bold))
```

---

## Why it is pulled

Yet the rod pulls the sphere toward it. Why, if the sphere is neutral?

Its positive side is closer to the rod than its negative side. And the
force between two charges is stronger when they are closer.

So the pull on the near side beats the push on the far side. The
sphere is attracted.

A positive rod gives the same result. It draws electrons to the near
side, so again the nearer charges are the opposite kind. A charged
object attracts a neutral one either way.

```figure
(define pos (>= (said) 3))
(define (sgn x y s) (text x (+ y 5) s 'centre 'body 'bold))
(define nr (if pos "-" "+"))
(define fr (if pos "+" "-"))
(still (ring 200 110 46 'ink 1.5))
(rect 60 96 50 28 'grey)
(frame 60 96 50 28 'ink 1)
(for-range 0 3 (lambda (i) (el-charge (+ 70 (* 15 i)) 110 (if pos 1 -1) 6)))
(sgn 166 90 nr) (sgn 160 110 nr) (sgn 166 130 nr)
(sgn 234 90 fr) (sgn 240 110 fr) (sgn 234 130 fr)
(text 160 40 (cond (pos "a + rod: the same result")
                   ((>= (said) 1) "nearer charges: stronger force")
                   (else "a neutral sphere, pulled?")) 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (arrow 150 172 100 172 'ink 2.5)
    (text 125 164 "pull" 'centre 'small)
    (arrow 250 172 268 172 'ink 1.5)
    (text 259 164 "push" 'centre 'small)))
(if (>= (said) 2) (text 160 214 "net: toward the rod" 'centre 'small 'bold))
```

---

## Insulators polarize too

Insulators polarize too, only less. Their electrons cannot leave their
atoms, but each atom's electrons shift a little to one side.

Rub a balloon and hold it to a wall. The balloon's charge polarizes the
surface of the wall, and the balloon sticks.

A rubbed comb picks up tiny bits of paper the same way.

```figure
(define s (if (>= (said) 1) 3 0))
(still
  (rect 220 50 70 150 'grey)
  (frame 220 50 70 150 'ink 1.5)
  (for-each (lambda (x)
              (for-range 0 5 (lambda (j) (circle x (+ 70 (* 30 j)) 10 'paper))))
            '(240 268))
  (text 24 200 "atoms shift a little" 'small))
(for-each (lambda (x)
            (for-range 0 5
              (lambda (j)
                (dot x (+ 70 (* 30 j)) 'ink)
                (ring (+ x s) (+ 70 (* 30 j)) 7 'ink 1))))
          '(240 268))
(if (>= (said) 1)
  (begin
    (circle 190 120 28 'grey)
    (ring 190 120 28 'ink 1.5)
    (el-charge 180 110 -1 5)
    (el-charge 198 116 -1 5)
    (el-charge 186 132 -1 5)
    (line 190 148 190 186 'ink 1)
    (text 24 40 (if (>= (said) 2) "a comb lifts paper the same way" "the balloon sticks") 'small 'bold)))
```

---

## Grounding

Earth is so large that it can take or give any number of electrons,
and its own charge hardly changes. Connecting an object to Earth with
a conductor is called grounding.

Ground a negative sphere, and its extra electrons flow down into Earth.
Ground a positive one, and electrons flow up from Earth onto it.
Either way, it ends neutral.

A lightning rod is grounded. So is the metal case of many appliances:
if a loose wire inside ever touches the case, charge flows to Earth,
not through you. So never remove or bend the ground pin of a plug.

```figure
(define t (seconds))
(define k (mc-mod t 6))
(define neg (< k 3))
(define u (- k (if neg 0 3)))
(still
  (line 160 124 160 180 'ink 2)
  (line 140 180 180 180 'ink 2)
  (line 146 186 174 186 'ink 2)
  (line 152 192 168 192 'ink 2)
  (text 186 196 "Earth" 'small)
  (text 160 40 "grounding: a conductor to Earth" 'centre 'small 'bold))
(circle 160 90 34 'paper)
(ring 160 90 34 'ink 1.5)
(if (>= (said) 1)
  (begin
    (text 160 98 (if (> u 2.4) "0" (if neg "-" "+")) 'centre 'big 'bold)
    (if (< u 2.4)
      (for-range 0 3
        (lambda (i)
          (let ((d (mc-mod (+ (* 30 u) (* 17 i)) 50)))
            (el-charge 160 (if neg (+ 128 d) (- 178 d)) -1 5)))))
    (text 300 150 (if neg "electrons go down" "electrons come up") 'right 'small)))
(if (>= (said) 2) (text 160 214 "lightning rods, appliance cases" 'centre 'small 'bold))
```

---

## Charging by induction

Induction uses polarization and grounding together. It charges a
sphere without the rod ever touching it. Here it is with a negative
rod.

Step one: bring the rod near. The sphere polarizes.

Step two: ground the far side. The pushed electrons escape down the
wire into Earth.

Step three: remove the ground wire, while the rod is still near.

Step four: take the rod away. The sphere is short of electrons, and
its positive charge spreads out evenly. It ends positive: the opposite
sign to the rod.

```figure
(define s (- (said) 1))
(define t (seconds))
(define (sgn x y c) (text x (+ y 5) c 'centre 'body 'bold))
(still (ring 180 110 46 'ink 1.5))
(if (and (>= s 0) (< s 3))
  (begin
    (rect 20 96 50 28 'grey)
    (frame 20 96 50 28 'ink 1)
    (for-range 0 3 (lambda (i) (el-charge (+ 30 (* 15 i)) 110 -1 6)))))
(cond ((< s 0)
       (sgn 160 95 "+") (sgn 200 125 "+") (sgn 185 85 "+")
       (sgn 165 125 "-") (sgn 200 95 "-") (sgn 180 112 "-"))
      ((< s 3) (sgn 146 90 "+") (sgn 140 110 "+") (sgn 146 130 "+"))
      (else (sgn 180 74 "+") (sgn 140 125 "+") (sgn 220 125 "+")))
(if (= s 0) (begin (sgn 214 90 "-") (sgn 220 110 "-") (sgn 214 130 "-")))
(if (= s 1)
  (begin
    (path '(226 110 270 110 270 170) 'ink 1.5)
    (for-range 0 3
      (lambda (i)
        (let ((u (mc-mod (+ (* 40 t) (* 35 i)) 104)))
          (el-charge (if (< u 44) (+ 226 u) 270) (if (< u 44) 110 (+ 110 (- u 44))) -1 5))))))
(if (or (= s 1) (= s 2))
  (begin
    (if (= s 2) (line 270 150 270 170 'ink 1.5))
    (line 258 170 282 170 'ink 1.5)
    (line 262 176 278 176 'ink 1.5)
    (line 266 182 274 182 'ink 1.5)))
(text 160 40 (cond ((< s 0) "induction: no touching")
                   ((= s 0) "1: rod near, sphere polarized")
                   ((= s 1) "2: grounded, electrons leave")
                   ((= s 2) "3: wire off, rod still near")
                   (else "4: rod away, the sphere is +")) 'centre 'small 'bold)
```

---

## Contact or induction?

Compare the two ways. In contact, the sphere gets the same sign as the
rod, and the rod gives up some of its own charge.

In induction, the sphere gets the opposite sign. The charge it gains
or loses comes from Earth, so the rod keeps all of its charge.

So one charged rod can charge sphere after sphere by induction,
without running down.

```figure
(define (rod x)
  (frame (- x 30) 72 60 22 'ink 1.5)
  (text x 88 "- - -" 'centre 'small 'bold))
(still
  (line 160 50 160 190 'grey 1)
  (text 90 50 "contact" 'centre 'body 'bold)
  (rod 90)
  (el-charge 90 126 -1 16)
  (text 90 172 "same sign" 'centre 'small 'bold)
  (text 90 190 "rod loses some" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 230 50 "induction" 'centre 'body 'bold)
    (rod 230)
    (el-charge 230 126 1 16)
    (text 230 172 "opposite sign" 'centre 'small 'bold)
    (text 230 190 "rod keeps all" 'centre 'small)))
(if (>= (said) 2) (text 160 214 "one rod, sphere after sphere" 'centre 'small 'bold))
```

---

## In short

Every way of charging moves electrons. Friction and contact move them
onto or off an object.

Polarization shifts them within an object. That is why a charged
object attracts a neutral one.

Grounding takes an object back to neutral, and induction uses both to
charge it with the opposite sign. Now practice.

```figure
(still
  (text 160 50 "every way moves electrons" 'centre 'body 'bold)
  (text 160 84 "friction, contact: on or off" 'centre 'small))
(if (>= (said) 1) (text 160 114 "polarization: shifted within" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 144 "grounding: back to neutral" 'centre 'small)
    (text 160 174 "induction: the opposite sign" 'centre 'small 'bold)))
```
