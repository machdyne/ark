# Half hitches and a round turn

```lesson
(objective "Tie a half hitch, two half hitches, and a round turn and two half hitches.")
(minutes 20)
(keywords "half hitch" "two half hitches" "round turn")
```

The **half hitch** is the simplest hitch: take the end once round the
rail or post, then tuck it **under the standing part**. The pull on
the standing part pinches the end against the rail.

```figure
(define s (slider 'step 1 2 1 "Step" 1))
(define t '(186 116 188 152 168 146 150 126 118 110))
(if (= s 2) (kn-rope t 5))
(rect 10 100 300 40 'grey) (frame 10 100 300 40 'ink 1.5)
(if (= s 2)
    (begin (circle 118 110 6 'ink) (kn-over t 2) (kn-over t 3) (kn-over t 4)))
(kn-rope '(150 226 150 104) 2)
(if (= s 1) (begin (arrow 156 92 190 150 'ink 1) (arrow 190 150 130 112 'ink 1.2)))
(text 300 92 "rail" 'right 'tiny)
(text 160 200 "standing part" 'left 'tiny)
(caption (list-ref '("1: up in front, over the top, round behind" "2: out under, then tucked under the standing part") (- s 1)))
```

```sources
(source "The Ashley Book of Knots, Clifford W. Ashley (Doubleday, 1944): the half hitch, two half hitches, and the round turn and two half hitches")
```

```check
(choice
  (ask "In a half hitch, what holds the end in place?")
  (right "The standing part pinches it against the rail")
  (wrong "The end is tied in a knot of its own"
    "There is no extra knot. The end is only tucked under the standing part, and the pull on the standing part holds it.")
  (wrong "Nothing: it just hangs over the rail"
    "Look at step 2: the end goes under the standing part, which presses it against the rail.")
  (hint "Look at step 2. What lies on top of the end?"))
```

---

## Two half hitches

One half hitch on its own slips easily. So it is mostly used to finish
other knots.

**Two half hitches** are a much better hitch. Take the end round the
post, then tie a half hitch **round the standing part**, and a second
one the same way next to it. Push them up snug.

The two must go round the same way. Then together they make a clove
hitch round the standing part.

```check
(choice
  (ask "You tie two half hitches round the standing part, but the second one goes round the other way. What is wrong?")
  (right "Both must go round the same way, or they do not lock together")
  (wrong "Nothing: either way is the same"
    "The direction matters. Two half hitches the same way make a clove hitch round the standing part, which holds.")
  (wrong "You need a third half hitch the other way"
    "Two half hitches the same way are enough. Tie the second one the same way as the first.")
  (hint "The lesson says how the two must go round."))
```

---

## A round turn

A **round turn** is the rope going all the way round a post or rail,
so that it passes round it **twice**.

```figure
(define u '(162 118 178 156 190 140 196 104))
(define v '(205 118 218 158 225 190 226 214))
(kn-rope u 4) (kn-rope v 4)
(rect 10 100 300 40 'grey) (frame 10 100 300 40 'ink 1.5)
(kn-rope '(150 214 150 104) 2)
(kn-over u 2) (kn-over u 3)
(text 300 92 "rail" 'right 'tiny)
(text 142 200 "standing part" 'right 'tiny)
(text 236 200 "end" 'left 'tiny)
(caption "A round turn: twice round the rail.")
```

The round turn takes the pull, so the knot after it holds easily. It
also lets you hold a pulling load with one hand while you tie.

```check
(choice
  (ask "How many times does the rope pass round the rail in a round turn?")
  (right "Twice")
  (wrong "Once"
    "Once round is a single turn. A round turn goes round again, so the rope passes round twice.")
  (wrong "Three times"
    "Two passes are enough for a round turn.")
  (hint "Count the parts of the rope that cross the front of the rail in the figure."))
```

---

## Round turn and two half hitches

Put the two together: a **round turn** on the post, then **two half
hitches** round the standing part. This is one of the most useful
hitches there is, for tying a rope to a ring, a post or a tree. It is
secure, and easy to untie even after a heavy pull.

```check
(choice
  (ask "You need to tie a rope to a ring and leave it pulling hard for a day. Which hitch is best?")
  (right "A round turn and two half hitches")
  (wrong "A single half hitch"
    "A single half hitch slips easily. For a hard, long pull, use a round turn and two half hitches.")
  (wrong "A clove hitch"
    "A clove hitch can slip or work loose when the pull changes. The round turn and two half hitches is more secure.")
  (hint "Which one is secure and still easy to untie?"))
```

---

## Practice

