# Electromagnets

```lesson
(objective "Explain how a coil with a current, and an iron core, make an electromagnet, and what makes it stronger.")
(standards "HS-PS2-5")
(minutes 25)
(keywords "solenoid" "electromagnet")
```

You can explain how a coil of wire becomes a magnet you can switch on
and off, and how to make it stronger.

Wind a wire into a long coil of many turns. This is a **solenoid**.
With a current in it, the fields of all the turns add up. Inside, the
field is strong and runs along the coil. Outside, it looks like the
field of a bar magnet: one end of the coil is an N pole and the other
an S pole.

To find the N end, curl the fingers of your right hand the way the
current goes around the turns: your thumb points to the N end.

```figure
(define k (choice 'dir '("Up" "Down") "Current on front"))
(define nl (= k 0))
(el-maglines 160 110 140 2 (not nl))
(rect 90 76 140 68 'paper)
(for-range 0 7
  (lambda (i)
    (let ((x (+ 90 (* 20 i))))
      (line (+ x 10) 76 (+ x 20) 144 'grey 1)
      (line x 144 (+ x 10) 76 'ink 2.5)
      (if (= i 3) (if nl (arrow (+ x 2) 126 (+ x 7) 96 'ink 1.5) (arrow (+ x 7) 96 (+ x 2) 126 'ink 1.5))))))
(for-range 0 3 (lambda (j) (if nl (arrow 200 (+ 95 (* 15 j)) 120 (+ 95 (* 15 j)) 'cool 1)
                              (arrow 120 (+ 95 (* 15 j)) 200 (+ 95 (* 15 j)) 'cool 1))))
(text 72 116 (if nl "N" "S") 'centre 'big 'bold)
(text 248 116 (if nl "S" "N") 'centre 'big 'bold)
(caption "Thick: the front of each turn. Inner arrows: field.")
```

```sources
(source "OpenStax, Physics (2020), chapter 20, Magnetism")
```

```check
(choice
  (ask "The current in a solenoid is reversed. What happens to its poles?")
  (right "They swap: the N end becomes the S end")
  (wrong "Nothing: the coil is the same"
    "The field comes from the current. Reverse the current and, by the right-hand rule, the field and the poles reverse too. Try it in the figure.")
  (wrong "The field disappears"
    "There is still a current, so there is still a field. It points the other way.")
  (hint "Curl your right hand's fingers the other way. Where does your thumb point now?"))
```

---

## An iron core

Put a rod of iron inside the solenoid, and the field becomes many times
stronger. The coil's field lines up countless tiny magnetic regions in
the iron, and their fields add to the coil's. A solenoid with an iron
core is an **electromagnet**.

Switch off the current, and a soft iron core loses most of its
magnetism: unlike a bar magnet, an electromagnet can be turned on and
off.

```check
(choice
  (ask "Why is an electromagnet useful for lifting scrap iron in a scrapyard?")
  (right "It can be switched off to drop the load")
  (wrong "It attracts every kind of metal, such as aluminum and copper"
    "An electromagnet, like any magnet, attracts iron and steel, not aluminum or copper. Its use is that it can be turned on and off.")
  (wrong "It needs no electric energy"
    "It needs a current all the time it holds the load. Its advantage is that switching off the current lets the load go.")
  (hint "What can an electromagnet do that a bar magnet cannot?"))
```

---

## Making it stronger

Three things make an electromagnet's field stronger:

- **more current** in the wire;
- **more turns** of wire on the same length of coil;
- **an iron core**.

The field of a long solenoid without a core grows in proportion to the
current times the number of turns per meter of its length.

```figure
(define n (slider 'n 5 40 10 "Turns" 5))
(define i (slider 'i 0.5 3 1 "Current (A)" 0.5))
(define w (* 2 n i))
(rect 60 80 w 30 'cool) (frame 60 80 240 30 'ink 1)
(text 60 70 "turns x current (coil 10 cm long)" 'small)
(text 160 150 (string-append (fmt n 0) " x " (fmt i 1) " = " (fmt (* n i) (if (= (* n i) (floor (* n i))) 0 1)) " ampere-turns") 'centre 'body 'bold)
(caption "The field inside grows with turns x current.")
```

