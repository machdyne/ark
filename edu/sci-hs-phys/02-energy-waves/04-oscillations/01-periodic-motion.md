# Periodic motion

```lesson
(objective "Describe an oscillation by its amplitude, period and frequency, and use f = 1/T.")
(standards "HSF-TF.B.5" "HSA-CED.A.4")
(minutes 20)
(keywords "oscillation" "equilibrium position" "amplitude")
```

You learn to describe a motion that repeats, with three numbers.

Pull a block on a spring to one side and let go. It moves back and
forth, over and over. A motion that repeats back and forth about one
place is an **oscillation**. The place where the object would rest,
with no net force on it, is its **equilibrium position**.

The greatest distance the object moves from its equilibrium position
is the **amplitude**. A block that swings from 10 cm left to 10 cm right
of equilibrium has an amplitude of 10 cm, not 20 cm.

```sources
(source "OpenStax, College Physics 2e (2022), section 16.2, Period and Frequency in Oscillations")
```

```check
(number
  (ask "A block on a spring moves between 6 cm left and 6 cm right of its equilibrium position. What is its amplitude, in cm?")
  (answer 6) (unit "cm")
  (wrong-if 12 "12 cm is the whole distance from one end to the other. The amplitude is measured from the equilibrium position to one end.")
  (hint "Measure from the middle to one end."))
```

---

## Period and frequency

As in circular motion, the period $T$ is the time of one whole cycle,
there and back again, and the frequency $f$ is the number of cycles
each second, in hertz. Each is one over the other:

$$ f = 1/T $$

Move the sliders. The graph shows the block's position against time,
and the dot is where it is now.

```figure
(define A (slider 'A 2 10 8 "Amplitude (cm)" 1))
(define T (slider 'T 0.5 2 1 "Period (s)" 0.25))
(still
  (wv-wall 20 20 70)
  (line 155 14 155 76 'grey 1)
  (text 155 10 "equilibrium" 'centre 'tiny)
  (graph 50 100 250 100 0 4 -10 10)
  (graph-axes 1 5 "t (s)" "x (cm)")
  (plot (lambda (s) (* A (cos (/ (* 2 pi s) T)))) 'ink 1.5)
  (text 160 232 (string-append "f = 1/T = " (fmt (/ 1 T) 2) " Hz") 'centre 'small 'bold))
(define t (seconds))
(define x (* A (cos (/ (* 2 pi t) T))))
(define bx (+ 140 (* 4 x)))
(graph 50 100 250 100 0 4 -10 10)
(wv-spring 20 bx 45 6)
(wv-block bx 30 30 30 'grey #f)
(plot-point (modulo t 4) x 'warm)
```

```check
(number
  (ask "A block takes 0.50 s for each whole cycle. What is its frequency, in hertz?")
  (answer 2) (unit "Hz") (from "1/0.50")
  (wrong-if 0.5 "0.50 s is the period, the time for one cycle. The frequency is how many cycles fit in one second: 1/T.")
  (hint "f = 1/T."))
```

---

## What the amplitude does not change

Try a small amplitude and a large one with the same period setting:
the block goes farther, and faster, but each cycle takes the same time.
For a block on a spring, the period does not depend on the amplitude.
The graph's peaks get taller, but they stay the same distance apart.

```check
(choice
  (ask "You pull a block on a spring twice as far before letting go. What happens to its period?")
  (right "It stays the same")
  (wrong "It doubles, because the block has twice as far to go"
    "It has twice as far to go, but the spring pulls it twice as hard, so it moves faster. The two effects cancel exactly.")
  (wrong "It halves, because the spring pulls harder"
    "The stronger pull is matched by the longer path. A spring's period does not depend on the amplitude.")
  (hint "Watch the graph: does the time between peaks change with the amplitude?"))
```

---

## Worked example

```example
(example
  (problem "A child on a swing makes 10 whole swings, there and back, in 25 s. What are the period and the frequency?")
  (step "Period: time for one cycle = 25 s / 10 = 2.5 s.")
  (step "Frequency: f = 1/T = 1/2.5 = 0.40 Hz.")
  (answer "T = 2.5 s, f = 0.40 Hz"))
```

```example
(example
  (problem "A machine part vibrates at 50 Hz. What is its period?")
  (step "T = 1/f.")
  (step (number (ask "T, in seconds?") (answer 0.02) (unit "s") (from "1/50")
    (wrong-if 50 "50 is the frequency, cycles per second. The period is the time of one cycle: 1/50 s.")
    (hint "1 / 50.")))
  (answer "0.020 s"))
```

---

## Practice

```check
(number
  (ask "You count 30 cycles of a block on a spring in 15 s. What is its frequency, in hertz?")
  (answer 2) (unit "Hz") (from "30 / 15")
  (wrong-if 0.5 "That is the period, 15 s / 30 cycles. The frequency is cycles per second: 30 / 15.")
  (hint "Frequency = cycles / time."))
```

