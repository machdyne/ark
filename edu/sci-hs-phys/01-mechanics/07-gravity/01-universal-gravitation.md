# Universal gravitation

```lesson
(objective "Compute the gravitational force between two masses with F = G m1 m2 / r^2.")
(standards "HS-PS2-4")
(minutes 25)
(keywords "Newton's law of universal gravitation" "gravitational constant")
```

You can compute the pull of gravity between any two objects, from apples to planets.

Isaac Newton proposed that the pull that makes an apple fall is the same pull that holds the Moon on its path around Earth, and that every mass pulls on every other mass. **Newton's law of universal gravitation**: two masses $m_1$ and $m_2$, whose centers are a distance $r$ apart, attract each other with a force

$$ F = G m_1 m_2 / r^2 $$

The force on each mass points toward the other. By Newton's third law the two forces are a force pair: equal in size, opposite in direction.

```sources
(source "Isaac Newton, Philosophiae Naturalis Principia Mathematica (1687), Book III, Proposition VII")
```

```check
(choice
  (ask "Earth pulls on you with your weight. How hard do you pull on Earth?")
  (right "Exactly as hard, toward you")
  (wrong "Not at all: only big objects pull"
    "Every mass pulls on every other mass. Your pull on Earth is the partner of Earth's pull on you, so it is equal in size.")
  (wrong "Much less, because you are much smaller"
    "The two pulls are a third-law pair, so they are equal. Earth moves far less only because its mass is huge.")
  (hint "The two forces are a force pair."))
```

---

## The gravitational constant

The number $G$ is the **gravitational constant**, the same everywhere in the universe:

$$ G = 6.67 * 10^-11 $$

in N m²/kg² (newton square meters per kilogram squared). It is tiny, so gravity between everyday objects is far too weak to notice. Henry Cavendish first measured the pull between lead spheres in the lab in 1798; from such measurements, $G$ can be found.

Two 1 kg masses 1 m apart pull on each other with only $6.67 * 10^-11$ N.

```sources
(source "Henry Cavendish, Experiments to determine the density of the Earth, Philosophical Transactions of the Royal Society (1798)")
(source "NIST, CODATA recommended values (2018): Newtonian constant of gravitation, 6.67430 x 10^-11 m^3 kg^-1 s^-2")
```

```check
(number
  (ask "Two 1,000 kg cars are parked with their centers 2 m apart. Their gravitational pull on each other is F = (x) x 10^-5 N. What is x? Round to the nearest hundredth.")
  (answer 1.67) (within 0.006) (from "6.67 * 10^-11 * 1000 * 1000 / 2^2 / 10^-5")
  (wrong-if 3.34 "That divides by r, not r squared. The distance is squared: 2² = 4.")
  (wrong-if 6.67 "That forgets to divide by r^2 = 4.")
  (hint "F = 6.67 x 10^-11 x 10^6 / 4.")
  (hint "6.67 x 10^-5 / 4."))
```

---

## Explore the law

Change the masses and the distance. The arrows show the two equal and opposite pulls.

```figure
(define m1 (slider 'm1 1 4 2 "m1 (1000 kg)" 1))
(define m2 (slider 'm2 1 4 2 "m2 (1000 kg)" 1))
(define r (slider 'r 2 6 3 "Distance r (m)" 1))
(define Fu (/ (* 66.7 m1 m2) (* r r)))
(define x1 (- 160 (* 20 r)))
(define x2 (+ 160 (* 20 r)))
(circle x1 120 (* 10 (sqrt m1)) 'grey)
(ring x1 120 (* 10 (sqrt m1)) 'ink 1)
(circle x2 120 (* 10 (sqrt m2)) 'grey)
(ring x2 120 (* 10 (sqrt m2)) 'ink 1)
(arrow x1 76 (+ x1 (* 0.37 Fu)) 76 'ink 2.5)
(arrow x2 90 (- x2 (* 0.37 Fu)) 90 'ink 2.5)
(line x1 160 x2 160 'ink 1)
(label 160 176 "r")
(text 160 40 (string-append "F = " (fmt Fu 1) " x 10^-6 N") 'centre 'small 'bold)
(caption "Arrows to scale, the same length on both")
```

