# The square knot

```lesson
(objective "Tie a square knot, tell it from a granny knot, and say why it must not join ropes that bear a load.")
(minutes 20)
(keywords "square knot" "granny knot" "binding knot")
```

The **square knot**, also called the reef knot, ties two ends together
round something: a bundle of sticks, a bag, a bandage.

The easy way to tie it with two ends:

1. Right end over left end, and tuck it under. Pull.
2. Left end over right end, and tuck it under. Pull.

Remember: **right over left, then left over right**.

```sources
(source "The Ashley Book of Knots, Clifford W. Ashley (Doubleday, 1944), #1204, the reef knot")
```

```check
(choice
  (ask "You have tied the first half: right over left and under. What is the second half?")
  (right "Left over right and under")
  (wrong "Right over left and under, again"
    "Doing the same thing twice gives a different knot that slips. The second half goes the other way: left over right.")
  (wrong "Pull the ends apart; one half is enough"
    "One half on its own comes loose. It is the second half, the other way round, that locks it.")
  (hint "The second half is the mirror of the first."))
```

---

## How it looks

Here the square knot is drawn with two ropes. Rope 1 makes a bight, and
rope 2 goes round it. Move the slider.

```figure
(define a '(25 70 60 70 140 70 200 70 255 120 200 170 110 170 60 170 10 170))
(define b '(312 105 245 105 165 105 135 35 70 28 58 120 70 212 112 205 150 135 245 135 312 135))
(define s (slider 'step 1 4 1 "Step" 1))
(kn-tie2 a '((4 1) (1 5) (7 6)) b '(3 7 9 11) '() s)
(text 12 60 "rope 1" 'left 'tiny)
(text 300 98 "rope 2" 'right 'tiny)
(caption (list-ref '("1: rope 2 goes in under the curve of rope 1" "2: over the top, then behind both parts" "3: up, over the lower part" "4: and back out under the curve, beside itself") (- s 1)))
```

Each rope's end comes out beside its own standing part, and the two
ends are on the same side of the knot, here both at the bottom. The
finished knot is two bights, locked together, lying flat.

```check
(choice
  (ask "In step 2, rope 2 goes round the 2 parts of rope 1. Does it go in front of them or behind them?")
  (right "Behind them")
  (wrong "In front of them"
    "Look at the left side of the picture in step 2. Rope 1 is drawn unbroken there, so it lies on top: rope 2 is behind.")
  (hint "At a crossing, the rope drawn unbroken is the one on top."))
```

---

## The granny knot

If you tie right over left, then right over left **again**, you get a
**granny knot**. It looks a little like a square knot, but its ends
stick out across the knot, not beside their own ropes.

A granny knot slips, or it jams so you cannot untie it. If your knot
looks crooked, untie it and tie the second half the other way.

```check
(choice
  (ask "Sam ties right over left, then right over left. What has Sam tied?")
  (right "A granny knot")
  (wrong "A square knot"
    "A square knot needs the second half the other way: left over right. The same way twice gives a granny knot.")
  (hint "Did the second half go the same way or the other way?"))
```

---

```warn
(warn "Not for ropes that hold a load"
  "Never join two ropes with a square knot if they will hold something heavy, or be pulled and shaken. A pull on one end can turn the knot over, and then it slides apart. To join ropes, use a bend made for it, like the one in the next lesson.")
```

## What it is for

A square knot is a **binding knot**: it is good for tying round
something, where the knot lies flat against it. It is not good for
joining two ropes that will be pulled hard.

```sources
(source "The Ashley Book of Knots, Clifford W. Ashley (Doubleday, 1944): its warning against the reef knot as a bend")
```

```check
(choice
  (ask "You need to join two ropes to pull a heavy log. Should you use a square knot?")
  (right "No: it can slide apart when the ropes are pulled hard")
  (wrong "Yes: it is the best knot for joining two ropes"
    "The square knot is good for tying round a bundle. When two ropes it joins are pulled hard, it can turn over and slide apart.")
  (wrong "Yes, if you pull it very tight first"
    "Pulling it tight does not stop it turning over later under a load. Use a bend made for joining ropes.")
  (hint "Read the warning again."))
```

---

## Practice

