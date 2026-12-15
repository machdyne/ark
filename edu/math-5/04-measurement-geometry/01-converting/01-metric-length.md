# Metric lengths

```lesson
(objective "Convert among kilometers, meters, centimeters and millimeters both ways by multiplying or dividing by a power of ten, such as 5 centimeters = 0.05 meter.")
(standards "5.MD.A.1")
(minutes 25)
(keywords "millimeter")
```

You can change a metric length to a bigger or smaller unit with powers of ten.

A centimeter is cut into 10 equal parts. Each part is a **millimeter**. A millimeter is about the thickness of a coin. Its short form is mm.

1 centimeter = 10 millimeters.

```figure
(number-line 30 290 110 0 10 1 1)
(rect (nl-x 0) 80 (- (nl-x 10) (nl-x 0)) 14 'grey)
(frame (nl-x 0) 80 (- (nl-x 10) (nl-x 0)) 14 'ink 1)
(label 160 60 "1 centimeter = 10 millimeters" 'body)
(caption "1 cm, with a mark every millimeter")
```

```check
(number
  (ask "How many millimeters are in 4 centimeters?")
  (answer 40) (unit "mm") (from "4 * 10")
  (wrong-if 14 "That adds 4 + 10. Each of the 4 centimeters is 10 mm, so multiply: 4 × 10.")
  (wrong-if 400 "That uses 100 mm in a centimeter. A centimeter is 10 mm.")
  (hint "1 cm = 10 mm.")
  (hint "4 × 10 = ?"))
```

```sources
(source "NIST Handbook 44, Appendix C: General Tables of Units of Measurement, units of length (metric)")
(source "BIPM, The International System of Units (SI), 9th edition (2019): the prefix milli means one thousandth")
```

---

## The metric lengths

Each metric length is a meter times a power of ten, or a meter divided by a power of ten.

```figure
(m5p4-table 25 30 135 '(("1 of these" "is") ("kilometer" "1,000 meters") ("meter" "100 centimeters") ("meter" "1,000 millimeters") ("centimeter" "10 millimeters")))
(caption "Metric lengths")
```

So 1 meter = $10^2$ centimeters, and 1 meter = $10^3$ millimeters.

```check
(number
  (ask "How many millimeters are in 1 kilometer?")
  (answer 1000000) (unit "mm") (from "1000 * 1000")
  (wrong-if 1000 "1,000 is the meters in a kilometer. Each of those meters is 1,000 mm more.")
  (hint "1 km = 1,000 m, and 1 m = 1,000 mm.")
  (hint "1,000 × 1,000 = ?"))
```

---

## Big unit to small unit: multiply

To change to a smaller unit, multiply. The same length takes more of the small unit.

2.5 meters = $2.5 * 100$ centimeters = 250 centimeters.

Multiplying by 100 moves each digit 2 places to the left.

```check
(number
  (ask "A trail is 4.2 kilometers long. How many meters is that?")
  (answer 4200) (unit "m") (from "4.2 * 1000")
  (wrong-if 420 "That multiplies by 100. A kilometer is 1,000 meters, so move the digits 3 places.")
  (wrong-if 0.0042 "That divides. Meters are smaller than kilometers, so there are more of them: multiply.")
  (hint "1 km = 1,000 m.")
  (hint "4.2 × 1,000 = ?"))
```

---

## Small unit to big unit: divide

To change to a bigger unit, divide. The same length takes fewer of the big unit.

5 centimeters = $5 ÷ 100$ meter = 0.05 meter.

Dividing by 100 moves each digit 2 places to the right.

```check
(text
  (ask "Write 7 centimeters in meters.")
  (accept "0.07") (accept ".07") (accept "0.070") (accept "0.07 m") (accept "0.07 meter") (accept "0.07 meters")
  (true "7 / 100 = 0.07")
  (wrong-if "700" "700 is the answer for 7 meters in centimeters. Here you go to a bigger unit, so divide by 100.")
  (wrong-if "0.7" "That divides by 10. A meter is 100 centimeters, so move the digits 2 places.")
  (hint "Meters are bigger, so divide.")
  (hint "7 ÷ 100 = ?"))
```

---

## A worked example

```example
(example
  (problem "A pencil is 175 millimeters long. How long is it in centimeters? In meters?")
  (step "Centimeters are bigger than millimeters, so divide. 1 cm = 10 mm.")
  (step "175 ÷ 10 = 17.5. The pencil is 17.5 centimeters.")
  (step (text (ask "Now meters: 1 m = 1,000 mm. What is 175 ÷ 1,000?")
          (accept "0.175") (accept ".175") (true "175 / 1000 = 0.175")
          (wrong-if "1.75" "That divides by 100. A meter is 1,000 mm: move the digits 3 places.")))
  (answer "175 mm = 17.5 cm = 0.175 m."))
```

---

## Practice

