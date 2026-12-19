# Temperature

```lesson
(objective "Read temperatures in Celsius and Fahrenheit and convert between them.")
(minutes 25)
(keywords "degree (of temperature)" "Celsius" "Fahrenheit")
```

You can change a temperature from Celsius to Fahrenheit and back, and know about how warm it is in either.

Temperature is measured in **degrees**, written with a small circle: 20°. There are two kinds of degree in daily use:

- **Celsius** (°C), used in most countries: water freezes at 0°C and boils at 100°C.
- **Fahrenheit** (°F), used in the US: water freezes at 32°F and boils at 212°F.

(Boiling points are at sea level; water boils a little cooler high up.)

```sources
(source "NIST Special Publication 811, Guide for the Use of the International System of Units (2008), Appendix B.8")
```

```check
(choice
  (ask "A weather report says it is 0° outside, and water in puddles is freezing. Is it in Celsius or Fahrenheit?")
  (right "Celsius")
  (wrong "Fahrenheit"
    "In Fahrenheit, water freezes at 32°F. 0°F is much colder than freezing.")
  (hint "Where does water freeze in each?"))
```

---

## Side by side

From freezing to boiling is 100 degrees Celsius but 180 degrees Fahrenheit. So 1 degree C is 1.8 degrees F. Move the slider to see the same temperature in both.

```figure
(define c (slider 'c -20 100 20 "°C" 5))
(nu2-gauge 20 70 280 -20 100 20 5 c)
(text 160 26 (string-append (fmt c 0) " °C") 'centre 'body 'bold)
(nu2-gauge 20 170 280 -4 212 36 9 (+ 32 (* 1.8 c)))
(text 160 126 (string-append (fmt (+ 32 (* 1.8 c)) 0) " °F") 'centre 'body 'bold)
(caption "°F = 1.8 * °C + 32")
```

```check
(number
  (ask "Set the slider to 30 °C. What is it in °F?")
  (answer 86) (unit "°F") (from "1.8 * 30 + 32")
  (wrong-if 62 "That only adds 32. First multiply by 1.8, then add 32.")
  (hint "Multiply by 1.8, then add 32."))
```

---

## Celsius to Fahrenheit

$$ F = 1.8 * C + 32 $$

Multiply by 1.8 (which is 9/5), then add 32. A quick estimate: double it and add 30. For 20°C: 40 + 30 = 70, close to the true 68°F.

```check
(number
  (ask "An oven is set to 180°C. What is that in °F?")
  (answer 356) (unit "°F") (from "1.8 * 180 + 32")
  (wrong-if 212 "That only adds 32. Multiply by 1.8 first: 1.8 * 180 = 324, then add 32.")
  (wrong-if 381.6 "Add 32 after multiplying, not before: 1.8 * 180 + 32.")
  (hint "1.8 * 180 first.")
  (hint "Then add 32."))
```

---

## Fahrenheit to Celsius

Go back the other way: take away 32, then divide by 1.8.

$$ C = (F - 32) / 1.8 $$

```example
(example
  (problem "It is 77°F. What is that in °C?")
  (step "Take away 32: 77 - 32 = 45.")
  (step "Divide by 1.8: 45 ÷ 1.8 = 25.")
  (answer "77°F is 25°C."))
```

```check
(number
  (ask "Now you: a fridge is set to 41°F. What is that in °C?")
  (answer 5) (unit "°C") (from "(41 - 32) / 1.8")
  (wrong-if 22.8 "Take away 32 before dividing: 41 - 32 = 9, then 9 / 1.8 = 5.")
  (wrong-if 9 "That is the first step. Now divide by 1.8.")
  (hint "Take away 32 first."))
```

---

## Below zero

Temperatures can be negative numbers. -10°C is 10 degrees below freezing. In Fahrenheit that is 1.8 * (-10) + 32 = 14°F: still above 0°F.

```check
(number
  (ask "What is -5°C in °F?")
  (answer 23) (unit "°F") (from "1.8 * (-5) + 32")
  (wrong-if 41 "1.8 * (-5) is -9, not 9. Then -9 + 32 = 23.")
  (hint "1.8 * (-5) = -9.")
  (hint "Then add 32."))
```

---

## Practice

```check
(choice
  (ask "A friend abroad says it is 35° today. They use Celsius. What is the weather like?")
  (right "Hot: about 95°F" (true "1.8 * 35 + 32 = 95"))
  (wrong "Cold: just above freezing"
    "That would be true for 35°F. In Celsius, 35° is 1.8 * 35 + 32 = 95°F: a hot day.")
  (wrong "Mild: about 60°F"
    "Double and add 30 gives about 100°F. 35°C is hot, not mild.")
  (hint "Estimate: double it and add 30."))
```

