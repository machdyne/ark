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
