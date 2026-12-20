# Converting units

```lesson
(objective "Convert between units, metric and US customary, by multiplying by conversion factors and keeping track of the units.")
(standards "HSN-Q.A.1")
(minutes 25)
(keywords "conversion factor" "dimensional analysis")
```

You can change a measurement from one unit to another by multiplying by a fraction that equals 1.

Since 1959, the inch has been defined as exactly 2.54 cm. The two scales below are drawn to the same scale. Move the slider and read the same length in both units.

```figure
(define n (slider 'n 0 12 4 "Length (in)" 0.5))
(define (xc c) (+ 20 (* 9.3333 c)))
(line 14 80 302 80 'ink 1.5)
(for-range 0 31 (lambda (c) (line (xc c) 80 (xc c) (if (= 0 (modulo c 5)) 70 75) 'ink 1)))
(for-range 0 7 (lambda (k) (text (xc (* 5 k)) 64 (* 5 k) 'centre 'tiny)))
(text 14 48 "centimeters" 'small)
(line 14 150 308 150 'ink 1.5)
(for-range 0 13 (lambda (i) (line (xc (* 2.54 i)) 150 (xc (* 2.54 i)) 160 'ink 1)
  (text (xc (* 2.54 i)) 174 i 'centre 'tiny)))
(text 14 194 "inches" 'small)
(line (xc (* 2.54 n)) 80 (xc (* 2.54 n)) 150 'warm 1.5)
(circle (xc (* 2.54 n)) 80 4 'ink)
(circle (xc (* 2.54 n)) 150 4 'ink)
(text 160 116 (string-append (fmt n 1) " in = " (fmt (* 2.54 n) 2) " cm") 'centre 'body 'bold)
(caption "1 in = 2.54 cm exactly")
```

```sources
(source "NIST Special Publication 811, Guide for the Use of the International System of Units (2008), Appendix B: the inch is exactly 2.54 cm")
```

```check
(number
  (ask "Use the slider. How many centimeters is 10 in?")
  (answer 25.4) (unit "cm") (from "10 * 2.54")
  (wrong-if 3.94 "That divides 10 by 2.54. An inch is longer than a centimeter, so 10 in is more than 10 cm.")
  (wrong-if 12.54 "That adds 2.54. Each of the 10 inches is 2.54 cm, so multiply.")
  (hint "Each inch is 2.54 cm."))
```

---

## A fraction equal to 1

Because 1 in and 2.54 cm are the same length, the fraction $(2.54 cm)/(1 in)$ is equal to 1. So is its upside-down form.

A **conversion factor** is such a fraction: two equal quantities in different units, one over the other. Multiplying by it changes the units but not the length.

$$ 12 in * (2.54 cm)/(1 in) = 30.48 cm $$

The unit "in" is on the top and the bottom, so it cancels, as a number would.

```check
(choice
  (ask "Which of these is a conversion factor equal to 1?")
  (right "1 ft over 0.3048 m")
  (wrong "1 ft over 1 m"
    "A foot and a meter are not the same length, so this fraction is not 1. The top and bottom must be equal lengths: 1 ft = 0.3048 m.")
  (wrong "12 in over 1 cm"
    "12 in is a foot, much more than 1 cm. The two parts of a conversion factor must be the same quantity.")
  (hint "The top and the bottom must be the same length."))
```

---

## Which way up?

Put the unit you want on top, and the unit you have on the bottom, so the old unit cancels.

To change 50 cm into inches, use 1 in over 2.54 cm:

$$ 50 cm * (1 in)/(2.54 cm) = 19.7 in $$

(to the nearest tenth). Keeping track of units like this, and checking that they cancel to the unit you want, is called **dimensional analysis**.

```check
(choice
  (ask "You want to change 300 m into feet. Which conversion factor do you multiply by?")
  (right "1 ft over 0.3048 m")
  (wrong "0.3048 m over 1 ft"
    "With meters on top, you get 300 x 0.3048 m²/ft: the meters do not cancel. Put the unit you have, m, on the bottom.")
  (hint "The unit you have, meters, must be on the bottom to cancel."))
```

