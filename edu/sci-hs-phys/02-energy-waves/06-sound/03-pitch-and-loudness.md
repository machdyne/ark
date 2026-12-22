# Pitch and loudness

```lesson
(objective "Relate pitch to frequency and loudness to intensity, and read sound levels in decibels.")
(standards "HS-PS4-1")
(minutes 25)
(keywords "pitch" "intensity (of a wave)" "decibel")
```

You learn which property of a sound wave you hear as high or low, and
which as loud or soft.

How high or low a sound seems to you is its **pitch**. Pitch is set by
the frequency: the more compressions reach your ear each second, the
higher the note. Young people with healthy hearing can hear from about
20 Hz to about 20,000 Hz; the top of that range drops with age.

Change the frequency and the amplitude of this sound. The graph is the
air pressure at your ear over 10 milliseconds (ms).

```figure
(define f (slider 'f 100 1000 300 "Frequency (Hz)" 100))
(define A (slider 'A 0.25 1 0.75 "Amplitude" 0.25))
(graph 40 30 260 140 0 10 -1.2 1.2)
(graph-axes 2 0.5 "t (ms)" "pressure")
(plot (lambda (t) (* A (sin (* 2 pi f (/ t 1000))))) 'ink 1.5)
(text 160 210 (string-append (fmt (/ (* f 10) 1000) 0) " cycles in 10 ms") 'centre 'small 'bold)
(caption "Higher frequency: higher pitch. Larger amplitude: louder.")
```

```sources
(source "OpenStax, College Physics 2e (2022), section 17.6, Hearing")
```

```check
(choice
  (ask "A singer goes from a low note to a high note, equally loud. What changes in the sound wave?")
  (right "The frequency goes up")
  (wrong "The amplitude goes up"
    "A larger amplitude makes a sound louder, not higher. Pitch follows the frequency.")
  (wrong "The speed goes up"
    "All notes travel through the same air at the same speed, 343 m/s at 20 °C. A high note has a higher frequency and a shorter wavelength.")
  (hint "Which number counts the cycles each second?"))
```

---

## Intensity

A sound with a larger amplitude carries more energy. The
**intensity** of a wave is the power it carries through each square
meter, in watts per square meter (W/m^2). Loudness follows intensity:
the larger the intensity, the louder the sound.

The intensity of a wave grows with the square of its amplitude: twice
the amplitude carries 4 times the intensity.

```check
(choice
  (ask "A sound's amplitude is tripled. What happens to its intensity?")
  (right "It becomes 9 times as large" (true "3^2 = 9"))
  (wrong "It triples"
    "Intensity grows with the square of the amplitude, like kinetic energy with speed: 3^2 = 9.")
  (wrong "It stays the same, since the frequency is the same"
    "Intensity depends on the amplitude. Only the pitch is set by the frequency.")
  (hint "Intensity grows with amplitude squared."))
```

---

## Decibels

Your ears handle a huge range: the loudest sound you can bear is about
a million million times as intense as the faintest you can hear. So
sound levels are given on a scale of tens, in **decibels** (dB). Each
step of 10 dB is 10 times the intensity:

$$ beta = 10 log(I / I_0) $$

where $I_0 = 10^-12$ W/m^2 is about the faintest sound you can hear.

| Sound | level |
|---|---|
| faintest you can hear | 0 dB |
| whisper | about 20 dB |
| everyday talk | about 60 dB |
| busy traffic | about 70 dB |
| hurts the ears | about 120 dB |

```sources
(source "OpenStax, College Physics 2e (2022), section 17.3, Sound Intensity and Sound Level, table 17.2")
```

```check
(number
  (ask "A sound has an intensity of 10^-6 W/m^2. What is its level in decibels?")
  (answer 60) (unit "dB") (from "10 log(10^-6 / 10^-12)")
  (wrong-if 6 "log(10^6) = 6, but the decibel level is 10 times that.")
  (wrong-if -60 "The ratio is I / I_0 = 10^-6 / 10^-12 = 10^6, not 10^-6.")
  (hint "I / I_0 = 10^6.")
  (hint "10 * log(10^6) = 10 * 6."))
```

---

## Worked example

```example
(example
  (problem "Street traffic is at 70 dB and a quiet room at 40 dB. How many times more intense is the traffic?")
  (step "The difference is 30 dB: three steps of 10 dB.")
  (step "Each step is 10 times: 10 * 10 * 10 = 1,000.")
  (answer "1,000 times as intense"))
```

```example
(example
  (problem "A music player raises its level from 80 dB to 100 dB. How many times more intense is the sound?")
  (step "100 - 80 = 20 dB, two steps of 10 dB.")
  (step (number (ask "Times as intense?") (answer 100) (from "10^2")
    (wrong-if 20 "Decibels are not a count of times. Each 10 dB multiplies the intensity by 10: two steps, 10 * 10.")
    (wrong-if 1.25 "100 dB is not 100/80 times 80 dB. Each 10 dB step is 10 times the intensity.")
    (hint "10 * 10.")))
  (answer "100 times as intense"))
```

