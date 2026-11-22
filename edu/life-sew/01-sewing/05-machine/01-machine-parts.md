# The sewing machine

```lesson
(objective "Name the parts all sewing machines share, say what each does, and keep fingers clear of the needle.")
(minutes 25)
(keywords "presser foot" "feed dogs" "needle plate" "bobbin" "handwheel")
```

Sewing machines look different, but almost all home machines share the
same main parts, in about the same places. This lesson names them. For
the details of your own machine, such as how to thread it, follow your
machine's manual.

```figure
(define k (slider 'part 1 6 1 "Part" 1))
(rect 16 176 288 22 'grey) (frame 16 176 288 22 'ink 1.5)
(rect 236 64 52 112 'paper) (frame 236 64 52 112 'ink 1.5)
(rect 40 40 248 36 'paper) (frame 40 40 248 36 'ink 1.5)
(rect 40 40 50 92 'paper) (frame 40 40 50 92 'ink 1.5)
(rect 288 48 10 54 'grey) (frame 288 48 10 54 'ink 1.5)
(line 200 40 200 24 'ink 2) (rect 192 22 16 14 'grey) (frame 192 22 16 14 'ink 1)
(line 62 132 62 160 'ink 2) (line 62 160 62 168 'ink 1)
(line 76 132 76 160 'ink 2.5) (rect 66 160 22 6 'ink)
(rect 36 172 92 4 'paper) (frame 36 172 92 4 'ink 1)
(path '(66 172 68 169 70 172 72 169 74 172 76 169 78 172 80 169 82 172) 'ink 1)
(ring 62 186 7 'ink 1)
(define (show x y r words tx ty)
  (ring x y r 'ink 2.5)
  (line tx ty x y 'ink 1)
  (sw-tag tx ty words 'centre))
(cond ((= k 1) (show 62 162 9 "needle" 150 128))
      ((= k 2) (show 77 163 12 "presser foot" 160 128))
      ((= k 3) (show 74 171 11 "feed dogs, under the foot" 170 150))
      ((= k 4) (show 82 174 50 "needle plate" 190 150))
      ((= k 5) (show 62 186 11 "bobbin, under the plate" 170 160))
      (else (show 293 75 24 "handwheel" 210 120)))
(caption (list-ref '("1: the needle carries the top thread" "2: the presser foot holds the cloth down" "3: the feed dogs move the cloth along" "4: the needle plate, under the needle" "5: the bobbin holds the lower thread" "6: the handwheel moves the needle by hand") (- k 1)))
```

```check
(choice
  (ask "You buy an old machine with no manual, and cannot work out how to thread it. What is best?")
  (right "Find the manual for that model, from the maker or a library")
  (wrong "Thread it the way your friend's machine is threaded"
    "Machines are threaded differently, model by model. A wrong path makes tangles and skipped stitches. Find the right manual.")
  (wrong "Thread it straight from the spool to the needle"
    "The thread must pass through guides and the tension parts on its way, in the order your model needs. The manual shows it.")
  (hint "This lesson says where the details for your own machine come from."))
```

---

## Foot and feed dogs

The **presser foot** presses the cloth flat while the needle sews. You
lift it with a lever to put the cloth in, and lower it before you sew.

Under the foot, small metal teeth called the **feed dogs** poke up
through slots in the **needle plate**, the flat metal plate under the
needle. With each stitch the feed dogs move the cloth a little toward
the back. Your hands only guide the cloth: do not push it or pull it.

```check
(choice
  (ask "Your stitches are uneven, because you have been pulling the cloth through. What should you do?")
  (right "Let the feed dogs move the cloth; just guide it")
  (wrong "Pull harder, so it goes through faster"
    "Pulling fights the feed dogs, bends the needle and makes uneven stitches. The feed dogs move the cloth; your hands only guide it.")
  (wrong "Lift the presser foot while sewing"
    "With the foot up, the feed dogs cannot grip the cloth at all. Keep it down and let the feed dogs do the moving.")
  (hint "Which part moves the cloth along?"))
```

