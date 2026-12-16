# The figure-eight loop

```lesson
(objective "Tie a figure-eight loop and say when to choose it over a bowline.")
(minutes 20)
(keywords "figure-eight loop")
```

The **figure-eight loop** is a figure-eight knot tied with a doubled
rope. Where the end of a figure-eight knot comes out, a loop comes out
instead.

1. Make a long bight. Hold its 2 sides together: the rope is doubled.
2. Make a loop with the doubled rope, the bight **over** the standing
   parts.
3. Take the bight round **behind** the standing parts.
4. Bring it down **through the loop from the front**. The bight is now
   your loop.

```figure
(define s (slider 'step 1 3 1 "Step" 1))
(define c '(6 109 98 109 132 109 174 109 219 100 219 46 174 24 130 46 130 136 96 143 94 67 128 65 166 75 170 111 176 155))
(define r3 '(6 116 98 116 132 116 175 115 225 104 225 43 174 16 123 44 123 133 103 140 101 69 127 71 160 79 163 112 169 156 168 163 162 164 151 188 169 210 199 207 210 182 192 160 187 161 184 154 177 110 172 70 129 59 87 65 90 146 137 138 137 49 174 30 212 50 212 96 174 103 132 102 98 102 6 102))
(define r (cond ((= s 1) (kn-dbl r3 9 130 147)) ((= s 2) (kn-dbl r3 11 93 56)) (else r3)))
(kn-rope r (/ (length r) 2))
(for-each (lambda (i) (kn-over r i)) (list-ref '((8 10) (1 8 14) (1 3 8 11 26 29)) (- s 1)))
(if (= s 1) (kn-guide c 8 10))
(if (= s 2) (kn-guide c 10 14))
(text 8 94 "standing part" 'left 'tiny)
(text 8 132 "end" 'left 'tiny)
(if (= s 1) (text 146 155 "bight" 'left 'tiny))
(if (= s 3) (text 222 190 "loop" 'left 'tiny))
(caption (list-ref '("1: a loop in the doubled rope" "2: round behind the standing parts" "3: down through the loop from the front") (- s 1)))
```

```sources
(source "The Ashley Book of Knots, Clifford W. Ashley (Doubleday, 1944): the figure-eight loop")
```

```check
(choice
  (ask "A figure-eight loop is a figure-eight knot tied with what?")
  (right "A bight: the rope doubled")
  (wrong "Two different ropes"
    "Two ropes are joined by a bend. The figure-eight loop is tied in one rope, doubled into a bight.")
  (wrong "The working end alone"
    "With the end alone you get a plain figure-eight knot, a stopper. Doubling the rope first is what gives the loop.")
  (hint "Look at step 1: how many parts of rope lie side by side?"))
```

---

## Check it by its look

Pull each of the 4 parts that come out of the knot, one at a time,
until the knot is snug.

Then look at it. A good figure-eight loop is a figure-eight made of 2
parts lying **side by side** all the way through, like a road with 2
lanes. If the 2 parts cross each other inside the knot, untie it and
tie it again.

```check
(choice
  (ask "You check your figure-eight loop. What should you see?")
  (right "A figure-eight shape, made of 2 parts side by side all the way")
  (wrong "A figure-eight shape, with the 2 parts crossing each other inside it"
    "The 2 parts should lie side by side all the way through, like 2 lanes of a road. If they cross, tie it again.")
  (wrong "A small knot with a long tail and no loop"
    "The figure-eight loop always has its loop: the bight that came through. Without a loop, it is a different knot.")
  (hint "Think of a road with 2 lanes."))
```

---

## Figure-eight loop or bowline?

Both make a loop that keeps its size. They differ in 2 ways:

- The figure-eight loop does **not** easily shake loose when the loop
  is slack. The bowline can.
- After a heavy pull, the figure-eight loop can be hard to untie. The
  bowline stays easy to untie.

So choose the figure-eight loop when the loop must stay tied, even
slack and shaken. Choose the bowline when you must untie it easily
after a heavy pull.

