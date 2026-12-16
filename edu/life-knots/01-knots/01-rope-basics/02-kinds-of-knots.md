# Four kinds of knot

```lesson
(objective "Tell a stopper, a bend, a hitch and a loop knot apart by what each one does.")
(minutes 15)
(keywords "stopper (knot)" "bend (knot)" "hitch" "loop knot")
```

Knots are sorted by the job they do. There are 4 main jobs. Press the
buttons under the picture to see each one. In each picture, the round lump stands for the
knot.

- A **stopper** makes a lump in the end of a rope, so the end cannot
  slip through a hole.
- A **bend** joins two ropes, end to end.
- A **hitch** ties a rope to something: a post, a ring or a rail.
- A **loop knot** makes a loop in the rope that stays the same size.

```figure
(define k (choice 'kind '("stopper" "bend" "hitch" "loop")))
(define (lump x y) (circle x y 13 'ink) (circle x y 9 'grey))
(cond
  ((= k 0)
   (rect 150 40 18 150 'earth) (frame 150 40 18 150 'ink 1.5)
   (kn-rope '(20 115 300 115) 2)
   (lump 185 115)
   (caption "A stopper: too big to pull through the hole."))
  ((= k 1)
   (kn-rope '(10 110 150 115) 2) (kn-rope '(310 125 170 115) 2)
   (lump 160 115)
   (label 60 95 "rope 1") (label 260 150 "rope 2")
   (caption "A bend: two ropes joined into one."))
  ((= k 2)
   (rect 200 20 36 190 'earth) (frame 200 20 36 190 'ink 1.5)
   (kn-rope '(10 110 190 110) 2)
   (lump 196 110)
   (label 218 228 "post")
   (caption "A hitch: a rope tied to a post."))
  (else
   (kn-rope '(10 110 120 110) 2)
   (kn-rope '(130 104 200 60 270 80 285 115 270 150 200 170 130 126) 7)
   (lump 125 115)
   (label 210 120 "loop")
   (caption "A loop knot: the loop does not slip.")))
```

```sources
(source "The Ashley Book of Knots, Clifford W. Ashley (Doubleday, 1944): stoppers, bends, hitches and loops")
```

```check
(choice
  (ask "You want to tie two short ropes together to make one long rope. Which kind of knot do you need?")
  (right "A bend")
  (wrong "A hitch"
    "A hitch ties a rope to a thing, like a post. To join a rope to another rope, you need a bend.")
  (wrong "A stopper"
    "A stopper is tied in one end of one rope. It does not join anything.")
  (hint "Which kind joins two ropes?"))
```

---

## Which kind for the job?

```check
(choice
  (ask "You tie a boat's rope to a ring on a dock. Which kind of knot is that?")
  (right "A hitch")
  (wrong "A bend"
    "A bend joins two ropes. A ring is not a rope, so a knot that ties a rope to it is a hitch.")
  (wrong "A loop knot"
    "A loop knot makes a loop in the rope by itself. Tying the rope on to a ring is a hitch.")
  (hint "Is the rope tied to another rope, or to a thing?"))
```

```check
(choice
  (ask "You thread a cord through a bead and want the bead not to slide off the end. Which kind of knot do you tie in the end?")
  (right "A stopper")
  (wrong "A loop knot"
    "A loop knot makes a loop. You only need a lump bigger than the hole in the bead.")
  (wrong "A hitch"
    "A hitch ties a rope round something. Here you only need a lump at the end.")
  (hint "The knot must be too big to fit through the bead's hole."))
```

---

## A loop that stays

A loop knot gives a loop you can drop over a post or a hook. The loop
stays the same size when you pull the rope.

Some other knots also make a loop, but it slides smaller when you pull.
You meet one of those at the end of this course.

