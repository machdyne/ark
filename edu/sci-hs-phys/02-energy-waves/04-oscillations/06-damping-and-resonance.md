# Damping and resonance

```lesson
(objective "Explain damping, and resonance when a push matches the natural frequency.")
(standards "HS-PS3-1")
(minutes 25)
(keywords "damping" "natural frequency" "resonance")
```

You learn why real oscillations die away, and why pushes at just the
right rhythm can build a large one.

A real pendulum or spring does not swing for ever. Friction and the
push of the air do negative work on it, and its mechanical energy turns into
thermal energy. The loss of energy that makes an oscillation die away
is **damping**. As the energy goes, the amplitude shrinks; the period
stays almost the same.

Choose the damping and watch the block on its spring.

```figure
(define d (choice 'damp '("none" "light" "heavy") "Damping"))
(define b (if (= d 0) 0 (if (= d 1) 0.25 1)))
(define (xa s) (* 8 (exp (* (- b) s)) (cos (* 2 pi s))))
(still
  (wv-wall 20 20 70)
  (wv-surface 20 300 70 #f)
  (graph 40 100 260 100 0 8 -10 10)
  (graph-axes 1 5 "t (s)" "x (cm)")
  (plot xa 'ink 1.5))
(define t (modulo (seconds) 8))
(define x (xa t))
(define bx (+ 140 (* 4 x)))
(graph 40 100 260 100 0 8 -10 10)
(wv-spring 20 bx 50 6)
(wv-block bx 40 30 30 'grey #f)
(plot-point t x 'warm)
(text 250 30 (string-append "energy left: " (fmt (* 100 (exp (* -2 b t))) 0) "%") 'centre 'small)
(caption "Real time; it starts again every 8 s.")
```

```sources
(source "OpenStax, College Physics 2e (2022), section 16.7, Damped Harmonic Motion, and section 16.8, Forced Oscillations and Resonance")
```

```check
(choice
  (ask "A swing is left to itself and slowly comes to rest. Where did its energy go?")
  (right "Air resistance and friction at the hinges turned it into thermal energy")
  (wrong "It was used up and no longer exists"
    "Energy is never destroyed. The swing's mechanical energy became thermal energy in the air and the hinges.")
  (wrong "It turned into potential energy, which the swing keeps"
    "At rest at the bottom, the swing has its least potential energy. The energy left the swing as thermal energy.")
  (hint "Damping is the loss of mechanical energy. Where does it go?"))
```

---

## Natural frequency

Pull a system aside and let it go, and it oscillates at its own
frequency: the **natural frequency**. For a spring it is
$f = 1 / (2 pi sqrt(m/k))$; for a pendulum, $f = 1 / (2 pi sqrt(L/g))$.

A swing, a bridge, a building and a guitar string each have natural
frequencies set by their masses and stiffness.

```check
(number
  (ask "A 1.0 kg block hangs on a spring with k = 39.5 N/m, so its period is about 1.0 s. What is its natural frequency, to the nearest tenth of a hertz?")
  (answer 1) (within 0.05) (unit "Hz") (from "1 / (2 pi sqrt(1.0/39.5))")
  (wrong-if 6.3 "That is sqrt(k/m), in radians per second. The frequency in hertz is 1/T.")
  (hint "f = 1/T, and T is about 1.0 s."))
```

---

## Resonance

Push a swing once, and it swings at its natural frequency. Push it
again each time it comes back, and every push adds energy: the swings
grow. When a repeated push has the system's natural frequency, the
amplitude builds up until damping removes energy as fast as the pushes
add it. That is **resonance**.

The graph shows how large the swings become for pushes of each
frequency, on a system whose natural frequency is 1.0 Hz.

```figure
(define fd (slider 'f 0.2 2 1 "Push freq. (Hz)" 0.1))
(define q (choice 'q '("light" "heavy") "Damping"))
(define Q (if (= q 0) 8 2))
(define (amp r) (/ 1 (sqrt (+ (expt (- 1 (* r r)) 2) (expt (/ r Q) 2)))))
(graph 50 30 240 160 0 2 0 9)
(graph-axes 0.5 2 "" "size")
(text (gx 2) (+ (gy 0) 28) "push frequency (Hz)" 'right 'tiny)
(plot amp 'ink 2)
(plot-point fd (min 9 (amp fd)) 'warm)
(line (gx 1) (gy 0) (gx 1) (gy 9) 'grey 1)
(text (+ (gx 1) 4) 40 "natural f" 'small)
(caption "Swing size compared with a very slow push.")
```

