# Eyes in the dark

```lesson
(objective "Let your eyes get used to the dark and keep them that way.")
(minutes 20)
(keywords "dark adaptation" "light pollution" "averted vision" "Milky Way")
```

When you first step out into the dark, you see only the brightest
stars. Wait, and more and more faint stars appear. Your eyes slowly get
better at seeing in the dark. That is **dark adaptation**. Most of it
takes about 20 to 30 minutes.

```note
(note "Go out at night with a grown-up, dress warmly, and watch your step in the dark.")
```

```sources
(source "Kalloniatis and Luu, Light and Dark Adaptation, in Webvision (University of Utah): the time the eye takes to adapt to the dark")
```

```check
(choice
  (ask "You step outside and see only a few stars. What should you do?")
  (right "Wait 20 to 30 minutes in the dark, and more will appear")
  (wrong "Go back in: there are only a few stars tonight"
    "Your eyes are still getting used to the dark. After 20 to 30 minutes you will see many more.")
  (wrong "Shine a flashlight up to see better"
    "A flashlight cannot light up the stars, and it spoils your eyes' adjustment to the dark.")
  (hint "Your eyes need time."))
```

---

## Keep it dark

A bright white light, such as a phone screen or a flashlight, spoils
your dark adaptation in moments. Then you must wait again.

Use a dim red light to read a star chart. Red light spoils dark
adaptation much less. A flashlight covered with red cellophane or red
paper works. Switch the white light on and off in the picture.

```figure
(define lit (toggle 'white "White light" #f))
(define stars (append sk-dipper (list '(13.420 54.99 4.0))))
(define vis (filter (lambda (s) (or (not lit) (< (caddr s) 3))) stars))
(for-each (lambda (s) (let ((p (sk-xy s 12.4 56 160 112 7))) (sk-star (car p) (cadr p) (caddr s)))) vis)
(text 6 16 "The Big Dipper" 'small)
(caption (if lit "Dazzled: the 2 faintest stars are lost." "Dark eyes: the faint stars show too."))
```

```check
(choice
  (ask "You need to look at your star chart in the dark. What light should you use?")
  (right "A dim red light")
  (wrong "A bright white flashlight"
    "Bright white light undoes your dark adaptation in moments. A dim red light lets you read and still see faint stars.")
  (wrong "Your phone screen, turned up bright"
    "A bright screen is white light. It spoils your dark adaptation. Use a dim red light.")
  (hint "Which color of light spoils dark eyes the least?"))
```

---

## Light pollution

Lights from towns and cities glow in the sky. That glow is
**light pollution**. It hides the faint stars. In a big city you may see only a
few dozen stars. Far from lights, you may see thousands.

Find a place away from street lights, and turn your back to any lights
you cannot avoid.

```check
(choice
  (ask "Why do you see more stars in the countryside than in a city?")
  (right "Light pollution from city lights hides the faint stars")
  (wrong "There are more stars above the countryside"
    "The same stars are above everyone. In a city, the glow of the lights hides the faint ones.")
  (wrong "The countryside is closer to the stars"
    "A few miles makes no difference: the stars are very far away. What matters is the glow of the lights.")
  (hint "What makes the sky glow at night in a city?"))
```

---

## The Milky Way

On a dark night, far from lights, you may see a faint band of glowing
light across the sky. It is the **Milky Way**: the light of countless
stars too faint to see one by one. They are part of our galaxy, the
huge family of stars that the Sun belongs to.

In the north, it runs through the Summer Triangle and Cassiopeia. In the
south, it runs past the Southern Cross.

```check
(choice
  (ask "What is the Milky Way's faint band of light made of?")
  (right "The light of countless faint, far-off stars")
  (wrong "Clouds lit by the Moon"
    "Clouds move and change. The Milky Way stays among the same stars night after night: it is the light of countless faint stars.")
  (wrong "Light pollution from a city"
    "Light pollution hides the Milky Way. You see it best far from city lights.")
  (hint "Where do you see it best?"))
```

---

## Look to one side

To see a very faint star, look a little to one side of it, not straight
at it. Your eyes see faint light better just off the middle of your
view than in the middle.
This trick is called **averted vision**.

