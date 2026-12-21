# Grams, kilograms, milliliters, liters

```lesson
(objective "Convert between grams and kilograms and between milliliters and liters both ways, such as 350 grams = 0.35 kilogram.")
(standards "5.MD.A.1")
(minutes 20)
```

You can change grams to kilograms, and milliliters to liters, the same way as lengths.

Grams and kilograms measure mass. 1 kilogram = 1,000 grams.

To go to the smaller unit, multiply by 1,000. 2.4 kilograms = $2.4 * 1000$ grams = 2,400 grams.

```check
(number
  (ask "A bag of rice has a mass of 1.5 kilograms. How many grams is that?")
  (answer 1500) (unit "g") (from "1.5 * 1000")
  (wrong-if 150 "That multiplies by 100. A kilogram is 1,000 grams.")
  (wrong-if 1001.5 "That adds 1,000. Each kilogram is 1,000 grams, so multiply.")
  (hint "1 kg = 1,000 g.")
  (hint "1.5 × 1,000 = ?"))
```

```sources
(source "NIST Handbook 44, Appendix C: General Tables of Units of Measurement, units of mass and of capacity (metric)")
```

---

## Grams to kilograms

To go to the bigger unit, divide by 1,000. Each digit moves 3 places to the right.

350 grams = $350 ÷ 1000$ kilogram = 0.35 kilogram.

```figure
(m5p4-table 60 40 100 '(("grams" "kilograms") ("1,000" "1") ("500" "0.5") ("350" "0.35") ("50" "0.05")))
(caption "Each row: the same mass")
```

```check
(text
  (ask "Write 750 grams in kilograms.")
  (accept "0.75") (accept ".75") (accept "0.750") (accept "0.75 kg") (accept "0.75 kilogram")
  (true "750 / 1000 = 0.75")
  (wrong-if "7.5" "That divides by 100. A kilogram is 1,000 grams: move the digits 3 places.")
  (wrong-if "750000" "That multiplies. Kilograms are bigger, so there are fewer of them: divide.")
  (hint "Bigger unit: divide by 1,000."))
```

---

## Liters and milliliters

Liters and milliliters measure liquid volume. 1 liter = 1,000 milliliters. They are written L and mL.

The rule is the same: multiply by 1,000 to get milliliters, divide by 1,000 to get liters.

```check
(number
  (ask "A bottle holds 2.25 liters. How many milliliters is that?")
  (answer 2250) (unit "mL") (from "2.25 * 1000")
  (wrong-if 225 "That multiplies by 100. A liter is 1,000 milliliters.")
  (hint "2.25 × 1,000 = ?"))
```

---

```check
(text
  (ask "A cup of tea is 250 mL. How many liters is that?")
  (accept "0.25") (accept ".25") (accept "0.250") (accept "0.25 L") (accept "0.25 liter")
  (true "250 / 1000 = 0.25")
  (wrong-if "2.5" "That divides by 100. Divide by 1,000: move the digits 3 places right.")
  (wrong-if "250000" "That multiplies. Liters are bigger than milliliters, so divide.")
  (hint "250 ÷ 1,000 = ?"))
```

---

## A worked example

```example
(example
  (problem "A dog has a mass of 8 kilograms 400 grams. Write it in kilograms.")
  (step "400 grams = 400 ÷ 1,000 kilogram = 0.4 kilogram.")
  (step "Add the whole kilograms: 8 + 0.4.")
  (step (text (ask "So the dog is how many kilograms?") (accept "8.4") (accept "8.40")
          (true "8 + 400 / 1000 = 8.4")
          (wrong-if "8.04" "400 grams is 0.4 kilogram, 4 tenths. 0.04 kilogram would be only 40 grams.")))
  (answer "8 kilograms 400 grams = 8.4 kilograms."))
```

---

## Practice

```check
(choice
  (ask "Which mass is the same as 60 grams?")
  (right "0.06 kilogram" (true "60 / 1000 = 0.06"))
  (wrong "0.6 kilogram" (false "60 / 1000 = 0.6") "0.6 kilogram is 600 grams. Divide 60 by 1,000: the 6 moves to the hundredths.")
  (wrong "6 kilograms" (false "60 / 1000 = 6") "6 kilograms is 6,000 grams, far more than 60 grams.")
  (wrong "60,000 kilograms" "That multiplies. Kilograms are bigger, so divide.")
  (hint "60 ÷ 1,000 = ?"))
```

```check
(number
  (ask "A jug holds 3.5 L of juice. How many milliliters?")
  (answer 3500) (unit "mL") (from "3.5 * 1000")
  (wrong-if 350 "A liter is 1,000 mL, not 100.")
  (hint "3.5 × 1,000 = ?"))
```

