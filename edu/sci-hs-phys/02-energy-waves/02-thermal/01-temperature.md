# Temperature

```lesson
(objective "Explain temperature by the motion of particles, and convert between degrees Celsius, degrees Fahrenheit and kelvins.")
(standards "HS-PS3-2" "HSN-Q.A.1")
(minutes 25)
(keywords "kelvin" "absolute zero")
```

You learn what temperature tells you about the particles of matter, and
how to change a temperature from one scale to another.

Every object is made of particles, atoms and molecules, that are always
moving. In a gas they fly about and bounce off each other and the
walls; in a solid they jiggle about their places.

Temperature is a measure of the average kinetic energy of those
particles. For an ideal gas (a simple model of a gas whose particles
are tiny and only bounce off each other), the average kinetic energy is exactly in
proportion to the temperature measured from the lowest possible
temperature. The hotter the gas, the faster its particles move on
average. Move the slider.

```figure
(define T (slider 'temp 50 600 300 "Temp (K)" 50))
(define s (* 40 (sqrt (/ T 300))))
(define (tri u L) (- L (abs (- (modulo u (* 2 L)) L))))
(define pts '((10 20 30) (60 100 110) (120 40 200) (200 90 250) (30 120 80) (90 10 160)
              (150 130 300) (180 60 20) (220 20 140) (50 70 330) (110 110 50) (170 5 230)))
(frame 40 30 240 150 'ink 2)
(for-each (lambda (p)
            (let ((a (deg->rad (caddr p))))
              (circle (+ 46 (tri (+ (car p) (* s (seconds) (cos a))) 228))
                      (+ 36 (tri (+ (cadr p) (* s (seconds) (sin a))) 138)) 4 'warm)))
          pts)
(text 160 205 (string-append (fmt T 0) " K, " (fmt (- T 273.15) 0) " degrees C") 'centre 'body)
(caption "Particles of a gas, greatly slowed down.")
```

```sources
(source "OpenStax, College Physics 2e (2022), section 13.1, Temperature, and section 13.4, Kinetic Theory: Atomic and Molecular Explanation of Pressure and Temperature")
```

```check
(choice
  (ask "Gas A is at a higher temperature than gas B. What does that tell you about their particles?")
  (right "A's particles have more kinetic energy on average")
  (wrong "Every particle of A moves faster than every particle of B"
    "Temperature is about the average. In any gas some particles are slow and some fast; on average, A's are faster.")
  (wrong "A has more particles than B"
    "The number of particles does not set the temperature. A small, hot gas and a large, cool one can have any numbers of particles.")
  (hint "Temperature measures an average."))
```

---

## Celsius and Fahrenheit

Two everyday scales are set by water at sea level. On the Celsius
scale, water freezes at 0 °C and boils at 100 °C. On the Fahrenheit
scale, used in the US, it freezes at 32 °F and boils at 212 °F.

So 100 Celsius degrees span the same as 180 Fahrenheit degrees, and a
Celsius degree is $180/100 = 9/5$ as large:

$$ T_F = 9/5 T_C + 32 $$

$$ T_C = 5/9 (T_F - 32) $$

```sources
(source "NIST Special Publication 811, Guide for the Use of the International System of Units (2008), section 4.2.1.1 and appendix B")
```

```check
(number
  (ask "A room is at 20 °C. What is that in degrees Fahrenheit?")
  (answer 68) (unit "°F") (from "9/5 * 20 + 32")
  (wrong-if 36 "That is 9/5 * 20 without adding 32. Water freezes at 32 °F, so the Fahrenheit scale starts 32 higher.")
  (wrong-if 43.1 "That uses 5/9 instead of 9/5. A Celsius degree is bigger than a Fahrenheit degree, so you multiply by 9/5.")
  (hint "T_F = 9/5 * 20 + 32."))
```

---

## The kelvin and absolute zero

Cool a gas, and its particles slow down. There is a lowest possible
temperature, **absolute zero**, where the particles have the least
motion they can have. It is -273.15 °C, or -459.67 °F. Nothing can be
cooled below it, and nothing can be cooled all the way to it.

The SI unit of temperature is the **kelvin** (K). The kelvin scale
starts at absolute zero, and a kelvin is the same size as a Celsius
degree:

$$ T_K = T_C + 273.15 $$

Kelvins are written without "degrees": 300 K. They are never negative.

