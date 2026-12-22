# Sending signals

```lesson
(objective "Explain how radio waves and optical fibers carry information by changing a carrier wave.")
(standards "HS-PS4-5")
(minutes 25)
(keywords "carrier wave" "modulation")
```

You can explain how a radio station or an optical fiber puts sound,
pictures and data onto a wave.

A radio station sends out a steady wave of one frequency, its
**carrier wave**. A steady wave carries no information: it is the same every
moment. To carry a signal, the station changes the carrier in step with
the signal. Changing a carrier wave to carry a signal is
**modulation**.

```figure
(define k (choice 'm '("None" "AM" "FM") "Modulation"))
(define (msg t) (sin (* 2 pi t)))
(line 20 50 300 50 'grey 1)
(text 20 22 "signal" 'small)
(path (let loop ((i 40) (pts '()))
        (if (< i 0) pts (let ((t (/ i 40))) (loop (- i 1) (cons (+ 20 (* 280 t)) (cons (- 50 (* 20 (msg t))) pts))))))
      'ink 1.5)
(line 20 150 300 150 'grey 1)
(text 20 100 "wave sent" 'small)
(path (let loop ((i 160) (pts '()))
        (if (< i 0) pts
            (let* ((t (/ i 160))
                   (y (cond ((= k 0) (sin (* 2 pi 12 t)))
                            ((= k 1) (* (+ 1 (* 0.6 (msg t))) 0.62 (sin (* 2 pi 12 t))))
                            (else (sin (+ (* 2 pi 12 t) (* 5 (- 1 (cos (* 2 pi t))))))))))
              (loop (- i 1) (cons (+ 20 (* 280 t)) (cons (- 150 (* 35 y)) pts))))))
      'ink 1.2)
(caption (list-ref '("The carrier alone: no information." "AM: the amplitude follows the signal."
                     "FM: the frequency follows the signal.") k))
```

```sources
(source "OpenStax, College Physics (2012), section 24.3, The Electromagnetic Spectrum")
```

```check
(choice
  (ask "In AM radio, what part of the carrier wave changes with the sound?")
  (right "Its amplitude")
  (wrong "Its frequency"
    "That is FM, frequency modulation. In AM, amplitude modulation, the frequency stays the same and the height of the wave changes.")
  (wrong "Its speed"
    "All radio waves travel at the speed of light. AM changes the wave's amplitude.")
  (hint "AM stands for amplitude modulation."))
```

---

## Stations and frequencies

Each station has its own carrier frequency, and a radio tunes to one
frequency and ignores the rest. In the US, AM stations use carriers
from about 540 to 1,700 kHz, and FM stations from 88 to 108 MHz.

```sources
(source "US Federal Communications Commission, Media Bureau, Audio Division: AM and FM radio")
```

```check
(number
  (ask "An AM station broadcasts on 1,000 kHz. What is the wavelength of its carrier, in meters?")
  (answer 300) (from "3.00 * 10^8 / (1000 * 10^3)") (unit "m")
  (wrong-if 300000 "That uses 1,000 Hz, not 1,000 kHz. 1,000 kHz is 1,000,000 Hz.")
  (hint "lambda = c / f, with f = 1,000,000 Hz."))
```

---

## Digital modulation

Digital signals are sent the same way: the carrier is switched between
a few set amplitudes, frequencies or timings, each standing for a group
of bits. Wi-Fi and mobile phones send millions of bits each second
like this.

```check
(choice
  (ask "A transmitter sends a strong carrier for 1 and a weak one for 0. What is it doing?")
  (right "Modulating the carrier's amplitude to send bits")
  (wrong "Modulating the carrier's frequency to send bits"
    "The frequency stays the same; only the strength, the amplitude, changes between 1 and 0.")
  (wrong "Sending an analog signal"
    "Only two set levels are used, each standing for a bit, so the signal it carries is digital.")
  (hint "What changes between a 1 and a 0?"))
```

---

## Optical fibers

An optical fiber carries light, kept inside it by total internal
reflection. A laser at one end is switched on and off billions of times
a second, sending bits as flashes of light. The light's frequency is so
high that a fiber can carry far more bits each second than a radio
channel, and glass is so clear that the light travels many kilometers
before it needs to be boosted. Most of the internet's long-distance
traffic travels this way.

```sources
(source "OpenStax, Physics (2020), chapter 16, Mirrors and Lenses")
(source "The Nobel Prize in Physics 2009, nobelprize.org: Charles K. Kao, for groundbreaking achievements concerning the transmission of light in fibers for optical communication")
```