```check
(number
  (ask "Change 300 m into feet. Round to the nearest foot.")
  (answer 984) (within 0.6) (unit "ft") (from "300 / 0.3048")
  (wrong-if 91.44 "That multiplies by 0.3048, which turns feet into meters. A foot is shorter than a meter, so there are more feet than meters.")
  (hint "Divide by 0.3048, since each foot is only 0.3048 m."))
```

---

## Two factors in a row

A speed has two units, so it can need two factors. Change 72 km/h into meters per second:

72 km/h x (1,000 m / 1 km) x (1 h / 3,600 s) = 20 m/s

The km cancels with the first factor and the h with the second. Only m on top and s on the bottom are left.

```check
(number
  (ask "Change 90 km/h into meters per second.")
  (answer 25) (unit "m/s") (from "90 * 1000 / 3600")
  (wrong-if 90000 "That changes kilometers to meters but leaves hours. One hour is 3,600 s, so divide by 3,600 too.")
  (wrong-if 1.5 "That changes hours to minutes only. Change km to m (times 1,000) and hours to seconds (divide by 3,600).")
  (hint "Multiply by 1,000 m per km.")
  (hint "Then divide by 3,600 s per hour."))
```

---

## A worked example

```example
(example
  (problem "A car drives at 60 mph (miles per hour). How fast is that in meters per second, to the nearest whole number? Use 1 mi = 1,609 m.")
  (step "Miles to meters: 60 mi/h x 1,609 m/mi = 96,540 m/h.")
  (step "Hours to seconds: 96,540 m/h x 1 h/3,600 s = 26.8 m/s.")
  (step "Check the units: mi and h cancel, leaving m/s.")
  (answer "About 27 m/s"))
```

Now you finish one.

```check
(number
  (ask "A highway sign says 65 mph. How fast is that in m/s? Use 1 mi = 1,609 m, and round to the nearest whole number.")
  (answer 29) (within 0.6) (unit "m/s") (from "65 * 1609 / 3600")
  (wrong-if 104585 "That is meters per hour. Divide by 3,600 s per hour to get meters per second.")
  (wrong-if 105 "That is about the speed in km/h. To get m/s, change miles to meters and hours to seconds.")
  (hint "65 x 1,609 gives meters per hour.")
  (hint "Then divide by 3,600."))
```

---

## Practice

```check
(number
  (ask "A marathon is 26.2 mi. How many kilometers is that? Use 1 mi = 1.609 km, and round to the nearest tenth.")
  (answer 42.2) (within 0.06) (unit "km") (from "26.2 * 1.609")
  (wrong-if 16.3 "That divides by 1.609. A mile is longer than a kilometer, so a marathon is more kilometers than miles.")
  (hint "Multiply by 1.609 km per mile."))
```

```check
(number
  (ask "A doorway is 80 in tall. How tall is it in meters? Round to the nearest hundredth.")
  (answer 2.03) (within 0.006) (unit "m") (from "80 * 2.54 / 100")
  (wrong-if 203.2 "That is the height in centimeters. Divide by 100 to get meters.")
  (wrong-if 31.5 "That divides by 2.54. An inch is 2.54 cm, so multiply.")
  (hint "First change inches to centimeters.")
  (hint "80 x 2.54 = 203.2 cm. Now change cm to m."))
```

```check
(choice
  (ask "A student finds a time as distance x speed, and the units come out as m²/s. What does that tell you?")
  (right "The formula is wrong: a time must come out in seconds")
  (wrong "Nothing: units do not matter if the numbers are right"
    "Units follow the same rules as the numbers. If they come out as m²/s, the numbers were combined the wrong way. Time is distance divided by speed.")
  (wrong "The answer just needs a conversion factor"
    "A conversion factor changes one unit of time into another, but m²/s is not a time at all. The calculation itself is wrong.")
  (hint "What unit should a time have?"))
```

---

So a conversion factor is a fraction equal to 1, and dimensional analysis puts it the right way up so the old units cancel and the new ones remain.

