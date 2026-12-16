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

# Lecture

## One shape, many machines

Sewing machines look different, but almost all home machines share the
same main parts, in about the same places.

Here they are: the needle, the presser foot, the feed dogs, the needle
plate, the bobbin, and the handwheel.

For the details of your own machine, such as how to thread it, follow
its manual. Models differ, and a wrong thread path makes tangles.

```figure
(still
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
  (ring 62 186 7 'ink 1))
(if (>= (said) 1)
  (begin
    (ring 62 150 9 'ink 2) (ring 82 163 9 'ink 2) (ring 104 174 9 'ink 2)
    (ring 62 186 11 'ink 2) (ring 293 75 24 'ink 2)
    (sw-tag 160 110 "the main parts" 'centre)))
(if (>= (said) 2) (sw-tag 160 140 "your manual: the details" 'centre))
```

---

## The needle

The needle goes up and down, carrying the top thread into the cloth.

A machine needle's eye is near its point, not at the back like a hand
needle. It carries the thread down through the cloth and leaves a loop
underneath.

```figure
(still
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
  (ring 62 150 9 'ink 2.5)
  (line 120 98 64 142 'ink 1)
  (sw-tag 120 96 "needle" 'centre))
(if (>= (said) 1)
  (begin
    (rect 120 139 30 11 'ink)
    (rect 150 141 56 7 'ink)
    (poly '(206 141 222 144.5 206 148) 'ink)
    (rect 196 143 8 3 'paper)
    (sw-tag 200 132 "eye" 'centre)
    (sw-tag 170 166 "eye near the point" 'centre)))
```

---

## The presser foot

The presser foot presses the cloth flat while the needle sews.

You lift it with a lever to slide the cloth in, and lower it before you
sew. With the foot up, the machine cannot grip the cloth.

```figure
(define t (seconds))
(define lift (if (and (>= (said) 1) (< (modulo t 3) 1.5)) 10 0))
(still
  (rect 16 176 288 22 'grey) (frame 16 176 288 22 'ink 1.5)
  (rect 236 64 52 112 'paper) (frame 236 64 52 112 'ink 1.5)
  (rect 40 40 248 36 'paper) (frame 40 40 248 36 'ink 1.5)
  (rect 40 40 50 92 'paper) (frame 40 40 50 92 'ink 1.5)
  (rect 288 48 10 54 'grey) (frame 288 48 10 54 'ink 1.5)
  (line 200 40 200 24 'ink 2) (rect 192 22 16 14 'grey) (frame 192 22 16 14 'ink 1)
  (line 62 132 62 160 'ink 2) (line 62 160 62 168 'ink 1)
  (rect 36 172 92 4 'paper) (frame 36 172 92 4 'ink 1)
  (path '(66 172 68 169 70 172 72 169 74 172 76 169 78 172 80 169 82 172) 'ink 1)
  (ring 62 186 7 'ink 1)
  (sw-tag 160 110 "presser foot" 'centre))
(line 76 132 76 (- 160 lift) 'ink 2.5)
(rect 66 (- 160 lift) 22 6 'ink)
(line 128 112 84 (- 160 lift) 'ink 1)
(if (>= (said) 1) (sw-tag 160 140 (if (> lift 0) "up: cloth goes in" "down: ready to sew") 'centre))
```

---

## The feed dogs

Under the foot, small metal teeth called feed dogs poke up through
slots in the needle plate, the flat plate under the needle.

With each stitch they rise, grip the cloth against the foot, carry it a
little toward the back, and drop down again.

So your hands only guide the cloth. Pulling or pushing fights the feed
dogs, makes uneven stitches, and can bend the needle.

