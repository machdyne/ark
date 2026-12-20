# The electromagnetic spectrum

```lesson
(objective "Order the electromagnetic spectrum by wavelength and frequency, and compute with c = f lambda.")
(standards "HS-PS4-1" "HSA-CED.A.4")
(minutes 25)
(keywords "electromagnetic spectrum" "visible light" "radio wave" "microwave" "infrared" "ultraviolet" "X-ray" "gamma ray")
```

You learn the whole family of electromagnetic waves, in order, and how
to find the frequency of each from its wavelength.

Light is one member of a large family. All electromagnetic waves
travel at $c$ in empty space, so for every one of them

$$ c = f lambda $$

The longer the wavelength, the lower the frequency. The whole range of
electromagnetic waves, ordered by wavelength, is the
**electromagnetic spectrum**.

```sources
(source "NASA Science, Tour of the Electromagnetic Spectrum (2010)")
(source "OpenStax, College Physics 2e (2022), section 24.3, The Electromagnetic Spectrum")
```

```check
(number
  (ask "An electromagnetic wave has a wavelength of 3.0 m. What is its frequency, in megahertz (MHz, millions of hertz)?")
  (answer 100) (unit "MHz") (from "3.00 * 10^8 / 3.0 / 10^6")
  (wrong-if 900 "That is c times lambda. f = c / lambda.")
  (wrong-if 100000000 "That is right in hertz. A megahertz is a million hertz, so divide by 10^6.")
  (hint "f = c / lambda = 3.00 * 10^8 / 3.0."))
```

---

## The bands

From the longest wavelengths to the shortest:

- **radio waves**: longer than about 1 m; AM and FM radio, much of TV
- **microwaves**: about 1 mm to 1 m; ovens, radar, Wi-Fi, mobile phones
- **infrared**: about 700 nm to 1 mm; given off strongly by warm objects
- **visible light**: about 400 nm (violet) to 700 nm (red), the only band your eyes see
- **ultraviolet**: about 10 nm to 400 nm; causes sunburn
- **X-rays**: about 0.01 nm to 10 nm; pass through soft tissue
- **gamma rays**: shorter than about 0.01 nm; given off by radioactive materials and in violent events in space

A nanometer (nm) is $10^-9$ m. The boundaries between bands are not
sharp. Move the slider along the spectrum.

```figure
(define e (slider 'e -12 3 -7 "Power of 10" 0.5))
(define lam (expt 10 e))
(define (xx p) (+ 20 (* 18.5 (+ p 12))))
(still
  (line 20 120 300 120 'ink 1.5)
  (for-range 0 16 (lambda (i) (line (xx (- i 12)) 116 (xx (- i 12)) 124 'ink 1)))
  (for-each (lambda (p) (math (xx p) 145 (string-append "10^" (number->string p)) 12))
            '(-12 -9 -6 -3 0 3))
  (rect (xx -6.4) 100 (- (xx -6.15) (xx -6.4)) 40 'warm)
  (for-each (lambda (b) (text (xx (car b)) (cadr b) (caddr b) 'centre 'tiny))
            '((1.5 90 "radio") (-1.5 72 "micro-") (-1.5 82 "wave") (-4.7 90 "infrared")
              (-6.3 60 "visible") (-7.9 90 "ultra-") (-7.9 100 "violet") (-10 90 "X-ray") (-12 72 "gamma")))
  (text 160 172 "wavelength (m)" 'centre 'small))
(arrow (xx e) 40 (xx e) 112 'ink 1.5)
(math 130 205 (string-append "lambda = 10^" (fmt e 1)) 14)
(math 240 205 (string-append "f = 10^" (fmt (- 8.477 e) 1)) 14)
(text 160 222 "lambda in m, f in Hz" 'centre 'tiny)
(caption "Each tick is 10 times the one to its left.")
```

