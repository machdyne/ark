# Describing a wave

```lesson
(objective "Read a wave's amplitude, wavelength, crests and troughs from a graph, and its period and frequency from how one point of the medium moves in time.")
(standards "HS-PS4-1")
(minutes 25)
(keywords "wavelength" "crest" "trough")
```

You learn to read the size and spacing of a wave from a graph of its
shape, and its timing from a graph of one point.

Freeze a transverse wave on a rope and graph the rope's displacement
against position. The highest points are **crests**; the lowest are
**troughs**. The **wavelength**, $lambda$ (lambda), is the distance
from one crest to the next, or between any two matching points one
cycle apart. The amplitude, as for any oscillation, is measured from
the rest position to a crest, not from trough to crest.

```figure
(define A (slider 'A 0.05 0.25 0.2 "Amplitude (m)" 0.05))
(define L (slider 'L 0.5 2 1.5 "Wavelength (m)" 0.25))
(graph 40 30 260 150 0 4 -0.3 0.3)
(graph-axes 1 0.1 "x (m)" "y (m)")
(plot (lambda (x) (* A (sin (* 2 pi (/ x L))))) 'ink 2)
(text (gx (* 1.25 L)) (- (gy A) 6) "crest" 'centre 'small)
(text (gx (* 0.75 L)) (+ (gy (- A)) 14) "trough" 'centre 'small)
(line (gx (* 0.25 L)) (gy 0.28) (gx (* 1.25 L)) (gy 0.28) 'warm 1.5)
(line (gx (* 0.25 L)) (gy 0.26) (gx (* 0.25 L)) (gy 0.3) 'warm 1.5)
(line (gx (* 1.25 L)) (gy 0.26) (gx (* 1.25 L)) (gy 0.3) 'warm 1.5)
(text (gx (* 0.75 L)) (- (gy 0.28) 4) "wavelength" 'centre 'tiny)
(caption "The rope's shape at one moment.")
```

```sources
(source "OpenStax, College Physics 2e (2022), section 16.9, Waves")
```

```check
(number
  (ask "On a wave's graph, the crests are at x = 0.5 m, 2.5 m and 4.5 m. What is the wavelength, in meters?")
  (answer 2) (unit "m") (from "2.5 - 0.5")
  (wrong-if 4 "That is the distance across two cycles, from the first crest to the third. The wavelength is from one crest to the next.")
  (wrong-if 1 "That is from a crest to the trough between them, half a wavelength.")
  (hint "Subtract neighboring crest positions."))
```

---

## Amplitude from the graph

A crest is at $y = +A$ and a trough at $y = -A$. The height from
trough to crest is $2A$.

```check
(number
  (ask "A water wave's crests are 0.60 m above its troughs. What is its amplitude, in meters?")
  (answer 0.3) (unit "m") (from "0.60 / 2")
  (wrong-if 0.6 "0.60 m is from trough to crest. The amplitude is from the rest level to a crest, half of that.")
  (hint "Trough to crest is 2A."))
```

---

## Timing from one point

Now watch one point of the rope as time passes, and graph its
displacement against time. It oscillates: the time of one cycle is the
wave's period $T$, and $f = 1/T$ is its frequency. Every point of the
medium oscillates with the wave's frequency.

```figure
(define T (slider 'T 0.5 2 1 "Period (s)" 0.25))
(graph 40 30 260 150 0 4 -0.3 0.3)
(graph-axes 1 0.1 "t (s)" "y (m)")
(plot (lambda (t) (* 0.2 (sin (* 2 pi (/ t T))))) 'ink 2)
(line (gx (* 0.25 T)) (gy 0.26) (gx (* 1.25 T)) (gy 0.26) 'warm 1.5)
(text (gx (* 0.75 T)) (- (gy 0.26) 4) "period" 'centre 'tiny)
(text 160 220 (string-append "f = 1/T = " (fmt (/ 1 T) 2) " Hz") 'centre 'small 'bold)
```

The two graphs look alike, but they say different things. On the
position graph, crest to crest is a distance, the wavelength. On the
time graph, peak to peak is a time, the period.

