# Stopper knots

```lesson
(objective "Tie an overhand knot and a figure-eight knot, and say why the figure-eight is easier to untie.")
(minutes 20)
(keywords "overhand knot" "figure-eight knot" "jam (a knot)")
```

A stopper makes a lump in the end of a rope. Here are the two most
useful ones.

The **overhand knot** is the simplest knot of all. Move the slider to
tie it.

1. Make a loop: the working end crosses **over** the standing part.
2. Take the end **behind** the loop and up through it.
3. Pull both ends to tighten.

```figure
(define r '(20 160 120 160 175 160 222 148 222 78 170 48 118 78 118 195 175 205 178 100 186 15))
(define s (slider 'step 1 3 1 "Step" 1))
(kn-tie r '(8 10 11) '((2 9)) s)
(caption (list-ref '("1: a loop, the end over the standing part" "2: the end goes behind, up into the loop" "3: and out over the top. Pull tight.") (- s 1)))
```

```sources
(source "The Ashley Book of Knots, Clifford W. Ashley (Doubleday, 1944): the overhand knot")
```

```check
(choice
  (ask "You have made the loop of an overhand knot. Where does the working end go next?")
  (right "Behind the loop, then up through it")
  (wrong "Back the way it came"
    "Going back would undo the loop. The end must pass through the loop to make a knot.")
  (wrong "Round the outside of the loop, without going through"
    "If the end never goes through the loop, there is no knot: pull the ends and the rope comes straight.")
  (hint "Look at the arrow in step 1."))
```

---

## Its weakness

An overhand knot is small. Pulled hard, or when the rope is wet, it
can **jam**: it gets so tight that you can hardly untie it.

It is also small enough to slip through a hole that is only a little
bigger than the rope.

```check
(choice
  (ask "You pulled very hard on a rope with an overhand knot in it. What is likely to happen?")
  (right "The knot jams and is hard to untie")
  (wrong "The knot comes undone by itself"
    "A hard pull makes an overhand knot tighter, not looser. The trouble is the opposite: it jams.")
  (wrong "The knot turns into a loop"
    "Pulling does not change the shape of the knot. It only squeezes it tighter.")
  (hint "Think about a knot in a shoelace that someone pulled very tight."))
```

---

## The figure-eight knot

The **figure-eight knot** goes one crossing further. Tied, it looks like
the number 8.

1. Make a loop, the end **over** the standing part, as before.
2. Take the end round **behind** the standing part.
3. Bring it down **through the loop from the front**.
4. Pull tight.

```figure
(define r '(20 160 80 160 120 160 170 160 222 148 222 78 170 48 118 78 118 195 78 205 75 105 100 100 160 115 172 220))
(define s (slider 'step 1 3 1 "Step" 1))
(kn-tie r '(9 11 14) '((1 10) (3 13)) s)
(caption (list-ref '("1: a loop, the end over the standing part" "2: the end round behind the standing part" "3: and down through the loop from the front") (- s 1)))
```

```sources
(source "The Ashley Book of Knots, Clifford W. Ashley (Doubleday, 1944): the figure-eight knot")
```

```check
(choice
  (ask "In the figure-eight knot, after the loop, the end goes round the standing part. Then where?")
  (right "Down through the loop from the front")
  (wrong "Up through the loop from behind"
    "That is how the overhand knot ends. The figure-eight first goes round the standing part, then through the loop from the front.")
  (wrong "Round the standing part a second time"
    "One time round is enough. The next move is through the loop.")
  (hint "Move the slider to step 3."))
```

---

## Which stopper?

The figure-eight knot is bigger than an overhand knot, so it stops the
rope better. It also does not jam as easily: after a hard pull, you can
still loosen it with your fingers.

```check
(choice
  (ask "You want a stopper you can untie after a hard pull. Which knot do you choose?")
  (right "The figure-eight knot")
  (wrong "The overhand knot"
    "The overhand knot is the one that jams after a hard pull. The figure-eight is easier to untie.")
  (hint "Which of the two jams?"))
```

---

## Spot the mistake

This figure-eight knot has one crossing wrong. Press A and B under the
picture to see the two ways.