```check
(choice
  (ask "Which job suits a square knot best?")
  (right "Tying a bandage or a bundle of sticks")
  (wrong "Joining two ropes to tow a car"
    "Towing pulls the ropes hard and jerks them. A square knot can slide apart. It is for tying round things.")
  (wrong "Making a loop to put over a post"
    "A square knot makes no loop. It ties two ends together round something.")
  (hint "It is a binding knot: it ties round something."))
```

```check
(text
  (ask "Right over left, then ... over ...? (2 words, like: up down)")
  (accept "left right") (accept "left over right") (accept "left, right")
  (wrong-if "right left" "That is the first half again. The second half goes the other way: left over right.")
  (hint "The second half is the other way round.")
  (hint "It starts with left."))
```

---

So: the square knot is right over left, then left over right; it binds
things, and it must not join ropes that hold a load.

# Lecture

## A knot that binds

The square knot ties two ends together round something. Think of a
bundle of sticks, a bag, or a bandage.

Some people call it the reef knot. Sailors used it to tie up part of a
sail, and that part is called a reef.

Its job is binding. The cord goes round the thing, and the knot lies
flat against it.

```figure
(still
  (for-each (lambda (p) (circle (car p) (cadr p) 11 'grey) (ring (car p) (cadr p) 11 'ink 1))
    '((140 112) (164 104) (188 114) (150 136) (176 138) (162 160)))
  (ring 164 130 46 'ink 4)
  (circle 164 84 13 'ink) (circle 164 84 9 'grey)
  (text 164 205 "a bundle of sticks, seen end on" 'centre 'small)
  (text 250 60 "square knot" 'centre 'small 'bold)
  (arrow 215 64 180 80 'ink 1))
(if (>= (said) 1) (text 80 60 "also: reef knot" 'centre 'small))
(if (>= (said) 2) (text 250 80 "lies flat" 'centre 'small))
```

---

## Right over left

Here is the easy way, with the two ends in your hands. First, take the
right end over the left end, and tuck it under. Pull.

That is only half a knot. On its own, it comes loose.

Now the second half. Take the end that is now on the left over the end
on the right, and tuck it under. Pull.

Say it as you tie: right over left, then left over right.

```figure
(still
  (kn-rope '(40 190 140 90) 2) (kn-rope '(140 190 40 90) 2)
  (text 90 60 "right over left" 'centre 'small 'bold)
  (text 40 212 "left" 'centre 'tiny) (text 140 212 "right" 'centre 'tiny))
(if (= (said) 1) (text 90 40 "half: it comes loose" 'centre 'tiny))
(if (>= (said) 2)
  (begin
    (kn-rope '(280 190 180 90) 2) (kn-rope '(180 190 280 90) 2)
    (text 230 60 "left over right" 'centre 'small 'bold)
    (text 180 212 "left" 'centre 'tiny) (text 280 212 "right" 'centre 'tiny)))
(if (>= (said) 3) (text 160 36 "right over left, then left over right" 'centre 'small))
```

---

## Inside the knot

Here is the same knot, drawn with two ropes so you can see inside it.
Rope 1 makes a bight. Rope 2 comes in under the curve of rope 1.

Rope 2 goes over the top, then round behind both parts of rope 1.

It comes up over the lower part.

And it goes back out under the curve, right beside itself.

```figure
(define a '(25 70 60 70 140 70 200 70 255 120 200 170 110 170 60 170 10 170))
(define b '(312 105 245 105 165 105 135 35 70 28 58 120 70 212 112 205 150 135 245 135 312 135))
(define s (cond ((< (said) 1) 1) ((< (said) 2) 2) ((< (said) 3) 3) (else 4)))
(still
  (text 22 56 "rope 1" 'left 'tiny)
  (text 300 95 "rope 2" 'right 'tiny))
(kn-tie2 a '((4 1) (1 5) (7 6)) b '(3 7 9 11) '() s)
(text 230 212 (list-ref '("Step 1: in under the curve" "Step 2: over, then behind" "Step 3: over the lower part" "Step 4: out beside itself") (- s 1)) 'centre 'tiny)
```

---

## Check it

Now look at the finished knot. Each end comes out beside its own
standing part.

And both short ends are on the same side of the knot. Here they are
both at the bottom.

It is two bights, hooked into each other, lying flat. If yours looks
like that, it is a square knot.

