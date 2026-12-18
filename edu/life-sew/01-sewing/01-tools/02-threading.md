# Threading a needle

```lesson
(objective "Cut a good length of thread and thread a needle, single or double, by hand or with a needle threader.")
(minutes 20)
(keywords "needle threader" "single thread (sewing)" "double thread (sewing)")
```

To thread a needle well, start with the right length of thread. Cut a
piece about 18 to 24 inches (45 to 60 cm) long: about as long as your
arm. A longer thread tangles and knots as you sew, and it wears thin
from being pulled through the cloth again and again.

Cut it with sharp scissors, at a slant. A clean, pointed end goes
through the eye easily; a torn, fuzzy end does not.

```check
(choice
  (ask "Why not cut 2 yards (about 2 m) of thread, so you never run out?")
  (right "A long thread tangles and wears thin as you pull it through")
  (wrong "Thread that long will not fit through the eye"
    "Any length fits through the eye, since only the end goes through. The trouble is tangles and wear as you pull it through the cloth over and over.")
  (wrong "No reason: longer is always better"
    "Each stitch pulls the whole thread through the cloth. A very long thread twists, knots and wears thin. It is quicker to start a new length.")
  (hint "Think about pulling 2 yards of thread through the cloth for every stitch."))
```

---

## By hand

1. Cut the end clean, at a slant.
2. Hold the needle with its eye toward a light, so you can see the hole.
3. Hold the thread near its end, and push the end through the eye.
4. Pull it through a few inches.

Move the slider to see the end go through.

```figure
(define s (slider 'step 1 3 1 "Step" 1))
(define (big-needle)
  (poly '(160 22 164 30 164 210 160 228 156 210 156 30) 'ink)
  (poly '(160 36 161.6 40 161.6 76 160 80 158.4 76 158.4 40) 'paper))
(cond ((= s 1)
       (big-needle)
       (sw-thread '(40 230 70 170 112 112 140 70))
       (arrow 142 66 154 56 'ink 1)
       (sw-tag 66 204 "the long thread" 'left))
      ((= s 2)
       (sw-thread '(40 230 70 170 112 112 150 66 160 58))
       (big-needle)
       (sw-thread '(160 58 176 60 184 70))
       (sw-tag 196 76 "the end, through" 'left))
      (else
       (sw-thread '(40 230 70 170 112 112 150 66 160 58))
       (big-needle)
       (sw-thread '(160 58 184 62 200 90 210 140))
       (sw-tag 220 150 "short end" 'left)
       (sw-tag 66 204 "long end" 'left)))
(caption (list-ref '("1: the clean end comes up to the eye" "2: it goes through the eye" "3: pulled through a few inches") (- s 1)))
```

```check
(choice
  (ask "The end of your thread is fuzzy and will not go through the eye. What do you do?")
  (right "Snip the end off clean, at a slant, and try again")
  (wrong "Push harder"
    "Pushing bends the fuzzy fibers back; they still will not go through. Cut a fresh, clean end.")
  (wrong "Use a bigger needle"
    "A bigger eye may help, but the fuzzy end is the real trouble. A clean cut end usually goes straight through.")
  (hint "What made the end fuzzy, and how do you get a fresh end?"))
```

---

## With a needle threader

A **needle threader** is a loop of very thin wire on a small handle.
The wire loop goes through the eye easily, and it is wide enough to put
the thread through.

1. Push the wire loop through the eye.
2. Put the thread end through the wire loop.
3. Pull the threader back out of the eye. The loop drags the thread
   through with it.

