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

# Lecture

## A few small tools

To sew by hand, you need only a few small tools. They all fit in one
little box.

There is a needle and some thread, pins, a pincushion, a pair of
scissors, a thimble, and a tape measure.

Each one has a job. And one of them, the pincushion, keeps the others
safe. You will see why.

```figure
(define (cell x y words) (frame x y 88 88 'ink 1) (text (+ x 44) (+ y 80) words 'tiny 'centre))
(still
  (cell 24 30 "needle") (cell 116 30 "pins") (cell 208 30 "pincushion")
  (cell 24 126 "scissors") (cell 116 126 "thimble") (cell 208 126 "tape measure")
  (sw-needle 96 50 25)
  (line 134 86 176 44 'ink 1.5) (circle 132 88 4.5 'ink)
  (line 150 90 192 48 'ink 1.5) (circle 148 92 4.5 'ink)
  (poly '(222 92 226 66 238 54 252 50 266 54 278 66 282 92) 'cool)
  (path '(222 92 226 66 238 54 252 50 266 54 278 66 282 92) 'ink 1.5)
  (rect 218 92 68 6 'ink)
  (line 244 60 238 40 'ink 1.5) (circle 238 39 3.5 'ink)
  (line 262 60 270 40 'ink 1.5) (circle 270 39 3.5 'ink)
  (ring 44 148 9 'ink 3) (ring 44 174 9 'ink 3)
  (line 52 152 64 160 'ink 3) (line 52 170 64 162 'ink 3)
  (poly '(62 157 106 160 62 165) 'ink)
  (circle 63 161 2 'paper)
  (poly '(140 190 180 190 176 154 144 154) 'grey)
  (circle 160 154 16 'grey)
  (line 144 154 140 190 'ink 1.5) (line 176 154 180 190 'ink 1.5)
  (arc 160 154 16 0 180 'ink 1.5)
  (rect 138 190 44 4 'ink)
  (rect 216 150 72 20 'paper) (frame 216 150 72 20 'ink 1.5)
  (for-range 0 9 (lambda (i) (line (+ 220 (* i 8)) 150 (+ 220 (* i 8)) (if (even? i) 160 156) 'ink 1))))
(if (>= (said) 2) (frame 211 33 82 82 'warm 3))
```

---

## The needle

Start with the needle. It is a thin steel pin, and its two ends do
different jobs.

One end has a sharp point. The point goes into the cloth first and
opens a tiny way through.

The other end has a hole, called the eye. The thread goes through the
eye.

So the point leads, and the thread follows.

```figure
(still
  (text 160 40 "a needle, drawn large" 'centre 'small)
  (poly '(40 76 240 76 280 80 240 84 40 84 34 80) 'ink)
  (poly '(50 78.6 54 78 88 78 92 80 88 82 54 82 50 81.4) 'paper))
(if (>= (said) 1)
  (begin
    (text 266 60 "point" 'centre 'small)
    (arrow 268 64 276 76 'ink 1)))
(if (>= (said) 2)
  (begin
    (text 70 60 "eye" 'centre 'small)
    (arrow 70 64 70 75 'ink 1)
    (sw-thread '(70 80 62 110 50 140))
    (sw-thread '(72 80 80 102 84 118))))
(if (>= (said) 3)
  (begin
    (arrow 120 160 240 160 'ink 1.5)
    (text 160 190 "the point leads, the thread follows" 'centre 'small)))
```

---

## Pins

Pins hold two pieces of cloth together while you sew, so they cannot
slide apart.

A pin looks like a needle with no eye. Instead it has a round head at
the back.

The head is easy to grip and easy to see. As your stitches come up to
a pin, you pull it out.

```figure
(still
  (sw-cloth 40 140 240 66 'right)
  (line 70 152 70 194 'ink 2) (circle 70 150 4.5 'ink)
  (line 115 152 115 194 'ink 2) (circle 115 150 4.5 'ink)
  (line 205 152 205 194 'ink 2) (circle 205 150 4.5 'ink)
  (line 250 152 250 194 'ink 2) (circle 250 150 4.5 'ink)
  (sw-tag 160 200 "two layers" 'centre))
(if (>= (said) 1)
  (begin
    (line 70 90 250 90 'ink 2)
    (circle 62 90 8 'ink)
    (text 62 64 "head" 'centre 'small)
    (text 160 64 "no eye" 'centre 'small)
    (text 250 64 "point" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (arrow 70 140 70 112 'ink 1.5)
    (text 82 126 "pull out" 'left 'small)))
```

---

## A home for sharp things

Needles and pins are small and sharp, and they are very easy to lose.

