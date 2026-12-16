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

# Lecture

## The simplest stitch

The running stitch is the simplest stitch there is. The needle goes
down through the cloth, then up, then down again, moving forward along
a line.

On top you see short stitches with gaps between them, like the dashed
line down the middle of a road.

It is quick and easy, so it is the stitch most people learn first.

```figure
(define p '(56 110 76 110 96 110 116 110 136 110 156 110 176 110 196 110 216 110 236 110 256 110 276 110))
(still
  (sw-cloth 30 80 260 60 'right)
  (sw-tag 34 76 "right side" 'left))
(sw-seq p (if (>= (said) 1) 12 7) -25)
(if (>= (said) 1) (text 160 170 "stitch, gap, stitch, gap" 'centre 'small))
(if (>= (said) 2) (text 160 200 "quick and easy" 'centre 'body 'bold))
```

---

## Hole by hole

Here it is, sewn one hole at a time. A knot at the end of the thread
stops it from pulling right through.

The needle comes up from underneath. Then it goes down again, one
stitch length ahead.

Underneath, it moves on one gap length, and comes up again.

Down, up, down, up, always moving forward. The grey dots are thread on
the far side, out of sight.

```figure
(define p '(66 61 86 61 106 61 126 61 146 61 166 61 186 61 206 61 226 61 246 61 266 61 286 61))
(define t (seconds))
(define n (+ 1 (modulo (floor (* 1.2 t)) 12)))
(still
  (sw-cloth 20 36 280 50 'right)
  (sw-tag 24 32 "right side" 'left)
  (sw-cloth 20 112 280 50 'wrong)
  (sw-tag 24 108 "wrong side (turned over top to bottom)" 'left))
(sw-seq p n -25)
(sw-seq-back p n 76)
(sw-knot 66 137)
(if (>= (said) 1)
  (text 160 200 (cond ((= n 12) "done")
                      ((odd? n) "up: next, down a stitch ahead")
                      (else "down: next, up a gap ahead")) 'centre 'small))
```

---

## Two sides, both dashed

Now turn the cloth over, top to bottom, and look at the wrong side.

The thread has to get from each stitch to the next one. It does that
underneath, across the gap.

So the wrong side is dashed too, with its dashes where the gaps are on
top. Cut through, the thread goes in and out of the cloth like a wave.

```figure
(define p '(66 61 86 61 106 61 126 61 146 61 166 61 186 61 206 61 226 61 246 61 266 61 286 61))
(still
  (sw-cloth 20 36 280 50 'right)
  (sw-tag 24 32 "right side" 'left)
  (sw-cloth 20 112 280 50 'wrong)
  (sw-tag 24 108 "wrong side (turned over top to bottom)" 'left)
  (sw-seq p 12 #f)
  (sw-seq-back p 12 76)
  (sw-knot 66 137))
(if (>= (said) 1) (arrow 86 150 106 150 'ink 1.5))
(if (>= (said) 2)
  (begin
    (sw-band 46 190 250 'right)
    (sw-thread '(66 187 86 187 86 201 106 201 106 187 126 187 126 201 146 201 146 187 166 187 166 201
                 186 201 186 187 206 187 206 201 226 201 226 187 246 187 246 201 266 201 266 187 286 187))
    (text 160 216 "cut through: in and out" 'centre 'tiny)))
```

---

## Even stitches

Try to make every stitch the same length, and every gap the same too.
Most often the gap is as long as the stitch.

For joining cloth, stitches of about an eighth of an inch, or 3
millimeters, are usual.

Small stitches hold better than long ones. A long stitch is a loose
loop that catches on things, and a seam with few stitches pulls open
more easily.

```figure
(still (sw-cloth 30 40 260 160 'right))
(for-range 0 6 (lambda (i) (sw-top (+ 60 (* 36 i)) 80 (+ 78 (* 36 i)) 80)))
(sw-tag 60 66 "even" 'left)
(sw-top 60 120 90 120) (sw-top 100 120 108 120) (sw-top 130 120 150 120)
(sw-top 170 120 210 120) (sw-top 222 120 230 120) (sw-top 246 120 262 120)
(sw-tag 60 106 "uneven" 'left)
(if (>= (said) 1) (sw-tag 258 66 "about 3 mm each" 'right))
(if (>= (said) 2)
  (begin
    (sw-top 60 166 130 166) (sw-top 170 166 250 166)
    (sw-tag 60 152 "long: loose and weak" 'left)))
```

---

## Rocking the needle

To go faster, do not pull the thread through after every single
stitch.

Rock the needle down and up through the cloth three or four times, so
the cloth bunches onto the needle in little waves.

Then pull the needle and thread through all of them at once.

```figure
(still (text 160 40 "the cloth, cut through" 'centre 'small))
(if (>= (said) 1)
  (begin
    (path '(40 110 180 110 188 100 198 120 208 100 218 120 228 100 238 120 246 110 290 110) 'ink 3)
    (sw-thread '(206 110 180 84 150 74))
    (sw-needle 250 110 0)
    (text 160 160 "3 or 4 stitches on the needle" 'centre 'small))
  (begin
    (path '(40 110 290 110) 'ink 3)
    (text 160 160 "pull after every stitch: slow" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (arrow 262 128 294 128 'ink 1.5)
    (text 160 196 "then pull them all through" 'centre 'small)))
```

---

## Not too tight

Pull the thread gently, just until it lies flat.

If you pull hard, the thread draws the cloth together and it crinkles
up, like a curtain pushed along its rail.

So pull until the stitches lie flat, and no more. If it has crinkled,
smooth the cloth back out along the thread with your fingers.

