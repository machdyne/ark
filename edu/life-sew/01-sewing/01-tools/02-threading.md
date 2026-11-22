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