---

## Hearing safety

```warn
(warn "Loud sound harms hearing" "Long or repeated exposure to loud sound, such as music through earphones at high volume, can damage hearing for good. US workplace guidance (NIOSH) sets 85 dB, averaged over 8 hours, as the limit, and halves the safe time for every 3 dB above it. Turn the volume down and take breaks.")
```

```sources
(source "NIOSH, Criteria for a Recommended Standard: Occupational Noise Exposure, revised criteria 1998 (publication 98-126)")
```

```check
(number
  (ask "Under the NIOSH rule, 85 dB is allowed for 8 hours, and every 3 dB more halves the time. How many hours are allowed at 91 dB?")
  (answer 2) (unit "hours") (from "8 / 2 / 2")
  (wrong-if 4 "That is the time at 88 dB. 91 dB is two steps of 3 dB, so halve twice.")
  (hint "91 - 85 = 6 dB: two steps of 3 dB."))
```

So: pitch follows frequency, loudness follows intensity, and every
10 dB means 10 times the intensity.

# Lecture

## High, low, loud, soft

Sing a note. Now sing a higher one. Then sing the first note again,
but louder.

High and low, loud and soft: these are two different things you hear.
Each one comes from a different property of the sound wave.

Let's take them one at a time: first pitch, then loudness.

```figure
(define t (seconds))
(still
  (text 24 60 "a note" 'small)
  (text 24 116 "higher" 'small)
  (text 24 172 "louder" 'small))
(wv-wave 100 296 56 10 40 (* 2 t) 49 'ink 1.5)
(wv-wave 100 296 112 10 20 (* 4 t) 98 'ink 1.5)
(wv-wave 100 296 168 20 40 (* 2 t) 49 'ink 1.5)
(if (>= (said) 1)
  (text 160 214 (if (>= (said) 2) "first pitch, then loudness" "two different properties") 'centre 'small 'bold))
```

---

## Pitch is frequency

Pitch is how high or low a note seems. It is set by the frequency: the
number of compressions that reach your ear each second.

Here is the air pressure at your ear over 10 milliseconds. A note of
200 hertz fits 2 cycles into that time.

Double the frequency to 400 hertz. Now 4 cycles fit, and you hear a
higher note.

In music, a note one octave higher has exactly twice the frequency. So
this second note is one octave above the first.

```figure
(define (wave y0 f)
  (graph 90 y0 200 50 0 10 -1.2 1.2)
  (line (gx 0) (gy 0) (gx 10) (gy 0) 'grey 1)
  (plot (lambda (t) (sin (* 2 pi f (/ t 1000)))) 'ink 1.5))
(if (= (said) 0) (text 160 120 "pitch is set by frequency" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 36 "air pressure at your ear, over 10 ms" 'centre 'small)
    (wave 50 200)
    (text 24 79 "200 Hz" 'small 'bold)
    (text 24 92 "2 cycles" 'tiny)))
(if (>= (said) 2)
  (begin
    (wave 116 400)
    (text 24 145 "400 Hz" 'small 'bold)
    (text 24 158 "4 cycles" 'tiny)))
(if (>= (said) 3) (text 160 200 "twice the frequency: one octave up" 'centre 'small 'bold))
```

---

## What you can hear

Your ears have limits. Young people with healthy hearing hear from
about 20 hertz to about 20,000 hertz.

Near 20 hertz, a sound is a deep rumble. Near 20,000 hertz, it is a
thin, very high whine.

The top of the range drops as people get older. Many adults cannot
hear the highest notes a teenager can.

Some sounds are too high for any person to hear. Bats call at such
frequencies, and doctors use them to look inside the body.

```figure
(define (fx f) (+ 40 (* 60 (/ (log (/ f 10)) (log 10)))))
(still
  (line 40 140 280 140 'ink 1.5)
  (for-each (lambda (p)
              (line (fx (car p)) 136 (fx (car p)) 144 'ink 1)
              (text (fx (car p)) 156 (cadr p) 'centre 'tiny))
            '((10 "10") (100 "100") (1000 "1,000") (10000 "10,000") (100000 "100,000")))
  (text 160 176 "frequency (Hz)" 'centre 'small)
  (rect (fx 20) 112 (- (fx 20000) (fx 20)) 20 'grey)
  (frame (fx 20) 112 (- (fx 20000) (fx 20)) 20 'ink 1)
  (text (fx 20) 104 "20 Hz" 'centre 'small)
  (text 148 104 "you hear" 'centre 'small)
  (text (fx 20000) 104 "20,000 Hz" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text (fx 20) 84 "low rumble" 'centre 'small)
    (text (fx 20000) 84 "high whine" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (arrow 236 190 236 134 'warm 1.5)
    (text 236 204 "drops with age" 'centre 'small 'bold)))
(if (>= (said) 3) (text 296 126 "too high" 'right 'tiny))
```

