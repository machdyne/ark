# Running stitch

```lesson
(objective "Sew an even running stitch along a line and use it to join two pieces in a seam.")
(minutes 25)
(keywords "running stitch" "seam" "seam allowance")
```

The **running stitch** is the simplest stitch: the needle goes down and
up through the cloth along a line, moving forward each time.

On the right side you see a row of short stitches with gaps between
them. On the wrong side the thread lies under those gaps, so you see the
same kind of dashed line, with its dashes where the gaps are on top.

Move the slider to sew it, one hole at a time. Grey dots are thread on
the far side, out of sight.

```figure
(define p '(36 55 56 55 76 55 96 55 116 55 136 55 156 55 176 55 196 55 216 55 236 55 256 55))
(define s (slider 'step 1 12 7 "Holes" 1))
(sw-cloth 20 26 280 58 'right)
(sw-tag 24 22 "right side" 'left)
(sw-seq p s -25)
(sw-cloth 20 120 280 58 'wrong)
(sw-tag 24 116 "wrong side (turned over top to bottom)" 'left)
(sw-seq-back p s 94)
(sw-knot 36 149)
(caption (cond ((= s 12) "Done: dashes on both sides")
               ((odd? s) "Up through the cloth: next, down a stitch ahead")
               (else "Down through the cloth: next, up a gap ahead")))
```

```sources
(source "Reader's Digest Complete Guide to Sewing (Reader's Digest Association, 1976): hand stitches, the running stitch")
```

```check
(choice
  (ask "You turn a running stitch over. What do you see on the wrong side?")
  (right "Dashes of thread where the gaps are on the right side")
  (wrong "Nothing: the thread only shows on the right side"
    "The thread has to get from one stitch to the next. Between stitches it runs along the wrong side, so you see dashes there too.")
  (wrong "One long unbroken line"
    "That is what a different stitch looks like. In a running stitch, the thread comes up again after each gap, so the wrong side is dashed too.")
  (hint "Follow the grey dots in the figure: where does the thread go between two stitches?"))
```

---

## Even stitches

Try to make every stitch the same length, and every gap too: most often
a gap as long as a stitch, as in the figure. For joining
cloth, stitches of about 1/8 inch (3 mm) are usual; small stitches hold
better than long ones.

To go faster, rock the needle down and up through the cloth 3 or 4 times
before you pull the thread through. Then pull it gently, so the cloth
lies flat and does not bunch up.

```check
(choice
  (ask "You pull the thread hard after each stitch, and the cloth crinkles up. What is happening?")
  (right "The thread is pulled too tight and gathers the cloth")
  (wrong "The stitches are too even"
    "Even stitches lie flat. Crinkling comes from pulling the thread too hard, which draws the cloth together.")
  (wrong "The needle is too sharp"
    "A sharp needle does not crinkle cloth. A thread pulled too tight does: pull until it lies flat, and no more.")
  (hint "What happens to cloth when a thread through it is pulled hard?"))
```

---

## A seam

A **seam** is a line of stitches that joins two pieces of cloth. Lay the
pieces with their right sides together, line up the edges, and sew
along a line a little in from the edge. Then open the pieces out: the
stitches are hidden, and the right sides face up.

The strip of cloth between the stitches and the edge is the
**seam allowance**. Many dressmaking patterns use 5/8 inch (1.5 cm); quilting
often uses 1/4 inch (about 6 mm). Your pattern tells you which.

