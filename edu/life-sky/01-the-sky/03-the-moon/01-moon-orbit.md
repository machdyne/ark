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

# Lecture

## Moonlight is sunlight

Look at the Moon on a clear night. It can look bright, almost like a
lamp.

But the Moon makes no light of its own. It shines because sunlight
falls on it and bounces off.

So moonlight is really sunlight, bounced off the Moon to us.

```figure
(still
  (sk-moon-top 200 76 12)
  (text 240 72 "Moon" 'small)
  (sk-moon-top 240 176 16)
  (text 240 210 "Earth" 'small 'centre))
(if (>= (said) 1)
  (begin
    (circle 44 120 20 'warm)
    (ring 44 120 20 'ink 1.5)
    (text 44 160 "Sun" 'small 'centre)
    (arrow 68 112 184 80 'warm 1.5)))
(if (>= (said) 2)
  (begin
    (arrow 196 90 230 158 'ink 1.5)
    (text 160 140 "moonlight" 'small 'right)))
```

---

## Half is always lit

Here is the view from far above Earth's North Pole. Sunlight comes from
the left.

The half of the Moon facing the Sun is always lit. The other half is
dark.

Earth is the same. The half of Earth facing the Sun has day.

```figure
(define cx 175) (define cy 120)
(still
  (for-each (lambda (y) (arrow 24 y 58 y 'warm 1.5)) '(60 120 180))
  (text 24 44 "sunlight" 'small)
  (ring cx cy 76 'grey 1))
(define mx (- cx 66)) (define my (+ cy 38))
(sk-moon-top mx my 16)
(if (>= (said) 1)
  (begin
    (text (- mx 26) (+ my 42) "lit" 'small 'centre)
    (text (+ mx 26) (+ my 42) "dark" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (sk-moon-top cx cy 18)
    (text cx (+ cy 34) "Earth" 'small 'centre)))
```

---

## Round and round

The Moon goes round Earth, in a path called an orbit.

One trip takes about 27 days, measured against the stars. That is close
to a month.

So in one year, the Moon goes round Earth about 13 times.

```figure
(define cx 175) (define cy 120)
(still
  (for-each (lambda (y) (arrow 24 y 58 y 'warm 1.5)) '(60 120 180))
  (ring cx cy 76 'grey 1)
  (sk-moon-top cx cy 18))
(define d (modulo (* 2 (seconds)) 27.3))
(define a (deg->rad (+ 180 (* 360 (/ d 27.3)))))
(sk-moon-top (+ cx (* 76 (cos a))) (- cy (* 76 (sin a))) 10)
(if (>= (said) 1) (text 270 40 (string-append "day " (fmt (floor d) 0)) 'small 'centre))
(if (>= (said) 2) (text 24 214 "about 13 a year" 'small))
```

---

## How far away

The Moon is far away: about 239 thousand miles. That is about 384
thousand kilometers.

Our other pictures are not to scale. Here is one that is. Earth is the
dot on the left. The Moon is the tiny dot on the right.

About 30 Earths could fit in the gap between them. And the Moon is less
than a third as wide as Earth.

```figure
(still
  (circle 36 130 4 'ink)
  (circle 282 130 1.2 'ink)
  (text 40 112 "Earth" 'small 'centre)
  (text 280 112 "Moon" 'small 'centre))
(if (= (said) 0)
  (begin
    (text 160 60 "about 239,000 miles" 'body 'bold 'centre)
    (text 160 80 "(384,000 km)" 'small 'centre)))
(if (>= (said) 1) (text 160 60 "to scale" 'body 'bold 'centre))
(if (>= (said) 2)
  (begin
    (for-range 0 30 (lambda (i) (ring (+ 44 (* 8 i)) 130 4 'grey 1)))
    (text 160 176 "30 Earths fit in the gap" 'small 'centre)))
```

---

## Two kinds of motion

Here is a common mix-up. The Moon rises and sets every day. Is that its
trip round Earth?

No. It rises and sets each day because Earth turns, just as the Sun
does.

The Moon's own trip round Earth is much slower. It takes about 27 days.

```figure
(define cx 160) (define cy 120)
(still
  (ring cx cy 76 'grey 1)
  (circle cx cy 22 'paper)
  (ring cx cy 22 'ink 1.5))
(define t (seconds))
(define e (* 2 t))
(define m (+ pi (/ (* 2 t) 27.3)))
(circle (+ cx (* 22 (cos e))) (- cy (* 22 (sin e))) 4 'ink)
(circle (+ cx (* 76 (cos m))) (- cy (* 76 (sin m))) 9 'paper)
(ring (+ cx (* 76 (cos m))) (- cy (* 76 (sin m))) 9 'ink 1.5)
(if (>= (said) 1) (text 160 36 "Earth turns: 1 day" 'small 'centre))
(if (>= (said) 2) (text 160 214 "Moon goes round: 27 days" 'small 'centre))
```

---

## The same face

Now look at the Moon itself. The Moon turns too, once for each trip
round Earth.

The dot marks the middle of the side we see. Watch it. It always faces
Earth.

That is why we always see the same side of the Moon.