```check
(choice
  (ask "A graph has peaks 0.25 apart, and its horizontal axis is time in seconds. What can you find?")
  (right "The period is 0.25 s, so the frequency is 4 Hz" (true "1/0.25 = 4"))
  (wrong "The wavelength is 0.25 m"
    "A wavelength is a distance, read from a graph against position. Peaks 0.25 s apart on a time graph give the period.")
  (wrong "The amplitude is 0.25"
    "The amplitude is read up the vertical axis, not along the time axis.")
  (hint "What does the horizontal axis measure?"))
```

---

## Worked example

```example
(example
  (problem "A buoy bobs from its highest point to its lowest point in 2.0 s. What are the period and the frequency of the waves?")
  (step "Highest to lowest is half a cycle, so a whole cycle takes 4.0 s.")
  (step "f = 1/T = 1/4.0 = 0.25 Hz.")
  (answer "T = 4.0 s, f = 0.25 Hz"))
```

```example
(example
  (problem "A rope's photo shows 3 whole wavelengths in 4.5 m. What is the wavelength?")
  (step "3 wavelengths fit in 4.5 m.")
  (step (number (ask "Wavelength, in meters?") (answer 1.5) (unit "m") (from "4.5 / 3")
    (wrong-if 13.5 "That multiplies. 3 wavelengths share the 4.5 m, so divide.")
    (hint "4.5 / 3.")))
  (answer "1.5 m"))
```

---

## Practice

```check
(number
  (ask "A point on a rope goes up and down 10 times in 5.0 s. What is the frequency of the wave, in Hz?")
  (answer 2) (unit "Hz") (from "10 / 5.0")
  (wrong-if 0.5 "That is the period, 5.0 s / 10. The frequency is cycles per second.")
  (hint "Cycles divided by seconds."))
```

```check
(choice
  (ask "On a snapshot of a wave, how far is a crest from the nearest trough?")
  (right "Half a wavelength")
  (wrong "One wavelength"
    "One wavelength is from a crest to the next crest. The trough lies halfway between them.")
  (wrong "One amplitude"
    "The amplitude is a height, measured up and down. Crest to trough along the rope is a distance along the wave.")
  (hint "Look at the first figure: where is the trough between two crests?"))
```

So: on a snapshot, crest to crest is the wavelength and rest to crest
the amplitude; for one point over time, peak to peak is the period, and
$f = 1/T$.

# Lecture

## Freeze the wave

You have watched waves run along a rope and along a spring. Now you
will measure one.

Imagine a photo of the rope, taken at a single instant. In the photo,
the wave stands still.

Put the photo on a graph. Across is the position along the rope, x, in
meters. Up is the rope's displacement, y: how far it is from its rest
position.

```figure
(still (text 160 40 "a snapshot of a rope" 'centre 'body 'bold))
(define t (seconds))
(define ph (if (>= (said) 1) (/ 1 12) (+ (/ 1 12) (* 0.5 t))))
(graph 60 60 220 130 0 4 -0.3 0.3)
(if (>= (said) 2)
  (begin
    (graph-axes 1 0.2)
    (text 24 52 "y (m)" 'small)
    (text 270 152 "x (m)" 'right 'small))
  (line (gx 0) (gy 0) (gx 4) (gy 0) 'grey 1))
(wv-wave (gx 0) (gx 4) (gy 0) (- (gy 0) (gy 0.2)) (- (gx 1.5) (gx 0)) ph 48 'ink 2)
(if (= (said) 1) (text 160 214 "one instant: it stands still" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 214 "displacement against position" 'centre 'small 'bold))
```

---

## Crests and troughs

The highest points of the wave are called crests. The lowest points
are called troughs.

On this graph, the crests are at half a meter, 2 meters and 3.5
meters. Each trough sits halfway between two crests.