```figure
(define r '(20 160 80 160 120 160 170 160 222 148 222 78 170 48 118 78 118 195 78 205 75 105 100 100 160 115 172 220))
(define w (choice 'way '("A" "B")))
(kn-rope r 14)
(kn-over r 3)
(if (= w 0) (kn-over r 1))
(text 12 146 "standing" 'left 'tiny)
(text 12 182 "part" 'left 'tiny)
```

```check
(choice
  (ask "In which picture, A or B, does the end pass behind the standing part, as it should?")
  (right "A")
  (wrong "B"
    "In B the end crosses over the standing part on the left. In a figure-eight it goes behind it, so the standing part is on top there.")
  (hint "Look at the left crossing, where the end goes up past the standing part.")
  (hint "Which picture shows the standing part unbroken, on top, at that crossing?"))
```

---

```check
(choice
  (ask "What is a stopper knot for?")
  (right "To stop the end of a rope from slipping through a hole or out of your hand")
  (wrong "To join two ropes"
    "Joining two ropes takes a knot with both ropes in it. A stopper is tied in one end of one rope.")
  (wrong "To tie a rope to a post"
    "A stopper does not hold on to anything. It only makes a lump at the end.")
  (hint "Think of a knot at the end of a thread before you sew."))
```

So: the overhand knot is the simplest stopper, and the figure-eight is
bigger and easier to untie.

# Lecture

## Why a stopper?

Have you ever pulled the string out of a hood by mistake? The end slid
right through the hole. A stopper knot stops that.

A stopper makes a lump in the end of the rope. The lump is too big to
go through the hole.

Today you learn the two most useful stoppers: the overhand knot and the
figure-eight knot.

```figure
(define (lump x y) (circle x y 13 'ink) (circle x y 9 'grey))
(define t (modulo (seconds) 4))
(define f (if (< t 2.5) (/ t 2.5) 1))
(define ex (- 260 (* 160 f)))
(define kx (if (< ex 185) 185 ex))
(still
  (rect 150 40 18 150 'earth) (frame 150 40 18 150 'ink 1.5)
  (text 159 212 "a hole" 'centre 'small))
(if (< (said) 1)
  (begin
    (kn-rope (list 20 115 ex 115) 2)
    (text 230 80 "no knot: it slips out" 'centre 'tiny))
  (begin
    (kn-rope (list 20 115 kx 115) 2)
    (lump kx 115)
    (text 230 80 "a lump: it stops" 'centre 'tiny)))
```

---

## The overhand knot

The overhand knot is the simplest knot of all. Start with a loop. The
working end crosses over the standing part.

Now take the end round behind the loop, and bring it up through the
middle.

Pull both ends. The knot closes up into a small, hard lump. That is all
there is to it.

```figure
(define r '(20 160 120 160 175 160 222 148 222 78 170 48 118 78 118 195 175 205 178 100 186 15))
(define s (cond ((< (said) 1) 1) ((< (said) 2) 2) (else 3)))
(still (text 65 145 "standing part" 'centre 'tiny))
(kn-tie r '(8 10 11) '((2 9)) s)
(text 22 40 (list-ref '("Step 1: a loop" "Step 2: up through" "Step 3: pull tight") (- s 1)) 'left 'small)
```

---

## Its weakness

The overhand knot is small. Pull it very hard, or let it get wet, and
it can jam. That means it gets so tight you can hardly untie it.

Think of a knot in a shoelace that someone pulled tight. You pick at it
with your nails, and it will not come undone.

Being small has another cost. If the hole is only a little bigger than
the rope, an overhand knot can slip right through.

```figure
(define r '(20 160 120 160 175 160 222 148 222 78 170 48 118 78 118 195 175 205 178 100 186 15))
(still (kn-tie r '(8 10 11) '((2 9)) 3))
(text 272 60 "hard pull:" 'centre 'tiny)
(text 272 72 "it can jam" 'centre 'tiny 'bold)
(if (>= (said) 2) (text 272 120 "small" 'centre 'small 'bold))
```

---

## The figure-eight knot

The figure-eight knot goes one crossing further. Start the same way: a
loop, with the end over the standing part.

Now take the end round behind the standing part.

Then bring it down through the loop, from the front.

Pull it tight, and look at its shape. It looks like the number eight.