```check
(choice
  (ask "A loop will hang slack on a hook and flap in the wind for weeks. Which knot do you choose?")
  (right "The figure-eight loop")
  (wrong "The bowline"
    "A bowline can shake loose when its loop is slack and shaken about. The figure-eight loop holds better then.")
  (hint "Which of the two can shake loose when slack?"))
```

---

## In the middle of a rope

A figure-eight loop starts from a bight, not from the end. So you can
tie one in the middle of a rope too, without using the end at all.

```check
(choice
  (ask "Why can you tie a figure-eight loop in the middle of a long rope?")
  (right "It is tied with a bight, so it does not need the end")
  (wrong "Because it is a bend"
    "A bend joins two ropes. The figure-eight loop is a loop knot, tied with a bight of one rope.")
  (wrong "You cannot: it needs the end of the rope"
    "A plain figure-eight knot needs the end, but the loop is tied with a doubled bight. A bight can be anywhere along the rope.")
  (hint "What do you start with: the end, or a bight?"))
```

---

## Practice

```check
(choice
  (ask "You will hang a heavy load from a loop for an hour, and then you must untie it quickly. Which knot do you choose?")
  (right "The bowline")
  (wrong "The figure-eight loop"
    "After a heavy pull, the figure-eight loop can be hard to untie. The bowline stays easy to untie.")
  (hint "Which of the two is easier to untie after a heavy pull?"))
```

```check
(choice
  (ask "In step 3 of the figure, the doubled bight goes through the loop. From which side does it go in?")
  (right "From the front")
  (wrong "From behind"
    "Look at step 3: the bight first goes round behind the standing parts, then comes down through the loop from the front.")
  (hint "It is the same as the last move of a plain figure-eight knot."))
```

---

```check
(text
  (ask "A figure-eight loop is made from a doubled rope. What do you call the U-shaped fold you start with? (one word)")
  (accept "bight") (accept "a bight")
  (wrong-if "loop" "A loop crosses itself. The U-shaped fold you start with has no crossing: it is a bight.")
  (hint "It sounds like bite.")
  (hint "It starts with b."))
```

So: the figure-eight loop is a figure-eight knot tied with a bight; it
stays tied when slack, but it is harder to untie than a bowline.

# Lecture

## A figure-eight, doubled

You already know the figure-eight knot. It is a stopper, tied in the
end of a rope.

Now tie the very same knot, but with the rope doubled. Where the end
used to come out, a loop comes out instead. That is the figure-eight
loop.

It is a loop knot. Its loop keeps its size, like the bowline's.

```figure
(define r8 '(20 160 80 160 120 160 170 160 222 148 222 78 170 48 118 78 118 195 78 205 75 105 100 100 160 115 172 220))
(define r3 '(6 116 98 116 132 116 175 115 225 104 225 43 174 16 123 44 123 133 103 140 101 69 127 71 160 79 163 112 169 156 168 163 162 164 151 188 169 210 199 207 210 182 192 160 187 161 184 154 177 110 172 70 129 59 87 65 90 146 137 138 137 49 174 30 212 50 212 96 174 103 132 102 98 102 6 102))
(if (< (said) 1)
  (begin
    (kn-rope r8 14) (kn-over r8 1) (kn-over r8 3)
    (text 265 40 "stopper" 'centre 'small 'bold))
  (begin
    (kn-rope r3 (/ (length r3) 2))
    (for-each (lambda (i) (kn-over r3 i)) '(1 3 8 11 26 29))
    (text 222 190 "loop" 'left 'tiny 'bold)
    (text 22 205 "figure-eight loop" 'left 'tiny 'bold)))
(if (>= (said) 2) (text 22 40 "a loop knot" 'left 'tiny))
```

---

## Start with a bight

Make a long bight near the end. Hold its two sides together. Now the
rope is doubled.

Treat the doubled rope as if it were one rope. The bight is your
working end.

Make a loop with it. The bight goes over the standing parts, just as
the end did in the plain knot.