```figure
(still
  (graph 60 60 220 130 0 4 -0.3 0.3)
  (graph-axes 1 0.2)
  (text 24 52 "y (m)" 'small)
  (text 270 152 "x (m)" 'right 'small)
  (plot (lambda (x) (* 0.2 (sin (* 2 pi (- (/ x 1.5) (/ 1 12)))))) 'ink 2)
  (for-each (lambda (x) (plot-point x 0.2 'warm) (text (gx x) 72 "crest" 'centre 'small)) '(0.5 2 3.5))
  (for-each (lambda (x) (plot-point x -0.2 'warm) (text (gx x) 186 "trough" 'centre 'small)) '(1.25 2.75)))
(if (>= (said) 1) (text 160 214 "crests at 0.5, 2.0 and 3.5 m" 'centre 'small 'bold))
```

---

## The wavelength

The distance from one crest to the next is the wavelength. Its symbol
is $lambda$, the Greek letter lambda.

```say
(say "The distance from one crest to the next is the wavelength. Its symbol is lambda, a Greek letter.")
```

Here the crests are at half a meter and at 2 meters. So the wavelength
is 1.5 meters.

You can measure between any two matching points one cycle apart.
Trough to trough gives the same 1.5 meters.

But from a crest to the next trough is only half a wavelength: here
it is 0.75 meters. Mixing these two up is a common slip.

```figure
(still
  (graph 60 60 220 130 0 4 -0.3 0.3)
  (graph-axes 1 0.2)
  (text 24 52 "y (m)" 'small)
  (text 270 152 "x (m)" 'right 'small)
  (plot (lambda (x) (* 0.2 (sin (* 2 pi (- (/ x 1.5) (/ 1 12)))))) 'ink 2)
  (plot-point 0.5 0.2 'warm)
  (plot-point 2 0.2 'warm)
  (line (gx 0.5) 52 (gx 0.5) 76 'grey 1)
  (line (gx 2) 52 (gx 2) 76 'grey 1)
  (line (gx 0.5) 48 (gx 2) 48 'warm 1.5)
  (line (gx 0.5) 44 (gx 0.5) 52 'warm 1.5)
  (line (gx 2) 44 (gx 2) 52 'warm 1.5))
(graph 60 60 220 130 0 4 -0.3 0.3)
(define (brk x0 x1 y)
  (line x0 y x1 y 'warm 1.5)
  (line x0 (- y 4) x0 (+ y 4) 'warm 1.5)
  (line x1 (- y 4) x1 (+ y 4) 'warm 1.5))
(text (gx 1.25) 40 (if (>= (said) 1) "wavelength = 1.5 m" "wavelength") 'centre 'small 'bold)
(if (= (said) 2)
  (begin
    (brk (gx 1.25) (gx 2.75) 200)
    (text 222 204 "also 1.5 m" 'small)))
(if (>= (said) 3)
  (begin
    (line (gx 2) (gy 0.2) (gx 2) 200 'grey 1)
    (line (gx 2.75) (gy -0.2) (gx 2.75) 200 'grey 1)
    (brk (gx 2) (gx 2.75) 200)
    (text 164 204 "half: 0.75 m" 'right 'small)))
```

---

## The amplitude

Now the height. The amplitude, A, is measured from the rest position
up to a crest, just as for any oscillation.

Here a crest is at 0.2 meters, so A is 0.2 meters. A trough is at
minus 0.2 meters.

The slip is to measure from a trough up to a crest. That height is 2A:
here 0.4 meters, twice the amplitude.

```figure
(still
  (graph 60 60 220 130 0 4 -0.3 0.3)
  (graph-axes 1 0.2)
  (text 24 52 "y (m)" 'small)
  (text 270 152 "x (m)" 'right 'small)
  (plot (lambda (x) (* 0.2 (sin (* 2 pi (- (/ x 1.5) (/ 1 12)))))) 'ink 2)
  (arrow (gx 2) (gy 0) (gx 2) (+ (gy 0.2) 2) 'warm 2)
  (text (+ (gx 2) 6) 112 "A" 'small 'bold))
(graph 60 60 220 130 0 4 -0.3 0.3)
(text 160 214 (cond ((>= (said) 2) "trough to crest: 2A = 0.4 m")
                    ((>= (said) 1) "A = 0.2 m")
                    (else "A: from rest to a crest")) 'centre 'small 'bold)
(if (>= (said) 2)
  (begin
    (line 84 (gy 0.2) 132 (gy 0.2) 'grey 1)
    (line 84 (gy -0.2) 132 (gy -0.2) 'grey 1)
    (arrow 108 (gy 0) 108 (+ (gy 0.2) 2) 'warm 2)
    (arrow 108 (gy 0) 108 (- (gy -0.2) 2) 'warm 2)
    (text 114 108 "2A" 'small 'bold)))
```