```figure
(define s (slider 'step 1 3 1 "Step" 1))
(define (big-needle)
  (poly '(160 22 164 30 164 210 160 228 156 210 156 30) 'ink)
  (poly '(160 36 161.6 40 161.6 76 160 80 158.4 76 158.4 40) 'paper))
(define (handle x) (rect x 46 40 36 'grey) (frame x 46 40 36 'ink 1.5))
(cond ((< s 3)
       (handle 50)
       (line 90 60 160 60 'ink 1) (line 90 66 160 60 'ink 1)
       (big-needle)
       (path '(160 60 210 40 260 60 210 80 160 60) 'ink 1.2)
       (if (= s 2)
           (begin (sw-thread '(300 220 260 140 226 60 220 40))
                  (sw-tag 232 190 "thread" 'right)))
       (sw-tag 50 100 "handle" 'left)
       (sw-tag 260 30 "wire loop" 'centre))
      (else
       (handle 10)
       (line 50 60 120 60 'ink 1) (line 50 66 120 60 'ink 1)
       (path '(120 60 140 50 160 60 140 70 120 60) 'ink 1.2)
       (sw-thread '(300 220 240 120 200 72 150 62 128 74))
       (big-needle)
       (sw-tag 232 190 "thread" 'right)))
(caption (list-ref '("1: the wire loop pushed through the eye" "2: the thread put through the loop" "3: the threader pulled out: the thread follows") (- s 1)))
```

```check
(choice
  (ask "With a needle threader, what goes through the eye first?")
  (right "The wire loop")
  (wrong "The thread"
    "If the thread could go through the eye easily, you would not need the threader. The thin wire loop goes through first, and then it pulls the thread back with it.")
  (wrong "The handle"
    "The handle stays outside: you hold it. Only the thin wire loop goes through the eye.")
  (hint "Which part of the threader is thin enough to slip through the eye easily?"))
```

---

## Single or double

With a **single thread**, you sew with one strand. Pull a short end,
about 4 inches (10 cm), through the eye, and tie a knot only in the end
of the long one. Use it for most sewing: a mistake is easy to undo.

With a **double thread**, you pull the thread through until both ends
are even, and tie them together. You sew with two strands at once, which
is stronger, so it is good for buttons. But it is harder to undo.

```figure
(sw-tag 80 26 "single thread" 'centre)
(poly '(80 40 82 44 82 140 80 150 78 140 78 44) 'ink)
(poly '(80 48 80.8 50 80.8 64 80 66 79.2 64 79.2 50) 'paper)
(sw-thread '(80 54 92 60 98 84))
(sw-thread '(80 54 64 62 50 110 44 170 42 214))
(sw-knot 42 216)
(text 104 82 "short end" 'ink 'tiny 'left)
(text 50 232 "knot" 'ink 'tiny 'left)
(sw-tag 240 26 "double thread" 'centre)
(poly '(240 40 242 44 242 140 240 150 238 140 238 44) 'ink)
(poly '(240 48 240.8 50 240.8 64 240 66 239.2 64 239.2 50) 'paper)
(sw-thread '(240 54 256 62 266 110 262 170 256 214))
(sw-thread '(240 54 224 62 214 110 236 170 254 214))
(sw-knot 255 216)
(text 262 232 "both ends knotted" 'ink 'tiny 'centre)
```

```check
(choice
  (ask "You are sewing on a coat button that gets pulled a lot. Single or double thread?")
  (right "Double: two strands are stronger")
  (wrong "Single: one strand is stronger"
    "Two strands of the same thread hold more than one. For a button that is pulled hard, double thread is the usual choice.")
  (wrong "It makes no difference"
    "It does: each stitch then has two strands instead of one, so it holds about twice as much.")
  (hint "How many strands go through the cloth with each stitch?"))
```

---

## Worked example

```example
(example
(problem "You want to sew with a double thread that is 18 inches long once it is doubled. How much thread do you cut?")
(step "A double thread is folded in half at the eye: each half is one strand.")
(step "Each strand must be 18 inches, and there are 2 strands.")
(step (number (ask "So how many inches do you cut?") (answer 36) (unit "in") (from "2*18")
  (wrong-if 18 "18 inches folded in half makes a double thread only 9 inches long. Cut twice the length you want.")
  (wrong-if 9 "That would make the doubled thread even shorter. Doubling needs twice the length.")))
(answer "36 inches (about 90 cm)"))
```

