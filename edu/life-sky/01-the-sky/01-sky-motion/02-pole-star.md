# The pole star

```lesson
(objective "Find the pole star's place in the sky and explain why the other stars circle round it.")
(minutes 20)
(keywords "pole star" "Polaris" "degree (of angle)" "latitude" "circumpolar")
```

One star in the northern sky hardly moves at all. Imagine Earth's axis
going on, far out into space, past the North Pole. It points very close
to a star called **Polaris**. A star like that is a **pole star**.

As Earth turns, every star seems to circle round Polaris. Polaris
stays almost still. Move the slider to see a night pass.

```figure
(define h (slider 'hour 0 24 0 "Hours later" 1))
(define cx 160) (define cy 114) (define s 2.4)
(sk-pchart sk-dipper sk-dipper-l h cx cy s)
(sk-pchart sk-cas sk-cas-l h cx cy s)
(sk-pchart sk-polaris '() h cx cy s)
(text (+ cx 8) (+ cy 4) "Polaris" 'small 'bold)
(arc cx cy 112 60 120 'grey 1)
(arrow (- cx 40) (- cy 105) (- cx 56) (- cy 97) 'ink 1)
(text 6 16 "Facing north" 'small)
(caption "The stars turn round Polaris, against the clock.")
```

```sources
(source "The Bright Star Catalogue, 5th revised edition (Hoffleit and Warren, Yale University Observatory, 1991): positions of Polaris and the stars drawn")
```

```check
(choice
  (ask "Why does Polaris seem to stay still while the other stars move?")
  (right "Earth's axis points almost straight at it")
  (wrong "It is the brightest star"
    "Polaris is only medium bright: dozens of stars are brighter. It stays still because Earth's axis points almost at it.")
  (wrong "It is the closest star to Earth"
    "The closest star is the Sun. Polaris stays put because of where it is: almost in line with Earth's axis.")
  (hint "Think of the line Earth spins round. Where does it point?"))
```

---

## Round and round

Face north and watch for a few hours. The stars turn round Polaris
against the clock, the opposite way to a clock's hands. They make one
full circle in about a day.

```check
(choice
  (ask "You watch the stars round Polaris for 6 hours. About how far round do they turn?")
  (right "A quarter of a circle")
  (wrong "A full circle"
    "A full circle takes about 24 hours. 6 hours is a quarter of that.")
  (wrong "Half a circle"
    "Half a circle takes about 12 hours. In 6 hours they go half as far.")
  (hint "A full circle takes about 24 hours. What part of 24 is 6?"))
```

---

## Measuring with your hand

Distances in the sky are measured as angles, in **degrees**. From the
horizon straight up to overhead is 90 degrees.

Hold your fist out at arm's length. It covers roughly 10 degrees of
sky. This works for grown-ups and children alike, because longer arms
go with bigger fists.

```check
(number
  (ask "About how many fists, one on top of another, reach from the horizon to straight overhead?")
  (answer 9) (from "90/10")
  (wrong-if 10 "10 is the number of degrees in one fist. Overhead is 90 degrees, and 90 divided by 10 is 9.")
  (hint "Horizon to overhead is 90 degrees. One fist is about 10.")
  (hint "Divide 90 by 10."))
```

---

## How high is Polaris?

Every place on Earth has a **latitude**: how many degrees it is north
or south of the equator. The equator is at 0 degrees. The North Pole is
at 90 degrees north.

Polaris is about as high above your northern horizon as your latitude. At the
North Pole it is straight overhead. At the equator it sits on the
horizon.

```check
(number
  (ask "You live at latitude 40 degrees north. How many degrees above the northern horizon is Polaris?")
  (answer 40) (unit "degrees")
  (wrong-if 50 "50 is how far Polaris is from overhead (90 - 40). Its height above the horizon is the same as your latitude.")
  (hint "Polaris's height is the same number as your latitude."))
```

```check
(number
  (ask "About how many fists above the horizon is Polaris at latitude 40 degrees north?")
  (answer 4) (from "40/10")
  (hint "One fist is about 10 degrees."))
```

---

## Stars that never set

Near Polaris, the circles are small. Some stars circle round it without
ever dipping below the horizon. These stars are **circumpolar**: you
can see them on any clear night of the year.

The farther north you live, the more stars are circumpolar. Move the
slider: stars inside the ring never set at that latitude.