```check
(choice
  (ask "A faint star seems to disappear when you look straight at it. What can you try?")
  (right "Look a little to one side of it")
  (wrong "Stare harder, straight at it"
    "The middle of your eye is the worst at seeing faint light. Look a little to one side.")
  (wrong "Shine a light toward it"
    "A light spoils your dark adaptation, and cannot reach the star. Use averted vision instead.")
  (hint "Which part of your eye sees faint light best?"))
```

---

## Working it out

```example
(example
  (problem "You want to see the Milky Way tonight. Make a plan.")
  (step "Go to a dark place, away from street lights, with a grown-up.")
  (step "Wait 20 to 30 minutes, with no white light.")
  (step "Read your star chart only with a dim red light.")
  (answer "A dark place, time for your eyes, and only red light."))
```

```check
(number
  (ask "You go outside at 8:45 pm. Your eyes need about 30 minutes to adapt. They are ready at how many minutes past 9 pm?")
  (answer 15) (from "45+30-60")
  (wrong-if 75 "45 + 30 is 75 minutes past 8. An hour is 60 minutes, so that is 15 minutes past 9.")
  (hint "8:45 is 15 minutes before 9:00.")
  (hint "30 minutes minus the 15 before 9:00."))
```

---

## Practice

```check
(text
  (ask "What is it called when your eyes slowly get better at seeing in the dark? (2 words)")
  (accept "dark adaptation")
  (hint "Your eyes adapt to the dark.")
  (hint "dark a..."))
```

```check
(choice
  (ask "Your friend checks a phone, with the screen bright, after 25 minutes in the dark. What happens?")
  (right "Their dark adaptation is spoiled, and they must wait again")
  (wrong "Nothing: once your eyes are dark adapted, they stay that way"
    "Bright white light undoes dark adaptation in moments. They will need to wait again.")
  (hint "What does bright white light do to dark eyes?"))
```

So: give your eyes 20 to 30 minutes, keep white light away, find a dark
place, and look a little to one side of faint things.

# Lecture

## More and more stars

When you first step out into the dark, you see only the brightest
stars.

But wait. Slowly, more and more faint stars appear. Your eyes are
getting better at seeing in the dark.

That is called dark adaptation. Most of it takes about 20 to 30
minutes.

```figure
(define field '((40 60 1) (90 150 2.5) (150 70 1.5) (210 160 3) (260 50 2) (290 130 3.5)
  (120 196 4) (60 110 3.5) (180 110 4.5) (240 90 4) (70 180 4.5) (130 40 3) (280 190 4)
  (30 140 4) (200 40 4.5) (160 160 3.5) (100 90 4) (250 130 4.5)))
(define lim (if (= (said) 0) 2 (if (= (said) 1) (+ 2 (min 2.5 (* 0.2 (seconds)))) 4.6)))
(for-each (lambda (s) (if (<= (caddr s) lim) (sk-star (car s) (cadr s) (caddr s)))) field)
(if (>= (said) 2) (text 160 214 "after 20 to 30 minutes" 'small 'bold 'centre))
```

---

## Stay safe

First, stay safe. Go out at night with a grown-up.

Dress warmly. Nights can be cold, even after a warm day.

And watch your step in the dark.

```figure
(still
  (line 20 190 300 190 'ink 1.5)
  (circle 60 108 9 'ink) (line 60 117 60 155 'ink 2)
  (line 60 155 50 190 'ink 2) (line 60 155 70 190 'ink 2)
  (line 60 128 46 148 'ink 2) (line 60 128 80 140 'ink 2)
  (circle 100 136 7 'ink) (line 100 143 100 168 'ink 2)
  (line 100 168 92 190 'ink 2) (line 100 168 108 190 'ink 2)
  (line 100 150 84 142 'ink 2) (line 100 150 112 160 'ink 2)
  (dot 160 50 'ink) (dot 230 70 'ink) (dot 280 40 'ink) (dot 40 50 'ink))
(text 180 90 "with a grown-up" 'small)
(if (>= (said) 1) (text 180 120 "dress warmly" 'small))
(if (>= (said) 2)
  (begin
    (text 180 150 "watch your step" 'small)
    (poly '(150 190 160 178 178 176 186 190) 'grey)))
```