```figure
(define r3 '(6 116 98 116 132 116 175 115 225 104 225 43 174 16 123 44 123 133 103 140 101 69 127 71 160 79 163 112 169 156 168 163 162 164 151 188 169 210 199 207 210 182 192 160 187 161 184 154 177 110 172 70 129 59 87 65 90 146 137 138 137 49 174 30 212 50 212 96 174 103 132 102 98 102 6 102))
(define c '(6 109 98 109 132 109 174 109 219 100 219 46 174 24 130 46 130 136 96 143 94 67 128 65 166 75 170 111 176 155))
(still
  (text 22 92 "standing part" 'left 'tiny)
  (text 22 134 "end" 'left 'tiny))
(if (< (said) 2)
  (begin
    (kn-rope '(6 116 170 116 190 109 170 102 6 102) 5)
    (text 200 113 "bight" 'left 'tiny 'bold))
  (let ((r (kn-dbl r3 9 130 147)))
    (kn-rope r (/ (length r) 2))
    (kn-over r 8) (kn-over r 10)
    (kn-guide c 8 10)
    (text 146 155 "bight" 'left 'tiny)
    (text 248 200 "bight over" 'centre 'tiny 'bold)
    (text 248 212 "the standing parts" 'centre 'tiny 'bold)))
(if (= (said) 1) (text 160 60 "use it like one rope" 'centre 'small))
```

---

## Round and through

Take the bight round behind the standing parts.

Then bring it down through the loop, from the front.

The bight is now your loop. Look how every part of the knot has a twin
lying next to it.

```figure
(define r3 '(6 116 98 116 132 116 175 115 225 104 225 43 174 16 123 44 123 133 103 140 101 69 127 71 160 79 163 112 169 156 168 163 162 164 151 188 169 210 199 207 210 182 192 160 187 161 184 154 177 110 172 70 129 59 87 65 90 146 137 138 137 49 174 30 212 50 212 96 174 103 132 102 98 102 6 102))
(define c '(6 109 98 109 132 109 174 109 219 100 219 46 174 24 130 46 130 136 96 143 94 67 128 65 166 75 170 111 176 155))
(still
  (text 22 92 "standing part" 'left 'tiny)
  (text 22 134 "end" 'left 'tiny))
(if (< (said) 1)
  (let ((r (kn-dbl r3 11 93 56)))
    (kn-rope r (/ (length r) 2))
    (kn-over r 1) (kn-over r 8) (kn-over r 14)
    (kn-guide c 10 14)
    (text 22 205 "Step 2: round behind" 'left 'tiny 'bold))
  (begin
    (kn-rope r3 (/ (length r3) 2))
    (for-each (lambda (i) (kn-over r3 i)) '(1 3 8 11 26 29))
    (text 22 205 "Step 3: down through" 'left 'tiny 'bold)))
(if (>= (said) 2) (text 222 190 "loop" 'left 'tiny 'bold))
```

---

## Check it by its look

Now tidy the knot. Pull each of the four parts that come out of it, one
at a time, until it is snug.

Two of those parts are the standing part and the end. The other two are
the sides of the loop.

Then look at it. A good figure-eight loop is a figure-eight made of two
parts lying side by side all the way through, like a road with two
lanes.

```figure
(define r3 '(6 116 98 116 132 116 175 115 225 104 225 43 174 16 123 44 123 133 103 140 101 69 127 71 160 79 163 112 169 156 168 163 162 164 151 188 169 210 199 207 210 182 192 160 187 161 184 154 177 110 172 70 129 59 87 65 90 146 137 138 137 49 174 30 212 50 212 96 174 103 132 102 98 102 6 102))
(still
  (kn-rope r3 (/ (length r3) 2))
  (for-each (lambda (i) (kn-over r3 i)) '(1 3 8 11 26 29))
  (text 22 40 "pull each part" 'left 'tiny))
(if (>= (said) 1)
  (begin
    (text 22 92 "standing part" 'left 'tiny)
    (text 22 134 "end" 'left 'tiny)
    (text 222 190 "loop:" 'left 'tiny)
    (text 222 202 "2 sides" 'left 'tiny)))
(if (>= (said) 2) (text 22 205 "two lanes, side by side" 'left 'tiny 'bold))
```

---

## If the lanes cross