```figure
(define c (slider 'c -270 100 20 "Temp (°C)" 5))
(define (yy t) (- 205 (* 0.46 (+ t 273.15))))
(define (row t lab role)
  (line 20 (yy t) 300 (yy t) role 1)
  (text 70 (- (yy t) 3) (fmt (+ t 273.15) 0) 'centre 'small)
  (text 160 (- (yy t) 3) (fmt t 0) 'centre 'small)
  (text 250 (- (yy t) 3) (fmt (+ 32 (* 1.8 t)) 0) 'centre 'small)
  (text 300 (+ (yy t) 11) lab 'right 'tiny))
(text 70 18 "K" 'centre 'body 'bold)
(text 160 18 "°C" 'centre 'body 'bold)
(text 250 18 "°F" 'centre 'body 'bold)
(line 20 (yy c) 300 (yy c) 'warm 2.5)
(row -273.15 "absolute zero" 'ink)
(row 0 "water freezes" 'grey)
(row 100 "water boils" 'grey)
(text 160 230 (string-append "slider: " (fmt (+ c 273.15) 0) " K = " (fmt c 0) " °C = " (fmt (+ 32 (* 1.8 c)) 0) " °F") 'centre 'small 'bold)
```

```sources
(source "BIPM, The International System of Units (SI Brochure), 9th edition (2019), section 2.3.1, the kelvin")
```

```check
(number
  (ask "Air in a tire is at 300 K. What is that in degrees Celsius, to the nearest degree?")
  (answer 27) (within 0.5) (unit "°C") (from "300 - 273.15")
  (wrong-if 573 "That adds 273. Going from kelvins to degrees Celsius you subtract, since 0 °C is 273.15 K.")
  (hint "T_C = T_K - 273.15."))
```

---

## Worked example

```example
(example
  (problem "A summer day is 95 °F. What is that in °C and in K?")
  (step "T_C = 5/9 (95 - 32) = 5/9 * 63 = 35 °C.")
  (step "T_K = 35 + 273.15 = 308.15 K, about 308 K.")
  (answer "35 °C, about 308 K"))
```

```example
(example
  (problem "Liquid nitrogen boils at about 77 K. What is that in °C?")
  (step "T_C = T_K - 273.15.")
  (step (number (ask "T_C, to the nearest degree?") (answer -196) (within 0.5) (unit "°C") (from "77 - 273.15")
    (wrong-if 350 "That adds 273.15. From kelvins to Celsius, subtract.")
    (wrong-if 196 "77 is less than 273.15, so the answer is below zero: -196 °C.")
    (hint "77 - 273.15.")))
  (answer "about -196 °C"))
```

```sources
(source "CRC Handbook of Chemistry and Physics: nitrogen boils at 77.36 K at 1 atmosphere")
```

---

## Practice

```check
(number
  (ask "At what temperature, in degrees, do the Celsius and Fahrenheit scales give the same number?")
  (answer -40) (true "9/5 * (-40) + 32 = -40")
  (wrong-if 0 "0 °C is 32 °F, not 0 °F. Set T_F = T_C in T_F = 9/5 T_C + 32 and solve.")
  (wrong-if 32 "32 °F is 0 °C. Try solving T = 9/5 T + 32.")
  (hint "Solve T = 9/5 T + 32.")
  (hint "-4/5 T = 32."))
```

```check
(choice
  (ask "A gas is warmed from 100 K to 200 K. What happens to the average kinetic energy of its particles?")
  (right "It doubles" (true "200 / 100 = 2"))
  (wrong "It goes up by 100 times"
    "The temperature went up by 100 kelvins, not by a factor of 100. Measured from absolute zero, 200 K is twice 100 K.")
  (wrong "It cannot be said, because degrees Celsius are needed"
    "It is the kelvin scale, which starts at absolute zero, that the average kinetic energy is in proportion to.")
  (hint "For an ideal gas, the average kinetic energy is in proportion to the temperature in kelvins."))
```

So: temperature measures the average kinetic energy of the particles;
$T_K = T_C + 273.15$ and $T_F = 9/5 T_C + 32$, and nothing is colder
than absolute zero, 0 K.

# Lecture

## Always moving

Touch a hot pan, then a cold window. What is different about them, deep
down?

Everything is made of tiny particles, atoms and molecules. And they are
always moving.