# Lecture

## One length, two numbers

A foot ruler is 12 inches long. Lay a metric ruler beside it, and the
same length reads 30.48 centimeters.

Same length, two numbers. Neither one is more correct. They just count
in different units.

So how do you get from one number to the other, without guessing
whether to multiply or divide? This lesson gives you a method that
tells you which, every time.

```figure
(define (xc c) (+ 30 (* 8.5 c)))
(define n (min 12 (* 4 (seconds))))
(still
  (text 30 52 "centimeters" 'small)
  (line 30 90 290 90 'ink 1.5)
  (for-range 0 31 (lambda (c) (line (xc c) 90 (xc c) (if (= 0 (modulo c 10)) 78 84) 'ink 1)))
  (for-range 0 4 (lambda (k) (text (xc (* 10 k)) 72 (* 10 k) 'centre 'small)))
  (line 30 150 290 150 'ink 1.5)
  (for-range 0 13 (lambda (i) (line (xc (* 2.54 i)) 150 (xc (* 2.54 i)) 160 'ink 1)))
  (for-range 0 4 (lambda (k) (text (xc (* 2.54 4 k)) 176 (* 4 k) 'centre 'small)))
  (text 30 198 "inches" 'small))
(line (xc (* 2.54 n)) 90 (xc (* 2.54 n)) 150 'warm 1.5)
(text 160 124 (string-append (fmt n 0) " in = " (fmt (* 2.54 n) 2) " cm") 'centre 'body 'bold)
(if (>= (said) 2) (text 300 212 "multiply or divide?" 'right 'small 'bold))
```

---

## A fraction equal to 1

Here is the key idea. 1 inch and 2.54 centimeters are exactly the same
length.

So put one over the other: $(2.54 cm)/(1 in) = 1$.

```say
(say "So put one over the other: two point five four centimeters, over one inch, equals one.")
```

Multiplying by 1 changes nothing. The length stays the same; only its
name changes. A fraction like this is a conversion factor.

And like any fraction equal to 1, you can turn it upside down. 1 inch
over 2.54 centimeters is 1 too.

```figure
(still
  (text 160 124 "1 in" 'centre 'small)
  (rect 60 130 200 12 'grey) (frame 60 130 200 12 'ink 1)
  (frame 60 168 200 12 'ink 1)
  (for-range 0 3 (lambda (i) (line (+ 60 (* 78.74 i)) 168 (+ 60 (* 78.74 i)) 180 'ink 1)))
  (text 160 200 "2.54 cm" 'centre 'small))
(if (and (>= (said) 1) (< (said) 3)) (math 160 56 "(2.54 cm)/(1 in) = 1" 20))
(if (>= (said) 2) (text 160 104 "times 1: the same length" 'centre 'small 'bold))
(if (>= (said) 3)
  (begin
    (math 85 56 "(2.54 cm)/(1 in) = 1" 16)
    (math 235 56 "(1 in)/(2.54 cm) = 1" 16)))
```

---

## Units cancel

Now use it. Change 12 inches into centimeters: multiply 12 inches by
2.54 centimeters over 1 inch.

The inch is on the top and on the bottom. It cancels, just as 3 over 3
would. Centimeters are left.

And 12 times 2.54 is 30.48. So 12 inches is 30.48 centimeters, the
foot ruler you saw at the start.

Treat units just like numbers. They multiply, they divide, and they
cancel.

```figure
(still
  (text 24 88 "12 in" 'body)
  (text 80 88 "x" 'body)
  (text 130 78 "2.54 cm" 'centre 'body)
  (line 95 84 165 84 'ink 1.5)
  (text 130 104 "1 in" 'centre 'body))
(if (>= (said) 1)
  (begin
    (line 50 90 71 74 'warm 2)
    (line 128 106 150 90 'warm 2)))
(if (>= (said) 2) (text 176 88 "= 30.48 cm" 'body 'bold))
(if (>= (said) 3)
  (begin
    (text 160 160 "in / in = 1, like 3 / 3 = 1" 'centre 'body)
    (text 160 190 "units multiply, divide, cancel" 'centre 'small)))
```