```check
(choice
  (ask "You need a loop in the end of a rope to drop over a hook. Which kind of knot gives it?")
  (right "A loop knot")
  (wrong "A bend"
    "A bend joins two ropes. Here there is one rope, and you need a loop in it.")
  (wrong "A stopper"
    "A stopper is a lump. It has no loop to put over a hook.")
  (hint "The name says what it makes."))
```

---

## Practice

```check
(text
  (ask "What kind of knot joins two ropes end to end? (one word)")
  (accept "bend") (accept "a bend")
  (wrong-if "hitch" "A hitch ties a rope to a thing. Joining two ropes is the job of a bend.")
  (hint "It is a short word that sounds like what you do to a stick.")
  (hint "It starts with b."))
```

```check
(choice
  (ask "A tent's rope is tied to a peg in the ground. What kind of knot ties it to the peg?")
  (right "A hitch")
  (wrong "A stopper"
    "A stopper only makes a lump. To hold on to the peg, the rope must be tied round it: a hitch.")
  (wrong "A bend"
    "There is only one rope here, tied to a peg. A bend needs two ropes.")
  (hint "The rope is tied to a thing."))
```

---

```check
(choice
  (ask "Why is it useful to know the 4 kinds of knot?")
  (right "Knowing the job tells you which kind of knot to look for")
  (wrong "Every knot of one kind is tied the same way"
    "Each kind has many different knots. The kind only tells you the job the knot does.")
  (wrong "A knot of any kind does any job well"
    "A knot made for one job can fail at another. Choose a knot made for your job.")
  (hint "Think about choosing a knot before you tie it."))
```

So: a stopper makes a lump, a bend joins ropes, a hitch ties on to
things, and a loop knot makes a loop.

# Lecture

## What is the job?

Think of a toolbox. A hammer and a saw are both tools, but they do
different jobs. Knots are like that. They are sorted by the job they do.

There are four main jobs. A stopper makes a lump. A bend joins two
ropes. A hitch ties a rope to a thing. A loop knot makes a loop.

So when you need a knot, ask first: what is the job?

```figure
(define (lump x y) (circle x y 10 'ink) (circle x y 6 'grey))
(define (cell k x y)
  (cond
    ((= k 0)
     (rect (+ x 60) (+ y 22) 10 44 'earth) (frame (+ x 60) (+ y 22) 10 44 'ink 1.5)
     (kn-rope (list (+ x 8) (+ y 44) (+ x 122) (+ y 44)) 2)
     (lump (+ x 84) (+ y 44))
     (text (+ x 65) (+ y 92) "stopper" 'centre 'small 'bold))
    ((= k 1)
     (kn-rope (list (+ x 8) (+ y 40) (+ x 62) (+ y 44)) 2)
     (kn-rope (list (+ x 122) (+ y 48) (+ x 68) (+ y 44)) 2)
     (lump (+ x 65) (+ y 44))
     (text (+ x 65) (+ y 92) "bend" 'centre 'small 'bold))
    ((= k 2)
     (rect (+ x 92) (+ y 14) 18 60 'earth) (frame (+ x 92) (+ y 14) 18 60 'ink 1.5)
     (kn-rope (list (+ x 8) (+ y 44) (+ x 88) (+ y 44)) 2)
     (lump (+ x 93) (+ y 44))
     (text (+ x 65) (+ y 92) "hitch" 'centre 'small 'bold))
    (else
     (kn-rope (list (+ x 8) (+ y 44) (+ x 48) (+ y 44)) 2)
     (kn-rope (list (+ x 56) (+ y 40) (+ x 80) (+ y 20) (+ x 112) (+ y 26) (+ x 120) (+ y 44)
                    (+ x 112) (+ y 62) (+ x 80) (+ y 68) (+ x 56) (+ y 48)) 7)
     (lump (+ x 54) (+ y 44))
     (text (+ x 65) (+ y 92) "loop knot" 'centre 'small 'bold))))
(if (< (said) 1) (text 160 125 "What is the job?" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin (cell 0 25 28) (cell 1 165 28) (cell 2 25 118) (cell 3 165 118)))
```