```check
(choice
  (ask "Double one of the masses, keeping the distance. What happens to the force on each mass?")
  (right "It doubles, on both masses")
  (wrong "It doubles on the bigger mass only"
    "The two forces are always equal. F = G m_1 m_2 / r^2 grows in step with either mass, and acts on both.")
  (wrong "It becomes 4 times as large"
    "Only one mass doubled, so the product m_1 m_2 doubles. The force doubles.")
  (hint "Look at both arrows."))
```

---

## A worked example

```example
(example
  (problem "Find Earth's pull on a 70 kg person at its surface. Earth's mass is 5.97 x 10^24 kg and its radius is 6.37 x 10^6 m.")
  (step "r is the distance between centers: Earth's radius, 6.37 x 10^6 m.")
  (step "F = 6.67 x 10^-11 x 5.97 x 10^24 x 70 / (6.37 x 10^6)^2.")
  (step "Top: 2.79 x 10^16. Bottom: 4.06 x 10^13. F = 687 N.")
  (answer "About 687 N, which is 70 x 9.8: the person's weight"))
```

So the law of gravitation gives the weights we measure, with $g$ about 9.8 m/s².

Now you finish one.

```check
(number
  (ask "Earth pulls on the Moon. The Moon's mass is 7.35 x 10^22 kg and its center is 3.84 x 10^8 m from Earth's. The force is (x) x 10^20 N. What is x? Round to the nearest hundredth.")
  (answer 1.98) (within 0.006) (from "6.67 * 10^-11 * 5.97 * 10^24 * 7.35 * 10^22 / (3.84 * 10^8)^2 / 10^20")
  (hint "Top: 6.67 x 5.97 x 7.35 x 10^(-11 + 24 + 22).")
  (hint "Bottom: (3.84 x 10^8)^2 = 1.47 x 10^17."))
```

```sources
(source "NASA Goddard Space Flight Center, Moon Fact Sheet (NSSDCA): mass 0.07346 x 10^24 kg; orbit semimajor axis 0.3844 x 10^6 km")
```

---

## Practice

```check
(choice
  (ask "Why don't you feel a pull toward a large building as you walk past it?")
  (right "It does pull on you, but G is so small that the pull is far too weak to notice")
  (wrong "Buildings have no gravity; only planets do"
    "Every mass attracts every other mass. The pull from a building is real but tiny, because G is about 10^-11.")
  (wrong "Earth's gravity blocks it"
    "Gravity is not blocked. The building's pull simply adds to Earth's much larger one.")
  (hint "How big is G?"))
```

```check
(number
  (ask "Two objects attract with 12 N. One mass is tripled. What is the new force?")
  (answer 36) (unit "N") (from "12 * 3")
  (wrong-if 108 "Only one mass changed, so the force grows 3 times, not 9 times.")
  (hint "F is proportional to each mass."))
```

```check
(number
  (ask "Two equal 50 kg masses are 0.5 m apart. What is their pull on each other, in units of 10^-7 N? Round to the nearest hundredth.")
  (answer 6.67) (within 0.006) (from "6.67 * 10^-11 * 50 * 50 / 0.5^2 / 10^-7")
  (wrong-if 3.34 "That divides by r instead of r^2. 0.5² = 0.25.")
  (hint "F = 6.67 x 10^-11 x 2,500 / 0.25.")
  (hint "= 6.67 x 10^-11 x 10,000."))
```

---

So by Newton's law of universal gravitation, every two masses attract with $F = G m_1 m_2 / r^2$, where the gravitational constant $G = 6.67 * 10^-11$ N m²/kg² is tiny.

# Lecture

## The apple and the Moon

Drop an apple, and it falls. Look up, and the Moon goes round the
Earth, month after month.

Isaac Newton proposed that these are the same pull. What makes the
apple fall also holds the Moon on its path.

And he went further. Every mass, he said, pulls on every other mass.