```check
(choice
  (ask "A coil has 20 turns and 1 A. Which change makes its field strongest?")
  (right "40 turns on the same length, still with 1 A")
  (wrong "20 turns with 1.5 A"
    "That gives 20 x 1.5 = 30. 40 turns at 1 A gives 40 x 1 = 40, a stronger field.")
  (wrong "20 turns with 1 A, on a coil twice as long"
    "Spreading the same turns over twice the length halves the turns per meter, so the field gets weaker.")
  (hint "Compare the turns times the current, per meter of coil."))
```

---

## Electromagnets at work

Electromagnets are in doorbells, electric locks, loudspeakers and the
switches called relays, which let a small current switch a large one.
Most hospital MRI scanners use very large electromagnets, with coils that
are cooled until their resistance vanishes.

```sources
(source "National Institute of Biomedical Imaging and Bioengineering (NIH), Magnetic Resonance Imaging (MRI)")
```

```check
(choice
  (ask "In a loudspeaker, a changing current flows in a coil near a permanent magnet. Why does the coil move?")
  (right "The current makes the coil an electromagnet, which the magnet pushes and pulls")
  (wrong "The current heats the coil and it expands"
    "The coil does warm a little, but it moves because its current makes a magnetic field, which the magnet pushes and pulls.")
  (wrong "Sound waves push the coil"
    "In a loudspeaker the coil makes the sound, not the other way round. Its magnetic field and the magnet push and pull it.")
  (hint "What does a current in a coil make?"))
```

---

## Practice

```check
(choice (several)
  (ask "Which changes make an electromagnet stronger? Choose every one.")
  (right "More current")
  (right "More turns on the same length")
  (right "An iron core")
  (wrong "A copper core"
    "Copper is not a magnetic material. Its tiny regions do not line up with the field, so it does not add to it.")
  (hint "Think of what adds to the field: the current, the turns, and the core's material."))
```

```check
(choice
  (ask "Looking at one end of a solenoid, you see the current go counterclockwise around the turns. Is that end N or S?")
  (right "N")
  (wrong "S"
    "Curl your right hand's fingers counterclockwise as you look at it: your thumb points toward you. The field comes out of this end, so it is N.")
  (hint "Curl your fingers counterclockwise. Does your thumb point toward you or away?"))
```

---

A solenoid with a current is a magnet with N and S ends; an iron core
makes it a strong electromagnet, made stronger still by more current
and more turns.

# Lecture

## A long coil

In the last lesson, you saw that a loop of wire with a current has a
field pointing the same way all through its middle. Now wind a wire
into a long coil of many turns. This is a solenoid.

With a current in it, the fields of all the turns add up. Inside, the
field is strong, and runs straight along the coil.

Outside, it looks just like the field of a bar magnet. One end of the
coil is an N pole, and the other an S pole.

```figure
(if (>= (said) 2) (el-maglines 160 110 140 2 #f))
(rect 90 76 140 68 'paper)
(for-range 0 7
  (lambda (i)
    (let ((x (+ 90 (* 20 i))))
      (line (+ x 10) 76 (+ x 20) 144 'grey 1)
      (line x 144 (+ x 10) 76 'ink 2.5))))
(arrow 152 126 157 96 'ink 1.5)
(if (>= (said) 1)
  (for-range 0 3 (lambda (j) (arrow 200 (+ 95 (* 15 j)) 120 (+ 95 (* 15 j)) 'cool 1))))
(if (>= (said) 2)
  (begin
    (text 72 116 "N" 'centre 'big 'bold)
    (text 248 116 "S" 'centre 'big 'bold)))
(text 160 214 (cond ((>= (said) 2) "outside: like a bar magnet")
                    ((>= (said) 1) "inside: strong, along the coil")
                    (else "a solenoid: a long coil")) 'centre 'small 'bold)
```

---

## Which end is N?

Which end is N? Curl the fingers of your right hand the way the
current goes around the turns. Your thumb points to the N end.

Notice the swap. For a straight wire, your thumb follows the current.
For a coil, your fingers follow the current, and your thumb gives the
field.