---

## White light spoils it

Now keep your dark eyes. A bright white light, such as a phone screen or
a flashlight, spoils them in moments.

Then you must wait all over again.

Here is the Big Dipper with dark eyes, and then after a bright light.
Two faint stars are lost.

```figure
(define stars (append sk-dipper (list '(13.420 54.99 4.0))))
(define lit (>= (said) 1))
(still (text 24 40 "The Big Dipper" 'small))
(for-each (lambda (s)
            (if (or (not lit) (< (caddr s) 3))
                (let ((p (sk-xy s 12.4 56 160 112 7))) (sk-star (car p) (cadr p) (caddr s)))))
          stars)
(text 160 206 (if lit "dazzled: faint stars lost" "dark eyes: faint stars too") 'small 'centre)
(if (>= (said) 2) (text 296 40 "wait again" 'small 'bold 'right))
```

---

## Use a red light

To read a star chart, use a dim red light. Red light spoils dark eyes
much less.

You can make one. Cover a flashlight with red cellophane, or red paper.

```figure
(still
  (rect 50 110 90 24 'ink)
  (poly '(156 108 156 136 250 170 250 74) 'grey)
  (frame 210 90 60 60 'ink 1.5)
  (text 240 190 "star chart" 'small 'centre))
(rect 140 104 16 36 'bad)
(frame 140 104 16 36 'ink 1.5)
(text 100 92 "dim red light" 'small 'bold 'centre)
(if (>= (said) 1) (text 140 214 "red cellophane or paper" 'small 'centre))
```

---

## Light pollution

Lights from towns and cities glow in the sky. That glow is called light
pollution.

It hides the faint stars. In a big city, you may see only a few dozen
stars. Far from lights, you may see thousands.

There are not more stars above the countryside. The same stars are
above everyone. The glow just hides the faint ones.

So find a place away from street lights. Turn your back to any lights
you cannot avoid.

```figure
(still
  (frame 24 44 128 146 'ink 1)
  (frame 168 44 128 146 'ink 1)
  (rect 25 120 126 40 'grey)
  (rect 34 150 20 40 'ink) (rect 60 136 24 54 'ink) (rect 92 156 18 34 'ink) (rect 118 144 26 46 'ink)
  (dot 50 64 'ink) (dot 110 80 'ink) (dot 80 100 'ink)
  (text 88 208 "city" 'small 'centre))
(if (>= (said) 1)
  (begin
    (for-range 0 30
      (lambda (i)
        (dot (+ 176 (modulo (* i 47) 112)) (+ 52 (modulo (* i 31) 126)) 'ink)))
    (text 232 208 "far from lights" 'small 'centre)))
(if (= (said) 2) (text 160 34 "the same stars above both" 'small 'bold 'centre))
(if (>= (said) 3) (text 160 34 "back to the lights" 'small 'bold 'centre))
```

---

## The Milky Way

On a dark night, far from lights, you may see a faint band of glowing
light across the sky.

It is the Milky Way. It is the light of countless stars, too faint to
see one by one.

They are part of our galaxy, the huge family of stars that the Sun
belongs to.

```figure
(still
  (poly '(0 190 0 140 320 50 320 100) 'grey)
  (for-each (lambda (p) (dot (car p) (cadr p) 'ink)) '((40 50) (260 170) (120 200) (290 160) (70 80) (200 40))))
(if (>= (said) 1)
  (begin
    (circle 230 184 24 'paper)
    (ring 230 184 24 'ink 1.5)
    (for-range 0 22
      (lambda (i)
        (dot (+ 214 (modulo (* i 7) 32)) (+ 172 (modulo (* i 11) 24)) 'ink)))
    (line 214 166 200 100 'ink 1)
    (text 110 206 "countless faint stars" 'small 'centre)))
(if (>= (said) 2) (text 160 40 "our galaxy" 'body 'bold 'centre))
```

---

## Where to find it

From north of the equator, look for the Milky Way running through the
Summer Triangle and Cassiopeia.