---

## Which way up?

Now go the other way: 50 centimeters into inches. Put the unit you want
on top, and the unit you have on the bottom.

So use 1 inch over 2.54 centimeters. Centimeters cancel, and 50 divided
by 2.54 is about 19.7 inches.

Flip the factor by mistake, and you get 127 centimeters squared per
inch. That is not a length at all. The units warn you.

A sense check helps too. An inch is longer than a centimeter, so the
same length takes fewer inches. Fewer: 19.7 is less than 50.

```figure
(still
  (text 160 36 "50 cm = ? in" 'centre 'body 'bold)
  (text 30 70 "want on top, have on the bottom" 'small))
(if (>= (said) 1) (text 30 102 "50 cm x 1 in / 2.54 cm = 19.7 in" 'small 'bold))
(if (>= (said) 2)
  (begin
    (text 30 136 "flipped: 50 cm x 2.54 cm / 1 in" 'small)
    (text 30 154 "= 127 cm^2/in: not a length" 'small)))
(if (>= (said) 3) (text 30 196 "longer unit: fewer of them" 'small 'bold))
```

---

## Two factors in a row

A speed has two units, one on top and one on the bottom. Change 72
kilometers per hour into meters per second.

First, kilometers to meters: times 1,000 meters over 1 kilometer.
Kilometers cancel, leaving 72,000 meters per hour.

Then hours to seconds. Hours are on the bottom, so this factor needs
hours on top: 1 hour over 3,600 seconds.

72,000 divided by 3,600 is 20. So 72 kilometers per hour is 20 meters
per second: 20 meters every second.

```figure
(still (text 160 36 "72 km/h = ? m/s" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 30 70 "72 km/h x 1,000 m / 1 km" 'small)
    (text 30 86 "= 72,000 m/h" 'small)))
(if (>= (said) 2) (text 30 112 "x 1 h / 3,600 s" 'small))
(if (>= (said) 3)
  (let ((d (* 20 (mc-mod (seconds) 5))))
    (text 30 140 "= 20 m/s" 'body 'bold)
    (text 290 140 "20 m each second" 'right 'small)
    (line 40 190 280 190 'ink 1.5)
    (for-range 0 6 (lambda (i) (line (+ 40 (* 48 i)) 184 (+ 40 (* 48 i)) 190 'ink 1)))
    (circle (+ 40 (* 2.4 d)) 182 5 'warm)
    (text 40 208 "0" 'centre 'small)
    (text 280 208 "100 m" 'right 'small)))
```

---

## Where 3.6 comes from

Notice what the two factors did together. They multiplied by 1,000 and
divided by 3,600. That is the same as dividing by 3.6.

So any speed in kilometers per hour, divided by 3.6, is meters per
second. 90 kilometers per hour is 25 meters per second.

To go back, multiply by 3.6. A ball thrown at 40 meters per second is
going 144 kilometers per hour.

A shortcut is fine, as long as you know where it came from. If you
forget which way it goes, write the factors out.

```figure
(still
  (frame 40 90 90 40 'ink 1.5) (text 85 115 "km/h" 'centre 'body 'bold)
  (frame 190 90 90 40 'ink 1.5) (text 235 115 "m/s" 'centre 'body 'bold))
(math 160 50 "1000/3600 = 1/3.6" 20)
(if (>= (said) 1)
  (begin
    (arrow 134 100 186 100 'ink 1.5)
    (text 160 94 "/ 3.6" 'centre 'small)
    (text 160 170 "90 km/h / 3.6 = 25 m/s" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (arrow 186 122 134 122 'ink 1.5)
    (text 160 144 "x 3.6" 'centre 'small)
    (text 160 190 "40 m/s x 3.6 = 144 km/h" 'centre 'small)))
(if (>= (said) 3) (text 160 212 "unsure? write the factors out" 'centre 'small 'bold))
```

---

## An example, slowly