```check
(choice
  (ask "Set the push frequency to 1.0 Hz, then to 1.5 Hz. When are the swings largest?")
  (right "At 1.0 Hz, the natural frequency")
  (wrong "At the highest push frequency, since faster pushes add more energy"
    "Pushes out of step with the swinging sometimes push against the motion and take energy away. Only pushes in step keep adding energy.")
  (wrong "They are the same size at every frequency"
    "Look at the graph: the peak is at the natural frequency, and the swings are far smaller elsewhere.")
  (hint "Find the peak of the graph."))
```

---

## Damping limits resonance

With light damping, the resonance peak is tall and narrow. With heavy
damping, it is low and wide. Engineers add damping where resonance
would be dangerous: a car's shock absorbers damp the bouncing of its
springs.

```sources
(source "OpenStax, College Physics 2e (2022), section 16.7, Damped Harmonic Motion, and section 16.8, Forced Oscillations and Resonance")
```

```check
(choice
  (ask "A car's shock absorbers wear out. What do you expect after it hits a bump?")
  (right "The car bounces up and down many times before it settles")
  (wrong "The car does not bounce at all"
    "The shock absorbers are what stop the bouncing. Without their damping, the springs keep the car oscillating longer.")
  (wrong "The car bounces faster, at a higher frequency"
    "The natural frequency depends on the car's mass and its springs, which have not changed. What changes is how fast the bouncing dies away.")
  (hint "Shock absorbers supply damping."))
```

---

## Practice

```check
(choice
  (ask "To push a child on a swing as high as possible with small pushes, when should you push?")
  (right "Once each swing, in step with the swing's natural frequency")
  (wrong "As often as you can, as fast as you can"
    "Pushes out of step with the swing often push against its motion. Only pushes at the natural frequency keep adding energy.")
  (wrong "Once only, as hard as you can"
    "One push gives one dose of energy, which damping then removes. Repeated pushes in step build the swing up.")
  (hint "Resonance needs repeated pushes at the natural frequency."))
```

```check
(number
  (ask "A pendulum 0.25 m long is pushed gently at its natural frequency. What frequency is that, to the nearest tenth of a hertz?")
  (answer 1) (within 0.05) (unit "Hz") (from "1 / (2 pi sqrt(0.25/9.8))")
  (wrong-if 6.3 "That is sqrt(g/L), which is not in hertz. f = 1 / (2 pi sqrt(L/g)).")
  (hint "T = 2 pi sqrt(0.25/9.8) is about 1.0 s.")
  (hint "f = 1/T."))
```

So: damping drains an oscillation's energy as thermal energy, and pushes
at the natural frequency build large oscillations by resonance.

# Lecture

## Nothing swings for ever

Give a child on a swing one push, and walk away. The swings get smaller
and smaller, and at last the swing hangs still.

Every real oscillation dies away like this. In this lecture you will
see where its energy goes. And you will see how pushes at just the
right rhythm can build an oscillation up instead.

```figure
(still (wv-surface 110 210 20 #t))
(define t (seconds))
(define tt (modulo t 16))
(wv-pendulum 160 20 150 (* (exp (* -0.2 tt)) (wv-swing 25 2.4 tt)) 10 'warm)
(caption "It starts again every 16 s.")
```

---

## Damping

As the swing moves, friction at its hinges and the push of the air act
against the motion. They do negative work on it: they take energy away.

That mechanical energy turns into thermal energy. The air and the
hinges get a tiny bit warmer.

This loss of energy, which makes an oscillation die away, is called
damping. The energy is not destroyed. It just leaves the swing.