```figure
(still
  (mc-planet 120 120 36 "Earth")
  (ring 120 120 95 'grey 1))
(define t (seconds))
(define a (/ (* 2 pi t) 10))
(define mx (+ 120 (* 95 (cos a))))
(define my (- 120 (* 95 (sin a))))
(define m (clamp (/ (mc-mod t 1.5) 1.2) 0 1))
(circle 120 (+ 52 (* 30 m m)) 4 'warm)
(circle mx my 7 'grey)
(ring mx my 7 'ink 1)
(if (>= (said) 1)
  (begin
    (mc-vec 128 60 20 270 'ink)
    (mc-vec mx my 24 (+ (rad->deg a) 180) 'ink)
    (text 300 40 "the same pull?" 'right 'small 'bold)))
(if (>= (said) 2) (text 160 234 "every mass pulls on every other mass" 'centre 'small 'bold))
```

---

## The law

Newton's law of universal gravitation says $F = G m_1 m_2 / r^2$.

```say
(say "Newton's law of universal gravitation says: F equals G, times m one, times m two, divided by r squared.")
```

m one and m two are the two masses, in kilograms. r is the distance
between their centers, in meters.

Bigger masses pull harder. Farther apart, they pull less, and the
distance is squared.

```figure
(math 160 50 "F = G m_1 m_2 / r^2" 26)
(if (>= (said) 1)
  (begin
    (circle 80 140 18 'grey)
    (ring 80 140 18 'ink 1)
    (circle 240 140 12 'grey)
    (ring 240 140 12 'ink 1)
    (text 80 178 "m1" 'centre 'small)
    (text 240 178 "m2" 'centre 'small)
    (line 80 196 240 196 'ink 1)
    (line 80 190 80 202 'ink 1)
    (line 240 190 240 202 'ink 1)
    (text 160 214 "r, center to center" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (arrow 80 104 116 104 'ink 2.5)
    (arrow 240 104 204 104 'ink 2.5)
    (text 160 236 "more mass: stronger   farther: much weaker" 'centre 'tiny)))
```

---

## Always a pair

The force on each mass points toward the other. The two forces are a
pair, by Newton's third law: equal in size, and opposite in direction.

So as the Earth pulls on you with your weight, you pull on the Earth
just as hard.

Then why doesn't the Earth jump up to meet you? Its mass is enormous,
so the same force barely changes its motion. Yours changes a lot.

```figure
(still (arc 160 420 260 60 120 'ink 2))
(define h (if (>= (said) 2) (* 24 (abs (sin (* pi (/ (seconds) 1.2))))) 0))
(circle 160 (- 120 h) 6 'ink)
(line 160 (- 126 h) 160 (- 146 h) 'ink 2)
(line 160 (- 146 h) 152 (- 160 h) 'ink 2)
(line 160 (- 146 h) 168 (- 160 h) 'ink 2)
(line 150 (- 134 h) 170 (- 134 h) 'ink 2)
(arrow 182 (- 130 h) 182 (- 170 h) 'ink 2.5)
(arrow 138 172 138 132 'ink 2.5)
(text 190 (- 150 h) (if (>= (said) 1) "Earth pulls you" "on you") 'small)
(text 130 134 (if (>= (said) 1) "you pull Earth" "on Earth") 'right 'small)
(if (>= (said) 1)
  (begin
    (text 190 (- 166 h) "about 700 N" 'small)
    (text 130 150 "about 700 N" 'right 'small)))
(text 160 40 "equal and opposite" 'centre 'body 'bold)
(if (>= (said) 2) (text 160 228 "the same force; a huge mass barely moves" 'centre 'small))
```

---

## The masses

Now the masses. Double one of them, and the force doubles: on both
objects.

Triple one, and it triples. Double both, and the force is four times as
large.

A mistake to avoid: changing one mass changes the pull on both objects,
not only on the one you changed. The arrows stay equal.

