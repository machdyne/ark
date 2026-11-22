# The taut-line hitch

```lesson
(objective "Tie a taut-line hitch and use it to tighten a line that can be adjusted.")
(minutes 20)
(keywords "taut-line hitch")
```

A **taut-line hitch** ties a line round a peg or a rail. You can slide
the knot to make the line tighter or looser. Taut (say "tawt") means
pulled tight.

1. Take the end round the rail and back down beside the standing part.
   The rope now makes a loop round the rail.
2. Wrap the end **2 times round the standing part, inside the loop**,
   working toward the rail.
3. Bring the end down past the 2 turns, on the outside. Wrap it **1 more
   time round the standing part, outside the loop**, and tuck it under
   itself.

```figure
(define s (slider 'step 1 3 1 "Step" 1))
(define t '(178 21 184 49 206 82 208 130 186 150 140 139 110 128 140 117 168 108 140 97 110 86 140 76 170 67 190 86 190 130 182 172 140 181 110 192 140 202 174 207 172 181 160 158))
(define n (list-ref '(4 13 22) (- s 1)))
(kn-rope t n)
(rect 10 12 300 30 'grey) (frame 10 12 300 30 'ink 1.5)
(kn-rope '(140 214 140 16) 2)
(if (> n 6) (kn-over t 5))
(if (> n 10) (kn-over t 9))
(if (> n 17) (begin (kn-over t 16) (kn-over t 15)))
(if (= s 1) (kn-guide t 3 8))
(if (= s 2) (kn-guide t 12 17))
(text 300 9 "rail" 'right 'tiny)
(text 128 216 "standing part" 'right 'tiny)
(if (> s 1) (text 100 104 "2 turns inside" 'right 'tiny))
(if (= s 3) (text 100 196 "1 turn outside" 'right 'tiny))
(caption (list-ref '("1: round the rail and back down" "2: 2 turns inside the loop" "3: 1 turn outside, tucked under itself") (- s 1)))
```

```sources
(source "Scouts BSA Handbook, Boy Scouts of America: the taut-line hitch")
```

```check
(choice
  (ask "After the end goes round the rail, where do the first 2 turns go?")
  (right "Round the standing part, inside the loop")
  (wrong "Round the rail, 2 more times"
    "The rope goes round the rail only once. The turns go round the standing part.")
  (wrong "Round the standing part, outside the loop"
    "Only the last turn goes outside the loop. The first 2 go inside it, toward the rail.")
  (hint "Move the slider to step 2."))
```

---

## The last turn

After the 2 turns, the end comes back down past them, on the outside.
Then it goes once more round the standing part, **outside the loop**,
and tucks under itself.

That last turn is a half hitch round the standing part. It locks the
knot.

```check
(choice
  (ask "What does the last turn, outside the loop, make?")
  (right "A half hitch round the standing part")
  (wrong "A round turn on the rail"
    "The last turn does not go round the rail. It goes round the standing part and tucks under itself: a half hitch.")
  (wrong "A third turn inside the loop"
    "The last turn is outside the loop, farther from the rail than the other 2.")
  (hint "The end goes round the standing part once and tucks under itself."))
```

---

## Tighten the line

Pull the knot snug. Now the line can be adjusted:

- To make the line **tighter**, slide the knot along the standing part,
  **away from** the rail or peg.
- To make it **looser**, slide the knot **toward** the rail or peg.

Let go, and the pull on the line makes the turns grip. The knot stays
where you put it.

```check
(choice
  (ask "A tent's line is a little loose. Which way do you slide its taut-line hitch?")
  (right "Along the standing part, away from the peg")
  (wrong "Along the standing part, toward the peg"
    "Sliding it toward the peg lets out more line, so the line gets looser.")
  (wrong "You cannot slide it: untie it and tie it again"
    "Sliding to adjust the line is what this hitch is for. The turns let it slide, then grip again.")
  (hint "Read the list again: which way makes the line tighter?"))
```

---

## When to use it

Use a taut-line hitch for a line you may want to tighten later: the
lines that hold up a tent, or a line for drying clothes.

```check
(choice
  (ask "You tie a line from a tree to a tent. You want to tighten it later without untying it. Which hitch do you choose?")
  (right "A taut-line hitch")
  (wrong "A clove hitch"
    "A clove hitch is quick, but it is not made to be slid to tighten a line. It can also slip when the pull changes.")
  (wrong "Two half hitches"
    "Two half hitches hold well, but they are not made to slide and grip. The taut-line hitch is.")
  (hint "Which hitch can you slide to make the line tighter?"))
```

---

## Practice

```check
(number
  (ask "How many turns round the standing part go inside the loop?")
  (answer 2)
  (wrong-if 3 "There are 3 turns in all, but only 2 are inside the loop. The third one is outside.")
  (hint "Look at step 2 of the figure."))
```

```check
(choice
  (ask "Where does the end go after the 2 turns inside the loop?")
  (right "Down past them on the outside, then once round outside the loop")
  (wrong "Back round the rail"
    "The end goes round the rail only at the start. After the turns, it stays on the standing part.")
  (wrong "Straight up through the 2 turns"
    "The end passes the turns on the outside. Then it makes one more turn, outside the loop.")
  (hint "Move the slider to step 3."))
```

---

```check
(text
  (ask "To tighten the line, you slide the knot away from the peg. To loosen it, do you slide it away from the peg or toward it? (one word)")
  (accept "toward") (accept "towards") (accept "toward it") (accept "towards it")
  (accept "toward the peg") (accept "towards the peg")
  (wrong-if "away" "Away from the peg makes the line tighter. To loosen it, slide the knot the other way.")
  (hint "It is the other way from tightening.")
  (hint "It starts with t."))
```

So: a taut-line hitch is 2 turns inside the loop and 1 outside; slide
it away from the peg to tighten the line.