```figure
(define open (toggle 'open "Opened out" #f))
(if (not open)
    (begin
      (sw-layer 30 100 220 'wrong)
      (sw-layer 30 108 220 'right)
      (sw-thread '(220 92 220 124))
      (line 220 70 220 88 'ink 1) (line 250 70 250 98 'ink 1)
      (arrow 235 76 250 76 'ink 1) (arrow 235 76 220 76 'ink 1)
      (sw-tag 235 62 "seam allowance" 'centre)
      (sw-tag 30 92 "top piece: wrong side up" 'left)
      (sw-tag 30 138 "lower piece: right side up" 'left)
      (sw-tag 210 150 "the seam" 'right)
      (arrow 212 146 219 126 'ink 1))
    (begin
      (sw-layer 30 100 170 'right)
      (sw-layer 200 100 100 'right)
      (sw-layer 170 108 30 'wrong)
      (sw-layer 200 108 30 'wrong)
      (sw-thread '(200 100 200 116))
      (sw-tag 30 92 "right side up" 'left)
      (sw-tag 300 92 "right side up" 'right)
      (sw-tag 200 146 "the allowances, folded under" 'centre)
      (arrow 186 136 186 118 'ink 1) (arrow 214 136 214 118 'ink 1)))
(caption (if open "Opened out: the right sides show" "Cut through: right sides together, sewn"))
```

```check
(choice
  (ask "You sew two pieces together with their wrong sides together. What happens when you open them out?")
  (right "The seam allowances stick out on the right side")
  (wrong "Nothing different: it looks the same either way"
    "Which sides face each other decides where the allowances end up. Wrong sides together leaves them on the outside.")
  (wrong "The pieces come apart"
    "The stitches still hold them. But the allowances and stitches end up on the right side, where they show.")
  (hint "Turn the toggle and look where the allowances go. What if the layers were the other way round?"))
```

---

## Worked example

```example
(example
  (problem "Two strips, each 10 inches wide, are sewn side by side with a 1/2-inch seam allowance. How wide is the joined piece?")
  (step "Each strip loses its seam allowance into the seam: 1/2 inch each.")
  (step "So 2 times 1/2 inch, which is 1 inch, goes into the seam.")
  (step (number (ask "How wide is the joined piece, in inches?") (answer 19) (unit "in") (from "10+10-2*(1/2)")
    (wrong-if 20 "That forgets the seam allowances. Each strip loses 1/2 inch into the seam.")
    (wrong-if 19.5 "Both strips lose 1/2 inch, not just one: 1 inch in all.")))
  (answer "19 inches"))
```

```check
(number
  (ask "Two quilt squares, each 6 inches wide, are joined with a 1/4-inch seam allowance. How wide is the joined piece, in inches?")
  (answer 11.5) (within 0.01) (unit "in")
  (from "6+6-2*(1/4)")
  (wrong-if 12 "That forgets the seam allowances: each square loses 1/4 inch into the seam.")
  (wrong-if 11.75 "Both squares lose 1/4 inch, not only one: 1/2 inch in all.")
  (hint "Each square loses 1/4 inch into the seam.")
  (hint "12 inches minus 2 quarters of an inch."))
```

---

## Practice

```check
(choice
  (ask "Which is true of a running stitch?")
  (right "It is quick, but the gaps make it weaker than a stitch with none")
  (wrong "It is the strongest hand stitch"
    "Between the stitches there are gaps on top, so a pulled seam can open a little there. Stitches that leave no gaps hold better.")
  (wrong "It can only be sewn one stitch at a time"
    "You can rock the needle through 3 or 4 stitches before pulling. That is why it is quick.")
  (hint "What is between the stitches on the right side?"))
```

```check
(choice
  (ask "Before sewing a seam, how do you lay the two pieces?")
  (right "Right sides together, edges lined up")
  (wrong "Wrong sides together, edges lined up"
    "Then the allowances would end up outside when you open the pieces. Right sides go together.")
  (wrong "Side by side, edges touching"
    "Edges that only touch have nothing to sew through. The pieces are laid on top of each other, right sides together.")
  (hint "When you open the seam, which sides should show?"))
```

```check
(text
  (ask "The strip between the stitches and the edge of the cloth is the seam ...? (one word)")
  (accept "allowance")
  (wrong-if "edge" "The edge is the cut end of the cloth. The strip from the stitches to the edge is the seam allowance.")
  (hint "It is the cloth you allow for the seam."))
```

---

So: a running stitch goes down and up along a line, and a seam joins two
pieces, right sides together, a seam allowance in from the edge.