```figure
(define cx 160) (define cy 116)
(still
  (ring cx cy 80 'grey 1)
  (circle cx cy 18 'ink)
  (text cx (+ cy 32) "Earth" 'small 'centre))
(define a (deg->rad (+ 180 (* 360 (/ (modulo (* 2 (seconds)) 27.3) 27.3)))))
(define mx (+ cx (* 80 (cos a)))) (define my (- cy (* 80 (sin a))))
(ring mx my 14 'ink 1.5)
(if (>= (said) 1) (circle (- mx (* 8 (cos a))) (+ my (* 8 (sin a))) 4 'ink))
(if (>= (said) 2) (text 160 214 "the same face, always" 'small 'centre))
```

---

## If it did not turn

What if the Moon did not turn at all? Watch the dot now.

It keeps pointing the same way in space. So during a month, we would see
every side of the Moon.

We do not. So the Moon must turn, once each trip.

```figure
(define cx 160) (define cy 116)
(still
  (ring cx cy 80 'grey 1)
  (circle cx cy 18 'ink)
  (text cx (+ cy 32) "Earth" 'small 'centre))
(define a (deg->rad (+ 180 (* 360 (/ (modulo (* 2 (seconds)) 27.3) 27.3)))))
(define mx (+ cx (* 80 (cos a)))) (define my (- cy (* 80 (sin a))))
(ring mx my 14 'ink 1.5)
(circle (+ mx 8) my 4 'ink)
(if (= (said) 1) (text 160 214 "we would see all sides" 'small 'centre))
(if (>= (said) 2) (text 160 214 "but it turns, once a trip" 'small 'bold 'centre))
```

---

## The far side

The side of the Moon we never see from Earth is called the far side.

Some people call it the dark side. But that is wrong.

The far side gets just as much sunlight as the near side, at other
times of the month. It is only hidden from us, not from the Sun.

```figure
(define cx 175) (define cy 120)
(still
  (for-each (lambda (y) (arrow 24 y 58 y 'warm 1.5)) '(60 120 180))
  (ring cx cy 76 'grey 1)
  (sk-moon-top cx cy 18))
(define a (if (>= (said) 2) (deg->rad (+ 180 (* 360 (/ (modulo (* 2 (seconds)) 27.3) 27.3)))) pi))
(define mx (+ cx (* 76 (cos a)))) (define my (- cy (* 76 (sin a))))
(sk-moon-top mx my 14)
(circle (- mx (* 9 (cos a))) (+ my (* 9 (sin a))) 3 'paper)
(ring (- mx (* 9 (cos a))) (+ my (* 9 (sin a))) 3 'ink 1)
(if (< (said) 2)
  (begin
    (text 99 96 "far side: lit" 'small 'centre)
    (text 99 158 "near side" 'small 'centre)))
(if (= (said) 1) (text 175 214 "not a dark side" 'small 'bold 'centre))
(if (>= (said) 2) (text 175 214 "hidden from us, not from the Sun" 'small 'centre))
```

---

## Between Earth and the Sun

Here is a puzzle, worked slowly. The Moon is between Earth and the Sun.
Which side of the Moon is lit?

The lit half always faces the Sun.

Here the Sun is behind the Moon, as seen from Earth.

So the far side is lit, and the side facing us is dark.

```figure
(define cx 175) (define cy 120)
(still
  (ring cx cy 76 'grey 1)
  (sk-moon-top cx cy 18)
  (text cx (+ cy 34) "Earth" 'small 'centre)
  (sk-moon-top 99 120 14))
(if (>= (said) 1) (for-each (lambda (y) (arrow 24 y 58 y 'warm 1.5)) '(60 120 180)))
(if (>= (said) 2) (text 40 44 "Sun this way" 'small))
(if (>= (said) 3)
  (begin
    (text 76 98 "lit" 'small 'centre)
    (text 124 98 "dark" 'small 'centre)
    (text 175 214 "the side facing us is dark" 'small 'bold 'centre)))
```

---

## In short

The Moon shines with sunlight. Half of it is always lit.

It goes round Earth in about 27 days.

It turns once each trip, so it always shows us the same face.

```figure
(define cx 175) (define cy 120)
(still
  (for-each (lambda (y) (arrow 24 y 58 y 'warm 1.5)) '(60 120 180))
  (ring cx cy 76 'grey 1)
  (sk-moon-top cx cy 18))
(define a (deg->rad (+ 180 (* 360 (/ (modulo (* 2 (seconds)) 27.3) 27.3)))))
(define mx (+ cx (* 76 (cos a)))) (define my (- cy (* 76 (sin a))))
(sk-moon-top mx my 12)
(if (>= (said) 2)
  (begin
    (circle (- mx (* 8 (cos a))) (+ my (* 8 (sin a))) 3 'paper)
    (ring (- mx (* 8 (cos a))) (+ my (* 8 (sin a))) 3 'ink 1)))
(if (>= (said) 1) (text 270 40 "27 days" 'small 'centre))
```

```sources
(source "NASA Science, Moon Facts (science.nasa.gov): the Moon is less than a third of the width of Earth, and about 30 Earth-sized planets could fit between Earth and the Moon")
```