---

## Loudness and amplitude

Now loudness. Play the same note more strongly, and the pressure
swings get bigger. The amplitude grows.

The frequency stays the same, so the pitch stays the same. Only the
loudness changes.

A common mix-up is to think a louder sound is a higher one. It is
not: a loud low note is still low.

```figure
(define (wave y0 a)
  (graph 90 y0 200 50 0 10 -1.2 1.2)
  (line (gx 0) (gy 0) (gx 10) (gy 0) 'grey 1)
  (plot (lambda (t) (* a (sin (* 2 pi 300 (/ t 1000))))) 'ink 1.5))
(still
  (text 160 36 "the same note, over 10 ms" 'centre 'small)
  (wave 50 0.4)
  (text 24 79 "soft" 'small 'bold)
  (wave 116 1)
  (text 24 145 "loud" 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 24 92 "300 Hz" 'tiny)
    (text 24 158 "300 Hz" 'tiny)))
(if (>= (said) 2) (text 160 200 "louder is not higher" 'centre 'small 'bold))
```

---

## Intensity

A bigger amplitude carries more energy. The power a wave carries
through each square meter is its intensity, I, in watts per square
meter.

Loudness follows intensity: the larger the intensity, the louder the
sound.

Intensity grows with the square of the amplitude. Twice the amplitude
carries 4 times the intensity.

And half the amplitude carries only a quarter of it.

```figure
(define t (seconds))
(still
  (frame 30 70 70 70 'ink 1.5)
  (text 65 62 "1 m^2" 'centre 'small)
  (text 65 176 "intensity I" 'centre 'small)
  (text 65 194 "in W/m^2" 'centre 'small))
(for-each (lambda (y)
            (let ((x (+ 20 (mc-mod (+ (* 40 t) y) 90))))
              (arrow x y (+ x 20) y 'warm 1.5)))
          '(85 105 125))
(if (>= (said) 1) (text 225 60 "more I: louder" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (text 190 96 "amplitude" 'centre 'small)
    (text 260 96 "intensity" 'centre 'small)
    (text 190 120 "x 1" 'centre 'small)
    (text 260 120 "x 1" 'centre 'small)
    (text 190 142 "x 2" 'centre 'small 'bold)
    (text 260 142 "x 4" 'centre 'small 'bold)
    (text 225 200 "I grows with A^2" 'centre 'small 'bold)))
(if (>= (said) 3)
  (begin
    (text 190 164 "x 1/2" 'centre 'small)
    (text 260 164 "x 1/4" 'centre 'small)))
```

---

## A scale of tens

Your ears handle a huge range. The loudest sound you can bear is about
a million million times as intense as the faintest you can hear.

So sound levels use a scale of tens, in decibels. Each step of 10
decibels is 10 times the intensity.

A whisper is about 20 decibels and everyday talk about 60. Busy
traffic is about 70, and about 120 hurts the ears.

```figure
(define (dy d) (- 190 (* 1.2 d)))
(define (mk d y lab)
  (circle 100 (dy d) 3 'warm)
  (line 104 (dy d) 150 (- y 4) 'grey 1)
  (text 154 y lab 'small))
(still
  (text 100 36 "dB" 'centre 'small 'bold)
  (line 100 (dy 0) 100 (dy 120) 'ink 1.5)
  (for-range 0 13
    (lambda (i)
      (line 96 (dy (* 10 i)) 104 (dy (* 10 i)) 'ink 1)
      (text 90 (+ (dy (* 10 i)) 3) (* 10 i) 'right 'tiny)))
  (mk 0 194 "faintest you hear")
  (mk 120 50 "hurts the ears"))
(if (>= (said) 1) (text 160 214 "each 10 dB: 10 times the intensity" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (mk 20 170 "whisper")
    (mk 60 128 "everyday talk")
    (mk 70 96 "busy traffic")))
```

---

## The formula, slowly

As a formula, the sound level beta, in decibels, is
$beta = 10 log(I / I_0)$.

```say
(say "As a formula, the sound level beta, in decibels, is beta equals ten times the log of I over I nought.")
```

Here $I_0 = 10^-12$ W/m^2, about the faintest sound you can hear.

```say
(say "Here, I nought is ten to the minus twelve watts per square meter, about the faintest sound you can hear.")
```

Take a sound of 10 to the minus 5 watts per square meter. Divided by
the faintest sound, that is a ratio of 10 to the 7.

