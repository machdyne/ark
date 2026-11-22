# Earth turns

```lesson
(objective "Explain that Earth's turning makes the Sun and stars rise in the east and set in the west.")
(minutes 15)
(keywords "axis (of Earth)" "rotation (of Earth)")
```

The Sun and the stars seem to move across the sky. In fact, it is Earth
that turns.

Earth spins like a top. It spins round a line through the North Pole
and the South Pole. That line is Earth's **axis**. One full turn is
one **rotation**. It takes about 24 hours: one day and one night.

Move the slider to turn Earth. The side facing the Sun has day. The
side facing away has night.

```figure
(define h (slider 'hour 0 24 18 "Time (hours)" 1))
(define cx 150) (define cy 118) (define R 62)
(define th (deg->rad (+ 180 (* 15 (- h 12)))))
(for-each (lambda (y) (arrow 8 y 50 y 'warm 1.5)) '(70 118 166))
(text 10 56 "sunlight" 'small)
(sk-moon-top cx cy R)
(ring cx cy R 'ink 1.5)
(arc cx cy 76 20 70 'ink 1.5)
(arrow (+ cx (* 76 (cos (deg->rad 62)))) (- cy (* 76 (sin (deg->rad 62))))
       (+ cx (* 76 (cos (deg->rad 74)))) (- cy (* 76 (sin (deg->rad 74)))) 'ink 1.5)
(circle (+ cx (* R (cos th))) (- cy (* R (sin th))) 7 'paper)
(ring (+ cx (* R (cos th))) (- cy (* R (sin th))) 7 'ink 1.5)
(circle (+ cx (* R (cos th))) (- cy (* R (sin th))) 3 'ink)
(text 240 70 "day side:" 'small) (text 240 86 "solid" 'small)
(text 240 120 "night side:" 'small) (text 240 136 "outline" 'small)
(text 240 176 (string-append "you: " (fmt (modulo h 24) 0) ":00") 'small 'bold)
(caption "Seen from above the North Pole. The ringed dot is you.")
```

```check
(choice
  (ask "Why does the Sun seem to rise in the morning?")
  (right "Earth turns, and your side of it turns toward the Sun")
  (wrong "The Sun goes round Earth once a day"
    "It looks that way, but the Sun stays put. Earth spins, so your side turns to face the Sun each morning.")
  (wrong "The Sun comes out from behind clouds"
    "Clouds can hide the Sun, but the Sun rises even on a clear day. It rises because Earth turns.")
  (hint "Move the slider. What moves: the Sun or you?"))
```

---

## East to west

Earth turns toward the east. So the Sun seems to move the other way.
It rises in the east, crosses the sky, and sets in the west.

```warn
(warn "Never look at the Sun"
  "Looking straight at the Sun can hurt your eyes for good, even for a short time and even at sunrise. Watch the sky around it, not the Sun itself.")
```

The picture shows the sky as you face south, from north of the equator.
East is on your left and west on your right.

```figure
(define h (slider 'hour 0 12 3 "Hours" 1))
(define t (deg->rad (* 15 h)))
(path (arc-points 160 186 130 0 180) 'grey 1)
(rect 0 186 320 6 'earth)
(line 0 186 320 186 'ink 1.5)
(circle (- 160 (* 130 (cos t))) (- 186 (* 120 (sin t))) 7 'warm)
(ring (- 160 (* 130 (cos t))) (- 186 (* 120 (sin t))) 7 'ink 1)
(text 22 210 "East" 'small 'bold) (text 160 210 "South" 'small 'bold 'centre)
(text 298 210 "West" 'small 'bold 'right)
(text 160 140 (string-append (fmt h 0) " hours after rising") 'small 'centre)
(caption "The Sun (or a star) rises in the east and sets in the west.")
```

```check
(choice
  (ask "The Sun is low in the west. What happens next?")
  (right "It sets")
  (wrong "It rises"
    "The Sun rises in the east. In the west it is near the end of its path across the sky, so it sets.")
  (wrong "It stays there all night"
    "Earth keeps turning, so the Sun keeps moving. From the west it goes down below the horizon.")
  (hint "Where is the end of the Sun's path in the picture?"))
```

---

## The stars do it too

At night the same turning carries the stars across the sky. Most stars
rise in the east and set in the west, just like the Sun. (A few never
set: you meet them in the next lesson.) They seem to move together, so
their patterns keep their shape.

South of the equator, the Sun and stars also rise in the east and set
in the west. But from most places there, the midday Sun is in the
northern part of the sky.

```check
(choice
  (ask "You see a bright star low in the east just after dark. Where will it be a few hours later?")
  (right "Higher in the sky, moving toward the west")
  (wrong "In the same place"
    "Earth keeps turning all night, so the star keeps moving across the sky.")
  (wrong "Lower in the east"
    "A star low in the east is rising. As Earth turns, it climbs higher, then moves toward the west.")
  (hint "Stars move across the sky the same way the Sun does."))
```

---

## One turn a day

Earth makes one rotation in about a day. So the Sun comes back to the
same place in the sky about every 24 hours.

```check
(number
  (ask "How many times does Earth turn on its axis in 1 week?")
  (answer 7) (from "7*1")
  (wrong-if 24 "24 is the number of hours in one turn. A week has 7 days, and Earth turns once each day.")
  (wrong-if 1 "One turn takes about one day. A week has 7 days, so Earth turns about 7 times.")
  (hint "One turn takes about one day. How many days are in a week?"))
```

---

## Working it out

```example
(example
  (problem "The Moon is high in the south at midnight. Where is it at dawn?")
  (step "Earth keeps turning, so the Moon moves across the sky from east to west.")
  (step "High in the south is the middle of its path.")
  (step (choice (ask "So at dawn, where is the Moon?")
    (right "Low in the west")
    (wrong "Low in the east" "The east is where things rise. After the middle of its path, the Moon moves on toward the west.")))
  (answer "Low in the west, about to set."))
```

```check
(choice
  (ask "A star is low in the west. Is it rising or setting?")
  (right "Setting")
  (wrong "Rising" "Things rise in the east. A star low in the west is near the end of its path, so it is setting.")
  (hint "Where do things set?"))
```

---

## Practice

```check
(text
  (ask "The line Earth spins round, through the North and South Poles, is its ... (one word)")
  (accept "axis")
  (wrong-if "equator" "The equator goes round the middle of Earth. The line through the poles that Earth spins round is its axis.")
  (hint "It starts with a.")
  (hint "It has 4 letters: a _ _ s."))
```

```check
(choice
  (ask "Which way does Earth turn?")
  (right "Toward the east")
  (wrong "Toward the west"
    "If Earth turned toward the west, the Sun would rise in the west. It rises in the east, so Earth turns toward the east.")
  (hint "Things seem to move the other way from the way Earth turns."))
```

---

```check
(choice
  (ask "Why do the stars move across the sky at night?")
  (right "Earth turns, carrying us under them")
  (wrong "The stars fly across space each night"
    "The stars are very far away and seem to stay put. We move: Earth turns under them.")
  (wrong "The wind blows them"
    "Wind is in the air near the ground. The stars are far beyond the air. They seem to move because Earth turns.")
  (hint "It is the same reason the Sun crosses the sky."))
```

So: Earth turns toward the east, once a day, so the Sun and stars rise
in the east and set in the west.