```figure
(define lat (slider 'lat 20 70 40 "Latitude north" 5))
(define cx 160) (define cy 121) (define s 1.4)
(ring cx cy (* s lat) 'ink 1)
(sk-pchart sk-dipper sk-dipper-l 10 cx cy s)
(sk-pchart sk-cas sk-cas-l 10 cx cy s)
(sk-pchart sk-polaris '() 10 cx cy s)
(text (+ cx 8) (+ cy 4) "Polaris" 'small)
(text 6 16 (string-append "Latitude " (fmt lat 0) " degrees north") 'small 'bold)
(caption "Inside the ring: stars that never set.")
```

```check
(choice
  (ask "A star is very close to Polaris. You live far north of the equator. Does the star ever set?")
  (right "No, it circles round Polaris all night and all year")
  (wrong "Yes, every star rises and sets each day"
    "Stars far from Polaris rise and set. A star very close to it makes a small circle that stays above your horizon.")
  (hint "How big is the circle a star close to Polaris makes?"))
```

---

## In the south

There is no bright star near the south end of Earth's axis. And from
south of the equator, Polaris is below the horizon. Southern stargazers
use other stars to find south. You meet them later in this course.

```check
(choice
  (ask "Can you see Polaris from far south of the equator?")
  (right "No, it stays below the northern horizon")
  (wrong "Yes, Polaris is seen from everywhere on Earth"
    "Polaris's height equals your latitude north. South of the equator it is below the horizon all the time.")
  (hint "At the equator, Polaris sits on the horizon. What happens farther south?"))
```

---

## Practice

```check
(text
  (ask "What is the name of the star that Earth's axis points close to, in the north?")
  (accept "Polaris") (accept "the pole star") (accept "pole star") (accept "the north star") (accept "north star")
  (hint "It is the pole star of the north.")
  (hint "It starts with P."))
```

```check
(choice
  (ask "Facing north, which way do the stars turn round Polaris?")
  (right "Against the clock")
  (wrong "With the clock"
    "Stars rise in the east, on your right as you face north, and climb over Polaris to the west. That is against the clock.")
  (hint "Facing north, east is on your right. Stars rise there."))
```

---

```check
(number
  (ask "At the North Pole, latitude 90 degrees north, how many degrees above the horizon is Polaris?")
  (answer 90) (unit "degrees")
  (wrong-if 0 "0 degrees is on the horizon: that is Polaris from the equator. At the North Pole it is straight overhead.")
  (hint "Polaris's height is your latitude."))
```

So: Polaris stays almost still because Earth's axis points near it, and
its height in your sky is your latitude.

# Lecture

## One star stays put

Go out on a clear night and face north. Watch the stars for a few hours.

They move. Slowly, they swing across the sky.

But one star hardly moves at all. It is called Polaris.

Why does this one star stay still? That is what this lesson is about.

```figure
(still (text 24 214 "Facing north" 'small))
(define h (if (>= (said) 1) (* 2 (seconds)) 0))
(sk-pchart sk-dipper sk-dipper-l h 160 120 2.2)
(sk-pchart sk-cas sk-cas-l h 160 120 2.2)
(sk-pchart sk-polaris '() h 160 120 2.2)
(if (>= (said) 2) (text 170 124 "Polaris" 'small 'bold))
```

---

## Earth's axis points at it

Earth spins round its axis. That is the line through the North Pole and
the South Pole.

Now imagine that line going on, far out into space, past the North
Pole.

It points very close to Polaris. A star like that is called a pole
star.

As Earth spins, the line keeps pointing at Polaris. So Polaris stays
put, and every other star seems to circle round it.

```figure
(still
  (ring 110 165 34 'ink 1.5)
  (path '(144 165 134 170 110 172 86 170 76 165) 'ink 1)
  (line 110 120 110 210 'ink 1.5)
  (text 150 138 "North Pole" 'small)
  (text 118 214 "axis" 'small 'bold))
(define a (* 1.2 (seconds)))
(if (> (cos a) 0) (circle (+ 110 (* 34 (sin a))) (+ 165 (* 6 (cos a))) 4 'ink))
(if (>= (said) 1) (line 110 120 110 58 'grey 1.5))
(if (>= (said) 2)
  (begin
    (sk-star 110 50 2.0)
    (text 150 48 "Polaris" 'small 'bold)
    (text 150 64 "a pole star" 'small)))
(if (>= (said) 3)
  (let ((b (* 0.8 (seconds))))
    (ring 110 50 24 'grey 1)
    (sk-star (+ 110 (* 24 (cos b))) (- 50 (* 24 (sin b))) 3.0)))
```

---

## Round and round

Face north and watch. The stars turn round Polaris.

They turn against the clock. That is the opposite way to a clock's
hands.

They make one full circle in about a day. So in six hours, they go a
quarter of the way round.