```check
(choice
  (ask "A pendulum takes 1 s to swing from its far left to its far right. What is its period?")
  (right "2 s" (true "2 * 1 = 2"))
  (wrong "1 s"
    "Left to right is only half a cycle. A whole cycle comes back to the start: left to right and back again.")
  (wrong "0.5 s"
    "Half a cycle takes 1 s, so a whole cycle takes longer, not shorter.")
  (hint "A period is there and back again."))
```

So: an oscillation is described by its amplitude, measured from
equilibrium, its period $T$, and its frequency $f = 1/T$.

# Lecture

## Things that repeat

Watch a child on a swing. Out and back, out and back, again and again.

A block on a spring does the same. So does a plucked guitar string,
though it moves too fast for your eye to follow.

Each of these motions repeats, back and forth, about one place. In this
lecture you will learn to describe any of them with just three numbers.

```figure
(still
  (wv-surface 30 130 20 #t)
  (wv-wall 170 110 150)
  (wv-surface 170 310 150 #f))
(define t (seconds))
(define bx (+ 240 (* 24 (cos (/ (* 2 pi t) 1.2)))))
(wv-pendulum 80 20 110 (wv-swing 20 2.1 t) 8 'warm)
(if (>= (said) 1)
  (begin
    (wv-spring 170 (- bx 13) 137 6)
    (wv-block (- bx 13) 124 26 26 'grey #f)))
(if (>= (said) 2)
  (text 160 205 "amplitude, period, frequency" 'centre 'body 'bold))
```

---

## Equilibrium and oscillation

Leave a block on a spring alone, and it rests in one place. There the
spring is neither stretched nor squeezed, so there is no net force on
the block.

That resting place is called the equilibrium position.

Now pull the block to one side and let go. It moves back and forth
about the equilibrium position, over and over. A motion that repeats
like this is called an oscillation.

```figure
(still
  (wv-wall 30 76 110)
  (wv-surface 30 300 110 #f)
  (line 160 50 160 114 'grey 1))
(define t (seconds))
(define x (if (>= (said) 2) (* 50 (cos (/ (* 2 pi t) 1.6))) 0))
(define bx (+ 160 x))
(wv-spring 30 (- bx 15) 95 7)
(wv-block (- bx 15) 80 30 30 'grey #f)
(if (= (said) 0) (text 160 150 "at rest: no net force" 'centre 'small))
(if (>= (said) 1) (text 160 44 "equilibrium position" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 160 "an oscillation" 'centre 'big 'bold))
```

---

## Amplitude

The first number is the amplitude. It is the greatest distance the
object moves from its equilibrium position.

This block swings from 10 centimeters left of equilibrium to 10
centimeters right. Its amplitude is 10 centimeters.

A common mistake is to say 20. Twenty centimeters is the whole distance
from one end to the other. The amplitude is measured from the middle to
one end only.

```figure
(still
  (wv-wall 30 56 90)
  (wv-surface 30 300 90 #f)
  (line 170 40 170 120 'grey 1)
  (line 130 100 130 120 'grey 1)
  (line 210 100 210 120 'grey 1)
  (text 130 132 "-10 cm" 'centre 'tiny)
  (text 170 132 "0" 'centre 'tiny)
  (text 210 132 "+10 cm" 'centre 'tiny))
(define t (seconds))
(define bx (+ 170 (* 40 (cos (/ (* 2 pi t) 2)))))
(wv-spring 30 (- bx 13) 77 7)
(wv-block (- bx 13) 64 26 26 'grey #f)
(dot bx 110 'warm)
(if (>= (said) 1)
  (begin
    (arrow 170 160 210 160 'warm 2)
    (text 190 154 "A = 10 cm" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (line 130 190 210 190 'ink 1)
    (line 130 184 130 196 'ink 1)
    (line 210 184 210 196 'ink 1)
    (text 170 184 "20 cm" 'centre 'small)
    (line 120 178 220 200 'bad 2)
    (text 170 216 "end to end: not the amplitude" 'centre 'small)))
```

---

## The period

The second number is the period, T. It is the time for one whole cycle.

A whole cycle means there and back again. The block starts at one end,
goes to the other end, and comes back to where it started.

This block takes 2 seconds for each cycle. Watch the clock. Every 2
seconds, the block is back at the start.