```check
(choice
  (ask "Which list goes from the longest wavelength to the shortest?")
  (right "radio, microwave, infrared, visible, ultraviolet, X-ray, gamma")
  (wrong "gamma, X-ray, ultraviolet, visible, infrared, microwave, radio"
    "That is from shortest to longest. Radio waves are the longest: meters or more.")
  (wrong "visible, infrared, ultraviolet, radio, microwave, X-ray, gamma"
    "Visible light sits in the middle, between infrared on its long side and ultraviolet on its short side.")
  (hint "Radio waves are longest; gamma rays are shortest."))
```

---

## Frequency order

Since $f = c / lambda$, the order by frequency is the reverse: radio
waves have the lowest frequencies and gamma rays the highest. Within
visible light, red has the longest wavelength and lowest frequency,
violet the shortest wavelength and highest frequency.

```check
(choice
  (ask "Which has the higher frequency, infrared or ultraviolet?")
  (right "Ultraviolet")
  (wrong "Infrared"
    "Infrared has longer wavelengths than visible light, ultraviolet shorter ones. Shorter wavelength means higher frequency.")
  (wrong "They are the same, since both travel at c"
    "The same speed does not mean the same frequency. f = c / lambda, and their wavelengths differ.")
  (hint "f = c / lambda: the shorter the wavelength, the higher the frequency."))
```

---

## Worked example

```example
(example
  (problem "Red light has a wavelength of 700 nm. What is its frequency?")
  (step "lambda = 700 nm = 7.00 * 10^-7 m.")
  (step "f = c / lambda = 3.00 * 10^8 / 7.00 * 10^-7 = 4.3 * 10^14 Hz.")
  (answer "about 4.3 * 10^14 Hz"))
```

```example
(example
  (problem "An FM radio station broadcasts at 100 MHz (1.00 * 10^8 Hz). What is the wavelength?")
  (step "lambda = c / f.")
  (step (number (ask "lambda, in meters?") (answer 3) (unit "m") (from "3.00 * 10^8 / (1.00 * 10^8)")
    (wrong-if 0.33 "That is f / c. lambda = c / f.")
    (hint "3.00 * 10^8 / 1.00 * 10^8.")))
  (answer "3.0 m"))
```

---

## Practice

```check
(number
  (ask "A microwave oven uses waves of 2.45 * 10^9 Hz. What is their wavelength, in centimeters, to the nearest tenth?")
  (answer 12.2) (within 0.05) (unit "cm") (from "3.00 * 10^8 / (2.45 * 10^9) * 100")
  (wrong-if 0.122 "That is right in meters. Multiply by 100 for centimeters.")
  (hint "lambda = c / f, in meters, then times 100."))
```

```check
(choice
  (ask "What do radio waves and gamma rays have in common?")
  (right "Both are electromagnetic waves that travel at c in empty space")
  (wrong "Both have the same frequency"
    "They are at opposite ends of the spectrum: radio waves have the lowest frequencies, gamma rays the highest.")
  (wrong "Both need air to travel through"
    "No electromagnetic wave needs a medium. Both cross empty space.")
  (hint "What is true of every electromagnetic wave?"))
```

So: the electromagnetic spectrum runs from long radio waves to short
gamma rays, all at speed $c$, with $c = f lambda$.

# Lecture

## Beyond the red

In 1800, the astronomer William Herschel spread sunlight into its
colors with a prism, and put thermometers in the colors.

He put one more just beyond the red end, where no light could be seen.
That one warmed up even more.

Something invisible was arriving there. We call it infrared. Visible
light, it turned out, is one small part of a much larger family.