```check
(choice
  (ask "Why can an optical fiber carry far more information each second than a radio channel?")
  (right "Light's very high frequency lets it be switched on and off far faster")
  (wrong "Light travels much faster in glass than radio waves in air"
    "Light in glass is in fact slower than radio waves in air. The advantage is light's far higher frequency.")
  (wrong "Glass stores information as it goes"
    "The fiber only guides the light. It carries more because light can be modulated far faster.")
  (hint "How often can a wave be changed, compared with its frequency?"))
```

---

## Practice

```check
(number
  (ask "An FM station broadcasts at 100 MHz. What is the wavelength of its carrier, in meters?")
  (answer 3) (from "3.00 * 10^8 / (100 * 10^6)") (unit "m")
  (wrong-if 0.33 "That divides f by c. lambda = c / f.")
  (hint "lambda = c / f, with f = 100,000,000 Hz."))
```

```check
(choice
  (ask "In FM radio, what stays the same as the music plays?")
  (right "The carrier's amplitude")
  (wrong "The carrier's frequency"
    "In FM the frequency is what changes with the music, a little above and below the station's frequency.")
  (wrong "Nothing: everything about the wave changes"
    "FM changes only the frequency. The amplitude stays the same.")
  (hint "FM is frequency modulation."))
```

---

A carrier wave carries information when it is modulated: its amplitude
(AM), its frequency (FM), or switched on and off for bits, as radio
transmitters and optical fibers do.

# Lecture

## A steady wave says nothing

A radio station sends out a steady wave of one frequency. This is its
carrier wave. But a steady wave carries no information: it is the same
every moment.

Think of a flashlight. Left on, it tells you nothing. Blink it in a
pattern, and it can spell out a message.

Changing a carrier wave so that it carries a signal is called
modulation.

```figure
(define t (seconds))
(define pat '(1 1 1 0 1 0 1 1 1 0 0 0))
(define (nth l k) (if (< k 0.5) (car l) (nth (cdr l) (- k 1))))
(define on (if (>= (said) 1) (= 1 (nth pat (mc-mod (floor (* 3 t)) 12))) #t))
(still (text 30 40 "a carrier" 'small))
(wv-wave 30 290 72 16 40 t 52 'ink 1.5)
(if (>= (said) 1)
  (begin
    (rect 30 140 40 20 'grey)
    (frame 30 140 40 20 'ink 1)
    (if on (poly '(70 142 150 124 150 176 70 158) 'accent))
    (text 200 154 (if on "on" "off") 'small 'bold)))
(if (>= (said) 2) (text 160 214 "changing a carrier: modulation" 'centre 'small 'bold))
```

---

## AM

To carry a signal, such as the sound of a voice, a station changes its
carrier in step with the signal.

In AM, amplitude modulation, the height of the carrier rises and falls
with the signal. Its frequency stays the same.

A receiver follows the outline of the peaks, and so gets the signal
back.

```figure
(define (msg u) (sin (* 2 pi u)))
(define am (>= (said) 1))
(still
  (line 20 60 300 60 'grey 1)
  (text 20 32 "signal" 'small)
  (path (let loop ((i 40) (pts '()))
          (if (< i 0) pts
              (let ((u (/ i 40))) (loop (- i 1) (cons (+ 20 (* 280 u)) (cons (- 60 (* 20 (msg u))) pts))))))
        'ink 1.5)
  (line 20 150 300 150 'grey 1))
(text 20 106 (if am "AM: the amplitude follows" "the carrier") 'small)
(path (let loop ((i 160) (pts '()))
        (if (< i 0) pts
            (let* ((u (/ i 160))
                   (y (if am (* (+ 1 (* 0.6 (msg u))) 0.62 (sin (* 2 pi 12 u))) (sin (* 2 pi 12 u)))))
              (loop (- i 1) (cons (+ 20 (* 280 u)) (cons (- 150 (* 35 y)) pts))))))
      'ink 1.2)
(if (>= (said) 2)
  (begin
    (for-each
      (lambda (s)
        (path (let loop ((i 40) (pts '()))
                (if (< i 0) pts
                    (let ((u (/ i 40)))
                      (loop (- i 1) (cons (+ 20 (* 280 u)) (cons (- 150 (* s 35 0.62 (+ 1 (* 0.6 (msg u))))) pts))))))
              'warm 1.5))
      '(1 -1))
    (text 160 214 "the outline: the signal again" 'centre 'small 'bold)))
```