A needle left on the table rolls into a chair or a carpet, and then
into a foot. And never hold pins or needles in your mouth: you could
swallow one.

So every needle and pin goes back into the pincushion as soon as you
stop using it, even for a minute.

Then, when you finish, every sharp thing is in one place.

```figure
(still
  (poly '(190 170 196 120 216 100 236 94 256 100 276 120 282 170) 'cool)
  (path '(190 170 196 120 216 100 236 94 256 100 276 120 282 170) 'ink 1.5)
  (rect 184 170 104 8 'ink))
(if (< (said) 2)
  (begin
    (sw-needle 140 190 0)
    (line 40 206 100 206 'ink 2) (circle 38 206 4 'ink)))
(if (>= (said) 1)
  (begin
    (text 24 80 "not loose on the table" 'left 'small)
    (text 24 104 "never in your mouth" 'left 'small 'bold)))
(if (>= (said) 2)
  (begin
    (line 222 108 214 72 'ink 1.5) (circle 214 71 4 'ink)
    (line 252 104 260 70 'ink 1.5) (circle 260 69 4 'ink)
    (sw-needle 238 112 -80)
    (text 236 204 "in the cushion" 'centre 'small 'bold)))
(if (>= (said) 3) (text 90 150 "one place to look" 'centre 'small))
```

---

## Scissors for cloth

Keep a pair of sharp scissors just for cloth.

Paper makes scissors dull faster. Dull blades do not cut cloth cleanly:
they chew it and leave a ragged edge.

For snipping thread, small scissors or snips are handy, and they are
easier to hold close to your work.

```figure
(still
  (ring 58 64 11 'ink 3) (ring 58 96 11 'ink 3)
  (line 67 70 88 78 'ink 3) (line 67 90 88 82 'ink 3)
  (poly '(86 77 210 64 88 81) 'ink)
  (poly '(86 83 210 96 88 79) 'ink)
  (circle 88 80 2.5 'paper))
(if (>= (said) 1)
  (begin
    (rect 30 150 110 50 'cool) (frame 30 150 110 50 'ink 1.5)
    (text 85 216 "sharp: clean" 'centre 'small)
    (rect 180 150 110 50 'cool)
    (poly '(178 145 292 145 290 155 280 151 270 157 260 151 250 157 240 151 230 157 220 151 210 157 200 151 190 157 180 153 178 153) 'paper)
    (path '(180 153 190 157 200 151 210 157 220 151 230 157 240 151 250 157 260 151 270 157 280 151 290 155) 'ink 1.2)
    (line 180 153 180 200 'ink 1.5) (line 180 200 290 200 'ink 1.5) (line 290 200 290 155 'ink 1.5)
    (text 235 216 "dull: ragged" 'centre 'small)))
(if (>= (said) 2) (text 160 128 "small snips: for thread" 'centre 'small))
```

---

## Carrying and passing scissors

Carry scissors closed, with the points down. If you trip, the points
go toward the floor, not toward a person.

To pass them, close them first, then hold out the handles toward your
friend.

Your hand is round the closed blades, and your friend takes the
handles. Nobody has to take hold of the sharp end.

```figure
(still
  (ring 70 56 10 'ink 3) (ring 94 56 10 'ink 3)
  (line 74 65 80 90 'ink 3) (line 90 65 84 90 'ink 3)
  (poly '(77 88 87 88 82 150) 'ink)
  (circle 82 90 2 'paper)
  (text 82 176 "closed," 'centre 'small)
  (text 82 192 "points down" 'centre 'small))
(if (>= (said) 1)
  (begin
    (poly '(130 116 186 111 186 121) 'ink)
    (line 186 113 198 106 'ink 3) (line 186 119 198 126 'ink 3)
    (ring 206 102 10 'ink 3) (ring 206 130 10 'ink 3)
    (arrow 226 116 266 116 'ink 1.5)
    (text 210 176 "handles first" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (circle 154 116 11 'grey) (ring 154 116 11 'ink 1)
    (text 210 192 "hand on the blades" 'centre 'small)))
```

---

## The thimble

Some cloth is thick, like denim. Pushing the needle through it with a
bare finger soon hurts.

A thimble is a small metal or plastic cap. It goes on the middle finger
of the hand that holds the needle.

You push the back of the needle with the thimble. Its little dents
catch the needle's blunt end, so it does not slip.