```figure
(still
  (wv-wall 20 20 70)
  (wv-surface 20 300 70 #f)
  (line 155 14 155 76 'grey 1))
(define b 0.25)
(define t (modulo (seconds) 8))
(define e (exp (* (- b) t)))
(define x (* 8 e (cos (* 2 pi t))))
(define v (* -8 e (+ (* b (cos (* 2 pi t))) (* 2 pi (sin (* 2 pi t))))))
(define bx (+ 140 (* 4 x)))
(wv-spring 20 bx 55 6)
(wv-block bx 40 30 30 'grey #f)
(if (> (abs v) 3) (arrow (+ bx 15) 90 (- (+ bx 15) (* 0.6 v)) 90 'warm 2))
(text 30 94 "friction and air" 'tiny)
(if (>= (said) 1)
  (text 160 150 (string-append "energy left: " (fmt (* 100 (exp (* -2 b t))) 0) "%") 'centre 'body 'bold))
(if (>= (said) 1) (text 160 175 "the rest is now thermal energy" 'centre 'small))
(if (>= (said) 2) (text 160 215 "damping" 'centre 'big 'bold))
(caption "Real time; it starts again every 8 s.")
```

---

## Smaller, but just as quick

Watch what damping changes. The swings shrink, cycle by cycle.

But the time for each cycle hardly changes. The peaks on the graph get
lower, yet they stay the same distance apart.

It is the same rule you met for a spring. A smaller amplitude does not
change the period.

```figure
(define b 0.25)
(define (xa s) (* 8 (exp (* (- b) s)) (cos (* 2 pi s))))
(still
  (wv-wall 20 20 70)
  (wv-surface 20 300 70 #f)
  (graph 40 100 260 100 0 8 -10 10)
  (graph-axes 1 5 "t (s)" "x (cm)")
  (plot xa 'ink 1.5))
(define t (modulo (seconds) 8))
(define x (xa t))
(define bx (+ 140 (* 4 x)))
(graph 40 100 260 100 0 8 -10 10)
(wv-spring 20 bx 50 6)
(wv-block bx 40 30 30 'grey #f)
(plot-point t x 'warm)
(if (>= (said) 1)
  (begin
    (for-range 0 8 (lambda (k) (line (gx k) (gy 10) (gx k) (gy (xa k)) 'grey 1)))
    (text 250 30 "peaks 1 s apart" 'centre 'small 'bold)))
```

---

## Light and heavy

With no damping at all, the block would swing for ever, the same every
time.

With light damping, it dies away slowly, over many cycles.

With heavy damping, it dies away in just a few cycles.

```figure
(define d (said))
(define b (if (= d 0) 0 (if (= d 1) 0.25 1)))
(define (xa s) (* 8 (exp (* (- b) s)) (cos (* 2 pi s))))
(still
  (wv-wall 20 20 70)
  (wv-surface 20 300 70 #f))
(define t (modulo (seconds) 8))
(define x (xa t))
(define bx (+ 140 (* 4 x)))
(graph 40 100 260 100 0 8 -10 10)
(graph-axes 1 5 "t (s)" "x (cm)")
(plot xa 'ink 1.5)
(wv-spring 20 bx 50 6)
(wv-block bx 40 30 30 'grey #f)
(plot-point t x 'warm)
(text 250 30 (if (= d 0) "no damping" (if (= d 1) "light damping" "heavy damping")) 'centre 'small 'bold)
```

---

## Natural frequency

Pull a system aside and let it go. It oscillates at its own frequency,
called its natural frequency.

For a block on a spring, the natural frequency is one over the period:
$f = 1 / (2 pi sqrt(m/k))$.

```say
(say "For a block on a spring, the natural frequency is one over the period. f equals one over two pi times the square root of m over k.")
```

For a pendulum, put L over g in place of m over k.

A 1 kilogram block on a spring with k equal to 39.5 newtons per meter
has a period of about 1 second. So its natural frequency is about 1
hertz. A pendulum a quarter of a meter long has nearly the same one.

```figure
(still
  (wv-wall 20 56 90)
  (wv-surface 20 180 90 #f)
  (wv-surface 220 280 20 #t))
(define t (seconds))
(define bx (+ 100 (* 30 (cos (/ (* 2 pi t) (* 2 pi (sqrt (/ 1 39.5))))))))
(wv-spring 20 (- bx 11) 79 6)
(wv-block (- bx 11) 68 22 22 'grey #f)
(wv-pendulum 250 20 70 (wv-swing 15 (* 2 pi (sqrt (/ 0.25 9.8))) t) 7 'warm)
(if (>= (said) 1) (math 160 150 "f = 1 / (2 pi sqrt(m/k))"))
(if (>= (said) 2) (math 160 190 "f = 1 / (2 pi sqrt(L/g))"))
(if (>= (said) 3)
  (begin
    (text 100 115 "1 kg, k = 39.5 N/m: 1 Hz" 'centre 'tiny)
    (text 250 115 "0.25 m: 1 Hz" 'centre 'tiny)))
```

