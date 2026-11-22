# The Moon's orbit

```lesson
(objective "Explain that the Moon shines with the Sun's light and goes round Earth, always with the same face to us.")
(minutes 15)
(keywords "far side (of the Moon)")
```

The Moon makes no light of its own. It shines because sunlight falls on
it and bounces off. So one half of the Moon, the half facing the Sun, is
always lit. The other half is dark.

The Moon goes round Earth, in an orbit. Move the slider to move the
Moon along it.

```figure
(define d (slider 'day 0 27 3 "Days" 1))
(define cx 175) (define cy 120)
(define a (deg->rad (+ 180 (* 360 (/ d 27.3)))))
(for-each (lambda (y) (arrow 6 y 40 y 'warm 1.5)) '(60 120 180))
(text 6 44 "sunlight" 'small)
(ring cx cy 88 'grey 1)
(sk-moon-top cx cy 20)
(text cx (+ cy 34) "Earth" 'small 'centre)
(sk-moon-top (+ cx (* 88 (cos a))) (- cy (* 88 (sin a))) 11)
(text 222 16 "solid: lit" 'small) (text 222 32 "outline: dark" 'small)
(caption "From above the North Pole. Not to scale.")
```

```sources
(source "NASA Science, Moon Phases: the Moon reflects sunlight, and half of it is always lit")
```

```check
(choice
  (ask "Where does moonlight come from?")
  (right "It is sunlight bouncing off the Moon")
  (wrong "The Moon glows by itself, like a lamp"
    "The Moon makes no light. Only the side the Sun shines on is bright.")
  (wrong "It is light from the stars"
    "Starlight is far too faint to light up the Moon. The Moon shines with the Sun's light.")
  (hint "Look at where the arrows of light come from."))
```

---

## About a month to go round

The Moon goes once round Earth in about 27 days, measured against the
stars. It is about 239,000 miles (384,000 km) away.

```sources
(source "NASA Science, Earth's Moon: the Moon's orbit and distance")
```

```check
(choice
  (ask "About how long does the Moon take to go once round Earth?")
  (right "About 27 days")
  (wrong "About 1 day"
    "The Moon rises and sets each day because Earth turns. Its own trip round Earth takes much longer: about 27 days.")
  (wrong "About 1 year"
    "A year is Earth's trip round the Sun. The Moon goes round Earth about 13 times in a year.")
  (hint "It is close to a month."))
```

---

## The same face

The Moon turns too: once for each trip round Earth. Because of that, the
same side always faces us. The dot on the Moon marks the middle of the
side we see. Switch off the turning to see what would happen without it.

```figure
(define d (slider 'day 0 27 5 "Days" 1))
(define turns (toggle 'turn "The Moon turns" #t))
(define cx 160) (define cy 116)
(define a (deg->rad (+ 180 (* 360 (/ d 27.3)))))
(define mx (+ cx (* 80 (cos a)))) (define my (- cy (* 80 (sin a))))
(define b (if turns a (deg->rad 180)))
(ring cx cy 80 'grey 1)
(circle cx cy 18 'ink)
(text cx (+ cy 32) "Earth" 'small 'centre)
(ring mx my 14 'ink 1.5)
(circle (- mx (* 8 (cos b))) (+ my (* 8 (sin b))) 4 'ink)
(caption (if turns "The dot always faces Earth." "Without turning, we would see all sides."))
```

```check
(choice
  (ask "Why do we always see the same side of the Moon?")
  (right "The Moon turns once in each trip round Earth")
  (wrong "The Moon does not turn at all"
    "If the Moon did not turn, we would see all its sides during a month. Switch the turning off in the picture.")
  (wrong "The other side is always dark"
    "Every side of the Moon gets sunlight at some time. We see the same side because of how the Moon turns.")
  (hint "Try the picture with the turning on and off."))
```

---

## The far side

The side of the Moon we never see from Earth is the **far side**. People
sometimes call it the dark side, but that is wrong. The far side gets
just as much sunlight as the near side, at other times of the month.

```check
(choice
  (ask "Is the far side of the Moon always dark?")
  (right "No: it gets sunlight too, when the near side is dark")
  (wrong "Yes: sunlight never reaches it"
    "The Moon turns, so the Sun shines on every side in turn. The far side is only hidden from us, not from the Sun.")
  (hint "Look again at the first picture. Which half is lit?"))
```

---

## Working it out

```example
(example
  (problem "The Moon is between Earth and the Sun. Which side of the Moon is lit?")
  (step "The lit half always faces the Sun.")
  (step "Here the Sun is behind the Moon, as seen from Earth.")
  (step (choice (ask "So which side is lit?")
    (right "The far side, facing away from us")
    (wrong "The near side, facing us" "The lit side faces the Sun. The Sun is beyond the Moon, so the lit side faces away from Earth.")))
  (answer "The far side is lit, and the side facing us is dark."))
```

```check
(choice
  (ask "Earth is between the Sun and the Moon. Which side of the Moon is lit?")
  (right "The near side, facing us")
  (wrong "The far side, facing away" "The Sun is now behind Earth, so its light falls on the side of the Moon facing us.")
  (hint "The lit half faces the Sun. Where is the Sun now?"))
```

---

## Practice

```check
(text
  (ask "What do we call the side of the Moon we never see from Earth? (2 words)")
  (accept "far side") (accept "the far side")
  (wrong-if "dark side" "That name is common, but wrong: that side gets sunlight too. It is the far side.")
  (hint "It is the side that is far from us."))
```

So: the Moon shines with sunlight, goes round Earth in about 27 days,
and always keeps the same face toward us.