In a gas, they fly about and bounce off each other and off the walls.
In a solid, they stay in their places but jiggle back and forth.

Temperature is about that motion.

```figure
(still (text 160 22 "a hot pan, a cold window" 'centre 'small))
(define (tri u L) (- L (abs (- (modulo u (* 2 L)) L))))
(define pts '((10 20 30) (60 100 110) (120 40 200) (90 90 250)
              (30 110 80) (70 10 160) (100 60 300) (20 60 20)))
(define t (seconds))
(if (>= (said) 1)
  (begin
    (frame 20 40 130 130 'ink 2)
    (for-each
      (lambda (p)
        (let ((a (deg->rad (caddr p))))
          (circle (+ 26 (tri (+ (car p) (* 40 t (cos a))) 118))
                  (+ 46 (tri (+ (cadr p) (* 40 t (sin a))) 118)) 4 'warm)))
      pts)
    (text 85 190 "a gas" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (for-range 0 16
      (lambda (i)
        (let ((x (+ 200 (* 26 (modulo i 4)))) (y (+ 66 (* 26 (quotient i 4)))))
          (circle (+ x (* 3 (sin (+ (* 11 t) i)))) (+ y (* 3 (cos (+ (* 13 t) (* 2 i))))) 5 'warm))))
    (text 239 190 "a solid" 'centre 'small)))
(if (>= (said) 3) (text 160 224 "temperature: about this motion" 'centre 'small 'bold))
```

---

## An average

Temperature measures the average kinetic energy of the particles: the
energy of their motion.

The hotter the gas, the faster its particles move, on average.

Notice the word average. In any gas, some particles are slow and some
are fast, and they trade speed whenever they bump. Temperature tells
you about the average, not about each one.

It does not count how many particles there are, either. A spark from a
fire is very hot, but it is so small that it holds little energy.

```figure
(define (tri u L) (- L (abs (- (modulo u (* 2 L)) L))))
(define pts '((10 20 30 1.3) (60 80 110 0.6) (100 40 200 1.0) (90 90 250 1.6)
              (30 70 80 0.5) (70 10 160 1.1) (110 60 300 0.8) (20 50 20 1.2)))
(define (gas x0 s)
  (frame x0 40 130 110 'ink 2)
  (for-each
    (lambda (p)
      (let ((a (deg->rad (caddr p))) (v (* s (car (cdr (cdr (cdr p)))) (seconds))))
        (circle (+ x0 6 (tri (+ (car p) (* v (cos a))) 118))
                (+ 46 (tri (+ (cadr p) (* v (sin a))) 98)) 4 'warm)))
    pts))
(gas 20 16)
(gas 170 45)
(if (>= (said) 1)
  (begin
    (text 85 170 "cooler" 'centre 'small)
    (text 235 170 "hotter: faster" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 202 "some slow, some fast: an average" 'centre 'small))
(if (>= (said) 3) (text 160 224 "not how many particles" 'centre 'small))
```

---

## Two everyday scales

To put a number on temperature, we need a scale. Two everyday scales
are set by water at sea level.

On the Celsius scale, water freezes at 0 degrees and boils at 100.

On the Fahrenheit scale, used in the United States, water freezes at 32
degrees and boils at 212.

So the same span, from freezing to boiling, is 100 Celsius degrees but
180 Fahrenheit degrees. A Celsius degree is bigger: nine fifths as big.

```figure
(define (thermo x)
  (frame (- x 8) 40 16 150 'ink 1.5)
  (circle x 200 12 'warm)
  (ring x 200 12 'ink 1.5))
(still
  (thermo 100) (thermo 220)
  (line 92 170 228 170 'grey 1) (line 92 60 228 60 'grey 1)
  (text 160 166 "water freezes" 'centre 'tiny)
  (text 160 56 "water boils" 'centre 'tiny))
(define lv (- 170 (* 110 (- 0.5 (* 0.5 (cos (/ (* 2 pi (seconds)) 8)))))))
(define C (* 100 (/ (- 170 lv) 110)))
(rect 96 lv 8 (- 190 lv) 'warm)
(rect 216 lv 8 (- 190 lv) 'warm)
(if (>= (said) 1)
  (begin
    (text 100 30 "°C" 'centre 'body 'bold)
    (text 86 174 "0" 'right 'small)
    (text 86 64 "100" 'right 'small)
    (text 100 232 (string-append (fmt C 0) " °C") 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 220 30 "°F" 'centre 'body 'bold)
    (text 234 174 "32" 'small)
    (text 234 64 "212" 'small)
    (text 220 232 (string-append (fmt (+ 32 (* 1.8 C)) 0) " °F") 'centre 'small 'bold)))
(if (>= (said) 3)
  (begin
    (text 160 110 "100 C degrees" 'centre 'tiny)
    (text 160 124 "= 180 F degrees" 'centre 'tiny)))
```

