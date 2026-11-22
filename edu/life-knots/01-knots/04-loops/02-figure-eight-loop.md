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