```check
(number
  (ask "A desk is 1.25 meters wide. How many centimeters is that?")
  (answer 125) (unit "cm") (from "1.25 * 100")
  (wrong-if 12.5 "That multiplies by 10. A meter is 100 centimeters.")
  (hint "1.25 × 100 = ?"))
```

```check
(choice
  (ask "Which length is the same as 350 millimeters?")
  (right "0.35 meter" (true "350 / 1000 = 0.35"))
  (wrong "3.5 meters" (false "350 / 1000 = 3.5") "That divides by 100. A meter is 1,000 millimeters, so divide by 1,000.")
  (wrong "35 meters" (false "350 / 1000 = 35") "That divides by 10, the rule for centimeters. A meter is 1,000 mm.")
  (wrong "350,000 meters" "That multiplies. A meter is bigger than a millimeter, so divide.")
  (hint "Millimeters to meters: divide by 1,000."))
```

---

```check
(number
  (ask "A race is 800 meters. How many kilometers is that?")
  (answer 0.8) (unit "km") (from "800 / 1000")
  (wrong-if 8 "That divides by 100. A kilometer is 1,000 meters.")
  (wrong-if 800000 "That multiplies. Kilometers are bigger, so divide.")
  (hint "800 ÷ 1,000 = ?"))
```

To go to a smaller metric unit, multiply by a power of ten; to a bigger one, divide.

# Lecture

## One pencil, three numbers

Here is a pencil. How long is it?

You could say one hundred seventy-five millimeters. Or you could say
seventeen and a half centimeters.

Or you could say zero point one seven five meters. All three are the
same length. Only the unit changes, so the number changes.

```figure
(still
  (rect 40 60 215 18 'grey)
  (frame 40 60 215 18 'ink 1.5)
  (poly '(255 60 285 69 255 78) 'paper)
  (path '(255 60 285 69 255 78) 'ink 1.5)
  (ruler 40 90 18 14 2))
(if (>= (said) 1)
  (begin
    (text 160 150 "175 mm" 'centre 'body)
    (text 160 174 "17.5 cm" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (text 160 198 "0.175 m" 'centre 'body)
    (text 160 226 "the same length" 'centre 'small 'bold)))
```

---

## The millimeter

Look closely at one centimeter on a ruler. It is cut into ten equal
parts.

Each part is a millimeter. We write it with two letters, m and m.

A millimeter is about as thick as a coin. So one centimeter is ten
millimeters.

```figure
(number-line 30 290 110 0 10 1 1)
(rect (nl-x 0) 80 (- (nl-x 10) (nl-x 0)) 14 'grey)
(frame (nl-x 0) 80 (- (nl-x 10) (nl-x 0)) 14 'ink 1)
(text 160 64 "1 centimeter" 'centre 'body)
(if (>= (said) 1) (text 160 150 "each part: 1 millimeter (mm)" 'centre 'body))
(if (>= (said) 2) (text 160 190 "1 cm = 10 mm" 'centre 'big 'bold))
```

---

## A family of lengths

The metric lengths are a family. The meter is in the middle.

A kilometer is one thousand meters. That is a walk of ten minutes or
more.

A meter is one hundred centimeters. It is also one thousand
millimeters.

And a centimeter is ten millimeters.

```figure
(define (take l n) (if (or (= n 0) (not (pair? l))) '() (cons (car l) (take (cdr l) (- n 1)))))
(define rows '(("1 of these" "is") ("kilometer" "1,000 meters") ("meter" "100 centimeters") ("meter" "1,000 millimeters") ("centimeter" "10 millimeters")))
(m5p4-table 25 40 135 (take rows (list-ref '(1 2 4 5) (min 3 (said)))))
(caption "Metric lengths")
```

---

## Powers of ten

Every step in the family is ten, one hundred, or one thousand.

One hundred is ten times ten. We write it as $10^2$.

```say
(say "One hundred is ten times ten. We write it as ten squared.")
```

One thousand is ten times ten times ten. We write it as $10^3$.

```say
(say "One thousand is ten times ten times ten. We write it as ten cubed.")
```

That is why metric is easy. You never need to multiply by twelve, as
you do with inches and feet.

```figure
(still (text 160 50 "10, 100, 1,000" 'centre 'big 'bold))
(if (>= (said) 1) (math 160 100 "100 = 10 * 10 = 10^2" 18))
(if (>= (said) 2) (math 160 145 "1000 = 10 * 10 * 10 = 10^3" 18))
(if (>= (said) 3) (text 160 200 "no 12s, no 3s: just tens" 'centre 'body))
```

---

## To a smaller unit: multiply

To change to a smaller unit, multiply.

Why? Small units are short. It takes more of them to cover the same
length. So the number gets bigger.

Two and a half meters is two and a half times one hundred centimeters.
That is two hundred fifty centimeters.

Watch the digits. Times one hundred moves each digit two places to the
left.