```figure
(still
  (wv-wall 30 56 90)
  (wv-surface 30 300 90 #f)
  (line 210 40 210 94 'grey 1)
  (text 210 36 "start" 'centre 'tiny))
(define t (seconds))
(define bx (+ 170 (* 40 (cos (/ (* 2 pi t) 2)))))
(wv-spring 30 (- bx 13) 77 7)
(wv-block (- bx 13) 64 26 26 'grey #f)
(if (>= (said) 1)
  (begin
    (arrow 210 112 130 112 'ink 1.5)
    (text 170 106 "there" 'centre 'tiny)
    (arrow 130 128 210 128 'ink 1.5)
    (text 170 142 "and back" 'centre 'tiny)))
(if (>= (said) 2)
  (begin
    (text 160 180 (string-append "clock: " (fmt t 1) " s") 'centre 'body)
    (text 160 202 (string-append "cycles: " (fmt (floor (/ t 2)) 0)) 'centre 'body)
    (text 160 230 "T = 2 s" 'centre 'big 'bold)))
```

---

## Half a cycle is not a period

Here is a trap. A pendulum takes 1 second to swing from its far left to
its far right. Is its period 1 second?

No. Left to right is only half a cycle. The bob must also swing back,
and that takes another second. So the period is 2 seconds.

```figure
(still (wv-surface 110 210 20 #t))
(define t (seconds))
(define ph (/ (modulo t 2) 2))
(wv-pendulum 160 20 140 (wv-swing 20 2 t) 9 'warm)
(if (= (said) 0)
    (text 160 200 "end to end: 1 s" 'centre 'small)
    (text 160 200 (if (< ph 0.5) "one way: 1 s" "and back: 1 s more") 'centre 'small))
(if (>= (said) 1) (text 160 228 "a whole cycle: T = 2 s" 'centre 'body 'bold))
```

---

## Frequency

The third number is the frequency, f. It is the number of cycles in
each second. Its unit is the hertz. One hertz is one cycle each second.

Period and frequency are two views of the same thing. If each cycle
takes a quarter of a second, then four cycles fit into each second.

So the frequency is one over the period: $f = 1/T$. And the other way
round, the period is one over the frequency.

```say
(say "So the frequency is one over the period: f equals one over T. And the other way round, the period is one over the frequency.")
```

```figure
(still
  (text 160 22 "T = 0.25 s" 'centre 'small)
  (graph 40 50 250 100 0 1 -1.2 1.2)
  (graph-axes 0.25 1 "t (s)" "x")
  (plot (lambda (s) (cos (/ (* 2 pi s) 0.25))) 'ink 1.5))
(define t (seconds))
(define tt (modulo t 1))
(graph 40 50 250 100 0 1 -1.2 1.2)
(plot-point tt (cos (/ (* 2 pi tt) 0.25)) 'warm)
(if (>= (said) 1)
  (begin
    (for-range 0 4 (lambda (i) (text (gx (+ 0.125 (* 0.25 i))) 44 (fmt (+ i 1) 0) 'centre 'small 'bold)))
    (text 160 185 "4 cycles in 1 second" 'centre 'body)))
(if (>= (said) 2) (text 160 215 "f = 1/T = 1/0.25 = 4 Hz" 'centre 'big 'bold))
```

---

## Long period, low frequency

Watch what happens as the period grows. Each cycle takes longer, so
fewer cycles fit into each second.

With a period of half a second, the frequency is 2 hertz. With a period
of 1 second, it is 1 hertz. With a period of 2 seconds, it is only half
a hertz: one cycle every two seconds.

A long period means a low frequency. A short period means a high
frequency.

```figure
(still
  (wv-wall 30 26 60)
  (wv-surface 30 300 60 #f))
(define t (seconds))
(define n (floor (/ (modulo t 12) 4)))
(define T (if (= n 0) 0.5 (if (= n 1) 1 2)))
(define tl (modulo t 4))
(define x (* 8 (cos (/ (* 2 pi tl) T))))
(define bx (+ 160 (* 4 x)))
(wv-spring 30 (- bx 13) 47 7)
(wv-block (- bx 13) 34 26 26 'grey #f)
(graph 40 90 250 80 0 4 -10 10)
(graph-axes 1 5 "t (s)" "x (cm)")
(plot (lambda (s) (* 8 (cos (/ (* 2 pi s) T)))) 'ink 1.5)
(plot-point tl x 'warm)
(text 160 215 (string-append "T = " (fmt T 1) " s,  f = 1/T = " (fmt (/ 1 T) 1) " Hz") 'centre 'body 'bold)
```

---

## What the amplitude does not change

Now change the amplitude instead. These two blocks sit on the same kind
of spring, but the lower one swings three times as far.

It goes farther, and it moves faster. But watch them turn around. They
reach their ends at the same moments.

For a block on a spring, the period does not depend on the amplitude.
On the graph, the lower block's peaks are taller, but they stay the
same distance apart.