```figure
(define t (seconds))
(define f (min 1 (/ t 6)))
(define (thermo x h)
  (frame (- x 4) 150 8 50 'ink 1)
  (rect (- x 3) (- 199 (* h f)) 6 (* h f) 'warm))
(still
  (poly '(70 70 100 130 40 130) 'grey)
  (line 20 90 60 100 'ink 2)
  (frame 150 90 100 20 'ink 1)
  (for-range 1 5 (lambda (i) (line (+ 150 (* 20 i)) 90 (+ 150 (* 20 i)) 110 'grey 1)))
  (text 150 80 "violet" 'centre 'small)
  (text 250 80 "red" 'centre 'small))
(line 90 105 150 95 'ink 1) (line 90 105 250 110 'ink 1)
(thermo 170 18)
(thermo 230 26)
(if (>= (said) 1) (thermo 275 34))
(if (>= (said) 2) (text 270 214 "infrared" 'centre 'small 'bold))
```

```sources
(source "NASA Science, Tour of the Electromagnetic Spectrum: infrared waves")
```

---

## One speed

All these waves are electromagnetic. In empty space, every one travels
at the same speed, c: about 300 million meters per second.

For any wave, the speed is the frequency times the wavelength. So:
$c = f lambda$.

```say
(say "For any wave, the speed is the frequency times the wavelength. So: c equals f lambda.")
```

With c fixed, a longer wavelength means a lower frequency, and a
shorter wavelength a higher one. Double the wavelength, and the
frequency halves.

```figure
(define t (seconds))
(wv-wave 20 300 80 18 120 (/ (* 40 t) 120) 46 'ink 2)
(text 24 120 "long lambda: low f" 'small)
(if (>= (said) 1) (math 220 120 "c = f lambda" 20))
(if (>= (said) 2)
  (begin
    (wv-wave 20 300 170 18 60 (/ (* 40 t) 60) 60 'ink 2)
    (text 24 210 "half the lambda: twice the f" 'small 'bold)))
```

---

## The family in order

Ordered by wavelength, the family is the electromagnetic spectrum.
Radio waves are the longest: from about a meter to many kilometers.

Then come microwaves, from about a millimeter to a meter, and infrared,
down to about 700 nanometers. A nanometer is a billionth of a meter.

Visible light runs from 700 nanometers, red, to 400, violet. Then come
ultraviolet, X-rays, and last, gamma rays: shorter than about a
hundredth of a nanometer.

```figure
(define (xx p) (+ 24 (* 17.5 (+ p 12))))
(still
  (line 24 130 290 130 'ink 1.5)
  (for-range 0 16 (lambda (i) (line (xx (- i 12)) 126 (xx (- i 12)) 134 'ink 1)))
  (for-each (lambda (p) (math (xx p) 154 (string-append "10^" (number->string p)) 12)) '(-9 -6 -3 0))
  (text 160 190 "wavelength (m)" 'centre 'small))
(text (xx 1.5) 104 "radio" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text (xx -1.5) 84 "micro" 'centre 'small)
    (text (xx -4.7) 104 "IR" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (rect (xx -6.4) 110 (- (xx -6.15) (xx -6.4)) 30 'warm)
    (text (xx -6.3) 64 "visible" 'centre 'small 'bold)
    (text (xx -7.9) 104 "UV" 'centre 'small)
    (text (xx -10) 84 "X-ray" 'centre 'small)
    (text (xx -11.2) 104 "gamma" 'centre 'small)))
```

---

## Ten times a tick

Notice the scale. Each tick is ten times the one to its left. An
ordinary scale could never fit radio waves and gamma rays on one page.

On this scale, visible light is a thin sliver. Our eyes see only a
tiny part of what is out there.

```figure
(define (xx p) (+ 24 (* 17.5 (+ p 12))))
(still
  (line 24 130 290 130 'ink 1.5)
  (for-range 0 16 (lambda (i) (line (xx (- i 12)) 126 (xx (- i 12)) 134 'ink 1)))
  (for-each (lambda (p) (math (xx p) 154 (string-append "10^" (number->string p)) 12)) '(-9 -6 -3 0)))
(define k (floor (mc-mod (* 1.5 (seconds)) 15)))
(arrow (xx (- k 12)) 90 (xx (- k 11)) 90 'ink 1.5)
(text 160 60 "each step: x 10" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (rect (xx -6.4) 110 (- (xx -6.15) (xx -6.4)) 30 'warm)
    (text 160 200 "visible: a thin sliver" 'centre 'small 'bold)))
```