---

## The stopper

A stopper makes a lump in the end of a rope. In these pictures, the
round lump stands for the knot.

Now pull the rope back through the hole. The lump comes up to the board
and stops. It is too big to fit through.

You use a stopper when you sew. A knot in the end of the thread stops
it pulling out of the cloth. A knot in a cord stops a bead sliding off.

```figure
(define (lump x y) (circle x y 13 'ink) (circle x y 9 'grey))
(define t (modulo (seconds) 4))
(define lx (if (>= (said) 1) (+ 185 (* 75 (- 1 (if (< t 2) (/ t 2) 1)))) 260))
(still
  (rect 150 40 18 150 'earth) (frame 150 40 18 150 'ink 1.5)
  (text 159 212 "board with a hole" 'centre 'small))
(kn-rope (list 20 115 lx 115) 2)
(lump lx 115)
(if (>= (said) 1)
  (begin (arrow 90 92 40 92 'ink 1.2) (text 65 82 "pull" 'centre 'small)))
```

---

## The bend

A bend joins two ropes, end to end. Rope 1 and rope 2 become one long
rope.

Say your rope is too short to reach. Tie on a second rope with a bend,
and now it reaches.

A bend is tied with the ends of both ropes. The knot sits in the
middle, where they meet.

```figure
(still
  (kn-rope '(20 110 150 115) 2) (kn-rope '(300 125 170 115) 2)
  (circle 160 115 13 'ink) (circle 160 115 9 'grey)
  (text 60 95 "rope 1" 'centre 'small)
  (text 260 150 "rope 2" 'centre 'small))
(if (>= (said) 1)
  (begin
    (line 22 180 298 180 'ink 1) (line 22 174 22 186 'ink 1) (line 298 174 298 186 'ink 1)
    (text 160 205 "one long rope" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin (text 160 62 "the knot" 'centre 'small) (arrow 160 68 160 96 'ink 1)))
```

---

## The hitch

A hitch ties a rope to a thing. The thing can be a post, a ring, a rail
or a tree.

You tie a boat's rope to a ring on a dock with a hitch. You tie a
tent's rope to a peg with a hitch, too.

Here is a way to tell. A bend has two ropes. A hitch has one rope and a
thing.

```figure
(still
  (rect 200 30 36 170 'earth) (frame 200 30 36 170 'ink 1.5)
  (kn-rope '(20 110 190 110) 2)
  (circle 196 110 13 'ink) (circle 196 110 9 'grey)
  (text 218 216 "post" 'centre 'small))
(if (>= (said) 1) (text 100 80 "boat to a ring, tent to a peg" 'centre 'tiny))
(if (>= (said) 2) (text 100 160 "one rope and a thing" 'centre 'small 'bold))
```

---

## The loop knot

A loop knot makes a loop in the rope. You can drop the loop over a post
or a hook.

The loop stays the same size when you pull the rope. That is the whole
point.

Some other knots make a loop that slides smaller when you pull. That is
a different job. You meet one at the end of this course.

```figure
(still
  (kn-rope '(20 110 120 110) 2)
  (kn-rope '(130 104 200 60 270 80 285 115 270 150 200 170 130 126) 7)
  (circle 125 115 13 'ink) (circle 125 115 9 'grey)
  (text 210 120 "loop" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (arrow 70 90 25 90 'ink 1.2)
    (text 48 80 "pull" 'centre 'small)
    (text 205 210 "it stays the same size" 'centre 'small)))
(if (>= (said) 2) (text 160 40 "a loop that slides: the last lesson" 'centre 'tiny))
```

---

## Choose by the job

Here is the mistake people make. They know one knot, so they use it for
every job.

But a knot made for one job can fail at another. A stopper holds on to
nothing. It is only a lump in the end.

And each kind has many knots in it. The kind tells you the job. Then
you pick a knot of that kind.