```figure
(define t (seconds))
(define f (modulo t 1))
(define dy (cond ((< f 0.25) (/ f 0.25)) ((< f 0.5) 1) ((< f 0.75) (- 1 (/ (- f 0.5) 0.25))) (else 0)))
(define dx (cond ((< f 0.25) 0) ((< f 0.5) (- (/ (- f 0.25) 0.25))) ((< f 0.75) -1) (else (- (/ (- f 0.75) 0.25) 1))))
(define off (* 14 (+ (floor t) (clamp (/ (- f 0.25) 0.25) 0 1))))
(define x0 (+ 140 (* 14 dx)))
(define tip (- 130 (* 18 dy)))
(still
  (text 160 40 "cut through, from the side" 'centre 'small)
  (rect 130 92 80 12 'grey) (frame 130 92 80 12 'ink 1.5)
  (line 170 74 170 90 'ink 2)
  (rect 40 113 80 6 'grey) (frame 40 113 80 6 'ink 1)
  (rect 210 113 70 6 'grey) (frame 210 113 70 6 'ink 1)
  (sw-tag 170 82 "presser foot" 'centre)
  (sw-tag 80 140 "needle plate" 'centre))
(sw-band 30 104 260 'right)
(for-range 0 12 (lambda (i)
  (let ((x (+ 40 (modulo (- (* 20 i) off) 240))))
    (if (< x 270) (sw-top x 103 (+ x 10) 103)))))
(path (list x0 132 (+ x0 6) tip (+ x0 12) 132 (+ x0 18) tip (+ x0 24) 132 (+ x0 30) tip
            (+ x0 36) 132 (+ x0 42) tip (+ x0 48) 132 (+ x0 54) tip (+ x0 60) 132) 'ink 2)
(sw-tag 170 160 "feed dogs" 'centre)
(if (>= (said) 1)
  (begin
    (arrow 110 64 50 64 'ink 1.5)
    (text 118 68 "the cloth moves back" 'left 'small)))
(if (>= (said) 2) (text 160 206 "you only guide it" 'centre 'small 'bold))
```

---

## Two threads

A machine sews with two threads. The top thread comes from a spool on
top of the machine, through guides, down to the needle.

The lower thread comes from the bobbin, a small spool that sits under
the needle plate.

You wind thread onto the bobbin first. How to wind it and where it goes
differ by model, so follow your machine's manual.

```figure
(still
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
  (ring 62 186 7 'ink 1))
(path '(192 30 180 48 110 48 70 48 66 70 66 120 62 132) 'warm 2)
(line 130 96 70 70 'ink 1)
(sw-tag 150 100 "top thread" 'centre)
(if (>= (said) 1)
  (begin
    (ring 62 186 11 'ink 2.5)
    (line 100 158 72 184 'ink 1)
    (sw-tag 150 160 "bobbin, under the plate" 'centre)))
(if (>= (said) 2) (sw-tag 160 130 "your manual: how to wind it" 'centre))
```

---

## How the threads meet

Here is a machine stitch, cut through. The top thread lies on top of
the cloth, and the bobbin thread lies underneath.

At each stitch, the needle carries a loop of top thread down through
the cloth. Under the plate, the loop is caught and wrapped round the
bobbin thread.

So the two threads lock together inside the cloth. Neither one alone
would hold.

```figure
(define top '(40 96 76 96 80 115 84 96 116 96 120 115 124 96 156 96 160 115 164 96 196 96 200 115 204 96 236 96 240 115 244 96 280 96))
(define bot '(40 134 76 134 80 115 84 134 116 134 120 115 124 134 156 134 160 115 164 134 196 134 200 115 204 134 236 134 240 115 244 134 280 134))
(still
  (rect 40 100 240 30 'cool) (frame 40 100 240 30 'ink 1.5)
  (sw-thread top)
  (path bot 'paper 5) (path bot 'ink 1.5)
  (sw-tag 44 82 "top thread" 'left)
  (sw-tag 44 158 "bobbin thread" 'left))
(if (>= (said) 1)
  (begin
    (ring 160 115 8 'ink 1.5)
    (sw-tag 230 70 "a loop, caught below" 'centre)
    (line 210 74 166 110 'ink 1)))
(if (>= (said) 2) (text 160 196 "the threads lock inside the cloth" 'centre 'small 'bold))
```