```check
(number
  (ask "A bath is at 100°F. What is that in °C, to the nearest whole degree?")
  (answer 38) (within 0.5) (unit "°C") (from "(100 - 32) / 1.8")
  (wrong-if 56 "That divides by 1.8 but leaves out taking away 32. Take away 32 first: 68 / 1.8.")
  (hint "Take away 32, then divide by 1.8."))
```

To change °C to °F, multiply by 1.8 and add 32; to change °F to °C, take away 32 and divide by 1.8.

# Lecture

## Two scales

Temperature is measured in degrees. Two kinds are in daily use:
Celsius, in most countries, and Fahrenheit, in the United States.

On the Celsius scale, water freezes at 0 and boils at 100. On the
Fahrenheit scale, water freezes at 32 and boils at 212.

The boiling points are for sea level. High up a mountain, water boils
a little cooler.

```figure
(still
  (text 160 40 "Celsius" 'centre 'small 'bold)
  (nu2-gauge 40 70 220 0 100 20 10 #f)
  (nu2-gauge 40 160 220 32 212 36 9 #f)
  (text 160 210 "Fahrenheit" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (line 40 104 40 156 'warm 2)
    (line 260 104 260 156 'warm 2)
    (text 50 134 "freezing" 'left 'small)
    (text 250 134 "boiling" 'right 'small)))
(if (>= (said) 2) (text 250 150 "at sea level" 'right 'small))
```

---

## Why 1.8, and why 32

From freezing to boiling is 100 degrees on the Celsius scale. On the
Fahrenheit scale it is 212 take away 32: 180 degrees.

So a Fahrenheit degree is smaller. Each Celsius degree is 180 divided
by 100: 1.8 Fahrenheit degrees.

There is a second difference. The scales do not start at the same
place: 0 on the Celsius scale is already 32 on the Fahrenheit one. So
a change takes two steps, a stretch and a shift.

```figure
(still
  (text 160 40 "Celsius" 'centre 'small 'bold)
  (nu2-gauge 40 70 220 0 100 20 10 #f)
  (nu2-gauge 40 160 220 32 212 36 9 #f)
  (text 160 210 "Fahrenheit" 'centre 'small 'bold)
  (line 40 104 40 156 'warm 1.5)
  (line 260 104 260 156 'warm 1.5))
(if (= (said) 0)
  (begin
    (text 150 122 "100 Celsius degrees" 'centre 'small)
    (text 150 146 "180 Fahrenheit degrees" 'centre 'small)))
(if (>= (said) 1) (text 150 122 "1 degree C = 1.8 degrees F" 'centre 'small 'bold))
(if (>= (said) 2) (text 150 146 "and 0 °C is 32 °F" 'centre 'small))
```

---

## Celsius to Fahrenheit

So to change Celsius to Fahrenheit, multiply by 1.8, then add 32:
$F = 1.8 * C + 32$.

```say
(say "So to change Celsius to Fahrenheit, multiply by 1.8, then add 32: F equals 1.8 times C, plus 32.")
```

Take 20 degrees Celsius, a mild spring day. Twenty times 1.8 is 36.
Add 32, and you get 68 degrees Fahrenheit.

The order matters: multiply first, then add. Adding 32 first gives 52,
and 52 times 1.8 is 93.6: far too hot for a mild day.

```figure
(still (math 160 50 "F = 1.8 * C + 32" 24))
(if (>= (said) 1)
  (begin
    (text 160 100 "20 °C" 'centre 'body)
    (text 160 125 "x 1.8 = 36" 'centre 'body)
    (text 160 150 "+ 32 = 68 °F" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 195 "not (20 + 32) x 1.8 = 93.6" 'centre 'small))
```

---

## A quick estimate

For the weather, there is a quick estimate: double it and add 30.

For 20 degrees, double is 40, and adding 30 gives 70. The true answer
is 68. For 30 degrees, 60 and 30 make 90; the true answer is 86. Close
enough to decide on a coat.

The estimate drifts as the numbers grow. An oven at 200 degrees
Celsius estimates to 430, but it is really 392. For cooking, use the
full formula.

```figure
(still
  (text 160 36 "double it, add 30" 'centre 'body 'bold)
  (text 70 70 "°C" 'centre 'small 'bold)
  (text 160 70 "estimate" 'centre 'small 'bold)
  (text 250 70 "exact °F" 'centre 'small 'bold)
  (line 40 78 280 78 'ink 1))
(if (>= (said) 1)
  (begin
    (text 70 100 "20" 'centre 'small)
    (text 160 100 "70" 'centre 'small)
    (text 250 100 "68" 'centre 'small)
    (text 70 124 "30" 'centre 'small)
    (text 160 124 "90" 'centre 'small)
    (text 250 124 "86" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 70 160 "200" 'centre 'small)
    (text 160 160 "430" 'centre 'small)
    (text 250 160 "392" 'centre 'small 'bold)
    (text 160 195 "far off: use the formula" 'centre 'small)))
```