```figure
(still (text 24 214 "Facing north" 'small))
(define hr (* 2 (seconds)))
(sk-pchart sk-dipper sk-dipper-l hr 160 116 2.0)
(sk-pchart sk-cas sk-cas-l hr 160 116 2.0)
(sk-pchart sk-polaris '() hr 160 116 2.0)
(text 170 120 "Polaris" 'small)
(if (>= (said) 1)
  (begin
    (arc 160 116 92 60 115 'ink 1.5)
    (arrow 126 31 111 38 'ink 1.5)))
(if (>= (said) 2)
  (text 296 214 (string-append "hours: " (fmt (modulo (floor hr) 24) 0)) 'small 'bold 'right))
```

---

## Not the brightest

People often think Polaris must be the brightest star. It is not.

Polaris is only medium bright. Dozens of stars are brighter.

Polaris is special because of where it is: almost in line with Earth's
axis.

```figure
(still
  (sk-star 160 110 2.0)
  (text 172 114 "Polaris" 'small 'bold))
(if (>= (said) 1)
  (begin
    (sk-star 60 60 -0.5)
    (sk-star 255 62 0.0)
    (sk-star 70 185 0.3)
    (sk-star 250 165 0.8)
    (sk-star 40 120 1.2)
    (text 160 214 "brighter stars: bigger dots" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (line 160 190 160 118 'grey 1.5)
    (text 152 160 "Earth's axis" 'small 'right)))
```

---

## Measuring with your hand

Distances in the sky are measured as angles, in degrees.

From the horizon straight up to overhead is 90 degrees.

Hold your fist out at arm's length. It covers roughly 10 degrees of sky.

This works for grown-ups and children alike. Longer arms go with bigger
fists.

So from the horizon up to overhead is about nine fists, one on top of
another.

```figure
(still
  (rect 20 190 280 6 'earth)
  (line 20 190 300 190 'ink 1.5)
  (path (arc-points 50 190 130 0 90) 'ink 1)
  (for-range 1 9
    (lambda (i)
      (let ((a (deg->rad (* 10 i))))
        (line 50 190 (+ 50 (* 130 (cos a))) (- 190 (* 130 (sin a))) 'grey 1))))
  (circle 50 190 4 'ink)
  (text 50 48 "overhead" 'small 'centre)
  (text 236 212 "horizon" 'small 'centre))
(if (>= (said) 1) (text 296 70 "90 degrees" 'body 'bold 'right))
(if (and (>= (said) 2) (< (said) 4)) (wedge 50 190 130 0 10 'grey))
(if (>= (said) 2)
  (begin
    (text 296 120 "one fist:" 'small 'right)
    (text 296 136 "about 10 degrees" 'small 'right)))
(if (>= (said) 4)
  (let ((k (modulo (floor (seconds)) 9)))
    (wedge 50 190 130 (* 10 k) (+ 10 (* 10 k)) 'grey)
    (text 296 172 "9 fists" 'body 'bold 'right)))
```

---

## How high is Polaris?

Every place on Earth has a latitude. It says how many degrees the place
is north or south of the equator.

The equator is at 0 degrees. The North Pole is at 90 degrees north.

Now the key fact. Polaris is about as high above your northern horizon
as your latitude.

So at the North Pole, Polaris is straight overhead. At the equator, it
sits on the horizon.

```figure
(still
  (ring 90 125 60 'ink 1.5)
  (line 30 125 150 125 'ink 1)
  (text 90 145 "equator" 'small 'centre)
  (rect 190 175 110 6 'earth)
  (line 190 175 300 175 'ink 1.5))
(define lat (if (>= (said) 2) (- 45 (* 45 (cos (* 0.5 (seconds))))) 40))
(define a (deg->rad lat))
(arc 90 125 20 0 lat 'ink 1)
(circle (+ 90 (* 60 (cos a))) (- 125 (* 60 (sin a))) 5 'ink)
(text 24 214 (string-append "you: " (fmt lat 0) " degrees north") 'small)
(if (>= (said) 1)
  (begin
    (text 90 52 "North Pole: 90" 'small 'centre)
    (text 90 161 "0 degrees" 'small 'centre)))
(if (>= (said) 2)
  (let ((sx (+ 205 (* 80 (cos a)))) (sy (- 175 (* 80 (sin a)))))
    (circle 205 175 4 'ink)
    (line 205 175 sx sy 'grey 1)
    (arc 205 175 26 0 lat 'ink 1)
    (sk-star sx sy 2.0)
    (text 296 36 "Polaris: height" 'small 'right)
    (text 296 52 "= your latitude" 'small 'bold 'right)))
(if (>= (said) 3)
  (if (> lat 80)
    (text 245 72 "overhead" 'small 'centre 'bold)
    (if (< lat 10) (text 245 72 "on the horizon" 'small 'centre 'bold))))
```