```figure
(define k (if (>= (said) 3) (clamp (/ (modulo (seconds) 4) 2) 0 1) (if (>= (said) 2) 1 0)))
(text 160 26 "big unit to small unit: multiply" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (frac-bar-at 40 40 220 18 3 0 'cool)
    (frac-bar-at 40 64 220 18 15 0 'cool)
    (text 268 54 "few" 'small)
    (text 268 78 "many" 'small)))
(if (>= (said) 2)
  (begin
    (text 60 120 "hundreds" 'centre 'tiny)
    (text 115 120 "tens" 'centre 'tiny)
    (text 170 120 "ones" 'centre 'tiny)
    (text 240 120 "tenths" 'centre 'tiny)
    (text 200 170 "." 'centre 'big 'bold)
    (text (lerp 170 60 k) 170 "2" 'centre 'big 'bold)
    (text (lerp 240 115 k) 170 "5" 'centre 'big 'bold)
    (if (>= k 1) (text 170 170 "0" 'centre 'big 'bold))
    (text 160 212 (if (>= k 1) "250 cm" "2.5 m") 'centre 'body)))
```

---

## To a bigger unit: divide

To change to a bigger unit, divide.

Big units are long. Fewer of them cover the same length. So the number
gets smaller.

Five centimeters is five divided by one hundred meters. That is five
hundredths of a meter.

Dividing by one hundred moves each digit two places to the right.

```figure
(define k (if (>= (said) 3) (clamp (/ (modulo (seconds) 4) 2) 0 1) (if (>= (said) 2) 1 0)))
(text 160 26 "small unit to big unit: divide" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (frac-bar-at 40 40 220 18 15 0 'cool)
    (frac-bar-at 40 64 220 18 3 0 'cool)
    (text 268 54 "many" 'small)
    (text 268 78 "few" 'small)))
(if (>= (said) 2)
  (begin
    (text 130 120 "ones" 'centre 'tiny)
    (text 195 120 "tenths" 'centre 'tiny)
    (text 255 120 "hundredths" 'centre 'tiny)
    (text 160 170 "." 'centre 'big 'bold)
    (text (lerp 130 255 k) 170 "5" 'centre 'big 'bold)
    (if (>= k 1)
      (begin
        (text 130 170 "0" 'centre 'big 'bold)
        (text 195 170 "0" 'centre 'big 'bold)))
    (text 160 212 (if (>= k 1) "0.05 m" "5 cm") 'centre 'body)))
```

---

## Ask first

Before you work, ask one question. Is the new unit bigger or smaller?

A smaller unit means a bigger number. A bigger unit means a smaller
number.

Then count the zeros. A kilometer is one thousand meters. So four point
two kilometers is four thousand two hundred meters, not four hundred
twenty.

```figure
(still (text 160 40 "bigger or smaller unit?" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 84 "smaller unit: bigger number" 'centre 'body)
    (text 160 108 "bigger unit: smaller number" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (text 160 156 "4.2 km = 4,200 m" 'centre 'body 'bold)
    (text 160 182 "not 420 m" 'centre 'small)
    (line 125 178 195 178 'bad 2)))
```

---

## Slowly: the pencil again

Back to the pencil. It is one hundred seventy-five millimeters. How
many centimeters is that?

Centimeters are bigger, so divide. A centimeter is ten millimeters. One
hundred seventy-five divided by ten is seventeen point five.

Now meters. A meter is one thousand millimeters. Divide by one thousand
to get zero point one seven five.

Check it. A pencil is shorter than a meter. So a number less than one
makes sense.

```figure
(still
  (rect 40 30 215 14 'grey)
  (frame 40 30 215 14 'ink 1.5)
  (poly '(255 30 285 37 255 44) 'paper)
  (path '(255 30 285 37 255 44) 'ink 1.5))
(text 30 80 "175 mm" 'body 'bold)
(if (>= (said) 1) (text 30 110 "cm: 175 / 10 = 17.5 cm" 'body))
(if (>= (said) 2) (text 30 140 "m: 175 / 1,000 = 0.175 m" 'body))
(if (>= (said) 3) (text 30 180 "less than 1 meter: good" 'body 'bold))
```

---

## In short

The metric lengths are a family linked by ten, one hundred, and one
thousand.

To change to a smaller unit, multiply. To change to a bigger unit,
divide.

Count the zeros, and move the digits that many places. Next, you will
try some yourself.

```figure
(still (m5p4-table 25 20 135 '(("1 of these" "is") ("kilometer" "1,000 m") ("meter" "100 cm") ("centimeter" "10 mm"))))
(if (>= (said) 1)
  (begin
    (text 160 140 "to smaller: multiply" 'centre 'body)
    (text 160 164 "to bigger: divide" 'centre 'body)))
(if (>= (said) 2) (text 160 204 "count the zeros" 'centre 'body 'bold))
```

```sources
(source "NIST Handbook 44, Appendix C: General Tables of Units of Measurement, units of length")
```
