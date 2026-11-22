# The sewing kit

```lesson
(objective "Name the tools of a sewing kit, say what each is for, and keep them safely.")
(minutes 20)
(keywords "eye (of a needle)" "pincushion" "thimble" "tape measure")
```

You need only a few tools to sew by hand. This lesson names each one and
what it is for.

The first is a **needle**: a thin steel pin with a sharp **point** at one
end and a hole, the **eye**, at the other. The thread goes through the
eye, and the point leads it through the cloth.

```figure
(poly '(30 76 250 76 290 80 250 84 30 84 24 80) 'ink)
(poly '(40 78.6 44 78 78 78 82 80 78 82 44 82 40 81.4) 'paper)
(sw-thread '(60 80 52 110 40 140))
(sw-thread '(62 80 70 102 74 118))
(text 62 60 "eye" 'ink 'small 'centre)
(arrow 62 64 62 74 'ink 1)
(text 286 60 "point" 'ink 'small 'centre)
(arrow 286 64 288 76 'ink 1)
(text 180 130 "thread through the eye" 'ink 'small 'centre)
(arrow 128 126 76 112 'ink 1)
(line 60 176 280 176 'ink 2)
(circle 52 176 9 'ink)
(text 52 202 "head" 'ink 'small 'centre)
(text 280 194 "point" 'ink 'small 'centre)
(text 170 162 "a pin" 'ink 'small 'centre)
(caption "A needle (drawn large) and a pin")
```

```sources
(source "Reader's Digest Complete Guide to Sewing (Reader's Digest Association, 1976): sewing equipment, needles and pins")
```

```check
(choice
  (ask "Which end of a needle does the thread go through?")
  (right "The eye, the hole at the blunt end")
  (wrong "The point"
    "The point is the sharp end that goes into the cloth first. The thread goes through the hole at the other end, the eye.")
  (wrong "Neither: the thread is tied round the middle"
    "A tied thread would slip off and catch in the cloth. The thread goes through the eye, so the needle pulls it along.")
  (hint "One end is sharp and goes into the cloth. The other end has a hole."))
```

---

## Your kit

Here is a simple kit. Besides needles and thread, it has:

- **pins**, to hold pieces of cloth together while you sew;
- a **pincushion**, a small soft pad you push pins and needles into, so they are never loose;
- **scissors**;
- a **thimble**, a small metal or plastic cap for one finger, with little dents, to push a needle through thick cloth;
- a **tape measure**, a long soft strip marked in inches and centimeters, that bends round things.

```figure
(define (cell x y words) (frame x y 96 106 'ink 1) (text (+ x 48) (+ y 98) words 'ink 'small 'centre))
(cell 8 6 "needle") (cell 112 6 "pins") (cell 216 6 "pincushion")
(cell 8 122 "scissors") (cell 112 122 "thimble") (cell 216 122 "tape measure")
(sw-needle 92 34 25)
(line 130 76 186 30 'ink 1.5) (circle 128 78 4.5 'ink)
(line 140 84 196 40 'ink 1.5) (circle 138 86 4.5 'ink)
(poly '(232 82 236 50 250 36 264 32 278 36 292 50 296 82) 'cool)
(path '(232 82 236 50 250 36 264 32 278 36 292 50 296 82) 'ink 1.5)
(rect 228 82 72 6 'ink)
(line 256 50 248 22 'ink 1.5) (circle 248 21 3.5 'ink)
(line 272 52 282 24 'ink 1.5) (circle 282 23 3.5 'ink)
(line 264 46 266 16 'ink 1.5) (circle 266 15 3.5 'ink)
(poly '(54 170 98 166 98 168 54 174) 'ink)
(poly '(54 168 98 166 54 166) 'ink)
(ring 34 156 10 'ink 3) (ring 34 184 10 'ink 3)
(line 42 162 56 168 'ink 3) (line 42 178 56 170 'ink 3)
(circle 56 169 2 'paper)
(poly '(144 200 188 200 184 152 148 152) 'grey)
(circle 166 152 18 'grey)
(rect 144 200 44 4 'ink)
(path '(148 200 148 152) 'ink 1.5) (path '(184 152 188 200) 'ink 1.5)
(arc 166 152 18 0 180 'ink 1.5)
(rect 220 150 88 22 'paper) (frame 220 150 88 22 'ink 1.5)
(for-range 0 9 (lambda (i) (line (+ 224 (* i 10)) 150 (+ 224 (* i 10)) (if (even? i) 160 156) 'ink 1)))
(text 224 182 "0" 'ink 'tiny 'centre) (text 244 182 "2" 'ink 'tiny 'centre) (text 264 182 "4" 'ink 'tiny 'centre)
```

```check
(choice
  (ask "You have finished sewing for today. Where does the needle go?")
  (right "Into the pincushion")
  (wrong "On the table, beside the cloth"
    "A loose needle rolls away and ends up in a chair, a carpet or a foot. Push it into the pincushion, where you can find it.")
  (wrong "Stuck in your sleeve, so you know where it is"
    "A needle in your clothes can stick into you, or fall out where nobody sees it. It goes into the pincushion.")
  (hint "Which tool holds needles and pins safely?"))
```