```check
(text
  (ask "What do you call the rope going twice round a post, before the hitches? (2 words)")
  (accept "round turn") (accept "a round turn")
  (wrong-if "half hitch" "A half hitch is tucked under the standing part. Going twice round the post is a round turn.")
  (hint "It goes round, and then turns again.")
  (hint "Round ..."))
```

```check
(choice
  (ask "Two half hitches are tied round what?")
  (right "Round the standing part")
  (wrong "Round the post, twice"
    "Going twice round the post is the round turn. The two half hitches are tied round the standing part.")
  (wrong "Round each other"
    "Each half hitch goes round the standing part. They sit next to each other on it.")
  (hint "After the end goes round the post, it comes back to which part of the rope?"))
```

---

So: a half hitch tucks the end under the standing part; two half
hitches go round the standing part the same way; a round turn is
twice round the post.

# Lecture

## The half hitch

The half hitch is the simplest hitch of all. Take the end once round
the rail: up in front, over the top, and down behind.

Bring it out under the rail. Then tuck it under the standing part.

Now pull the standing part. It presses down on the end and pinches it
against the rail.

```figure
(define t '(186 116 188 152 168 146 150 126 118 110))
(define s (if (>= (said) 1) 2 1))
(still
  (text 296 92 "rail" 'right 'small)
  (text 140 200 "standing part" 'right 'tiny))
(if (= s 2) (kn-rope t 5))
(rect 10 100 300 40 'grey) (frame 10 100 300 40 'ink 1.5)
(if (= s 2) (begin (circle 118 110 6 'ink) (kn-over t 2) (kn-over t 3) (kn-over t 4)))
(kn-rope '(150 226 150 104) 2)
(if (= s 1) (begin (arrow 156 92 190 150 'ink 1) (arrow 190 150 130 112 'ink 1.2)))
(if (>= (said) 2)
  (begin
    (arrow 168 175 168 215 'ink 1.2)
    (text 178 200 "pull" 'left 'small)
    (ring 150 124 13 'warm 2)
    (text 230 60 "the end is pinched" 'centre 'tiny 'bold)))
```

---

## Only a start

One half hitch on its own slips easily. Pull hard, and the end can work
out.

So you will mostly use it to finish other knots. It locks them, so they
cannot slide.

In the next lesson, a half hitch locks the taut-line hitch. In the last
lesson, two half hitches lock a slip knot round a parcel.

```figure
(still (text 160 45 "One half hitch" 'centre 'body 'bold))
(text 160 85 "on its own: it slips" 'centre 'small)
(if (>= (said) 1) (text 160 120 "used to finish other knots" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 160 "next: the taut-line hitch" 'centre 'small)
    (text 160 185 "last: the slip knot" 'centre 'small)))
```

---

## Two half hitches

Two half hitches make a much better hitch. Take the end round the post
first.

Then tie a half hitch round the standing part. That means round your
own rope, not round the post.

Tie a second one next to it, the same way. Push them both up snug.

```figure
(define (lump x y) (circle x y 10 'ink) (circle x y 6 'grey))
(still (text 296 92 "rail" 'right 'small))
(if (< (said) 1)
  (kn-rope '(198 118 202 152 208 190 212 214) 4)
  (kn-rope '(198 118 202 152 205 175 182 186 158 186) 5))
(rect 10 100 300 40 'grey) (frame 10 100 300 40 'ink 1.5)
(kn-rope '(150 226 150 104) 2)
(if (>= (said) 1)
  (begin
    (lump 150 184)
    (text 130 189 "1" 'right 'small 'bold)
    (text 230 60 "lump: a half hitch" 'centre 'tiny)
    (text 240 215 "round the standing part" 'centre 'tiny)))
(if (>= (said) 2)
  (begin
    (lump 150 206)
    (text 130 211 "2" 'right 'small 'bold)
    (text 230 76 "a second, the same way" 'centre 'tiny 'bold)))
```

---

## The same way round

Here is the mistake people make. The two half hitches must go round the
same way.

Tied the same way, they lock together. In fact, two half hitches the
same way make a clove hitch, round the standing part.

If the second one goes the other way, they do not lock together. Untie
it, and tie it again the same way as the first.

```figure
(define (rot p)
  (if (null? p) '()
      (cons (+ 40 (cadr p)) (cons (- 280 (car p)) (rot (cddr p))))))
(define r2 (rot '(198 118 198 152 176 148 112 100)))
(define r3 (rot '(116 118 114 152 126 148 128 100 128 20)))
(define sp (rot '(150 226 150 104)))
(still
  (text 80 40 "both the same way" 'centre 'tiny 'bold)
  (text 160 216 "standing part" 'centre 'small)
  (text 296 118 "from the post" 'right 'tiny))
(if (>= (said) 1)
  (begin
    (kn-rope r2 4) (kn-rope r3 5)))
(rect 140 30 40 170 'grey) (frame 140 30 40 170 'ink 1.5)
(kn-rope sp 2)
(if (>= (said) 1)
  (begin
    (kn-over r3 2) (kn-over r3 3) (kn-over r3 4)
    (kn-over r2 2) (kn-over r2 3)
    (text 250 40 "a clove hitch round" 'centre 'tiny)
    (text 250 52 "the standing part" 'centre 'tiny)))
(if (>= (said) 2) (text 80 205 "other way: no lock" 'centre 'tiny 'bold))
```