---

## One worked slowly

Let us work one out slowly. You live at latitude 40 degrees north. How
high is Polaris?

Its height is the same number as your latitude. So it is 40 degrees
above the northern horizon.

Now use your fist. Each fist is about 10 degrees, and 40 divided by 10
is four. So stack four fists up from the horizon, and there it is.

A common slip is to say 50 degrees. That is how far Polaris is from
overhead. It is not its height.

```figure
(still
  (rect 20 190 280 6 'earth)
  (line 20 190 300 190 'ink 1.5)
  (circle 50 190 4 'ink)
  (text 296 36 "latitude 40 north" 'small 'right))
(if (>= (said) 1)
  (begin
    (line 50 190 157 100 'grey 1)
    (sk-star 157 100 2.0)
    (text 167 104 "Polaris" 'small 'bold)
    (text 200 176 "40 degrees" 'small)))
(if (>= (said) 2)
  (let ((n (+ 1 (modulo (floor (seconds)) 4))))
    (for-range 0 n
      (lambda (k)
        (if (= (modulo k 2) 0) (wedge 50 190 120 (* 10 k) (+ 10 (* 10 k)) 'grey))
        (arc 50 190 120 (* 10 k) (+ 10 (* 10 k)) 'ink 1)))
    (text 296 140 (string-append "fists: " (fmt n 0)) 'small 'bold 'right)))
(if (>= (said) 3)
  (begin
    (line 50 190 50 50 'grey 1)
    (text 62 70 "50 degrees to overhead" 'small)
    (text 62 86 "not its height" 'small)))
```

---

## Stars that never set

Near Polaris, the circles are small. Some stars circle round it and never
dip below the horizon.

These stars are called circumpolar. You can see them on any clear night
of the year.

The ring shows which ones. Stars inside it never set.

The farther north you live, the bigger the ring, and the more stars are
circumpolar.

```figure
(define lat (if (>= (said) 3) (- 42 (* 12 (cos (* 0.8 (seconds))))) 40))
(define h (* 1.5 (seconds)))
(sk-pchart sk-dipper sk-dipper-l h 160 128 1.2)
(sk-pchart sk-cas sk-cas-l h 160 128 1.2)
(sk-pchart sk-polaris '() h 160 128 1.2)
(text 168 132 "Polaris" 'small)
(if (>= (said) 2)
  (begin
    (ring 160 128 (* 1.2 lat) 'ink 1)
    (text 24 36 (string-append "latitude " (fmt lat 0) " degrees north") 'small 'bold)
    (text 160 214 "inside the ring: never set" 'small 'centre)))
```

---

## In the south

There is no bright star near the south end of Earth's axis.

And from south of the equator, Polaris is below the horizon. It never
rises there.

Southern stargazers use other stars to find south. You meet them later
in this course.

```figure
(still
  (ring 110 125 50 'ink 1.5)
  (line 60 125 160 125 'grey 1)
  (line 110 55 110 195 'ink 1.5)
  (arrow 110 75 110 46 'ink 1.5)
  (text 122 52 "to Polaris" 'small))
(text 122 207 "no bright star" 'small)
(if (>= (said) 1)
  (begin
    (circle 148 157 4 'ink)
    (line 126 184 171 130 'ink 1.5)
    (text 300 150 "from here," 'small 'right)
    (text 300 166 "Polaris is" 'small 'right)
    (text 300 182 "below the horizon" 'small 'right)))
(if (>= (said) 2) (text 300 90 "use other stars" 'small 'bold 'right))
```

---

## In short

Polaris stays almost still, because Earth's axis points near it.

All the other stars circle round it, against the clock, once in about a
day.

And its height above your northern horizon is your latitude.

```figure
(define h (* 2 (seconds)))
(sk-pchart sk-dipper sk-dipper-l h 90 120 1.6)
(sk-pchart sk-cas sk-cas-l h 90 120 1.6)
(sk-pchart sk-polaris '() h 90 120 1.6)
(text 98 124 "Polaris" 'small)
(text 170 80 "axis points at it" 'small)
(if (>= (said) 1)
  (begin
    (text 170 110 "others circle it" 'small)
    (text 170 126 "once a day" 'small)))
(if (>= (said) 2) (text 170 156 "height = latitude" 'small 'bold))
```