Reverse the current, and the poles swap ends.

```figure
(define nl (or (< (said) 2) (< (mc-mod (seconds) 6) 3)))
(el-maglines 160 110 140 2 (not nl))
(rect 90 76 140 68 'paper)
(for-range 0 7
  (lambda (i)
    (let ((x (+ 90 (* 20 i))))
      (line (+ x 10) 76 (+ x 20) 144 'grey 1)
      (line x 144 (+ x 10) 76 'ink 2.5))))
(if nl (arrow 152 126 157 96 'ink 1.5) (arrow 157 96 152 126 'ink 1.5))
(for-range 0 3
  (lambda (j)
    (if nl
        (arrow 200 (+ 95 (* 15 j)) 120 (+ 95 (* 15 j)) 'cool 1)
        (arrow 120 (+ 95 (* 15 j)) 200 (+ 95 (* 15 j)) 'cool 1))))
(text 72 116 (if nl "N" "S") 'centre 'big 'bold)
(text 248 116 (if nl "S" "N") 'centre 'big 'bold)
(text 160 196 "coil: fingers = current, thumb = N" 'centre 'small 'bold)
(if (>= (said) 1)
  (text 160 214 (if (>= (said) 2) "reverse the current: the poles swap" "a straight wire: thumb = current") 'centre 'small))
```

---

## An iron core

Now slide a rod of iron into the coil. The field becomes many times
stronger.

Iron is full of tiny magnetic regions. Usually they point every which
way, and cancel out. The coil's field lines them up, and their fields
add to the coil's own.

A solenoid with an iron core is an electromagnet.

```figure
(define t (seconds))
(define al (or (>= (said) 2) (and (= (said) 1) (> (mc-mod t 4) 2))))
(define (dom k)
  (let* ((x (+ 102 (* 22 (modulo k 6)))) (y (+ 104 (* 14 (quotient k 6))))
         (d (deg->rad (if al 180 (* 137 k)))))
    (arrow (- x (* 7 (cos d))) (+ y (* 7 (sin d))) (+ x (* 7 (cos d))) (- y (* 7 (sin d))) 'ink 1.5)))
(still
  (rect 86 94 148 32 'paper)
  (frame 86 94 148 32 'ink 1)
  (el-coil 90 110 140 60 7)
  (text 160 162 "iron core" 'centre 'small))
(for-range 0 12 dom)
(text 160 40 (cond ((>= (said) 2) "an electromagnet")
                   ((>= (said) 1) "tiny regions, lined up by the coil")
                   (else "an iron rod in the coil")) 'centre 'small 'bold)
(if (>= (said) 2)
  (begin
    (text 66 116 "N" 'centre 'big 'bold)
    (text 254 116 "S" 'centre 'big 'bold)))
```

---

## On and off

Switch the current off, and a soft iron core loses most of its
magnetism. Its tiny regions jumble up again.

That is what makes an electromagnet so useful. You can turn it on and
off, and even reverse it.

Hard steel is different. Once its regions are lined up, they tend to
stay. So steel placed in the strong field of a coil becomes a
permanent magnet.

```figure
(define t (seconds))
(define on (< (mc-mod t 4) 2))
(define (dom k)
  (let* ((x (+ 102 (* 22 (modulo k 6)))) (y (+ 104 (* 14 (quotient k 6))))
         (d (deg->rad (if on 180 (* 137 k)))))
    (arrow (- x (* 7 (cos d))) (+ y (* 7 (sin d))) (+ x (* 7 (cos d))) (- y (* 7 (sin d))) 'ink 1.5)))
(still
  (rect 86 94 148 32 'paper)
  (frame 86 94 148 32 'ink 1)
  (el-coil 90 110 140 60 7))
(for-range 0 12 dom)
(frame 150 (if on 148 186) 20 8 'ink 1.5)
(text 160 40 (if on "current on: a magnet" "current off: it lets go") 'centre 'small 'bold)
(if (>= (said) 1) (text 160 62 "on, off, even reversed" 'centre 'small))
(if (>= (said) 2) (text 160 214 "steel keeps it: permanent magnets" 'centre 'small 'bold))
```