The log of 10 to the 7 is just 7. Times 10, that is 70 decibels: busy
traffic.

Watch for two slips: stopping at 7, or dividing the wrong way round
and getting minus 70.

```figure
(still (math 160 56 "beta = 10 log(I / I_0)" 22))
(if (>= (said) 1)
  (begin
    (math 130 100 "I_0 = 10^-12" 20)
    (text 200 100 "W/m^2" 'small)))
(if (>= (said) 2) (text 24 140 "I = 10^-5 W/m^2, so I/I_0 = 10^7" 'small))
(if (>= (said) 3) (text 24 164 "10 x log(10^7) = 10 x 7 = 70 dB" 'small 'bold))
(if (>= (said) 4) (text 24 196 "not 7 dB, and not -70 dB" 'small))
```

---

## Steps, not a count

Decibels are steps of ten, not a count. Talk at 60 decibels is not 3
times as intense as a whisper at 20.

The difference is 40 decibels: four steps of 10. Each step multiplies
the intensity by 10.

So talk is 10 times 10 times 10 times 10: ten thousand times as
intense as a whisper.

Yet it does not sound ten thousand times as loud. Your ears squeeze
that huge range down, and a scale of tens suits them.

```figure
(define (hop i)
  (let* ((xa (+ 60 (* 50 i))) (cx (+ xa 25)))
    (arc cx 150 25 0 180 'warm 1.5)
    (arrow (+ xa 50) 140 (+ xa 50) 149 'warm 1.5)
    (text cx 120 "x 10" 'centre 'small)))
(still
  (number-line 60 260 150 20 60 10)
  (text 290 154 "dB" 'right 'small)
  (text 60 190 "whisper" 'centre 'small)
  (text 260 190 "talk" 'centre 'small))
(define n (if (>= (said) 2) 4 (min 4 (+ 1 (floor (/ (seconds) 0.8))))))
(if (>= (said) 1) (for-range 0 n hop))
(text 160 50 (cond ((>= (said) 2) "10 x 10 x 10 x 10 = 10,000")
                   ((>= (said) 1) "40 dB: 4 steps of 10 dB")
                   (else "60 dB is not 3 times 20 dB")) 'centre 'small 'bold)
(if (>= (said) 3) (text 160 74 "it does not sound 10,000 times as loud" 'centre 'small))
```

---

## Protect your hearing

A safety warning. Loud sound can damage your hearing for good. Long or
repeated exposure is the danger, such as music through earphones at
high volume.

US workplace guidance, from NIOSH, sets 85 decibels, averaged over 8
hours, as the limit. Every 3 decibels more halves the safe time.

Why 3? Three decibels more is about twice the intensity. Twice the
intensity for half the time gives your ears about the same dose of
energy.

At 100 decibels, that leaves only 15 minutes. So turn the volume down,
and take breaks.

```figure
(define (bar i lev h lab)
  (let ((x (+ 37 (* 40 i))))
    (rect x (- 190 (* 18 h)) 26 (* 18 h) 'warm)
    (frame x (- 190 (* 18 h)) 26 (* 18 h) 'ink 1)
    (text (+ x 13) (- 186 (* 18 h)) lab 'centre 'tiny)
    (text (+ x 13) 206 lev 'centre 'small)))
(if (= (said) 0)
  (begin
    (text 160 110 "loud sound can harm" 'centre 'body 'bold)
    (text 160 134 "your hearing for good" 'centre 'body 'bold)))
(if (>= (said) 1)
  (begin
    (line 30 190 270 190 'ink 1.5)
    (bar 0 "85" 8 "8 h")
    (bar 1 "88" 4 "4 h")
    (bar 2 "91" 2 "2 h")
    (bar 3 "94" 1 "1 h")
    (bar 4 "97" 0.5 "30 min")
    (bar 5 "100" 0.25 "15 min")
    (text 296 206 "dB" 'right 'small)
    (text 300 50 "allowed in a day" 'right 'small)))
(if (>= (said) 2) (text 300 74 "+3 dB: twice the intensity" 'right 'small 'bold))
(if (>= (said) 3) (text 300 98 "turn it down, take breaks" 'right 'small 'bold))
```

---

## In short

Pitch follows frequency: more cycles each second, a higher note.

Loudness follows intensity, which grows with the square of the
amplitude.

Every 10 decibels is 10 times the intensity. Look after your hearing,
and now practice.

```figure
(still (text 160 50 "pitch: frequency" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 90 "loudness: intensity" 'centre 'body 'bold)
    (text 160 112 "I grows with A^2" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 150 "+10 dB: 10 times I" 'centre 'body 'bold)
    (text 160 190 "protect your hearing" 'centre 'small)))
```

```sources
(source "NIOSH, Occupational Noise Exposure, revised criteria 1998 (publication 98-126)")
```