---

## Two threads

A machine sews with 2 threads. The top thread comes from a spool on top
of the machine, through guides, down to the needle. The lower thread
comes from the **bobbin**, a small spool that sits under the needle
plate.

You wind thread onto the bobbin first. How to wind it and where to put
it differ by model, so follow your machine's manual.

```check
(choice
  (ask "Where does the lower thread come from?")
  (right "The bobbin, under the needle plate")
  (wrong "The same spool as the top thread"
    "The top thread comes from the spool on top. The lower thread comes from a separate small spool, the bobbin, under the plate.")
  (wrong "There is no lower thread: one thread is enough"
    "A home machine needs 2 threads to make its stitch: one from above and one from the bobbin below.")
  (hint "What sits under the needle plate?"))
```

---

## The handwheel

The **handwheel** is the wheel on the right end of the machine. Turning
it moves the needle up and down by hand, slowly, for the first stitch or
to put the needle exactly where you want it. On most home machines you
turn it toward you. The foot control, a pedal on the floor, sets the
speed: the harder you press, the faster it sews.

```check
(choice
  (ask "You want to lower the needle into the cloth slowly, by hand. What do you use?")
  (right "The handwheel, turned toward you")
  (wrong "The foot control, pressed very gently"
    "Even a gentle press can run several stitches. To move the needle by hand, turn the handwheel.")
  (wrong "Push the needle down with a finger"
    "Never put a finger on the needle. Turn the handwheel: it moves the needle safely.")
  (hint "Which part moves the needle by hand?"))
```

---

```warn
(warn "Fingers and the needle"
  "A machine needle goes up and down very fast and can go through a finger. Keep your fingers at the sides of the presser foot, never in front of the needle. Switch the machine off before you thread it, change the needle or the foot, or reach under the foot. Pull pins out before they reach the foot: sewing over a pin can break the needle.")
```

## Safety

Most accidents happen when a hand is near the needle while a foot is on
the pedal. Before you reach near the needle, take your foot off the
pedal, and for any job under the foot, switch the machine off.

```check
(choice
  (ask "You need to change a bent needle. What do you do first?")
  (right "Switch the machine off")
  (wrong "Take your foot off the pedal; that is enough"
    "A foot can press the pedal by accident while your hand is at the needle. Switch the machine off first.")
  (wrong "Turn the handwheel until the needle is down"
    "That puts the needle in the way. Switch the machine off before any work at the needle.")
  (hint "What makes it impossible for the needle to move?"))
```

---

## Practice

```check
(choice
  (ask "Where do your fingers go while you sew?")
  (right "At the sides of the presser foot, guiding the cloth")
  (wrong "In front of the needle, holding the cloth flat"
    "The needle comes down there. The presser foot holds the cloth flat; your fingers stay at the sides.")
  (wrong "Under the cloth, pushing it up to the needle"
    "The feed dogs and the foot handle the cloth there. Keep fingers on top, at the sides.")
  (hint "Which place is clear of the needle?"))
```

```check
(text
  (ask "The small metal teeth under the presser foot that move the cloth are the feed ... (one word)")
  (accept "dogs") (accept "dog")
  (wrong-if "teeth" "They are teeth, but they have a name: the feed dogs.")
  (hint "It is an animal."))
```

```check
(choice
  (ask "What does the presser foot do?")
  (right "Holds the cloth flat against the feed dogs while the needle sews")
  (wrong "Moves the cloth toward the back"
    "That is the feed dogs' job. The presser foot presses the cloth down onto them.")
  (wrong "Sets how fast the machine sews"
    "Speed is set by the foot control, the pedal on the floor. The presser foot holds the cloth.")
  (hint "Its name says what it does: it presses."))
```

---

So: the needle and bobbin give 2 threads, the presser foot and feed
dogs hold and move the cloth over the needle plate, the handwheel moves
the needle by hand, and fingers stay clear.