```figure
(define r '(20 160 80 160 120 160 170 160 222 148 222 78 170 48 118 78 118 195 78 205 75 105 100 100 160 115 172 220))
(define s (cond ((< (said) 1) 1) ((< (said) 2) 2) (else 3)))
(kn-tie r '(9 11 14) '((1 10) (3 13)) s)
(text 22 40 (list-ref '("Step 1: a loop" "Step 2: round behind" "Step 3: down through") (- s 1)) 'left 'small)
(if (>= (said) 3) (text 260 200 "like an 8" 'centre 'small 'bold))
```

---

## Behind, not in front

Here is the mistake people make. Look at the left side, where the end
goes up past the standing part.

In a figure-eight, the end goes behind the standing part there. So the
standing part is on top, drawn unbroken.

If the end goes in front instead, it is not a figure-eight knot. Untie
it and try again.

```figure
(define r '(20 160 80 160 120 160 170 160 222 148 222 78 170 48 118 78 118 195 78 205 75 105 100 100 160 115 172 220))
(still
  (text 45 182 "standing" 'centre 'tiny)
  (text 45 192 "part" 'centre 'tiny))
(kn-rope r 14)
(kn-over r 3)
(if (< (said) 2) (kn-over r 1))
(ring 77 160 14 'warm 2)
(if (= (said) 1) (text 22 40 "right: the end goes behind" 'left 'small))
(if (>= (said) 2) (text 22 40 "wrong: the end is in front" 'left 'small 'bold))
```

---

## Which stopper?

Now compare the two. The figure-eight knot has one more crossing, so it
is a bigger lump. It stops the rope better.

It also does not jam as easily. After a hard pull, you can still loosen
it with your fingers.

The overhand knot is quicker and smaller. That is fine for a thread or
a bead, where you never need to untie it.

```figure
(define (sc p k ox oy)
  (if (null? p) '()
      (cons (+ ox (* k (car p))) (cons (+ oy (* k (cadr p))) (sc (cddr p) k ox oy)))))
(define a (sc '(20 160 120 160 175 160 222 148 222 78 170 48 118 78 118 195 175 205 178 100 186 15) 0.6 10 50))
(define b (sc '(20 160 80 160 120 160 170 160 222 148 222 78 170 48 118 78 118 195 78 205 75 105 100 100 160 115 172 220) 0.6 160 40))
(still
  (kn-rope a 11) (kn-over a 2)
  (kn-rope b 14) (kn-over b 1) (kn-over b 3)
  (text 82 200 "overhand" 'centre 'body 'bold)
  (text 232 200 "figure-eight" 'centre 'body 'bold))
(text 232 34 "bigger" 'centre 'small)
(if (>= (said) 1) (text 232 52 "easier to untie" 'centre 'small))
(if (>= (said) 2) (text 82 40 "quick and small" 'centre 'small))
```

---

## Where you see them

Sailors tie a figure-eight knot in the end of many ropes on a boat.
Then the end cannot run out through the rings and pulleys it passes
through.

You can do the same with a drawstring, a cord on a zip, or a string of
beads.

Leave a short tail past the knot, about as long as your finger. Then
the knot cannot work off the very end.

```figure
(still
  (rect 150 40 18 150 'earth) (frame 150 40 18 150 'ink 1.5)
  (kn-rope '(20 115 235 115) 2)
  (circle 190 115 13 'ink) (circle 190 115 9 'grey)
  (text 80 80 "it cannot run out" 'centre 'tiny))
(if (>= (said) 2)
  (begin (text 222 88 "tail" 'centre 'small) (arrow 222 93 224 106 'ink 1)))
```

---

## Two stoppers

So, two stoppers. The overhand knot is the simplest. But it is small,
and it can jam.

The figure-eight knot goes one crossing further. It is bigger, and it
is easier to untie after a hard pull.

Next come the questions. Keep your rope ready, and tie each knot as you
go.

```figure
(still
  (text 160 50 "Two stoppers" 'centre 'big 'bold)
  (text 40 95 "overhand knot:" 'left 'body 'bold)
  (text 40 115 "the simplest; small; can jam" 'left 'small)
  (text 40 155 "figure-eight knot:" 'left 'body 'bold)
  (text 40 175 "bigger; easier to untie" 'left 'small))
```

```sources
(source "The Ashley Book of Knots, Clifford W. Ashley (Doubleday, 1944): the figure-eight knot as a stopper in the ends of ropes on ships")
```