---

## Everything has one

A swing, a bridge, a building and a guitar string each have natural
frequencies. A swing's is set by its length. The others' are set by
their masses and their stiffness.

More mass makes the natural frequency lower. More stiffness makes it
higher. A heavy, floppy thing swings slowly. A light, stiff thing
vibrates fast.

```figure
(define (row y m k w)
  (let* ((T (* 2 pi (sqrt (/ m k))))
         (bx (+ 140 (* 30 (cos (/ (* 2 pi (seconds)) T))))))
    (wv-wall 20 (- y 34) y)
    (wv-surface 20 200 y #f)
    (wv-spring 20 (- bx (/ w 2)) (- y (/ w 2)) 6)
    (wv-block (- bx (/ w 2)) (- y w) w w 'grey #f)
    (text 300 (- y 18) (string-append (fmt m 2) " kg, " (fmt k 0) " N/m") 'right 'tiny)
    (text 300 (- y 4) (string-append "f = " (fmt (/ 1 T) 2) " Hz") 'right 'small 'bold)))
(row 70 4 10 34)
(row 140 1 40 22)
(row 210 0.25 160 14)
(if (>= (said) 1) (text 160 232 "heavy and soft: slow.  light and stiff: fast." 'centre 'small))
```

---

## Pushes in step

Now push the swing again, each time it comes back to you. Every push
adds a little energy, and the swings grow.

The pushes must come at the natural frequency. Then each push is in
step with the motion, and always helps it along.

Pushes out of step do not work. Sometimes they push against the motion,
and take energy away.

```figure
(still
  (wv-surface 60 140 20 #t)
  (wv-surface 190 270 20 #t))
(define t (seconds))
(define tt (modulo t 20))
(define ph (/ (modulo tt 2) 2))
(define a1 (* 25 (- 1 (exp (* -0.15 tt))) (cos (* pi tt))))
(define a2 (* 5 (- (cos (* pi tt)) (cos (* 1.5 pi tt)))))
(define d1 (deg->rad a1))
(wv-pendulum 100 20 120 a1 8 'warm)
(if (and (< ph 0.1) (> tt 0.5))
  (arrow (+ 100 (* 120 (sin d1)) 22) (+ 20 (* 120 (cos d1))) (+ 100 (* 120 (sin d1)) 10) (+ 20 (* 120 (cos d1))) 'ink 2.5))
(text 100 175 "pushed in step" 'centre 'small)
(text 100 190 (string-append "pushes: " (fmt (+ 1 (floor (/ tt 2))) 0)) 'centre 'small)
(if (>= (said) 2)
  (begin
    (wv-pendulum 230 20 120 a2 8 'warm)
    (text 230 175 "pushed out of step" 'centre 'small)))
(caption "It starts again every 20 s.")
```

---

## Resonance

When repeated pushes have the system's natural frequency, the
amplitude builds up. It grows until damping takes energy away as fast
as the pushes add it. This is resonance.

The graph shows how large the swings become for pushes of each
frequency. This system's natural frequency is 1 hertz.

Watch the push frequency sweep from slow to fast. Far below 1 hertz,
the swings stay small. Near 1 hertz, they shoot up to a tall peak. Far
above, they are small again.

```figure
(define Q 8)
(define (amp r) (/ 1 (sqrt (+ (expt (- 1 (* r r)) 2) (expt (/ r Q) 2)))))
(still
  (graph 50 30 240 160 0 2 0 9)
  (graph-axes 0.5 2 "" "size")
  (text (gx 2) (+ (gy 0) 28) "push frequency (Hz)" 'right 'tiny)
  (plot amp 'ink 2)
  (line (gx 1) (gy 0) (gx 1) (gy 9) 'grey 1)
  (text (+ (gx 1) 4) 40 "natural f" 'small))
(define t (seconds))
(define fd (if (>= (said) 2) (+ 0.2 (* 1.8 (/ (modulo t 12) 12))) 1))
(graph 50 30 240 160 0 2 0 9)
(plot-point fd (min 9 (amp fd)) 'warm)
(if (>= (said) 2) (text 160 236 (string-append "pushes at " (fmt fd 1) " Hz") 'centre 'small 'bold))
(caption "Swing size compared with a very slow push.")
```