```figure
(define t (seconds))
(define ty (if (>= (said) 2) (+ 142 (* 44 (/ (modulo t 2) 2))) 142))
(define by (- ty 48))
(still
  (sw-band 60 172 200 'right)
  (text 160 200 "thick cloth" 'centre 'small))
(sw-needle 160 ty -90)
(if (>= (said) 1)
  (begin
    (poly (list 140 by 180 by 176 (- by 34) 144 (- by 34)) 'grey)
    (circle 160 (- by 34) 16 'grey)
    (line 144 (- by 34) 140 by 'ink 1.5) (line 176 (- by 34) 180 by 'ink 1.5)
    (arc 160 (- by 34) 16 0 180 'ink 1.5)
    (rect 138 by 44 4 'ink)
    (for-range 0 9 (lambda (i) (dot (+ 150 (* 10 (modulo i 3))) (- by 10 (* 10 (floor (/ i 3)))) 'paper)))
    (text 206 70 "thimble" 'left 'small)))
(if (>= (said) 2) (text 160 216 "the dents catch its end" 'centre 'small))
```

---

## The tape measure

A ruler is stiff. A tape measure is soft, so it can bend round an arm,
a wrist or a waist.

Most tape measures have inches on one side and centimeters on the
other.

One inch is exactly 2.54 centimeters.

An example, slowly: how many centimeters is 4 inches? Each inch
is 2.54 centimeters, so multiply: 4 times 2.54 is 10.16. That is a
little over 10.

A common slip is to divide instead, and get about 1.6. But a centimeter
is smaller than an inch, so there must be more centimeters than inches.

```figure
(define in 56)
(define cm (/ in 2.54))
(still
  (text 160 36 "a tape measure" 'centre 'body 'bold)
  (rect 30 64 260 28 'paper) (frame 30 64 260 28 'ink 1.5)
  (for-range 0 9 (lambda (i)
    (let ((x (+ 40 (* i (/ in 2)))))
      (line x 64 x (if (even? i) 76 71) 'ink 1.5)
      (if (even? i) (text x 88 (fmt (/ i 2) 0) 'tiny 'centre)))))
  (rect 30 128 260 28 'paper) (frame 30 128 260 28 'ink 1.5)
  (for-range 0 11 (lambda (i)
    (let ((x (+ 40 (* i cm))))
      (line x 156 x 145 'ink 1.5)
      (text x 140 (fmt i 0) 'tiny 'centre)))))
(if (>= (said) 1)
  (begin
    (text 40 56 "inches" 'left 'small)
    (text 40 174 "centimeters" 'left 'small)))
(if (>= (said) 2) (text 288 56 "1 in = 2.54 cm" 'right 'small))
(if (>= (said) 3)
  (begin
    (line 264 92 264 128 'warm 2)
    (text 160 198 "4 x 2.54 = 10.16 cm" 'centre 'small 'bold)))
(if (>= (said) 4) (text 160 216 "not 4 / 2.54, about 1.6" 'centre 'small))
```

---

## A dropped pin

Sooner or later, a pin falls on the floor.

Look for it at once. If you wait, you may forget where it fell, and
someone may step on it, or a pet may find it with a paw.

A magnet helps. Move it slowly, close to the floor, and the pin jumps
up to it.

```figure
(define t (seconds))
(define mx (+ 40 (modulo (* 30 t) 240)))
(define got (and (>= (said) 2) (> mx 200)))
(still
  (line 30 190 290 190 'ink 1.5)
  (text 160 210 "the floor" 'centre 'tiny))
(if got #f (begin (line 194 186 230 186 'ink 2) (circle 192 186 3.5 'ink)))
(if (>= (said) 1) (text 160 60 "look for it now" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (path (list (- mx 12) 160 (- mx 12) 136 (+ mx 12) 136 (+ mx 12) 160) 'ink 6)
    (text 160 90 "a magnet finds it" 'centre 'small)
    (if got (begin (line (- mx 16) 168 (+ mx 18) 168 'ink 2) (circle (- mx 18) 168 3.5 'ink)))))
```

---

## In short

A needle has a point that leads and an eye for the thread. A pin has a
head.

Pins and needles live in the pincushion, never on the table and never
in your mouth.

Scissors are for cloth only. Carry them closed, points down, and pass
them handles first.

A thimble pushes. A tape measure bends. Next, you practise with them.

```figure
(still (text 160 36 "In short" 'centre 'body 'bold))
(text 160 70 "needle: point and eye; pin: head" 'centre 'small)
(if (>= (said) 1) (text 160 100 "pins, needles: in the cushion" 'centre 'small))
(if (>= (said) 2) (text 160 130 "scissors: closed, handles first" 'centre 'small))
(if (>= (said) 3) (text 160 160 "thimble pushes; tape bends" 'centre 'small))
```