```figure
(define t (seconds))
(define ph (floor (mc-mod (/ t 2) 3)))
(define m1 (if (= (said) 1) (if (= ph 1) 3 (if (= ph 2) 2 1)) (if (< (mc-mod t 4) 2) 1 2)))
(define m2 (if (and (= (said) 1) (= ph 2)) 2 1))
(define F (* m1 m2))
(circle 90 130 (* 12 (sqrt m1)) 'grey)
(ring 90 130 (* 12 (sqrt m1)) 'ink 1)
(circle 230 130 (* 12 (sqrt m2)) 'grey)
(ring 230 130 (* 12 (sqrt m2)) 'ink 1)
(arrow 90 82 (+ 90 (* 14 F)) 82 'ink 2.5)
(arrow 230 96 (- 230 (* 14 F)) 96 'ink 2.5)
(text 90 176 (string-append "m1 x " (fmt m1 0)) 'centre 'small)
(text 230 176 (string-append "m2 x " (fmt m2 0)) 'centre 'small)
(text 160 40 (string-append "F x " (fmt F 0)) 'centre 'big 'bold)
(if (>= (said) 2) (text 160 220 "both arrows change, always equal" 'centre 'small 'bold))
```

---

## The distance, squared

Distance works the other way, and more strongly. Move the masses twice
as far apart, and the force drops to a quarter.

Three times as far, and it drops to a ninth. This is called an inverse
square law.

Watch the arrows as the distance grows. They shrink fast, but never
quite to zero. Gravity reaches out without end.

```figure
(define t (seconds))
(define r (if (>= (said) 2) (- 4 (* 2 (cos (/ (* 2 pi t) 10))))
  (if (= (said) 1) (* 2 (+ 1 (floor (mc-mod (/ t 2) 3)))) (if (< (mc-mod t 6) 3) 2 4))))
(define F (/ 4 (* r r)))
(define x1 (- 160 (* 20 r)))
(define x2 (+ 160 (* 20 r)))
(circle x1 76 12 'grey)
(ring x1 76 12 'ink 1)
(circle x2 76 12 'grey)
(ring x2 76 12 'ink 1)
(if (> F 0.03) (arrow x1 40 (+ x1 (* 60 F)) 40 'ink 2.5))
(if (> F 0.03) (arrow x2 52 (- x2 (* 60 F)) 52 'ink 2.5))
(text 160 118 (string-append "distance x " (fmt (/ r 2) 1) "   force x " (fmt F 2)) 'centre 'small 'bold)
(graph 60 140 230 70 2 6 0 1)
(graph-axes 1 0.5 "r (m)" "F")
(plot (lambda (x) (/ 4 (* x x))) 'ink 1.5)
(plot-point r F 'warm)
```

---

## A tiny constant

So why don't you feel a pull toward a building as you walk past it?
Because of the number G, the gravitational constant.

G is about $6.67 * 10^-11$ newton square meters per kilogram squared.
It is the same everywhere in the universe, and it is tiny.

```say
(say "G is about six point six seven times ten to the minus eleven newton square meters per kilogram squared. It is the same everywhere in the universe, and it is tiny.")
```

Two one-kilogram masses, a meter apart, pull on each other with less
than a ten-billionth of a newton.

Henry Cavendish first measured a pull like this, between lead spheres
in a laboratory, in 1798.

```figure
(rect 20 110 50 100 'grey)
(frame 20 110 50 100 'ink 1.5)
(circle 110 150 5 'ink)
(line 110 155 110 180 'ink 2)
(line 110 180 104 200 'ink 2)
(line 110 180 116 200 'ink 2)
(text 90 228 "too weak to feel" 'centre 'small)
(if (>= (said) 1) (math 180 50 "G = 6.67 * 10^-11" 20))
(if (>= (said) 2)
  (begin
    (circle 200 160 10 'grey)
    (ring 200 160 10 'ink 1)
    (circle 280 160 10 'grey)
    (ring 280 160 10 'ink 1)
    (text 240 140 "1 m" 'centre 'small)
    (text 240 190 "F = 6.67 x 10^-11 N" 'centre 'small 'bold)))
(if (>= (said) 3) (text 240 228 "Cavendish, 1798" 'centre 'small))
```

---

## The Earth's pull on you, slowly