```figure
(still
  (sw-band 40 80 240 'right)
  (for-range 0 7 (lambda (i) (sw-top (+ 52 (* 32 i)) 79 (+ 68 (* 32 i)) 79)))
  (sw-tag 160 66 "gently: flat" 'centre))
(if (>= (said) 1)
  (begin
    (path '(40 148 52 140 64 156 76 140 88 156 100 140 112 156 124 140 136 156 148 140 160 156
            172 140 184 156 196 140 208 156 220 140 232 156 244 140 256 156 268 140 280 148) 'ink 5)
    (sw-tag 160 124 "too tight: crinkled" 'centre)))
(if (>= (said) 2) (text 160 196 "pull until flat, no more" 'centre 'small))
```

---

## A seam

A seam is a line of stitches that joins two pieces of cloth.

Lay the pieces with their right sides together, and line up the edges.
Sew along a line a little in from the edge.

Then open the pieces out. The stitches and the cut edges are hidden on
the inside, and the right sides face up.

Lay them the other way, wrong sides together, and the cut edges end up
outside, where everyone sees them.

```figure
(if (< (said) 2)
  (begin
    (text 160 40 "cut through: right sides together" 'centre 'small)
    (sw-layer 30 100 220 'wrong)
    (sw-layer 30 108 220 'right)
    (sw-tag 30 92 "top piece: wrong side up" 'left)
    (sw-tag 30 138 "lower piece: right side up" 'left)
    (if (>= (said) 1)
      (begin
        (sw-thread '(220 92 220 124))
        (line 220 70 220 88 'ink 1) (line 250 70 250 98 'ink 1)
        (arrow 235 76 250 76 'ink 1) (arrow 235 76 220 76 'ink 1)
        (sw-tag 235 62 "seam allowance" 'centre)
        (sw-tag 236 162 "the seam" 'centre)
        (arrow 230 150 221 126 'ink 1))))
  (begin
    (text 160 40 "opened out" 'centre 'small)
    (sw-layer 30 100 170 'right)
    (sw-layer 200 100 100 'right)
    (sw-layer 170 108 30 'wrong)
    (sw-layer 200 108 30 'wrong)
    (sw-thread '(200 100 200 116))
    (sw-tag 30 92 "right side up" 'left)
    (sw-tag 296 92 "right side up" 'right)
    (sw-tag 200 146 "the allowances, folded under" 'centre)
    (arrow 186 136 186 118 'ink 1) (arrow 214 136 214 118 'ink 1)))
(if (>= (said) 3) (text 160 200 "wrong sides together: edges outside" 'centre 'small))
```

---

## The seam allowance

The strip of cloth between the stitches and the edge is the seam
allowance.

Many dressmaking patterns use five eighths of an inch, about one and a
half centimeters. Quilting often uses a quarter of an inch, about 6
millimeters.

Your pattern tells you which. So the edge of the cloth is not the line
you sew on: the seam line is that far in from it.

```figure
(still (sw-cloth 40 50 240 140 'wrong))
(for-range 0 3 (lambda (i) (sw-top 250 (+ 60 (* 40 i)) 250 (+ 80 (* 40 i)))))
(frame 253 52 25 136 'warm 2)
(sw-tag 230 40 "seam allowance" 'centre)
(if (>= (said) 1)
  (begin
    (sw-tag 60 100 "dressmaking: 5/8 in (1.5 cm)" 'left)
    (sw-tag 60 130 "quilting: 1/4 in (6 mm)" 'left)))
(if (>= (said) 2)
  (begin
    (sw-tag 60 170 "the pattern says which" 'left)
    (text 280 208 "edge" 'centre 'small)))
```

---

## An example, slowly

Two pieces, each 9 inches wide, are joined side by side with a
half-inch seam allowance. How wide is the joined piece?

Together they are 18 inches. But each piece loses its half inch into
the seam.

Two halves make one whole inch. So the joined piece is 18 minus 1,
which is 17 inches.

The common slips are to forget the seam and say 18, or to take off
only one half inch. Both pieces give cloth to the seam.

```figure
(still
  (rect 40 70 108 30 'cool) (frame 40 70 108 30 'ink 1.5)
  (rect 172 70 108 30 'cool) (frame 172 70 108 30 'ink 1.5)
  (text 94 60 "9 in" 'centre 'small)
  (text 226 60 "9 in" 'centre 'small))
(if (>= (said) 1)
  (begin
    (rect 142 71 6 28 'warm) (rect 173 71 6 28 'warm)
    (text 160 122 "1/2 in each into the seam" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (rect 58 140 204 30 'cool) (frame 58 140 204 30 'ink 1.5)
    (line 160 140 160 170 'ink 2)
    (text 160 192 "18 - 1 = 17 in" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 214 "not 18, not 17 1/2" 'centre 'small))
```

---

## In short

The running stitch is quick, but its gaps make it weaker than a stitch
with none. Pulled hard, a seam can open a little at each gap.

So it suits seams that are not pulled hard, and holding pieces in place
before a stronger stitch.

Sew it small and even, and pull it gently. For a seam, put the right
sides together and sew a seam allowance in from the edge.

```figure
(still (text 160 36 "In short" 'centre 'body 'bold))
(text 160 80 "quick, but the gaps make it weaker" 'centre 'small)
(if (>= (said) 1) (text 160 110 "for light seams and holding in place" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 150 "small, even, pulled gently" 'centre 'small)
    (text 160 176 "right sides together" 'centre 'small)
    (text 160 202 "an allowance in from the edge" 'centre 'small)))
```