---

## Stronger

Three things make an electromagnet stronger: more current, more turns
of wire on the same length of coil, and an iron core.

Without a core, a long solenoid's field grows in proportion to the
current times the number of turns per meter.

So it is the turns per meter that count, not the turns alone. Spread
the same turns over a longer coil, and the field gets weaker.

```figure
(still
  (el-coil 40 60 80 30 5)
  (el-coil 40 120 80 30 10)
  (text 40 38 "5 turns" 'small)
  (text 40 98 "10 turns, the same length" 'small))
(if (>= (said) 1)
  (begin
    (text 250 44 "field" 'centre 'small 'bold)
    (rect 230 54 20 12 'warm) (frame 230 54 20 12 'ink 1)
    (rect 230 114 40 12 'warm) (frame 230 114 40 12 'ink 1)))
(if (>= (said) 2)
  (begin
    (el-coil 40 180 160 30 10)
    (text 40 158 "10 turns, twice as long" 'small)
    (rect 230 174 20 12 'warm) (frame 230 174 20 12 'ink 1)))
(if (= (said) 0) (text 160 214 "more current, more turns, iron core" 'centre 'small 'bold))
```

---

## An example, slowly

A coil has 200 turns on 10 centimeters, which is 0.10 meters. It
carries 2 amperes. Find the turns per meter, times the current.

200 over 0.10 is 2,000 turns per meter. Times 2 amperes, that is
4,000 ampere-turns per meter.

Now rewind it: 400 turns spread over 0.20 meters, still at 2 amperes.
That is again 2,000 turns per meter, so the field is the same.

Double the current to 4 amperes instead, and the field doubles.

```figure
(still (text 24 40 "200 turns, 0.10 m, 2 A" 'body))
(if (>= (said) 1)
  (begin
    (text 24 70 "200 / 0.10 = 2,000 turns per m" 'small)
    (text 24 90 "2,000 x 2 A = 4,000" 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 24 124 "400 turns, 0.20 m: 2,000 per m" 'small)
    (text 24 144 "the same field" 'small 'bold)))
(if (>= (said) 3) (text 24 178 "4 A: 8,000, twice the field" 'small 'bold))
```

---

## At work

Electromagnets are everywhere: in doorbells, electric locks and
loudspeakers.

A relay is a switch worked by an electromagnet. A small current in its
coil pulls an iron arm, which closes a second circuit carrying a large
current.

Most hospital MRI scanners use very large electromagnets. Their coils
are cooled until their resistance vanishes, so a huge current can flow
without heating them.

```figure
(define t (seconds))
(define on (and (>= (said) 1) (< (mc-mod t 4) 2)))
(define ax (if on 128 150))
(still
  (el-coil 40 140 80 30 5)
  (rect 40 136 80 8 'grey)
  (text 80 176 "small current" 'centre 'small)
  (rect 122 96 6 8 'ink)
  (path '(125 96 125 60 230 60 230 78) 'ink 1.5)
  (path '(230 102 230 175 150 175) 'ink 1.5)
  (dot 150 175)
  (text 230 40 "big current" 'centre 'small))
(line 150 175 ax 104 'ink 3)
(el-lamp 230 90 (if on 1 0))
(text 160 214 (cond ((>= (said) 2) "MRI: coils with no resistance")
                    ((>= (said) 1) "a small current switches a big one")
                    (else "doorbells, locks, loudspeakers")) 'centre 'small 'bold)
```

---

## In short

A solenoid with a current is a magnet with N and S ends. Curl your
right hand's fingers along the current: your thumb points to N.

An iron core makes it a strong electromagnet, one you can switch on and
off.

More current, more turns per meter and an iron core make it stronger.
Now practice.

```figure
(still (text 160 50 "a coil + current: N and S" 'centre 'body 'bold))
(if (>= (said) 0) (text 160 74 "fingers: current; thumb: N" 'centre 'small))
(if (>= (said) 1) (text 160 114 "iron core: an electromagnet" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 154 "more I, more turns per m, iron" 'centre 'small))
```

```sources
(source "National Institute of Biomedical Imaging and Bioengineering (NIH), MRI")
```