From south of the equator, look for it running past the Southern Cross.

Use the star patterns you can see from your place to find it. Then
follow the faint band across the sky.

```figure
(define cas24 (map (lambda (s) (cons (+ 24 (car s)) (cdr s))) sk-cas))
(if (= (said) 1)
  (begin
    (poly '(40 200 30 170 280 60 290 90) 'grey)
    (sk-chart sk-crux sk-crux-l 12.5 -60 160 124 8)
    (text 160 36 "from south of the equator" 'small 'bold 'centre)
    (text 160 194 "Southern Cross" 'small 'centre))
  (begin
    (poly '(190 214 166 116 92 68 36 52 30 84 78 100 132 124 150 214) 'grey)
    (sk-chart sk-tri sk-tri-l 19.7 30 170 150 2.2)
    (sk-chart cas24 sk-cas-l 19.7 30 170 150 2.2)
    (text 160 36 "from north of the equator" 'small 'bold 'centre)
    (text 240 116 "Summer Triangle" 'small 'centre)
    (text 100 58 "Cassiopeia" 'small 'centre)))
(if (>= (said) 2) (text 250 200 "follow it" 'small 'bold 'centre))
```

---

## Look to one side

Here is a trick for very faint stars. Look a little to one side of the
star, not straight at it.

Your eyes see faint light better just off the middle of your view than
in the middle.

So a faint star can vanish when you stare at it, and come back when you
look aside. This trick is called averted vision.

```figure
(still
  (sk-star 60 60 1.5) (sk-star 250 70 2) (sk-star 90 170 2.5) (sk-star 270 160 1.5))
(define aside (> (sin (* 1.2 (seconds))) 0))
(define gx (if aside 200 160))
(if aside (sk-star 160 110 4.5))
(ring gx 110 12 'ink 1)
(line (- gx 18) 110 (- gx 6) 110 'ink 1)
(line (+ gx 6) 110 (+ gx 18) 110 'ink 1)
(if (>= (said) 1) (text 160 206 (if aside "looking aside: it shows" "looking straight: gone") 'small 'centre))
(if (>= (said) 2) (text 160 40 "averted vision" 'body 'bold 'centre))
```

---

## A plan for tonight

Here is one worked slowly. You want to see the Milky Way tonight. Make a
plan.

First, go to a dark place, away from street lights, with a grown-up.

Then wait 20 to 30 minutes, with no white light.

Read your star chart only with a dim red light.

Then look for the faint band. Look a little to one side of faint things,
and they may show more.

```figure
(still (text 24 44 "the plan" 'body 'bold))
(if (>= (said) 1) (text 24 76 "a dark place, a grown-up" 'small))
(if (>= (said) 2) (text 24 104 "wait 20 to 30 minutes" 'small))
(if (>= (said) 3) (text 24 132 "only a dim red light" 'small))
(if (>= (said) 4)
  (begin
    (text 24 160 "look a little aside" 'small)
    (poly '(180 214 170 196 300 150 300 172) 'grey)))
```

---

## In short

Give your eyes 20 to 30 minutes in the dark.

Keep white light away, and use a dim red light.

Find a dark place, and look a little to one side of faint things.

```figure
(define field '((40 60 1) (90 150 2.5) (150 70 1.5) (210 160 3) (260 50 2) (290 130 3.5)
  (120 196 4) (60 110 3.5) (180 110 4.5) (240 90 4) (70 180 4.5) (130 40 3) (280 190 4)
  (30 140 4) (200 40 4.5) (160 160 3.5) (100 90 4) (250 130 4.5)))
(still (for-each (lambda (s) (sk-star (car s) (cadr s) (caddr s))) field))
(text 160 214 "20 to 30 minutes" 'small 'bold 'centre)
(if (>= (said) 1) (text 100 134 "red light only" 'small 'centre))
(if (>= (said) 2) (text 220 182 "dark place, look aside" 'small 'centre))
```

```sources
(source "The Bright Star Catalogue, 5th revised edition (Hoffleit and Warren, Yale University Observatory, 1991): positions and brightness of the stars drawn")
```
