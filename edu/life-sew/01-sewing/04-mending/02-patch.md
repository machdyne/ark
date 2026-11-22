# A patch

```lesson
(objective "Cover a hole or a worn place with a patch, its edges turned under and sewn down.")
(minutes 25)
(keywords "patch (mending)")
```

A **patch** is a piece of cloth sewn over a hole, a tear or a worn
place, to cover it and make it strong again.

Choose patch cloth about as thick as the garment, and wash it first, so
it does not shrink later and pucker the mend. Cut it big enough to reach
past the damage by at least 1/2 inch (1 cm) on every side, plus 1/4 inch
(6 mm) all round to turn under.

```check
(choice
  (ask "Why should the patch reach well past the edges of the hole?")
  (right "The cloth round a hole is often worn thin too, and needs covering")
  (wrong "So the patch is easier to see"
    "Whether it shows is up to the cloth you choose. It reaches past the hole because the cloth round it is usually weak as well.")
  (wrong "It does not need to: exactly the size of the hole is best"
    "Stitches right at the edge of a hole go into weak cloth and tear out. Reach past it into good cloth.")
  (hint "What is the cloth just round a hole usually like?"))
```

---

## Sewing it on

1. Trim the hole to a neat square or rectangle, cutting off the loose,
   ragged threads round it.
2. Fold the patch's edges under 1/4 inch, and press the folds with an
   iron (ask an adult if you are new to irons).
3. Pin the patch over the hole on the right side, straight with the
   garment.
4. Sew all round the folded edge with small slip stitches, or with a
   backstitch close to the edge.
5. On the wrong side, overcast the edges of the hole to the patch, so
   they cannot fray.

```figure
(define back (toggle 'back "Wrong side" #f))
(if (not back)
    (begin
      (sw-cloth 20 30 280 170 'right)
      (sw-tag 24 26 "right side" 'left)
      (rect 98 68 124 94 'paper)
      (rect 100 70 120 90 'cool)
      (frame 100 70 120 90 'ink 2.5)
      (frame 142 100 36 30 'grey 1.5)
      (for-range 0 12 (lambda (i)
        (let ((x (+ 105 (* i 10))))
          (circle x 66 1.6 'ink) (circle x 164 1.6 'ink))))
      (for-range 0 9 (lambda (i)
        (let ((y (+ 75 (* i 10))))
          (circle 96 y 1.6 'ink) (circle 224 y 1.6 'ink))))
      (sw-tag 236 64 "folded edge" 'left)
      (sw-tag 300 186 "dots: tiny slip stitches" 'right)
      (sw-tag 20 186 "grey: the hole, under it" 'left))
    (begin
      (sw-cloth 20 30 280 170 'wrong)
      (sw-tag 24 26 "wrong side" 'left)
      (frame 100 70 120 90 'grey 1.5)
      (rect 140 98 40 34 'paper)
      (rect 142 100 36 30 'plant)
      (frame 142 100 36 30 'ink 2)
      (for-range 0 4 (lambda (i)
        (let ((x (+ 144 (* i 9))))
          (sw-top x 104 (+ x 5) 96) (sw-top x 134 (+ x 5) 126))))
      (for-range 0 3 (lambda (i)
        (let ((y (+ 106 (* i 9))))
          (sw-top 146 y 138 (+ y 5)) (sw-top 182 y 174 (+ y 5)))))
      (sw-tag 102 64 "grey: the patch, behind" 'left)
      (sw-tag 160 186 "the hole, its edges overcast to the patch" 'centre)))
(caption (if back "From the wrong side" "From the right side"))
```

```sources
(source "Reader's Digest Complete Guide to Sewing (Reader's Digest Association, 1976): hand stitches")
```

```check
(choice
  (ask "Why are the patch's edges folded under before you sew it on?")
  (right "So its raw edges are hidden and cannot fray")
  (wrong "To make the patch smaller"
    "It does make it a little smaller, but that is not the reason. A folded edge hides the raw edge, so it cannot fray.")
  (wrong "So it is easier to pin"
    "Pins go through either way. The fold hides the raw edge, which would otherwise fray.")
  (hint "What happens to a raw edge?"))
```

---

## Iron-on patches

You can also buy patches with glue on the back that an iron melts. They
are quick, but they can peel off after many washes. A few stitches round
the edge help them stay. Follow the instructions on the packet.

```check
(choice
  (ask "An iron-on patch on your knee keeps peeling at the corners. What helps?")
  (right "Sew round its edge with small stitches")
  (wrong "Iron it again every day"
    "Ironing it again may help for a while, but the glue keeps letting go. A few stitches round the edge hold it for good.")
  (wrong "Nothing: iron-on patches cannot be sewn"
    "They can. A needle goes through them, and stitches round the edge keep them on.")
  (hint "What holds cloth together without glue?"))
```

---

## Worked example

```example
(example
  (problem "A hole is 2 inches wide. The patch must reach 1/2 inch past it on each side, plus 1/4 inch on each side to turn under. How wide do you cut the patch?")
  (step "Past the hole: 1/2 inch on the left and 1/2 inch on the right, so 2 + 1 = 3 inches.")
  (step "To turn under: 1/4 inch on each side, so 1/2 inch more.")
  (step (number (ask "How wide do you cut it, in inches?") (answer 3.5) (within 0.01) (unit "in") (from "2+2*(1/2)+2*(1/4)")
    (wrong-if 3 "That is the finished width. Add 1/4 inch on each side to fold under.")
    (wrong-if 2.75 "Both the 1/2 inch and the 1/4 inch are needed on each side, not just once.")))
  (answer "3 1/2 inches"))
```

```check
(number
  (ask "A hole is 1 1/2 inches across. Add 1/2 inch past it on each side, and 1/4 inch on each side to turn under. How many inches across do you cut the patch?")
  (answer 3) (within 0.01) (unit "in")
  (from "1.5+2*(1/2)+2*(1/4)")
  (wrong-if 2.5 "That forgets the 1/4 inch on each side for turning under.")
  (wrong-if 2.25 "Each amount goes on both sides: 1 inch past the hole and 1/2 inch to turn under.")
  (hint "Each side gets 1/2 + 1/4 = 3/4 inch.")
  (hint "1 1/2 + 3/4 + 3/4 = ?"))
```

---

## Practice

```check
(choice
  (ask "You patch jeans with a new piece of denim that was never washed. After the first wash, the mend puckers. Why?")
  (right "The new denim shrank in the wash")
  (wrong "The stitches were too small"
    "Small stitches do not cause puckering. Unwashed new cloth often shrinks the first time it is washed, and pulls the mend.")
  (wrong "Denim cannot be patched"
    "Denim is often patched. Wash the patch cloth first, so it has already shrunk.")
  (hint "What can happen to new cloth the first time it is washed?"))
```

```check
(choice
  (ask "On which side of the garment is the patch pinned, in this lesson?")
  (right "The right side, over the hole")
  (wrong "The wrong side, under the hole"
    "Patches can go under a hole too, but this lesson's patch goes on the right side, over the hole, with its edges folded under.")
  (hint "Look at the figure with the toggle off."))
```

---

So: cut the patch to reach past the damage, fold its edges under, sew it
on all round, and overcast the hole's edges from the wrong side.