---

## One point, in time

A snapshot shows the wave's shape. But a wave also has a rhythm in
time.

So watch just one point of the rope, and graph its displacement
against time.

The point bobs up and down, and the graph traces it out. This time,
the axis across is time, in seconds.

```figure
(define t (seconds))
(define ph (* 0.5 t))
(define tt (mc-mod t 4))
(wv-wave 30 290 60 20 104 ph 40 'ink 2)
(if (>= (said) 1)
  (begin
    (line 186 36 186 84 'grey 1)
    (circle 186 (wv-y 186 30 60 20 104 ph) 5 'warm)
    (graph 60 110 220 90 0 4 -0.3 0.3)
    (graph-axes 1 0.2)
    (text 24 104 "y (m)" 'small)
    (text 222 184 "t (s)" 'right 'small)
    (plot (lambda (s) (if (<= s tt) (* 0.2 (sin (* pi s))) 99)) 'ink 1.5)
    (plot-point tt (* 0.2 (sin (* pi tt))) 'warm)))
(if (>= (said) 2) (text 160 214 "across: time, in seconds" 'centre 'small 'bold))
```

---

## Period and frequency

The time for one full cycle, from one peak to the next, is the period,
T. Here it is 2 seconds.

The frequency, f, is the number of cycles each second. It is one over
the period: $f = 1/T$.

```say
(say "The frequency, f, is the number of cycles each second. It is one over the period: f equals one over T.")
```

With T equal to 2 seconds, f is one half: that is 0.5 cycles each
second, or 0.5 hertz.

Every point of the rope bobs at this same frequency. That is why it is
called the wave's frequency.

```figure
(still
  (graph 60 100 220 100 0 4 -0.3 0.3)
  (graph-axes 1 0.2)
  (text 24 94 "y (m)" 'small)
  (text 222 180 "t (s)" 'right 'small)
  (plot (lambda (s) (* 0.2 (sin (* pi s)))) 'ink 2)
  (line (gx 0.5) 92 (gx 2.5) 92 'warm 1.5)
  (line (gx 0.5) 88 (gx 0.5) 96 'warm 1.5)
  (line (gx 2.5) 88 (gx 2.5) 96 'warm 1.5)
  (text (gx 1.5) 84 "T = 2.0 s" 'centre 'small 'bold))
(graph 60 100 220 100 0 4 -0.3 0.3)
(define tt (mc-mod (seconds) 4))
(plot-point tt (* 0.2 (sin (* pi tt))) 'warm)
(if (>= (said) 1) (math 160 50 "f = 1/T" 22))
(if (>= (said) 2)
  (text 160 214 (if (>= (said) 3) "every point of the rope: 0.5 Hz" "f = 1/2.0 = 0.5 Hz") 'centre 'small 'bold))
```

---

## Two graphs, one shape

Here are both graphs, one above the other. They have the same shape,
and that is a trap.

On the top graph, across is position. Peak to peak is a distance: the
wavelength.

On the bottom graph, across is time. Peak to peak is a time: the
period.

So before you read a graph, read its axis. Meters across give a
wavelength. Seconds across give a period.

```figure
(still
  (graph 60 34 220 56 0 4 -0.3 0.3)
  (graph-axes 1 0.2)
  (plot (lambda (x) (* 0.2 (sin (* 2 pi (- (/ x 1.5) (/ 1 12)))))) 'ink 1.5)
  (graph 60 124 220 56 0 4 -0.3 0.3)
  (graph-axes 1 0.2)
  (plot (lambda (s) (* 0.2 (sin (* pi s)))) 'ink 1.5))
(define (brk x0 x1 y)
  (line x0 y x1 y 'warm 1.5)
  (line x0 (- y 3) x0 (+ y 3) 'warm 1.5)
  (line x1 (- y 3) x1 (+ y 3) 'warm 1.5))
(if (>= (said) 1) (brk 87.5 170 38))
(if (>= (said) 2) (brk 87.5 197.5 128))
(text 160 106 (if (>= (said) 1) "position: 1.5 m apart, a wavelength" "across: position x, in m") 'centre 'small)
(text 160 194 (if (>= (said) 2) "time: 2.0 s apart, a period" "across: time t, in s") 'centre 'small)
(if (>= (said) 3) (text 160 214 "read the axis first" 'centre 'small 'bold))
```