Grams and kilograms, and milliliters and liters, are 1,000 apart: multiply or divide by 1,000.

# Lecture

## The same family

Last time, you met the family of metric lengths. A kilometer is one
thousand meters.

Mass uses the same words. A kilogram is one thousand grams.

And for liquid volume, a liter is one thousand milliliters. Kilo means
a thousand of them. Milli means a thousandth of one.

```figure
(define (take l n) (if (or (= n 0) (not (pair? l))) '() (cons (car l) (take (cdr l) (- n 1)))))
(define rows '(("1 of these" "is") ("kilometer" "1,000 m") ("kilogram" "1,000 g") ("liter" "1,000 mL")))
(m5p4-table 40 40 120 (take rows (+ 2 (min 2 (said)))))
(if (>= (said) 2) (text 160 180 "kilo: 1,000    milli: 1/1,000" 'centre 'small 'bold))
```

---

## Kilograms to grams: multiply

A bag of rice has a mass of two point four kilograms. How many grams is
that?

Grams are the smaller unit. It takes more of them, so multiply.

Multiply by one thousand. Each digit moves three places to the left.

So two point four kilograms is two thousand four hundred grams.

```figure
(define k (if (>= (said) 3) 1 (if (= (said) 2) (clamp (/ (modulo (seconds) 4) 2) 0 1) 0)))
(text 160 36 "kg to g: multiply by 1,000" 'centre 'small 'bold)
(if (>= (said) 1) (text 160 70 "smaller unit: more of them" 'centre 'body))
(text (lerp 200 110 k) 130 "2" 'centre 'big 'bold)
(text (lerp 230 140 k) 130 "4" 'centre 'big 'bold)
(if (< k 1) (text 215 130 "." 'centre 'big 'bold))
(if (>= k 1)
  (begin
    (text 170 130 "0" 'centre 'big 'bold)
    (text 200 130 "0" 'centre 'big 'bold)))
(if (>= (said) 2) (text 160 165 "3 places to the left" 'centre 'small))
(text 160 200 (if (>= k 1) "2,400 g" "2.4 kg") 'centre 'body 'bold)
```

---

## Grams to kilograms: divide

Now go the other way. A bag of nuts is three hundred fifty grams. How
many kilograms is that?

Kilograms are the bigger unit. You need fewer of them, so divide.

Divide by one thousand. Each digit moves three places to the right.

So three hundred fifty grams is zero point three five kilogram. That is
less than one kilogram, which makes sense.

```figure
(define k (if (>= (said) 3) 1 (if (= (said) 2) (clamp (/ (modulo (seconds) 4) 2) 0 1) 0)))
(text 160 36 "g to kg: divide by 1,000" 'centre 'small 'bold)
(if (>= (said) 1) (text 160 70 "bigger unit: fewer of them" 'centre 'body))
(text (lerp 110 200 k) 130 "3" 'centre 'big 'bold)
(text (lerp 140 230 k) 130 "5" 'centre 'big 'bold)
(if (< k 1) (text (lerp 170 260 k) 130 "0" 'centre 'big 'bold))
(if (>= k 1)
  (begin
    (text 170 130 "0" 'centre 'big 'bold)
    (text 185 130 "." 'centre 'big 'bold)))
(if (>= (said) 2) (text 160 165 "3 places to the right" 'centre 'small))
(text 160 200 (if (>= k 1) "0.35 kg" "350 g") 'centre 'body 'bold)
```

---

## Liters and milliliters

Liquid volume works the same way. This jug holds one liter, which is
one thousand milliliters.

Fill it to the first mark. That is two hundred fifty milliliters, a
quarter of a liter.

As a decimal, that is zero point two five liter. It is two hundred
fifty divided by one thousand.

Five hundred milliliters is half a liter, zero point five. Seven
hundred fifty is zero point seven five.

```figure
(still
  (for-range 1 5
    (lambda (q) (line 180 (- 180 (* 35 q)) 190 (- 180 (* 35 q)) 'ink 1)))
  (text 200 44 "1,000 mL" 'left 'small)
  (text 120 44 "1 L" 'right 'small))
(define q (if (>= (said) 3) (+ 1 (modulo (floor (/ (seconds) 1.5)) 3)) (if (>= (said) 1) 1 0)))
(if (> q 0) (rect 132 (- 180 (* 35 q)) 56 (* 35 q) 'cool))
(path '(130 30 130 180 190 180 190 30) 'ink 2)
(if (>= (said) 1) (text 200 149 "250 mL" 'left 'small))
(if (>= (said) 2) (text 120 149 "0.25 L" 'right 'small))
(if (>= (said) 3)
  (begin
    (text 200 114 "500 mL" 'left 'small)
    (text 120 114 "0.5 L" 'right 'small)
    (text 200 79 "750 mL" 'left 'small)
    (text 120 79 "0.75 L" 'right 'small)))
(if (>= (said) 2) (text 160 210 "250 mL = 0.25 L" 'centre 'body 'bold))
```