---

## Damping limits resonance

Damping decides how tall the peak can grow. With light damping, the
peak is tall and narrow.

With heavy damping, it is low and wide.

So engineers add damping where resonance would be dangerous. A car's
shock absorbers damp the bouncing of its springs.

When they wear out, the car bounces up and down many times after a
bump. It bounces at about the same natural frequency as before. It
just takes longer to settle.

```figure
(define (amp Q r) (/ 1 (sqrt (+ (expt (- 1 (* r r)) 2) (expt (/ r Q) 2)))))
(graph 50 30 240 160 0 2 0 9)
(graph-axes 0.5 2 "" "size")
(text (gx 2) (+ (gy 0) 28) "push frequency (Hz)" 'right 'tiny)
(line (gx 1) (gy 0) (gx 1) (gy 9) 'grey 1)
(plot (lambda (r) (amp 8 r)) 'ink 2)
(text (+ (gx 1) 6) 44 "light damping" 'small)
(if (>= (said) 1)
  (begin
    (plot (lambda (r) (amp 2 r)) 'warm 2)
    (text (gx 1.4) (- (gy 2) 4) "heavy damping" 'small)))
(if (>= (said) 2) (text 160 236 "shock absorbers: damping on purpose" 'centre 'small 'bold))
```

---

## An example, slowly

A pendulum 0.25 meters long is pushed gently. At what frequency should
the pushes come?

First its period: 2 pi times the square root of 0.25 over 9.8. 0.25 over
9.8 is about 0.0255. Its square root is about 0.16, and 2 pi times that
is about 1 second.

The natural frequency is 1 over the period: about 1 hertz. Push once a
second, in step, and small pushes build a big swing.

A common slip is to stop at the square root of g over L, about 6.3.
That is not in hertz. The frequency is 1 over the period.

```figure
(still (wv-surface 230 290 20 #t))
(define t (seconds))
(wv-pendulum 260 20 80 (wv-swing 15 (* 2 pi (sqrt (/ 0.25 9.8))) t) 8 'warm)
(text 20 40 "L = 0.25 m" 'body)
(if (>= (said) 1)
  (begin
    (text 20 70 "L/g = 0.25/9.8 = 0.0255" 'body)
    (text 20 95 "T = 2 pi x 0.16 = 1.0 s" 'body)))
(if (>= (said) 2) (text 20 125 "f = 1/T = 1.0 Hz" 'body 'bold))
(if (>= (said) 3) (text 20 155 "not sqrt(g/L) = 6.3" 'body))
```

---

## In short

Damping drains an oscillation's energy, turning it into thermal energy.
The amplitude shrinks, but the period stays almost the same.

Every system has a natural frequency, set by its mass and stiffness, or
by its length and gravity.

Pushes at the natural frequency build a large oscillation. That is
resonance, and damping limits how large it grows. So to push a child
high with small pushes, push once each swing, in step.

```figure
(define (amp r) (/ 1 (sqrt (+ (expt (- 1 (* r r)) 2) (expt (/ r 8) 2)))))
(still
  (graph 170 40 130 100 0 2 0 9)
  (plot amp 'ink 1.5)
  (line (gx 1) (gy 0) (gx 1) (gy 9) 'grey 1)
  (wv-surface 50 110 20 #t))
(define t (seconds))
(define tt (modulo t 16))
(wv-pendulum 80 20 110 (* (exp (* -0.2 tt)) (wv-swing 20 2.1 tt)) 8 'warm)
(text 80 160 "damping" 'centre 'small)
(if (>= (said) 1) (text 235 160 "natural frequency" 'centre 'small))
(if (>= (said) 2) (text 160 210 "push in step: resonance" 'centre 'body 'bold))
```
