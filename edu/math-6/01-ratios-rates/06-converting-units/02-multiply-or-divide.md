# Multiply or divide?

```lesson
(objective "Convert by multiplying or dividing by a unit rate, such as 12 inches per foot, and check that a smaller unit gives a greater number.")
(standards "6.RP.A.3d")
(minutes 25)
```

You can convert with one step: multiply or divide by a unit rate.

1 foot : 12 inches gives the unit rate **12 inches per foot**.

- Feet to inches: multiply. 5 feet × 12 inches per foot = 60 inches.
- Inches to feet: divide. 90 inches ÷ 12 inches per foot = 7.5 feet.

In a table, the units show it: feet times "inches per foot" leaves
inches.

| feet | × 12 inches per foot | = inches |
|---|---|---|
| 5 | 5 × 12 | 60 |

```check
(number
  (ask "How many inches are in 7 feet?")
  (answer 84) (from "7 * 12") (unit "inches")
  (wrong-if 19 "19 is 7 + 12. Each foot is 12 inches: multiply.")
  (hint "7 × 12 = ?"))
```

```sources
(source "NIST Handbook 44, Appendix C: General Tables of Units of Measurement, units of length (US customary)")
```

---

## Smaller unit, greater number

An inch is smaller than a foot, so a length takes more inches than feet.
A length in a smaller unit has a greater number. Use this to check:

- 5 feet = 60 inches: 60 is greater, inches are smaller. Good.
- If you get less than 1 inch for 5 feet, you divided when you should
  have multiplied.

```check
(choice
  (ask "Ty converts 3 meters to centimeters and gets 0.03. What is wrong?")
  (right "A centimeter is smaller than a meter, so the number should be greater: 300." (true "3 * 100 = 300"))
  (wrong "Nothing is wrong." (true "3 ÷ 100 = 0.03") "0.03 is 3 ÷ 100. Centimeters are smaller, so 3 meters is many centimeters: 3 × 100.")
  (wrong "It should be 103." "103 is 3 + 100. Each meter is 100 centimeters: multiply.")
  (hint "Is a centimeter smaller or bigger than a meter?"))
```

```sources
(source "NIST Handbook 44, Appendix C: General Tables of Units of Measurement, units of length (metric)")
```

---

## Dividing

To go to a bigger unit, divide by the unit rate. 3,500 milliliters ÷
1,000 milliliters per liter = 3.5 liters.

```check
(text
  (ask "Write 2,750 grams in kilograms, as a decimal.")
  (accept "2.75") (accept "2.750")
  (true "2750 ÷ 1000 = 2.75")
  (wrong-if "2750000" "That multiplies. A kilogram is bigger than a gram, so the number gets smaller: divide by 1,000.")
  (wrong-if "27.5" "27.5 is 2,750 ÷ 100. A kilogram is 1,000 grams.")
  (hint "1,000 grams per kilogram. Divide."))
```

```sources
(source "NIST Handbook 44, Appendix C: General Tables of Units of Measurement, units of mass (metric)")
```

---

## Worked example

```example
(example
  (problem "A rope is 15 feet long. How long is it in yards?")
  (step "The unit rate is 3 feet per yard.")
  (step "A yard is bigger than a foot, so the number gets smaller: divide.")
  (step "15 ÷ 3 = 5.")
  (answer "5 yards"))
```

Now one to finish: a trip of 4.5 hours, in minutes.

```check
(number
  (ask "How many minutes are 4.5 hours?")
  (answer 270) (from "4.5 * 60") (unit "minutes")
  (wrong-if 0.075 "0.075 is 4.5 ÷ 60. Minutes are smaller than hours, so the number gets greater: multiply.")
  (wrong-if 64.5 "64.5 is 60 + 4.5. Each hour is 60 minutes: 4.5 × 60.")
  (hint "4 hours is 240 minutes, and half an hour is 30."))
```

---

## Practice

```check
(number
  (ask "How many ounces are in 2.5 pounds?")
  (answer 40) (from "2.5 * 16") (unit "ounces")
  (wrong-if 18.5 "18.5 is 16 + 2.5. Each pound is 16 ounces: 2.5 × 16.")
  (hint "16 ounces per pound. 2 pounds is 32 ounces."))
```

```check
(number
  (ask "How many gallons are 28 quarts?")
  (answer 7) (from "28 ÷ 4") (unit "gallons")
  (wrong-if 112 "112 is 28 × 4. A gallon is bigger than a quart, so there are fewer gallons: divide.")
  (hint "4 quarts per gallon."))
```

So: to convert, multiply by the unit rate to go to a smaller unit and divide to go to a bigger one, and check that the smaller unit has the greater number.