---

## FM

In FM, frequency modulation, the carrier's frequency rises and falls a
little with the signal. Its amplitude stays the same.

FM has an advantage. Electrical noise, from lightning or motors, mostly
changes a wave's amplitude. An FM receiver ignores the amplitude, so FM
sounds clearer.

```figure
(define (msg u) (sin (* 2 pi u)))
(define t (seconds))
(define nz (if (>= (said) 1) 1 0))
(still
  (line 20 60 300 60 'grey 1)
  (text 20 32 "signal" 'small)
  (path (let loop ((i 40) (pts '()))
          (if (< i 0) pts
              (let ((u (/ i 40))) (loop (- i 1) (cons (+ 20 (* 280 u)) (cons (- 60 (* 20 (msg u))) pts))))))
        'ink 1.5)
  (line 20 150 300 150 'grey 1)
  (text 20 106 "FM: the frequency follows" 'small))
(path (let loop ((i 160) (pts '()))
        (if (< i 0) pts
            (let* ((u (/ i 160))
                   (y (sin (+ (* 2 pi 12 u) (* 5 (- 1 (cos (* 2 pi u)))))))
                   (w (* nz 6 (sin (+ (* 37 u) (* 9 t))))))
              (loop (- i 1) (cons (+ 20 (* 280 u)) (cons (- 150 (* (+ 30 w) y)) pts))))))
      'ink 1.2)
(if (>= (said) 1) (text 160 214 "noise: mostly in the amplitude" 'centre 'small 'bold))
```

---

## Tuning in

Many stations broadcast at once. Each has its own carrier frequency,
and your radio tunes to one and ignores the rest.

In the US, AM stations use carriers from about 540 to 1,700 kilohertz.
FM stations use 88 to 108 megahertz.

```figure
(define t (seconds))
(define (fx f) (+ 40 (* 12 (- f 88))))
(define nf (+ 98 (* 9 (sin (* 0.5 t)))))
(still
  (text 160 52 "FM, in MHz" 'centre 'small 'bold)
  (frame 30 70 260 60 'ink 1.5)
  (for-range 0 11
    (lambda (i) (line (fx (+ 88 (* 2 i))) 118 (fx (+ 88 (* 2 i))) 126 'ink 1)))
  (for-each (lambda (f) (text (fx f) 112 f 'centre 'tiny)) '(88 92 96 100 104 108))
  (for-each (lambda (f) (circle (fx f) 88 3 'warm)) '(89.5 93.1 97.9 101.5 105.3)))
(line (fx nf) 74 (fx nf) 128 'ink 2)
(text 160 160 (string-append "tuned to " (fmt nf 1) " MHz") 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 160 194 "AM: 540 to 1,700 kHz" 'centre 'small)
    (text 160 214 "FM: 88 to 108 MHz" 'centre 'small)))
```

---

## A carrier's length, slowly

How long is the carrier wave of an AM station at 600 kilohertz? Use
$lambda = c / f$.

```say
(say "How long is the carrier wave of an AM station at 600 kilohertz? Use lambda equals c over f.")
```

First, the unit. 600 kilohertz is 600,000 hertz: 6.00 times 10 to
the 5.

Then 3.00 times 10 to the 8, divided by 6.00 times 10 to the 5, is
500 meters. Each wave is half a kilometer long.

Forgetting the kilo gives 500,000 meters, far too long. An FM carrier,
by contrast, is just a few meters long.

```figure
(still (math 160 50 "lambda = c / f" 22))
(if (>= (said) 1) (text 24 92 "600 kHz = 600,000 Hz = 6.00 x 10^5 Hz" 'small))
(if (>= (said) 2)
  (begin
    (math 160 132 "(3.00 * 10^8) / (6.00 * 10^5)" 16)
    (text 160 170 "= 500 m" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 204 "not 500,000 m: kHz, not Hz" 'centre 'small))
```

---

## Digital carriers

Digital signals ride on carriers too. The carrier is switched between a
few set amplitudes, frequencies or timings.

Each setting stands for a group of bits. With 4 amplitudes, each one
can stand for 2 bits: 0 0, 0 1, 1 0 or 1 1.

Wi-Fi and mobile phones send millions of bits each second this way.