---

## Count the zeros

The most common slip is to use the wrong number of zeros.

Say someone divides seven hundred fifty grams by one hundred. They get
seven point five kilograms.

But that is seven thousand five hundred grams, ten times too much. A
kilogram is one thousand grams, so divide by one thousand.

Seven hundred fifty grams is zero point seven five kilogram. It is less
than one kilogram, as it should be.

```figure
(still (text 160 40 "750 g in kilograms?" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 84 "750 ÷ 100 = 7.5 kg" 'centre 'body))
(if (>= (said) 2)
  (begin
    (line 90 79 230 79 'bad 2)
    (text 160 112 "7.5 kg is 7,500 g: too much" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (text 160 160 "750 ÷ 1,000 = 0.75 kg" 'centre 'body 'bold)
    (text 160 190 "less than 1 kg: good" 'centre 'small)))
```

---

## Two units at once

Sometimes a mass is given in two units. A cat has a mass of three
kilograms and two hundred fifty grams.

Change the grams to kilograms. Two hundred fifty grams is zero point
two five kilogram.

Add the whole kilograms. Three plus zero point two five is three point
two five kilograms.

Or change it all to grams. Three thousand plus two hundred fifty is
three thousand two hundred fifty grams.

```figure
(still (text 160 40 "3 kg 250 g" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 86 "250 g = 0.25 kg" 'centre 'body))
(if (>= (said) 2) (text 160 120 "3 + 0.25 = 3.25 kg" 'centre 'body 'bold))
(if (>= (said) 3)
  (begin
    (text 160 168 "or in grams:" 'centre 'small)
    (text 160 196 "3,000 + 250 = 3,250 g" 'centre 'body 'bold)))
```

---

## One example, slowly

A jug holds one point five liters of lemonade. Each glass holds two
hundred fifty milliliters. How many glasses can you fill?

The units do not match. So first change the liters to milliliters.

Milliliters are smaller, so multiply by one thousand. One point five
liters is one thousand five hundred milliliters.

Now divide by the size of a glass. One thousand five hundred divided by
two hundred fifty is six.

Check: four glasses make one liter. So one and a half liters fill six
glasses.

```figure
(still (text 160 36 "1.5 L, glasses of 250 mL" 'centre 'body))
(if (>= (said) 1) (text 160 60 "change L to mL first" 'centre 'small))
(if (>= (said) 2) (text 160 90 "1.5 x 1,000 = 1,500 mL" 'centre 'body))
(if (>= (said) 3)
  (begin
    (text 160 118 "1,500 ÷ 250 = 6 glasses" 'centre 'body 'bold)
    (for-range 0 6
      (lambda (i)
        (rect (+ 52 (* 40 i)) 146 24 32 'cool)
        (frame (+ 52 (* 40 i)) 140 24 38 'ink 1.5)))))
(if (>= (said) 4) (text 160 210 "4 glasses a liter: 6 for 1.5 L" 'centre 'small 'bold))
```

---

## On a label

Look at food packages at home. A box of cereal often shows its mass in
grams.

Drinks show liters or milliliters. A two-liter bottle holds two
thousand milliliters.

Now you can switch between the units whenever you need to.

```figure
(still
  (frame 50 50 80 110 'ink 2)
  (text 90 100 "cereal" 'centre 'small)
  (path '(220 160 220 80 232 66 232 46 248 46 248 66 260 80 260 160 220 160) 'ink 2))
(text 90 140 "500 g" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 240 120 "2 L" 'centre 'small 'bold)
    (text 240 190 "2 L = 2,000 mL" 'centre 'small)))
(if (>= (said) 2) (text 90 190 "500 g = 0.5 kg" 'centre 'small))
```

---

## In short

Grams and kilograms are one thousand apart. So are milliliters and
liters.

To change to the smaller unit, multiply by one thousand. To change to
the bigger unit, divide by one thousand.

Then ask if the answer makes sense. Next, you will try some yourself.

```figure
(still (m5p4-table 40 30 120 '(("1 of these" "is") ("kilogram" "1,000 g") ("liter" "1,000 mL"))))
(if (>= (said) 1)
  (begin
    (text 160 140 "to smaller: multiply" 'centre 'body)
    (text 160 164 "to bigger: divide" 'centre 'body)
    (text 160 184 "always by 1,000" 'centre 'small)))
(if (>= (said) 2) (text 160 204 "does it make sense?" 'centre 'body 'bold))
```