```check
(number
  (ask "You want a double thread 12 inches long once it is doubled. How many inches of thread do you cut?")
  (answer 24) (unit "in") (from "2*12")
  (wrong-if 12 "A 12-inch thread folded in half gives a double thread only 6 inches long. Cut twice the length.")
  (wrong-if 6 "Half would make it shorter still. Doubling the thread needs twice the length.")
  (hint "The thread is folded in half at the eye.")
  (hint "Work out 2 times 12."))
```

---

## Practice

```check
(choice
  (ask "You are sewing a long line of small stitches and expect to unpick a few mistakes. Which is better?")
  (right "A single thread")
  (wrong "A double thread"
    "A double thread is stronger, but its 2 ends are knotted together, so it is harder to pull back out. For work you may undo, a single thread is easier.")
  (hint "Which one is easier to undo?"))
```

```check
(choice
  (ask "You pull the thread back to undo a stitch, and the needle comes off the thread. Why?")
  (right "The short end was too short and slipped out of the eye")
  (wrong "The thread was cut at a slant"
    "A slanted cut only helps the end go into the eye. It slips out later if the short end is too short: leave about 4 inches.")
  (wrong "The needle is too small"
    "Any needle drops a thread whose short end slips out of the eye. Leave a longer short end, about 4 inches.")
  (hint "With a single thread, only the long end is knotted. What holds the other end in the eye?"))
```

---

So: cut about an arm's length, snip a clean end, thread it by hand or
with a threader, and choose single thread for most work and double for
strength.

# Lecture

## A small job that matters

Threading a needle sounds like a tiny job. But how you do it decides
how well your sewing goes afterwards.

It starts before the needle, with the length of thread you cut and the
way you cut its end.

Then you push the end through the eye, choose a single or a double
thread, and you are ready to sew.

```figure
(still
  (poly '(120 30 124 38 124 180 120 200 116 180 116 38) 'ink)
  (poly '(120 44 121.6 48 121.6 84 120 88 118.4 84 118.4 48) 'paper)
  (text 170 70 "the eye" 'small 'left)
  (arrow 166 66 128 66 'ink 1))
(if (>= (said) 1)
  (begin
    (sw-thread '(30 200 46 160 70 120 96 92))
    (text 230 120 "how long?" 'small 'centre)
    (text 230 140 "a clean end?" 'small 'centre)))
(if (>= (said) 2) (text 215 190 "single or double?" 'small 'centre 'bold))
```

---

## About an arm's length

Cut a piece of thread about 18 to 24 inches long. That is 45 to 60
centimeters.

An easy way to judge it: that is about as long as your arm. Hold one
end at your fingertips and lay the thread along your arm.

```figure
(still
  (line 40 150 280 150 'ink 1.5)
  (for-range 0 7 (lambda (i)
    (line (+ 40 (* 40 i)) 144 (+ 40 (* 40 i)) 156 'ink 1)
    (text (+ 40 (* 40 i)) 174 (fmt (* 10 i) 0) 'small 'centre)))
  (text 160 198 "centimeters" 'small 'centre)
  (sw-top 40 124 250 124)
  (line 220 110 280 110 'ink 1) (line 220 104 220 116 'ink 1) (line 280 104 280 116 'ink 1)
  (text 240 94 "45 to 60 cm" 'small 'centre)
  (text 240 74 "18 to 24 in" 'small 'centre))
(if (>= (said) 1) (text 100 60 "about an arm" 'body 'centre 'bold))
```

---

## Why not longer?

Why not cut a really long thread, so that you never run out?

Because every stitch pulls the whole thread through the cloth. A very
long thread twists, tangles and ties itself in knots.

It also rubs against the cloth again and again, so it wears thin and
fuzzy, and it can break.

It is quicker to stop and start a new length than to untangle an old
one.