---

## By frequency

By frequency, the order turns around. Radio waves have the lowest
frequencies, and gamma rays the highest.

Inside visible light, red has the longest wavelength and the lowest
frequency. Violet has the shortest wavelength and the highest
frequency.

```figure
(still
  (text 60 120 "radio" 'centre 'body)
  (text 260 120 "gamma" 'centre 'body))
(arrow 230 70 90 70 'ink 2)
(text 160 60 "longer wavelength" 'centre 'small)
(arrow 90 160 230 160 'ink 2)
(text 160 150 "higher frequency" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 100 204 "red: low f" 'centre 'small)
    (text 220 204 "violet: high f" 'centre 'small)))
```

---

## An example, slowly

Violet light has a wavelength of about 400 nanometers. What is its
frequency?

First, change to meters. 400 nanometers is 4.00 times ten to the minus
7 meters.

Then f is c over lambda: 3.00 times ten to the 8, divided by 4.00
times ten to the minus 7. That is 7.5 times ten to the 14 hertz.

Red light, at 700 nanometers, is about 4.3 times ten to the 14. Shorter
wavelength, higher frequency, as it should be.

```figure
(text 24 36 "lambda = 400 nm" 'body)
(if (>= (said) 1) (math 160 70 "400 nm = 4.00 * 10^-7 m" 18))
(if (>= (said) 2)
  (begin
    (math 160 112 "f = (3.00 * 10^8)/(4.00 * 10^-7)" 18)
    (math 160 158 "f = 7.5 * 10^14 Hz" 20)))
(if (>= (said) 3) (text 160 206 "red, 700 nm: 4.3 x 10^14 Hz" 'centre 'small))
```

---

## Uses, and care

Each band has its uses. Radio waves carry broadcasts. Microwaves heat
food, and carry Wi-Fi and phone signals.

Every warm object gives off infrared, so a thermal camera can see a
person in the dark.

Toward the short end, the waves can harm living cells. Ultraviolet from
the Sun causes sunburn, so use sunscreen. X-rays pass through soft
tissue, so hospitals keep doses low and shield the rest of the body.

```figure
(still (text 160 36 "long" 'centre 'small))
(text 40 70 "radio" 'small 'bold) (text 120 70 "broadcasts" 'small)
(text 40 92 "micro" 'small 'bold) (text 120 92 "ovens, Wi-Fi, phones" 'small)
(if (>= (said) 1)
  (begin (text 40 114 "IR" 'small 'bold) (text 120 114 "warm things glow" 'small)))
(if (>= (said) 2)
  (begin
    (text 40 136 "UV" 'small 'bold) (text 120 136 "sunburn" 'small)
    (text 40 158 "X-ray" 'small 'bold) (text 120 158 "through soft tissue" 'small)
    (text 40 180 "gamma" 'small 'bold) (text 120 180 "radioactive matter" 'small)
    (text 160 210 "short: can harm cells" 'centre 'small 'bold)))
```

---

## In short

Radio, microwave, infrared, visible, ultraviolet, X-ray, gamma: from
longest wavelength to shortest.

All travel at c in empty space, so c equals f lambda, and the frequency
order is the reverse.

Visible light is a thin sliver of the whole. Now you practice.

```figure
(define (xx p) (+ 24 (* 17.5 (+ p 12))))
(still
  (line 24 130 290 130 'ink 1.5)
  (for-range 0 16 (lambda (i) (line (xx (- i 12)) 126 (xx (- i 12)) 134 'ink 1))))
(text 160 60 "radio ... gamma" 'centre 'body 'bold)
(if (>= (said) 1) (math 160 180 "c = f lambda" 22))
(if (>= (said) 2) (rect (xx -6.4) 110 (- (xx -6.15) (xx -6.4)) 30 'warm))
```