```figure
(still
  (text 30 40 "job" 'left 'small 'bold)
  (text 200 40 "kind" 'left 'small 'bold)
  (line 30 48 290 48 'ink 1)
  (text 30 75 "a lump in the end" 'left 'small) (text 200 75 "stopper" 'left 'small)
  (text 30 105 "join two ropes" 'left 'small) (text 200 105 "bend" 'left 'small)
  (text 30 135 "tie to a thing" 'left 'small) (text 200 135 "hitch" 'left 'small)
  (text 30 165 "a loop that stays" 'left 'small) (text 200 165 "loop knot" 'left 'small))
(if (= (said) 1) (text 160 200 "a stopper cannot hold a post" 'centre 'small))
(if (>= (said) 2) (text 160 200 "first the kind, then the knot" 'centre 'small 'bold))
```

---

## Which kind? Slowly

Let us try some jobs, one at a time. A bead must not slide off the end
of a cord. The knot only needs to be a lump, so it is a stopper.

Next, you tie a boat to a ring on a dock. That is one rope and a thing.
So it is a hitch.

Next, two short ropes must make one long one. Two ropes joined: a bend.

Last, you need a loop to hang over a hook, and it must keep its size.
That is a loop knot.

```figure
(still (text 160 40 "Which kind?" 'centre 'body 'bold))
(text 40 80 "bead on a cord: stopper" 'left 'small)
(if (>= (said) 1) (text 40 115 "boat to a ring: hitch" 'left 'small))
(if (>= (said) 2) (text 40 150 "two short ropes: bend" 'left 'small))
(if (>= (said) 3) (text 40 185 "a loop for a hook: loop knot" 'left 'small))
```

---

## The plan

This course goes through the four kinds in order. First stoppers, then
bends, then hitches, then loop knots.

For each knot, you will learn how to tie it, what it is good at, and
where it is weak.

So: a stopper makes a lump, a bend joins ropes, a hitch ties on to
things, and a loop knot makes a loop.

```figure
(define (lump x y) (circle x y 10 'ink) (circle x y 6 'grey))
(define (cell k x y)
  (cond
    ((= k 0)
     (rect (+ x 60) (+ y 22) 10 44 'earth) (frame (+ x 60) (+ y 22) 10 44 'ink 1.5)
     (kn-rope (list (+ x 8) (+ y 44) (+ x 122) (+ y 44)) 2)
     (lump (+ x 84) (+ y 44))
     (text (+ x 65) (+ y 92) "1 stopper" 'centre 'small 'bold))
    ((= k 1)
     (kn-rope (list (+ x 8) (+ y 40) (+ x 62) (+ y 44)) 2)
     (kn-rope (list (+ x 122) (+ y 48) (+ x 68) (+ y 44)) 2)
     (lump (+ x 65) (+ y 44))
     (text (+ x 65) (+ y 92) "2 bend" 'centre 'small 'bold))
    ((= k 2)
     (rect (+ x 92) (+ y 14) 18 60 'earth) (frame (+ x 92) (+ y 14) 18 60 'ink 1.5)
     (kn-rope (list (+ x 8) (+ y 44) (+ x 88) (+ y 44)) 2)
     (lump (+ x 93) (+ y 44))
     (text (+ x 65) (+ y 92) "3 hitch" 'centre 'small 'bold))
    (else
     (kn-rope (list (+ x 8) (+ y 44) (+ x 48) (+ y 44)) 2)
     (kn-rope (list (+ x 56) (+ y 40) (+ x 80) (+ y 20) (+ x 112) (+ y 26) (+ x 120) (+ y 44)
                    (+ x 112) (+ y 62) (+ x 80) (+ y 68) (+ x 56) (+ y 48)) 7)
     (lump (+ x 54) (+ y 44))
     (text (+ x 65) (+ y 92) "4 loop knot" 'centre 'small 'bold))))
(still (cell 0 25 28) (cell 1 165 28) (cell 2 25 118) (cell 3 165 118))
```