```figure
(still
  (sw-band 30 160 260 'right)
  (text 160 198 "the cloth, cut through" 'small 'centre)
  (sw-thread '(60 160 60 130 80 110 120 100 170 104 220 96 250 92))
  (sw-needle 296 92 0))
(if (>= (said) 1)
  (begin
    (ring 118 100 8 'ink 3) (ring 130 106 6 'ink 3)
    (text 118 80 "tangles" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (for-range 0 5 (lambda (i) (line (+ 186 (* 8 i)) 98 (+ 182 (* 8 i)) 88 'ink 1)))
    (text 204 80 "worn thin" 'small 'centre)))
(if (>= (said) 3) (text 160 44 "a new length is quicker" 'small 'centre 'bold))
```

---

## A clean, slanted end

Cut the thread with sharp scissors, at a slant.

A slanted cut leaves a clean, pointed end, and a point finds its way
into the eye easily.

A torn or bitten end is fuzzy. Its loose fibers bend back against the
edge of the eye, and they will not go through.

If the end goes fuzzy while you try, do not push harder. Snip it off
clean and try again.

```figure
(still
  (poly '(30 104 120 104 136 116 30 116) 'grey)
  (path '(30 104 120 104 136 116 30 116) 'ink 1.5)
  (text 84 80 "cut at a slant" 'small 'centre))
(if (>= (said) 1) (text 84 150 "a clean point" 'small 'centre))
(if (>= (said) 2)
  (begin
    (rect 180 104 80 12 'grey)
    (frame 180 104 80 12 'ink 1.5)
    (for-range 0 5 (lambda (i)
      (line 260 (+ 105 (* 2.5 i)) 276 (+ 94 (* 8 i)) 'ink 1)))
    (text 228 150 "torn: fuzzy" 'small 'centre)))
(if (>= (said) 3) (text 160 196 "snip it off, try again" 'small 'centre 'bold))
```

---

## Through the eye

Hold the needle with its eye toward a light, so that you can see the
hole clearly.

Hold the thread close to its end, so that only a little sticks out. A
short end stays stiff; a long one wobbles and bends.

Push the end through the eye. Then pull it through a few inches.

```figure
(still
  (poly '(120 30 124 38 124 180 120 200 116 180 116 38) 'ink)
  (poly '(120 44 121.6 48 121.6 84 120 88 118.4 84 118.4 48) 'paper)
  (ring 270 50 9 'ink 1.5)
  (for-range 0 6 (lambda (i)
    (let ((a (deg->rad (* 60 i))))
      (line (+ 270 (* 13 (cos a))) (+ 50 (* 13 (sin a))) (+ 270 (* 19 (cos a))) (+ 50 (* 19 (sin a))) 'ink 1))))
  (text 216 96 "eye toward a light" 'small 'centre))
(if (= (said) 1)
  (begin
    (sw-thread '(30 200 50 150 80 100 106 70))
    (ring 88 90 8 'ink 1.5)
    (text 216 130 "hold near the end" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (sw-thread '(30 200 50 150 80 100 120 66 136 76 140 100 138 124))
    (text 216 130 "hold near the end" 'small 'centre)
    (text 216 164 "pull a few inches" 'small 'centre 'bold)))
```

---

## A needle threader

Some eyes are very small. Then a needle threader helps: a loop of very
thin wire on a small handle.

Push the wire loop through the eye. It is thin, so it slips through
easily.

Put the thread end through the wire loop. The loop is wide, so that is
easy too.

Then pull the threader back out of the eye. The loop drags the thread
through with it.