Now a really big mass. What is the Earth's pull on a seventy-kilogram
person standing on it?

r is the distance between centers. The person is on the surface, so r
is the Earth's radius: six point three seven million meters. A common
slip is to use the height above the ground.

On top: G, times the Earth's mass, five point nine seven times ten to
the twenty-four kilograms, times seventy. That is about two point seven
nine times ten to the sixteen.

Below: the radius squared, about four point oh six times ten to the
thirteen.

Divide, and the force is about six hundred eighty-seven newtons. That
is seventy times nine point eight: the person's weight.

```figure
(still
  (mc-planet 260 196 40 "Earth")
  (line 260 156 260 146 'ink 2)
  (circle 260 142 3 'ink))
(text 16 30 "m = 70 kg,  M = 5.97 x 10^24 kg" 'small)
(if (>= (said) 1)
  (begin
    (line 260 196 260 156 'warm 2)
    (text 16 54 "r = 6.37 x 10^6 m, to the center" 'small)))
(if (>= (said) 2) (text 16 78 "top: G M m = 2.79 x 10^16" 'small))
(if (>= (said) 3) (text 16 102 "bottom: r^2 = 4.06 x 10^13" 'small))
(if (>= (said) 4) (text 16 130 "F = 687 N = 70 x 9.8" 'body 'bold))
```

---

## Newton's check

Back to the Moon. Its center is about three hundred eighty-four thousand
kilometers from the Earth's. That is about sixty Earth radii.

Sixty times as far means sixty squared, three thousand six hundred,
times weaker. So each kilogram of the Moon is pulled with about nine
point eight newtons, over three thousand six hundred: under three
thousandths of a newton.

That small pull is just what bends the Moon's path round into its
orbit, instead of a straight line. Newton made a check like this in his
book, the Principia.

```figure
(still
  (mc-planet 100 120 16 "Earth")
  (ring 100 120 90 'grey 1))
(define a (/ (* 2 pi (seconds)) 8))
(define mx (+ 100 (* 90 (cos a))))
(define my (- 120 (* 90 (sin a))))
(circle mx my 7 'grey)
(ring mx my 7 'ink 1)
(mc-vec mx my 22 (+ (rad->deg a) 180) 'ink)
(text 316 40 "60 radii away" 'right 'small)
(if (>= (said) 1)
  (begin
    (text 316 70 "60^2 = 3,600" 'right 'small)
    (text 316 90 "9.8 / 3,600" 'right 'small)
    (text 316 110 "= 0.0027 N/kg" 'right 'small 'bold)))
(if (>= (said) 2)
  (begin
    (mc-vec mx my 40 (+ (rad->deg a) 90) 'grey)
    (text 316 150 "no pull:" 'right 'small)
    (text 316 166 "straight on" 'right 'small)))
(caption "not to scale")
```

---

## In short

Every two masses attract, with a force G, m one, m two, over r squared.

The pulls on the two are equal and opposite. Each grows with either
mass, and falls with the square of the distance.

G is tiny, so in everyday life we feel gravity only when one of the
masses is huge, like the Earth. Now try it yourself.

```figure
(math 160 50 "F = G m_1 m_2 / r^2" 26)
(if (>= (said) 1)
  (begin
    (circle 90 130 16 'grey)
    (ring 90 130 16 'ink 1)
    (circle 230 130 12 'grey)
    (ring 230 130 12 'ink 1)
    (arrow 106 130 146 130 'ink 2.5)
    (arrow 218 130 178 130 'ink 2.5)))
(if (>= (said) 2) (text 160 200 "G = 6.67 x 10^-11 N m^2/kg^2" 'centre 'small 'bold))
```

```sources
(source "Isaac Newton, Philosophiae Naturalis Principia Mathematica (1687), Book III, Propositions IV and VII")
(source "Henry Cavendish, Experiments to determine the density of the Earth, Philosophical Transactions of the Royal Society (1798)")
(source "NASA Goddard Space Flight Center, Moon Fact Sheet (NSSDCA): orbit semimajor axis 0.3844 x 10^6 km")
```
