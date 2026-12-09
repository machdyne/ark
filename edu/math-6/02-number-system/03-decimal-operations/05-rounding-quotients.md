# When the digits keep going

```lesson
(objective "Divide to a stated place and round the quotient when the digits keep going, such as 10 ÷ 3 to the nearest hundredth, 3.33.")
(standards "6.NS.B.3" "6.NS.B.2")
(minutes 25)
```

Some quotients never end: the digits keep going. Then you divide to the place you need and round.

$10 ÷ 3$: $10 ÷ 3 = 3$, with 1 left. Write zeros and divide on. Each time, 10 ÷ 3 is 3 with 1 left. So the next digit is 3 again, and again: 10 ÷ 3 = 3.333...

```figure
(m6p2-ldiv 140 24 "3" "10.000" "3.333" 5 '(("9" 1 #t) ("1 0" 3 #f) ("9" 3 #t) ("10" 4 #f) ("9" 4 #t) ("10" 5 #f) ("9" 5 #t) ("1" 5 #f)))
(caption "1 is left every time: the 3s keep going")
```

```check
(choice
  (ask "Why do the digits of 10 ÷ 3 keep going?")
  (right "Each step leaves 1, so the next step is 10 ÷ 3 again")
  (wrong "Because 10 ÷ 3 has a remainder, and every division with a remainder keeps going"
    "7 ÷ 4 also has a remainder, but 7 ÷ 4 = 1.75 ends. The digits go on only when the steps repeat without ever leaving 0.")
  (wrong "You made a mistake: every division ends"
    "Not every division ends. Here 1 is left at every step, so the step 10 ÷ 3 repeats forever.")
  (hint "Look at what is left after each step."))
```

---

## Round to the place asked

To round to the nearest hundredth, divide to the thousandths: one place past the place you want. Then round.

10 ÷ 3 = 3.333... The thousandths digit is 3, less than 5, so round down: 3.33.

```check
(text
  (ask "Find 2 ÷ 3 to the nearest hundredth.")
  (accept "0.67") (accept ".67")
  (true "0.665 < 2 ÷ 3") (true "2 ÷ 3 < 0.675")
  (wrong-if "0.66" "2 ÷ 3 = 0.666... The thousandths digit is 6, which is 5 or more, so round up: 0.67.")
  (wrong-if "1.5" "That is 3 ÷ 2. The dividend is 2: 2 ÷ 3 is less than 1.")
  (hint "2 ÷ 3 = 0.666..."))
```

---

## Rounding to tenths

$7 ÷ 9$: write 7.00. $70 ÷ 9 = 7$, 7 left. $70 ÷ 9 = 7$ again. So 7 ÷ 9 = 0.777...

To the nearest tenth, look at the hundredths digit: 7. Round up: 0.8.

```check
(text
  (ask "Find 5 ÷ 6 to the nearest tenth.")
  (accept "0.8") (accept ".8")
  (true "0.75 < 5 ÷ 6") (true "5 ÷ 6 < 0.85")
  (wrong-if "0.83" "That is to the nearest hundredth. The question asks for tenths: 0.8.")
  (wrong-if "0.9" "5 ÷ 6 = 0.833... The hundredths digit is 3, so round down: 0.8.")
  (hint "5 ÷ 6 = 0.83..."))
```

---

## Worked example

```example
(example
  (problem "Find 25.4 ÷ 7 to the nearest tenth.")
  (step "25 ÷ 7 = 3, 4 left. Bring down 4: 44 ÷ 7 = 6, 2 left.")
  (step "Write a 0: 20 ÷ 7 = 2, 6 left. So far 3.62.")
  (step "To the nearest tenth: the hundredths digit is 2, so round down.")
  (answer "25.4 ÷ 7 is about 3.6"))
```

```check
(text
  (ask "Now you: find 15 ÷ 7 to the nearest hundredth.")
  (accept "2.14")
  (true "2.135 < 15 ÷ 7") (true "15 ÷ 7 < 2.145")
  (wrong-if "2.1" "That is to the nearest tenth. Divide to thousandths: 2.142, then round to hundredths.")
  (wrong-if "2.15" "15 ÷ 7 = 2.142... The thousandths digit is 2, so round down: 2.14.")
  (hint "15 ÷ 7 = 2, 1 left. Keep dividing: 2.142..."))
```

---

## Some quotients end

Before rounding, see whether the quotient ends. $7 ÷ 8 = 0.875$ ends, with nothing left. Rounding is needed only if the question asks for fewer places.

```check
(choice
  (ask "Which of these quotients ends?")
  (right "3 ÷ 8" (true "3 ÷ 8 = 0.375"))
  (wrong "1 ÷ 3" "1 ÷ 3 = 0.333..., and 1 is left at every step: the 3s keep going.")
  (wrong "2 ÷ 9" "2 ÷ 9 = 0.222..., and 2 is left at every step: the 2s keep going.")
  (hint "Divide each one for a few places."))
```

---

## Practice

```check
(text
  (ask "Find 1 ÷ 3 to the nearest thousandth.")
  (accept "0.333") (accept ".333")
  (true "0.3325 < 1 ÷ 3") (true "1 ÷ 3 < 0.3335")
  (wrong-if "0.33" "That is to the nearest hundredth. Thousandths are 3 places: 0.333.")
  (hint "Divide to 4 places: 0.3333."))
```

```check
(text
  (ask "Find 50 ÷ 6 to the nearest tenth.")
  (accept "8.3")
  (true "8.25 < 50 ÷ 6") (true "50 ÷ 6 < 8.35")
  (wrong-if "8.4" "50 ÷ 6 = 8.333... The hundredths digit is 3, so round down: 8.3.")
  (wrong-if "8 R 2" "Write zeros and divide on, then round to tenths: 8.33..., so 8.3.")
  (hint "50 ÷ 6 = 8, 2 left. 20 ÷ 6 = 3, 2 left."))
```

---

```check
(text
  (ask "Find 8 ÷ 11 to the nearest hundredth.")
  (accept "0.73") (accept ".73")
  (true "0.725 < 8 ÷ 11") (true "8 ÷ 11 < 0.735")
  (wrong-if "0.72" "8 ÷ 11 = 0.727... The thousandths digit is 7, so round up: 0.73.")
  (hint "80 ÷ 11 = 7, 3 left. 30 ÷ 11 = 2, 8 left. 80 ÷ 11 = 7."))
```

```check
(number
  (ask "Find 100 ÷ 7 to the nearest whole number.")
  (answer 14) (from "14")
  (true "13.5 < 100 ÷ 7") (true "100 ÷ 7 < 14.5")
  (wrong-if 15 "100 ÷ 7 = 14.28... The tenths digit is 2, so round down: 14.")
  (hint "100 ÷ 7 = 14, 2 left. 20 ÷ 7 = 2."))
```

When the digits keep going, divide one place past the place asked, then round.