```figure
(define s (cond ((< (said) 2) 1) ((= (said) 2) 2) (else 3)))
(define (big-needle)
  (poly '(160 22 164 30 164 170 160 186 156 170 156 30) 'ink)
  (poly '(160 36 161.6 40 161.6 76 160 80 158.4 76 158.4 40) 'paper))
(define (handle x) (rect x 46 40 36 'grey) (frame x 46 40 36 'ink 1.5))
(cond ((< s 3)
       (handle 50)
       (line 90 60 160 60 'ink 1) (line 90 66 160 60 'ink 1)
       (big-needle)
       (path '(160 60 210 40 260 60 210 80 160 60) 'ink 1.2)
       (text 70 104 "handle" 'small 'centre)
       (text 205 104 "wire loop" 'small 'centre)
       (if (= s 2)
           (begin (sw-thread '(300 210 280 140 236 60 220 40))
                  (text 220 160 "thread" 'small 'right))))
      (else
       (handle 30)
       (line 70 60 120 60 'ink 1) (line 70 66 120 60 'ink 1)
       (path '(120 60 140 50 160 60 140 70 120 60) 'ink 1.2)
       (sw-thread '(300 220 240 120 200 72 150 62 128 74))
       (big-needle)
       (text 220 160 "thread" 'small 'right)))
(text 150 210 (list-ref '("the loop goes through the eye" "the thread goes through the loop" "the loop pulls the thread back") (- s 1)) 'small 'centre)
```

---

## A single thread

Now choose: a single thread or a double one.

For a single thread, pull a short end, about 4 inches or 10
centimeters, through the eye. Tie a knot only in the end of the long
piece.

You sew with one strand. If you make a mistake, it is easy to pull back
and undo.

Leave the short end long enough. If it is too short, it slips out of
the eye, and the needle falls off.

```figure
(still
  (sw-thread '(220 106 236 116 246 150))
  (sw-thread '(220 106 204 120 194 160 186 196))
  (sw-needle 220 150 -90)
  (sw-knot 186 198)
  (text 24 50 "single?" 'body 'left 'bold))
(if (>= (said) 1)
  (begin
    (text 24 84 "short end: about 4 in" 'small 'left)
    (text 24 114 "knot: long end only" 'small 'left)))
(if (>= (said) 2) (text 24 150 "easy to undo" 'small 'left))
(if (>= (said) 3) (text 24 186 "too short: slips out" 'small 'left 'bold))
```

---

## A double thread

For a double thread, pull the thread through until both ends are even.
Then tie them together.

Now every stitch carries two strands, so it holds about twice as much.
That is good for buttons, which get pulled a lot.

But two strands knotted together are harder to undo. So use a single
thread for most work, and a double one for strength.

```figure
(still
  (sw-thread '(220 106 236 120 246 160 238 196))
  (sw-thread '(220 106 204 120 194 160 236 196))
  (sw-needle 220 150 -90)
  (sw-knot 237 198)
  (text 24 70 "ends even, tied" 'small 'left))
(if (>= (said) 1) (text 24 110 "two strands: stronger" 'small 'left 'bold))
(if (>= (said) 2) (text 24 150 "harder to undo" 'small 'left))
```

---

## An example, slowly

You want a double thread 18 inches long, once it is doubled. How much
thread do you cut?

The thread folds in half at the eye. Each half is one strand, and each
strand must be 18 inches.

So cut twice that: 36 inches, about 90 centimeters. The common slip is
to cut just 18, which makes a double thread only 9 inches long.

```figure
(still (text 160 44 "double, 18 in long" 'body 'centre 'bold))
(if (>= (said) 1)
  (begin
    (sw-top 66 94 246 100)
    (sw-top 66 106 246 100)
    (sw-needle 292 100 0)
    (sw-knot 64 100)
    (text 156 132 "each strand 18 in" 'small 'centre)))
(if (>= (said) 2)
  (begin
    (sw-top 40 162 280 162)
    (text 160 190 "cut 36 in, about 90 cm" 'small 'centre 'bold)
    (text 160 210 "not 18: that gives 9" 'small 'centre)))
```

---

## In short

Cut about an arm's length, at a slant.

Thread it by hand or with a threader.

Single for most work, double for strength.

```figure
(still (text 160 40 "In short" 'centre 'body 'bold))
(text 160 90 "an arm's length, cut at a slant" 'small 'centre)
(if (>= (said) 1) (text 160 130 "by hand, or with a threader" 'small 'centre))
(if (>= (said) 2)
  (begin
    (text 160 170 "single for most work" 'small 'centre)
    (text 160 196 "double for strength" 'small 'centre)))
```
