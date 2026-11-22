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