---

```warn
(warn "Needles, pins and scissors"
  "Needles and pins are sharp and small, and are easy to lose. Never hold them in your mouth. Put each one back in the pincushion as soon as you stop using it. Carry scissors closed, with the points down, and hand them to someone handles first.")
```

## Scissors

Keep a pair of sharp scissors just for cloth. Cutting paper with them
makes them dull faster, and dull scissors chew the cloth instead of
cutting it. Small scissors or snips are handy for cutting thread.

```sources
(source "Reader's Digest Complete Guide to Sewing (Reader's Digest Association, 1976): sewing equipment, cutting tools")
```

```check
(choice
  (ask "You want to pass the scissors to a friend. How do you do it?")
  (right "Closed, with the handles toward your friend")
  (wrong "Open, so your friend can start cutting at once"
    "Open blades can cut a hand that reaches for them. Close them first, then pass them handles first.")
  (wrong "Closed, with the points toward your friend"
    "Then your friend has to take hold of the sharp end. Pass them handles first, so your friend takes the handles.")
  (hint "Which end of the scissors is safe to take hold of?"))
```

---

## The thimble

A **thimble** goes on the middle finger of the hand that holds the
needle. When the cloth is thick, you push the back of the needle with
the thimble instead of with your bare finger. The dents stop the needle
from slipping off.

```check
(choice
  (ask "Why does a thimble have little dents all over it?")
  (right "So the back of the needle sits in a dent and does not slip")
  (wrong "To make it lighter"
    "The dents are not there to save weight. They catch the blunt end of the needle, so it does not slide off when you push.")
  (wrong "So air can reach your finger"
    "Most dents do not go right through. They hold the needle's blunt end in place while you push it.")
  (hint "What would happen if the needle's end slid on a smooth cap?"))
```

---

## The tape measure

A **tape measure** is soft, so it can go round an arm or a waist. Most
have inches on one side and centimeters on the other. One inch is
exactly 2.54 centimeters.

```figure
(define in 60)
(define cm (/ in 2.54))
(rect 20 60 280 30 'paper) (frame 20 60 280 30 'ink 1.5)
(for-range 0 9 (lambda (i)
  (let ((x (+ 30 (* i (/ in 2)))))
    (line x 60 x (if (even? i) 74 68) 'ink 1.5)
    (if (even? i) (text x 84 (fmt (/ i 2) 0) 'ink 'small 'centre)))))
(rect 20 130 280 30 'paper) (frame 20 130 280 30 'ink 1.5)
(for-range 0 11 (lambda (i)
  (let ((x (+ 30 (* i cm))))
    (line x 160 x 148 'ink 1.5)
    (text x 144 (fmt i 0) 'ink 'small 'centre))))
(line 30 92 30 128 'ink 1)
(text 300 52 "inches" 'ink 'small 'right)
(text 300 176 "centimeters" 'ink 'small 'right)
(line 270 92 270 128 'ink 1)
(text 282 112 "4 in" 'ink 'tiny 'left)
(caption "The same tape, both sides: 4 inches is a little over 10 cm")
```

```check
(number
  (ask "One inch is 2.54 cm. How many centimeters is 4 inches, to the nearest tenth?")
  (answer 10.2) (within 0.05) (unit "cm")
  (from "4*2.54")
  (wrong-if 1.6 "That is 4 divided by 2.54. A centimeter is smaller than an inch, so there are more centimeters than inches: multiply.")
  (wrong-if 6.54 "That adds 2.54 to 4. Each of the 4 inches is 2.54 cm, so multiply: 4 times 2.54.")
  (hint "Each inch is 2.54 cm. You have 4 of them.")
  (hint "Work out 4 times 2.54."))
```

---

## Practice

```check
(choice
  (ask "Your needle will not go through thick denim, and your finger hurts from pushing. Which tool helps?")
  (right "A thimble")
  (wrong "A pincushion"
    "A pincushion holds needles and pins when you are not using them. To push a needle through thick cloth, wear a thimble.")
  (wrong "A tape measure"
    "A tape measure is for measuring. A thimble on your finger takes the push instead of your skin.")
  (hint "Which tool goes on a finger?"))
```

```check
(choice
  (ask "You need to know how far it is round your wrist. Which tool do you use?")
  (right "A tape measure")
  (wrong "A ruler"
    "A ruler is stiff, so it cannot bend round a wrist. A tape measure is soft and follows the curve.")
  (wrong "A thimble"
    "A thimble protects a finger. To measure round something, use a soft tape measure.")
  (hint "The tool has to bend round the wrist."))
```

```check
(choice
  (ask "A pin falls on the floor and you cannot see it. What is best to do?")
  (right "Look for it now, before someone steps on it")
  (wrong "Leave it: one pin does not matter"
    "A pin in a carpet or a floor can stick into a foot or a pet's paw. Find it now; a magnet helps.")
  (wrong "Wait and look when you have finished"
    "By then you may forget where it fell, and someone may step on it. Look for it at once.")
  (hint "Who might find the pin if you do not?"))
```

---

So: a needle has a point and an eye; pins and needles live in the
pincushion; scissors go closed; a thimble pushes; a tape measure bends
round things.