```figure
(define a '(25 70 60 70 140 70 200 70 255 120 200 170 110 170 60 170 10 170))
(define b '(312 105 245 105 165 105 135 35 70 28 58 120 70 212 112 205 150 135 245 135 312 135))
(still
  (kn-tie2 a '((4 1) (1 5) (7 6)) b '(3 7 9 11) '() 4)
  (text 22 56 "rope 1" 'left 'tiny)
  (text 300 95 "rope 2" 'right 'tiny))
(if (>= (said) 1)
  (begin
    (text 32 192 "end" 'centre 'tiny)
    (text 290 158 "end" 'centre 'tiny)))
(if (= (said) 1) (text 230 212 "both ends at the bottom" 'centre 'tiny))
(if (>= (said) 2) (text 230 212 "two bights, locked, flat" 'centre 'tiny 'bold))
```

---

## The granny knot

Here is the most common mistake. You tie right over left, and then
right over left again.

That makes a granny knot. It looks a bit like a square knot, but the
ends stick out across the knot, not beside their own ropes.

A granny knot slips, or it jams so you cannot untie it. If your knot
looks crooked, untie it. Tie the second half the other way.

```figure
(still
  (kn-rope '(40 190 140 90) 2) (kn-rope '(140 190 40 90) 2)
  (kn-rope '(180 190 280 90) 2) (kn-rope '(280 190 180 90) 2)
  (text 90 70 "right over left" 'centre 'small)
  (text 230 70 "right over left" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 40 "a granny knot" 'centre 'small 'bold)
    (ring 230 140 40 'bad 2)))
(if (>= (said) 2) (text 160 215 "crooked? untie it, tie it again" 'centre 'small))
```

---

## Not for a load

Now a warning, and it matters. Never join two ropes with a square knot
if they will hold something heavy, or be pulled and shaken.

A pull on one end can turn the knot over. Then it slides apart.

To join two ropes, use a bend made for that job. You meet one in the
next lesson.

```figure
(define t (modulo (seconds) 4))
(define d (if (>= (said) 1) (* 50 (if (< t 2) (/ t 2) 1)) 0))
(still
  (text 160 50 "Not for ropes that hold a load" 'centre 'small 'bold)
  (arrow 70 150 30 150 'ink 1.2)
  (arrow 250 150 290 150 'ink 1.2))
(kn-rope (list 20 120 (- 150 d) 120) 2)
(kn-rope (list 300 120 (+ 170 d) 120) 2)
(circle (- 152 d) 120 11 'ink) (circle (- 152 d) 120 7 'grey)
(circle (+ 168 d) 120 11 'ink) (circle (+ 168 d) 120 7 'grey)
(if (>= (said) 1) (text 160 190 "it turns over and slides apart" 'centre 'small))
(if (>= (said) 2) (text 160 214 "use a bend: the next lesson" 'centre 'small 'bold))
```

---

## You tie one every day

You may tie a square knot every day without knowing it. A shoelace bow
is a square knot, tied with bights so it pulls loose.

If your bow sits crooked across your shoe, you may have tied a granny
bow. Tie the second half the other way round, and it sits straight.

First aid uses the square knot too, to tie a bandage, because it lies
flat.

```figure
(still
  (kn-rope '(154 116 120 86 86 104 104 134 150 126) 5)
  (kn-rope '(166 116 200 86 234 104 216 134 170 126) 5)
  (kn-rope '(156 128 140 190) 2)
  (kn-rope '(164 128 186 188) 2)
  (circle 160 121 12 'ink) (circle 160 121 8 'grey)
  (text 160 60 "a shoelace bow" 'centre 'small 'bold)
  (text 160 214 "a square knot, tied with bights" 'centre 'small))
(if (>= (said) 1) (text 160 38 "crooked? maybe a granny" 'centre 'tiny))
```

---

## The square knot

So: right over left, then left over right. The ends come out beside
their own ropes, and the knot lies flat.

Use it to tie round things: a bundle, a bag, a bandage.

And never use it to join ropes that hold a load. For that, you need a
bend.

```figure
(still
  (text 160 44 "The square knot" 'centre 'big 'bold)
  (text 40 90 "right over left," 'left 'body)
  (text 40 110 "then left over right" 'left 'body))
(if (>= (said) 1) (text 40 150 "for: bundles, bags, bandages" 'left 'small))
(if (>= (said) 2) (text 40 185 "never for ropes that hold a load" 'left 'small 'bold))
```

```sources
(source "The Ashley Book of Knots, Clifford W. Ashley (Doubleday, 1944): the reef knot for reefing sails, and the bowknot as a reef knot tied with bights")
```