---

## The handwheel and the pedal

The handwheel is the wheel at the right end of the machine. Turning it
moves the needle up and down by hand.

Use it for the first stitch, or to put the needle exactly where you
want it, slowly. On most home machines you turn it toward you.

The speed comes from the foot control, a pedal on the floor. The harder
you press, the faster it sews.

```figure
(still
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
  (ring 293 75 24 'ink 2.5)
  (line 200 114 280 86 'ink 1)
  (sw-tag 190 118 "handwheel" 'centre))
(if (>= (said) 1) (sw-tag 160 150 "turn it toward you, slowly" 'centre))
(if (>= (said) 2)
  (begin
    (rect 230 206 50 10 'grey) (frame 230 206 50 10 'ink 1.5)
    (path '(255 206 255 198) 'ink 1.5)
    (sw-tag 150 214 "foot control: speed" 'centre)))
```

---

## Fingers and the needle

A machine needle goes up and down very fast, and it can go through a
finger.

So keep your fingers at the sides of the presser foot, guiding the
cloth.

Never put them in front of the needle, not even to hold the cloth flat.
That is the foot's job.

```figure
(define t (seconds))
(still
  (text 160 44 "seen from above; you sit below" 'centre 'small)
  (sw-cloth 40 60 240 150 'right)
  (rect 140 100 16 50 'grey) (frame 140 100 16 50 'ink 1.5)
  (rect 164 100 16 50 'grey) (frame 164 100 16 50 'ink 1.5))
(if (< (modulo (* 6 t) 1) 0.5) (circle 160 120 4 'ink) (ring 160 120 4 'ink 1))
(if (>= (said) 1)
  (begin
    (circle 96 140 12 'grey) (ring 96 140 12 'ink 1.5)
    (circle 224 140 12 'grey) (ring 224 140 12 'ink 1.5)
    (sw-tag 96 176 "fingers here" 'centre)
    (sw-tag 224 176 "or here" 'centre)))
(if (>= (said) 2)
  (begin
    (rect 146 152 28 44 'bad) (frame 146 152 28 44 'ink 1)
    (sw-tag 160 204 "never in front" 'centre)))
```

---

## Switch it off

Most accidents happen when a hand is near the needle while a foot is
on the pedal.

So before you reach near the needle, take your foot off the pedal. And
switch the machine off before you thread it, change the needle or the
foot, or reach under the foot.

One more: pull pins out before they reach the foot. Sewing over a pin
can break the needle.

```figure
(still (text 160 36 "Safety" 'centre 'body 'bold))
(text 160 62 "hand near the needle" 'centre 'small)
(text 160 80 "and a foot on the pedal: danger" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 160 116 "near the needle: foot off the pedal" 'centre 'small)
    (text 160 136 "switch it off before threading," 'centre 'small 'bold)
    (text 160 156 "a new needle or foot, or under it" 'centre 'small)))
(if (>= (said) 2) (text 160 194 "pins out before the foot" 'centre 'small 'bold))
```

---

## In short

The needle and the bobbin give the two threads, and they lock inside
the cloth.

The presser foot holds the cloth, the feed dogs move it over the needle
plate, and the handwheel moves the needle by hand.

Fingers stay at the sides, and the machine goes off for any job under
the foot. Next, the practice.

```figure
(still (text 160 36 "In short" 'centre 'body 'bold))
(text 160 76 "needle + bobbin: two threads" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 110 "foot holds; feed dogs move" 'centre 'small)
    (text 160 132 "handwheel: the needle by hand" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 170 "fingers at the sides" 'centre 'small)
    (text 160 192 "switched off for jobs under the foot" 'centre 'small)))
```

```sources
(source "Encyclopaedia Britannica, article Sewing machine: the needle with its eye near the point, and the lockstitch, made from a top thread and a bobbin thread")
```