A sprinter covers 100 meters in 10 seconds: an average of 10 meters
per second. How fast is that in miles per hour?

Seconds are on the bottom, and you want hours there. So multiply by
3,600 seconds over 1 hour. Seconds cancel: 36,000 meters per hour.

Now meters to miles. Meters are on top, so put them on the bottom: 1
mile over 1,609 meters. 36,000 divided by 1,609 is about 22.4.

So the sprinter runs at about 22 miles per hour. Meters and seconds
have cancelled, and miles per hour is left.

```figure
(define d (* 10 (mc-mod (seconds) 12)))
(still
  (text 24 36 "10 m/s = ? mi/h" 'body)
  (line 40 190 280 190 'ink 1.5)
  (text 40 208 "0" 'centre 'small)
  (text 280 208 "100 m" 'right 'small))
(circle (+ 40 (* 2.4 (min d 100))) 182 5 'warm)
(if (>= (said) 1) (text 24 68 "10 m/s x 3,600 s/h = 36,000 m/h" 'small))
(if (>= (said) 2) (text 24 94 "36,000 m/h x 1 mi/1,609 m = 22.4 mi/h" 'small))
(if (>= (said) 3) (text 24 130 "about 22 miles per hour" 'body 'bold))
```

---

## Units check your work

Units do more than convert. They check your method. Keeping track of
them like this is called dimensional analysis.

Say you want a time, from a distance and a speed: 100 meters at 20
meters per second. Divide. Meters over meters per second leaves
seconds: 5 seconds.

Multiply instead, and you get 2,000 meters squared per second. That is
not a time. You know the method is wrong before you even look at the
number.

```figure
(still (text 160 36 "the units check the method" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 30 76 "time = distance / speed" 'small)
    (text 30 96 "100 m / (20 m/s) = 5 s" 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 30 140 "distance x speed:" 'small)
    (text 30 160 "100 m x 20 m/s = 2,000 m^2/s" 'small)
    (text 30 190 "not a time: wrong method" 'small 'bold)))
```

---

## The wrong factor

In 1983, an Air Canada airliner ran out of fuel high over Canada.

The plane measured its fuel in kilograms. But the fuel was worked out
with a factor for pounds, 1.77 pounds per liter, where 0.8 kilograms
per liter was needed.

So it took on only about half the fuel it needed. The pilots glided it
down to a former air base at Gimli, in Manitoba. Everyone survived.

A conversion factor with the wrong units is as bad as none. Write the
units down, and check that they cancel.

```figure
(define f (/ (mc-mod (seconds) 8) 8))
(still
  (text 160 36 "Air Canada Flight 143, 1983" 'centre 'small 'bold)
  (line 200 170 290 170 'ink 3)
  (text 280 188 "Gimli" 'right 'small))
(define px (+ 40 (* 200 f)))
(define py (+ 60 (* 104 f)))
(poly (list (- px 10) (- py 3) (+ px 10) (- py 1) (+ px 10) (+ py 2) (- px 10) (+ py 2)) 'ink)
(if (>= (said) 1)
  (begin
    (text 24 140 "used: 1.77 lb/L" 'small)
    (text 24 156 "needed: 0.8 kg/L" 'small)))
(if (>= (said) 2) (text 24 182 "about half the fuel" 'small 'bold))
(if (>= (said) 3) (text 160 212 "write the units; check they cancel" 'centre 'small))
```

```sources
(source "Canada, Board of Inquiry into Air Canada Flight 143, Final Report (1985)")
```

---

## In short

A conversion factor is a fraction equal to 1: two equal amounts, in
different units, one over the other.

Put the unit you want on top and the unit you have on the bottom, so
the old unit cancels.

Units multiply, divide and cancel like numbers. If they don't come out
right, neither does the answer. Next, you practice.

```figure
(still (math 160 56 "(2.54 cm)/(1 in) = 1" 22))
(if (>= (said) 1) (text 160 120 "want on top, have on the bottom" 'centre 'body))
(if (>= (said) 2) (text 160 160 "units cancel like numbers" 'centre 'body 'bold))
```