---

## Changing scales

To change Celsius to Fahrenheit, two things happen. Multiply by nine
fifths, because Fahrenheit degrees are smaller. Then add 32, because
the Fahrenheit scale starts 32 higher at freezing.

$T_F = 9/5 T_C + 32$.

```say
(say "T F equals nine fifths of T C, plus 32.")
```

To go back, undo the steps in reverse order. Subtract 32 first, then
multiply by five ninths: $T_C = 5/9 (T_F - 32)$.

```say
(say "To go back, undo the steps in reverse order. Subtract 32 first, then multiply by five ninths: T C equals five ninths of, T F minus 32.")
```

Try a warm room, 20 degrees Celsius. Nine fifths of 20 is 36. Add 32:
68 degrees Fahrenheit.

Two slips are common. Forget the 32, and you get 36. Use five ninths
instead of nine fifths, and you get about 43.

```figure
(still (text 160 30 "x 9/5, then + 32" 'centre 'body))
(if (>= (said) 1) (math 160 68 "T_F = 9/5 T_C + 32" 20))
(if (>= (said) 2) (math 160 106 "T_C = 5/9 (T_F - 32)" 20))
(if (>= (said) 3) (text 160 150 "20 °C: 9/5 x 20 = 36, + 32 = 68 °F" 'centre 'small 'bold))
(if (>= (said) 4)
  (begin
    (text 160 190 "no + 32: 36 (wrong)" 'centre 'small)
    (text 160 208 "5/9 instead: 43 (wrong)" 'centre 'small)))
```

---

## Absolute zero

Now cool a gas down. Its particles slow down, more and more.

There is a lowest possible temperature, where the particles have the
least motion they can have. It is called absolute zero.

It is minus 273.15 degrees Celsius, or minus 459.67 degrees Fahrenheit.

Nothing can be cooled below it. And nothing can be cooled all the way
to it, though labs have come very close.

```figure
(define (tri u L) (- L (abs (- (modulo u (* 2 L)) L))))
(define pts '((10 20 30) (60 100 110) (120 40 200) (200 90 250) (30 120 80) (90 10 160)
              (150 130 300) (180 60 20)))
(define f (exp (/ (seconds) -4)))
(define d (* 160 (- 1 f)))
(define tc (+ -273.15 (* 293.15 f f)))
(frame 40 30 240 150 'ink 2)
(for-each
  (lambda (p)
    (let ((a (deg->rad (caddr p))))
      (circle (+ 46 (tri (+ (car p) (* d (cos a))) 228))
              (+ 36 (tri (+ (cadr p) (* d (sin a))) 138)) 4 'warm)))
  pts)
(text 160 22 (if (>= (said) 3) "nothing can be colder"
                 (if (>= (said) 1) "absolute zero: the least motion" "cooling a gas"))
      'centre 'small 'bold)
(text 160 202 (string-append (fmt tc 0) " °C") 'centre 'body 'bold)
(if (>= (said) 2) (text 160 226 "-273.15 °C = -459.67 °F" 'centre 'small))
```

---

## The kelvin

The SI unit of temperature is the kelvin. The kelvin scale starts at
absolute zero, so 0 kelvins is absolute zero.

A kelvin is the same size as a Celsius degree. So you only shift the
start: $T_K = T_C + 273.15$.

```say
(say "A kelvin is the same size as a Celsius degree. So you only shift the start: T K equals T C plus 273.15.")
```

Water freezes at about 273 kelvins and boils at about 373. Liquid
nitrogen boils at about 77 kelvins: minus 196 degrees Celsius.

Kelvins are written without the word degrees: 300 K. And they are
never negative.