Here is the mistake to look for. Somewhere inside the knot, the two
parts cross over each other.

Then the lanes are tangled, and it is not a good figure-eight loop.

The fix is easy. Untie it, and tie it again, keeping the two parts side
by side as you go.

```figure
(define (wav x0 cross off)
  (let loop ((i 10) (acc '()))
    (if (< i 0) acc
        (let* ((x (+ x0 (* 11 i)))
               (o (if cross (* off (cos (/ (* pi i) 10))) off))
               (y (+ 120 (* 22 (sin (* i 0.6))) o)))
          (loop (- i 1) (cons x (cons y acc)))))))
(still
  (path (wav 30 #f 7) 'ink 2.5) (path (wav 30 #f -7) 'ink 2.5)
  (path (wav 180 #t 7) 'ink 2.5) (path (wav 180 #t -7) 'ink 2.5)
  (text 85 190 "side by side: good" 'centre 'small)
  (text 235 190 "crossed: tie again" 'centre 'small))
(if (>= (said) 1) (text 235 60 "tangled lanes" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 214 "untie it and tie it again" 'centre 'small 'bold))
```

---

## Figure-eight loop or bowline?

Both knots make a loop that keeps its size. But they differ in two
ways.

The figure-eight loop does not easily shake loose when the loop is
slack. The bowline can.

After a heavy pull, the figure-eight loop can be hard to untie. The
bowline stays easy to untie.

```figure
(still
  (text 90 50 "figure-eight loop" 'centre 'small 'bold)
  (text 235 50 "bowline" 'centre 'small 'bold)
  (line 160 36 160 200 'ink 1)
  (line 25 58 295 58 'ink 1)
  (text 90 90 "loop keeps its size" 'centre 'tiny)
  (text 235 90 "loop keeps its size" 'centre 'tiny))
(if (>= (said) 1)
  (begin
    (text 90 130 "slack: stays tied" 'centre 'tiny 'bold)
    (text 235 130 "slack: can shake loose" 'centre 'tiny)))
(if (>= (said) 2)
  (begin
    (text 90 165 "after a heavy pull:" 'centre 'tiny)
    (text 90 177 "hard to untie" 'centre 'tiny)
    (text 235 165 "after a heavy pull:" 'centre 'tiny)
    (text 235 177 "easy to untie" 'centre 'tiny 'bold)))
```

---

## Choosing, slowly

Let us choose, one job at a time. A loop will hang slack on a hook and
flap in the wind for weeks. It must not shake loose. So: the
figure-eight loop.

Now a heavy bag hangs from a loop for an hour. Then you must untie it
quickly. So: the bowline.

And remember: knots for climbing, or for holding a person, are not in
this course.

```figure
(still (text 160 40 "Which loop?" 'centre 'body 'bold))
(text 30 80 "slack, flapping for weeks:" 'left 'small)
(text 50 98 "figure-eight loop" 'left 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 30 135 "heavy bag, untie quickly:" 'left 'small)
    (text 50 153 "bowline" 'left 'small 'bold)))
(if (>= (said) 2) (text 160 200 "climbing or holding a person: not here" 'centre 'tiny 'bold))
```

---

## In the middle of a rope

One more thing. A figure-eight loop starts from a bight, not from the
end.

A bight can be anywhere along the rope. So you can tie a figure-eight
loop in the middle of a long rope, without using the end at all.

So: a figure-eight knot tied with a bight. It stays tied when slack, but
it is harder to untie than a bowline.

```figure
(still
  (kn-rope '(20 100 150 100) 2) (kn-rope '(170 100 300 100) 2)
  (kn-rope '(154 108 130 140 135 180 160 195 185 180 190 140 166 108) 7)
  (circle 160 100 13 'ink) (circle 160 100 9 'grey)
  (text 30 85 "end" 'left 'tiny)
  (text 290 85 "end" 'right 'tiny))
(text 160 40 "it starts from a bight" 'centre 'tiny)
(if (>= (said) 1) (text 160 60 "a loop in the middle" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 216 "stays tied when slack" 'centre 'tiny))
```