---

## Fahrenheit to Celsius

To go back, undo the steps in reverse order. Take away 32 first, then
divide by 1.8: $C = (F - 32) / 1.8$.

```say
(say "To go back, undo the steps in reverse order. Take away 32 first, then divide by 1.8: C equals F minus 32, divided by 1.8.")
```

Say a friend abroad reports 86 degrees Fahrenheit. Take away 32, and
you have 54. Divide by 1.8, and you have 30 degrees Celsius: a hot
day.

```figure
(still (math 160 50 "C = (F - 32) / 1.8" 24))
(if (>= (said) 1)
  (begin
    (text 160 100 "86 °F" 'centre 'body)
    (text 160 125 "- 32 = 54" 'centre 'body)
    (text 160 150 "/ 1.8 = 30 °C" 'centre 'body 'bold)))
```

---

## Undo in reverse

Why take away 32 first? Going forward, you multiplied, then added.
Undoing is like taking off shoes and socks: what went on last comes
off first.

Get the order wrong with 86, and dividing first gives about 47.8.
Taking away 32 then leaves about 15.8: a hot day turned cool.

A quick check catches it. Double 16 and add 30: that is 62, nowhere
near 86.

```figure
(still
  (text 90 40 "forward" 'centre 'small 'bold)
  (text 230 40 "back" 'centre 'small 'bold)
  (text 90 70 "x 1.8" 'centre 'body)
  (arrow 90 80 90 98 'ink 1)
  (text 90 116 "+ 32" 'centre 'body)
  (text 230 70 "- 32" 'centre 'body)
  (arrow 230 80 230 98 'ink 1)
  (text 230 116 "/ 1.8" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 158 "wrong: 86 / 1.8 - 32 = about 15.8" 'centre 'small)
    (line 52 154 268 154 'bad 1.5)))
(if (>= (said) 2) (text 160 190 "check: 16 x 2 + 30 = 62, not 86" 'centre 'small 'bold))
```

---

## Below zero

Temperatures can go below zero. Minus 10 degrees Celsius is 10
degrees below freezing.

In Fahrenheit: 1.8 times minus 10 is minus 18. Add 32, and you get 14
degrees Fahrenheit: cold, but still above zero on that scale.

Zero Fahrenheit is much colder: about minus 18 Celsius. And at minus
40 the two scales meet. Minus 40 is the same in both.

```figure
(still
  (text 160 40 "Celsius" 'centre 'small 'bold)
  (nu2-gauge 40 70 220 -40 40 20 10 #f)
  (nu2-gauge 40 160 220 -40 104 36 9 #f)
  (text 160 210 "Fahrenheit" 'centre 'small 'bold))
(arrow 122.5 46 122.5 67 'warm 2)
(if (>= (said) 1)
  (begin
    (line 122.5 104 122.5 156 'warm 2)
    (text 132 128 "-10 °C = 14 °F" 'left 'small 'bold)))
(if (>= (said) 2)
  (begin
    (line 40 104 40 156 'warm 2)
    (text 50 150 "-40 in both" 'left 'small)))
```

---

## An example, slowly

A recipe from abroad says to bake at 350 degrees Fahrenheit. Your oven
is marked in Celsius.

Take away 32 first: 350 take away 32 is 318.

Then divide by 1.8: 318 divided by 1.8 is about 176.7. If the dial
goes in steps of 10, set it to 180.

Check by going forward: 176.7 times 1.8 is about 318, and adding 32
gives back 350.

```figure
(still (text 160 40 "350 °F in °C?" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 80 "350 - 32 = 318" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 110 "318 / 1.8 = about 176.7 °C" 'centre 'body 'bold)
    (text 160 135 "set the dial to 180" 'centre 'small)))
(if (>= (said) 3) (text 160 180 "check: 176.7 x 1.8 + 32 = 350" 'centre 'small))
```

---

## In short

Celsius to Fahrenheit: multiply by 1.8, then add 32. Fahrenheit to
Celsius: take away 32, then divide by 1.8.

Undo the steps in reverse order, and check with the rough estimate:
double and add 30.

Next, the practice: you will change some temperatures yourself.

```figure
(still
  (text 160 70 "°C to °F: x 1.8, then + 32" 'centre 'body 'bold)
  (text 160 100 "°F to °C: - 32, then / 1.8" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 145 "undo in reverse order" 'centre 'small)
    (text 160 167 "check: double and add 30" 'centre 'small)))
```