```figure
(define lv '(3 1 0 2 3 0 1 2))
(define (nth l k) (if (< k 0.5) (car l) (nth (cdr l) (- k 1))))
(still
  (line 30 110 290 110 'grey 1)
  (path (let loop ((i 208) (pts '()))
          (if (< i 0) pts
              (let* ((x (+ 30 (* 1.25 i))) (seg (min 7 (floor (/ i 26)))) (a (+ 10 (* 10 (nth lv seg)))))
                (loop (- i 1) (cons x (cons (- 110 (* a (sin (/ (* 2 pi (- x 30)) 13)))) pts))))))
        'ink 1.2))
(text 160 40 (if (>= (said) 1) "4 amplitudes: 2 bits each" "a few set amplitudes") 'centre 'small 'bold)
(if (>= (said) 1)
  (for-each (lambda (b x) (text x 176 b 'centre 'small 'bold))
            '("11" "01" "00" "10" "11" "00" "01" "10")
            '(46 78.5 111 143.5 176 208.5 241 273.5)))
(if (>= (said) 2) (text 160 214 "Wi-Fi, phones: millions of bits/s" 'centre 'small))
```

---

## Light in glass

An optical fiber is a thread of very clear glass. Light inside it
meets the side at a shallow angle, and all of it is reflected back
in: total internal reflection.

A laser at one end is switched on and off billions of times a second.
Each flash, or gap, is a bit.

Glass is so clear that the light can travel many kilometers before it
needs a boost.

```figure
(define t (seconds))
(define pat '(1 0 1 1 0 1 0 0 1 1))
(define (nth l k) (if (< k 0.5) (car l) (nth (cdr l) (- k 1))))
(still
  (line 20 100 300 100 'ink 2)
  (line 20 130 300 130 'ink 2)
  (path '(20 115 40 101 80 129 120 101 160 129 200 101 240 129 280 101 300 115) 'cool 1)
  (text 160 84 "glass" 'centre 'small))
(if (>= (said) 1)
  (for-range 0 10
    (lambda (k)
      (if (= 1 (nth pat k))
          (rect (+ 20 (mc-mod (+ (* 60 t) (* 28 k)) 266)) 110 14 10 'warm)))))
(text 160 170 "kept in by total internal reflection" 'centre 'small)
(if (>= (said) 1) (text 160 194 "flashes: bits, billions a second" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 214 "clear glass: many kilometers" 'centre 'small))
```

---

## Why light carries more

Why can a fiber carry so much more than a radio channel? A carrier
goes through many cycles for each change. So the higher its frequency,
the faster it can be changed.

The light in a fiber has a frequency of around 10 to the 14 hertz,
about a million times that of an FM carrier. So it can be switched
far, far faster.

That is why most of the internet's long-distance traffic travels as
light in glass. Charles Kao, who showed how glass clear enough for this
could be made, shared the 2009 Nobel Prize in Physics.

```figure
(still
  (text 24 40 "radio" 'small 'bold)
  (wv-wave 80 290 60 14 40 0 60 'ink 1.2)
  (text 24 124 "light" 'small 'bold)
  (wv-wave 80 290 140 14 6 0 210 'ink 1))
(if (>= (said) 1)
  (begin
    (for-each (lambda (x) (line x 40 x 80 'grey 1)) '(80 160 240))
    (for-range 0 18 (lambda (i) (line (+ 80 (* 12 i)) 122 (+ 80 (* 12 i)) 158 'grey 1)))
    (text 300 96 "a few bits" 'right 'small)
    (text 300 176 "far more bits" 'right 'small)))
(if (>= (said) 1)
  (text 160 196 (if (>= (said) 2) "the internet: light in glass" "about a million times the frequency") 'centre 'small 'bold))
(if (>= (said) 2) (text 160 214 "Charles Kao: Nobel Prize, 2009" 'centre 'small))
```

---

## In short

A steady carrier wave carries no information. Changing it in step with
a signal is modulation.

AM changes its amplitude, and FM its frequency. Digital signals switch
it between set values, each standing for bits.

Optical fibers carry flashes of light, at frequencies so high that they
carry far more bits than radio. Now practice.

```figure
(still (text 160 44 "modulation: change the carrier" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 160 80 "AM: amplitude" 'centre 'body)
    (text 160 104 "FM: frequency" 'centre 'body)
    (text 160 128 "digital: set values for bits" 'centre 'small)))
(if (>= (said) 2) (text 160 176 "fibers: light, far more bits" 'centre 'body 'bold))
```

```sources
(source "US FCC, Media Bureau, Audio Division: AM and FM radio")
(source "The Nobel Prize in Physics 2009, nobelprize.org: Charles K. Kao")
```