---

## An example, slowly

A fishing float bobs on a lake. It rises from its lowest point to its
highest in 1.25 seconds. What are the period and the frequency of the
waves?

Careful: lowest to highest is only half a cycle. The float still has
to come back down.

So a whole cycle takes twice as long: 2 times 1.25, which is 2.5
seconds.

Then f is 1 over 2.5, which is 0.4 hertz.

Does that make sense? It is 2 bobs every 5 seconds: a slow, gentle
swell.

```figure
(still (text 24 40 "lowest to highest: 1.25 s" 'small))
(define t (seconds))
(define y (+ 130 (* 30 (cos (/ (* 2 pi t) 2.5)))))
(line 222 (+ y 6) 288 (+ y 6) 'cool 1.5)
(circle 255 y 8 'warm)
(ring 255 y 8 'ink 1)
(line 255 (- y 8) 255 (- y 22) 'ink 1.5)
(if (>= (said) 1) (text 24 64 "that is half a cycle" 'small))
(if (>= (said) 2) (text 24 88 "T = 2 x 1.25 = 2.5 s" 'small 'bold))
(if (>= (said) 3) (text 24 112 "f = 1/2.5 = 0.4 Hz" 'small 'bold))
(if (>= (said) 4)
  (begin
    (text 24 136 "2 bobs every 5 s" 'small)
    (text 255 200 (string-append "bobs: " (fmt (floor (/ t 2.5)) 0)) 'centre 'small)))
```

---

## Waves at sea

You meet these ideas in a marine weather forecast. It describes the
waves by their height and their period.

But wave height is measured from trough to crest. So it is twice the
amplitude.

Waves 2 meters high have an amplitude of about 1 meter.

And a period of 10 seconds means a crest passes about every 10
seconds: a frequency of 0.1 hertz.

```figure
(define ph (* 0.25 (seconds)))
(wv-wave 20 300 130 30 140 ph 46 'ink 2)
(define by (wv-y 160 20 130 30 140 ph))
(line 160 (- by 12) 160 (- by 26) 'ink 1.5)
(rect 154 (- by 12) 12 14 'warm)
(frame 154 (- by 12) 12 14 'ink 1)
(text 160 40 (if (>= (said) 1) "wave height: trough to crest = 2A" "a forecast: wave height, period") 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (line 20 100 300 100 'grey 1)
    (line 20 160 300 160 'grey 1)
    (arrow 40 130 40 102 'ink 1.5)
    (arrow 40 130 40 158 'ink 1.5)))
(if (>= (said) 2) (text 160 194 "2 m high: A = about 1 m" 'centre 'small))
(if (>= (said) 3) (text 160 214 "T = 10 s: f = 0.1 Hz" 'centre 'small))
```

---

## In short

On a snapshot, against position, crest to crest is the wavelength.
Rest to crest is the amplitude.

For one point, against time, peak to peak is the period, T. And f is 1
over T.

Read the axis first. Now practice.

```figure
(still
  (text 160 40 "against position" 'centre 'body 'bold)
  (text 160 60 "crest to crest: wavelength" 'centre 'small)
  (text 160 78 "rest to crest: amplitude A" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 112 "against time" 'centre 'body 'bold)
    (text 160 132 "peak to peak: period T" 'centre 'small)
    (math 160 166 "f = 1/T" 22)))
(if (>= (said) 2) (text 160 210 "read the axis first" 'centre 'body 'bold))
```

```sources
(source "NOAA National Data Buoy Center, Measurement Descriptions (wave height, period)")
```