---

## A round turn

A round turn is the rope going all the way round a post or rail, so it
passes round it twice.

Count the parts of rope across the front of the rail. There are two.

Do not mix this up with two half hitches. The round turn goes round the
post. The half hitches go round the standing part.

```figure
(define u '(162 118 178 156 190 140 196 104))
(define v '(205 118 218 158 225 190 226 214))
(still
  (kn-rope u 4) (kn-rope v 4)
  (rect 10 100 300 40 'grey) (frame 10 100 300 40 'ink 1.5)
  (kn-rope '(150 214 150 104) 2)
  (kn-over u 2) (kn-over u 3)
  (text 296 92 "rail" 'right 'small)
  (text 140 205 "standing part" 'right 'small)
  (text 236 205 "end" 'left 'small)
  (text 160 50 "twice round the rail" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (ring 150 124 12 'warm 2) (ring 191 124 12 'warm 2)
    (text 150 92 "1" 'centre 'small 'bold)
    (text 191 92 "2" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 70 "half hitches go round the standing part" 'centre 'tiny))
```

---

## Why a round turn helps

Why go round twice? The round turn takes the pull. The rope rubs on the
rail, and that rubbing holds most of the pull.

So the knot you tie after it has an easy job.

It also helps while you tie. With a round turn on the post, you can
hold a pulling rope with one hand, and tie with the other.

```figure
(define u '(162 118 178 156 190 140 196 104))
(define v '(205 118 218 158 225 190 226 214))
(still
  (kn-rope u 4) (kn-rope v 4)
  (rect 10 100 300 40 'grey) (frame 10 100 300 40 'ink 1.5)
  (kn-rope '(150 214 150 104) 2)
  (kn-over u 2) (kn-over u 3)
  (arrow 130 170 130 215 'ink 1.2)
  (text 120 200 "pull" 'right 'small))
(text 160 50 "the rail takes most of the pull" 'centre 'small)
(if (>= (said) 1) (text 160 72 "the knot after it has an easy job" 'centre 'tiny))
(if (>= (said) 2) (text 238 190 "hold the end" 'left 'tiny 'bold))
```

---

## Round turn and two half hitches

Now put them together. First a round turn on the post. Then two half
hitches round the standing part.

This is one of the most useful hitches there is. Use it to tie a rope
to a ring, a post or a tree.

It is secure. And even after a heavy pull, it is easy to untie. That
is a handy pair.

Try one slowly now. Round the post, round again, then one half hitch,
then a second the same way. Push them snug.

```figure
(define (lump x y) (circle x y 10 'ink) (circle x y 6 'grey))
(define u '(162 118 178 156 190 140 196 104))
(define v '(205 118 218 158 222 180 196 194 160 194))
(still
  (kn-rope u 4) (kn-rope v 5)
  (rect 10 100 300 40 'grey) (frame 10 100 300 40 'ink 1.5)
  (kn-rope '(150 214 150 104) 2)
  (kn-over u 2) (kn-over u 3)
  (lump 150 180) (lump 150 202)
  (text 240 70 "round turn" 'centre 'small)
  (arrow 228 76 200 100 'ink 1)
  (text 132 194 "two half hitches" 'right 'tiny))
(if (>= (said) 1) (text 120 40 "a ring, a post, a tree" 'centre 'tiny))
(if (>= (said) 2) (text 120 54 "secure; easy to untie" 'centre 'tiny 'bold))
```

---

## Hitches so far

So: a half hitch tucks the end under the standing part. On its own, it
slips.

Two half hitches go round the standing part, both the same way. A round
turn goes twice round the post.

Together, a round turn and two half hitches tie a rope to a ring, post
or tree. It holds well, and it still unties easily.

```figure
(still (text 160 40 "Hitches so far" 'centre 'body 'bold))
(text 30 80 "half hitch: tucked under" 'left 'small)
(if (>= (said) 1)
  (begin
    (text 30 115 "two half hitches: same way" 'left 'small)
    (text 30 150 "round turn: twice round" 'left 'small)))
(if (>= (said) 2) (text 30 185 "together: holds, unties easily" 'left 'small 'bold))
```