```figure
(define (yy t) (- 205 (* 0.46 (+ t 273.15))))
(define (row t lab role)
  (line 20 (yy t) 300 (yy t) role 1)
  (text 70 (- (yy t) 3) (fmt (+ t 273.15) 0) 'centre 'small)
  (text 160 (- (yy t) 3) (fmt t 0) 'centre 'small)
  (text 250 (- (yy t) 3) (fmt (+ 32 (* 1.8 t)) 0) 'centre 'small)
  (text 300 (+ (yy t) 11) lab 'right 'tiny))
(still
  (text 70 18 "K" 'centre 'body 'bold)
  (text 160 18 "°C" 'centre 'body 'bold)
  (text 250 18 "°F" 'centre 'body 'bold)
  (row -273.15 "absolute zero" 'ink)
  (row 0 "water freezes" 'grey)
  (row 100 "water boils" 'grey))
(define c (+ -273.15 (* 373.15 (- 0.5 (* 0.5 (cos (/ (* 2 pi (seconds)) 10)))))))
(line 20 (yy c) 300 (yy c) 'warm 2.5)
(if (>= (said) 1)
  (text 160 232 (string-append (fmt (+ c 273.15) 0) " K = " (fmt c 0) " °C") 'centre 'small 'bold))
(if (>= (said) 2) (row -196 "liquid nitrogen" 'grey))
(if (>= (said) 3) (text 160 125 "no degrees, never negative" 'centre 'small 'bold))
```

---

## Why start at zero

Why start at absolute zero? Because then the numbers mean something
simple.

For an ideal gas, the average kinetic energy of the particles is in
proportion to the temperature in kelvins. Warm a gas from 100 kelvins
to 200, and the average energy doubles.

Celsius does not work like that. Going from 10 degrees Celsius to 20
does not double anything. In kelvins, that is 283 to 293: only about 4
percent more.

So when physics multiplies or divides by a temperature, it uses
kelvins.

```figure
(define (bar x k lab)
  (rect x (- 190 (* 0.45 k)) 34 (* 0.45 k) 'warm)
  (frame x (- 190 (* 0.45 k)) 34 (* 0.45 k) 'ink 1)
  (text (+ x 17) 206 lab 'centre 'small))
(still
  (line 20 190 300 190 'ink 1.5)
  (text 160 24 "average kinetic energy" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (bar 40 100 "100 K")
    (bar 90 200 "200 K")
    (text 82 70 "2 times" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (bar 190 283 "10 °C")
    (bar 240 293 "20 °C")
    (text 232 46 "4% more" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 230 "multiply or divide: use kelvins" 'centre 'small))
```

---

## An example, slowly

A summer day is 95 degrees Fahrenheit. What is that in Celsius, and in
kelvins?

First, subtract 32. 95 minus 32 is 63.

Then multiply by five ninths. 63 divided by 9 is 7, and 7 times 5
is 35. So it is 35 degrees Celsius.

Now add 273.15. That is about 308 kelvins.

Check: 35 degrees Celsius is a hot day, and so is 95 degrees
Fahrenheit. It fits.

```figure
(text 20 30 "95 °F = ? °C = ? K" 'body)
(if (>= (said) 1) (text 20 62 "95 - 32 = 63" 'body))
(if (>= (said) 2) (text 20 94 "63 x 5/9 = 35 °C" 'body 'bold))
(if (>= (said) 3) (text 20 126 "35 + 273.15 = about 308 K" 'body 'bold))
(if (>= (said) 4) (text 20 180 "35 °C, 95 °F: both a hot day" 'small))
```

---

## In short

Temperature measures the average kinetic energy of the particles of
matter.

Fahrenheit is nine fifths of Celsius, plus 32. Kelvins are Celsius
plus 273.15.

Nothing is colder than absolute zero, 0 kelvins. Next, the practice.

```figure
(still (text 160 40 "temperature: average kinetic energy" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (math 160 90 "T_F = 9/5 T_C + 32" 20)
    (math 160 130 "T_K = T_C + 273.15" 20)))
(if (>= (said) 2) (text 160 190 "nothing colder than 0 K" 'centre 'body 'bold))
```

```sources
(source "BIPM, The International System of Units (SI Brochure), 9th edition (2019), section 2.3.1, the kelvin")
(source "NIST Special Publication 811, Guide for the Use of the International System of Units (2008)")
(source "CRC Handbook of Chemistry and Physics: nitrogen boils at 77.36 K at 1 atmosphere")
```