```figure
(still
  (wv-wall 30 26 60) (wv-surface 30 300 60 #f)
  (wv-wall 30 96 130) (wv-surface 30 300 130 #f)
  (line 160 20 160 134 'grey 1)
  (graph 40 155 250 65 0 4.5 -10 10)
  (graph-axes 1.5 5 "t (s)" "x (cm)")
  (plot (lambda (s) (* 3 (cos (/ (* 2 pi s) 1.5)))) 'ink 1.5)
  (plot (lambda (s) (* 9 (cos (/ (* 2 pi s) 1.5)))) 'warm 1.5))
(define t (seconds))
(define c (cos (/ (* 2 pi t) 1.5)))
(define ph (/ (modulo t 1.5) 1.5))
(define b1 (+ 160 (* 12 c)))
(define b2 (+ 160 (* 36 c)))
(wv-spring 30 (- b1 12) 48 6)
(wv-block (- b1 12) 36 24 24 'grey #f)
(wv-spring 30 (- b2 12) 118 6)
(wv-block (- b2 12) 106 24 24 'grey #f)
(graph 40 155 250 65 0 4.5 -10 10)
(plot-point (modulo t 4.5) (* 3 c) 'ink)
(plot-point (modulo t 4.5) (* 9 c) 'warm)
(if (and (>= (said) 1) (or (< ph 0.06) (> ph 0.94) (< (abs (- ph 0.5)) 0.06)))
  (begin
    (text 250 40 "turn" 'small 'bold)
    (text 250 110 "turn" 'small 'bold)))
```

---

## A swing, slowly

Here is an example, worked slowly. A child on a swing makes 10 whole
swings, there and back, in 25 seconds. What are the period and the
frequency?

The period is the time for one cycle. 25 seconds shared among 10 cycles
is 2.5 seconds each.

The frequency is one over the period. 1 divided by 2.5 is 0.4. So the
swing's frequency is 0.4 hertz: less than one cycle each second.

Check it the other way. 0.4 cycles each second, for 25 seconds, makes
10 cycles. That is what we counted.

```figure
(still (wv-surface 120 200 15 #t))
(define t (seconds))
(wv-pendulum 160 15 85 (wv-swing 20 2.5 t) 8 'warm)
(text 300 40 (string-append "swings: " (fmt (floor (/ t 2.5)) 0)) 'right 'small)
(text 160 135 "10 swings in 25 s" 'centre 'body)
(if (>= (said) 1) (text 160 160 "T = 25 s / 10 = 2.5 s" 'centre 'body))
(if (>= (said) 2) (text 160 185 "f = 1/T = 1/2.5 = 0.4 Hz" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 210 "check: 0.4 x 25 = 10 swings" 'centre 'body))
```

---

## Fast and slow

Frequencies can also be large. A machine part that vibrates at 50 hertz
makes 50 cycles in every second.

Its period is 1 over 50: two hundredths of a second, or 0.02 seconds.
That is far too fast for your eye to follow. You see a blur.

A slow swing and a fast machine are described in just the same way: an
amplitude, a period, and a frequency.

```figure
(define (zig i pts)
  (if (< i 0) pts
      (zig (- i 1) (cons (+ 40 (* 2.5 i)) (cons (if (odd? i) 150 170) pts)))))
(still
  (text 160 20 "one second of each" 'centre 'small 'bold)
  (graph 40 35 250 60 0 1 -1.2 1.2)
  (plot (lambda (s) (cos (* 2 pi 0.4 s))) 'ink 1.5)
  (line 40 65 290 65 'grey 1)
  (text 40 112 "a swing, 0.4 Hz" 'small)
  (path (zig 100 '()) 'ink 1)
  (line 40 160 290 160 'grey 1)
  (text 40 192 "a machine part, 50 Hz" 'small))
(define t (seconds))
(define x (* 3 (cos (* 2 pi 50 t))))
(rect (+ 240 x) 180 20 20 'grey)
(frame (+ 240 x) 180 20 20 'ink 1)
(if (>= (said) 1) (text 160 228 "T = 1/50 = 0.02 s" 'centre 'body 'bold))
```

---

## In short

An oscillation is a motion that repeats, back and forth, about an
equilibrium position.

Its amplitude is the greatest distance from equilibrium, measured to
one end only. Its period is the time for one whole cycle, there and
back again. Its frequency is the number of cycles each second, in
hertz.

And each is one over the other: f equals 1 over T.

```figure
(still
  (wv-wall 30 56 90)
  (wv-surface 30 300 90 #f)
  (line 160 40 160 94 'grey 1))
(define t (seconds))
(define bx (+ 160 (* 40 (cos (* pi t)))))
(wv-spring 30 (- bx 13) 77 7)
(wv-block (- bx 13) 64 26 26 'grey #f)
(if (>= (said) 1)
  (begin
    (text 160 125 "amplitude: from the middle to one end" 'centre 'small)
    (text 160 145 "period T: one whole cycle, in seconds" 'centre 'small)
    (text 160 165 "frequency f: cycles each second, in Hz" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "f = 1/T" 'centre 'big 'bold))
```
