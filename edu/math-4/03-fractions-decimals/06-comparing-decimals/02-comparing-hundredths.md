# Comparing hundredths

```lesson
(objective "Compare decimals to hundredths by place value, such as 0.7 > 0.65 because 0.7 = 0.70.")
(standards "4.NF.C.7")
(minutes 20)
```

You can compare decimals to hundredths by place value.

Is 0.7 or 0.65 greater? 65 is more than 7, but that is a trap. Write
0.7 with 2 places: $0.7 = 0.70$, which is 70 hundredths. Now
$70 > 65$, so:

$$ 0.7 > 0.65 $$

```figure
(m4p3-hund 10 20 14 70 'warm)
(m4p3-hund 170 20 14 65 'cool)
(text 80 190 "0.70" 'centre 'big 'bold)
(text 240 190 "0.65" 'centre 'big 'bold)
```

```check
(choice
  (ask "Which is greater: 0.4 or 0.38?")
  (right "0.4" (true "0.4 > 0.38"))
  (wrong "0.38" (false "0.38 > 0.4")
    "38 is more than 4, but 0.4 = 0.40, which is 40 hundredths. 40 > 38.")
  (wrong "They are equal" (false "0.4 = 0.38")
    "0.4 is 40 hundredths and 0.38 is 38 hundredths.")
  (hint "Write 0.4 with 2 places: 0.40."))
```

---

## Place by place

You can also compare place by place, from the left:

1. Compare the ones.
2. If they are the same, compare the tenths.
3. If those are the same, compare the hundredths.

For 0.52 and 0.58: the ones are both 0, the tenths are both 5. The
hundredths: 2 < 8. So $0.52 < 0.58$.

```check
(choice
  (ask "Which sign goes between 0.91 and 0.19 to make it true?")
  (right ">" (true "0.91 > 0.19"))
  (wrong "<" (false "0.91 < 0.19")
    "Compare the tenths first: 9 tenths are more than 1 tenth.")
  (wrong "=" (false "0.91 = 0.19")
    "The same digits in different places are different numbers.")
  (hint "Compare the tenths digits."))
```

---

## Worked example

```example
(example
  (problem "Compare 0.3 and 0.29.")
  (step "Write 0.3 as 0.30.")
  (step "30 hundredths and 29 hundredths: 30 > 29.")
  (answer "0.3 > 0.29."))
```

```example
(example
  (problem "Compare 1.05 and 1.5.")
  (step "The ones are both 1.")
  (step (choice (ask "Tenths: 0 and 5. So ...")
    (right "1.05 < 1.5" (true "1.05 < 1.5"))
    (wrong "1.05 > 1.5" "105 looks bigger than 15, but compare the places. 0 tenths is less than 5 tenths.")))
  (answer "1.05 < 1.5."))
```

---

## Practice

```check
(choice
  (ask "Which is greater: 0.6 or 0.59?")
  (right "0.6" (true "0.6 > 0.59"))
  (wrong "0.59" (false "0.59 > 0.6")
    "More digits does not mean greater. 0.6 = 0.60, and 60 > 59.")
  (hint "0.6 = 0.60."))
```

```check
(choice
  (ask "Which is true?")
  (right "0.5 = 0.50" (true "0.5 = 0.50"))
  (wrong "0.5 < 0.50" (false "0.5 < 0.50")
    "5 tenths are 50 hundredths. A 0 at the end does not change the amount.")
  (wrong "0.5 > 0.50" (false "0.5 > 0.50")
    "0.50 is 5 tenths and 0 hundredths: the same as 0.5.")
  (hint "Write 0.5 with 2 places."))
```

---

```check
(choice
  (ask "Which is the least: 0.09, 0.1 or 0.11?")
  (right "0.09" (true "0.09 < 0.1") (true "0.09 < 0.11"))
  (wrong "0.1" (false "0.1 < 0.09")
    "0.1 = 0.10, which is 10 hundredths. 0.09 is only 9 hundredths.")
  (wrong "0.11" (false "0.11 < 0.09")
    "0.11 has 1 tenth. 0.09 has 0 tenths, so it is less.")
  (hint "Compare the tenths first."))
```

So: write the decimals with the same number of places, or compare
place by place from the left: $0.7 > 0.65$ because $0.70 > 0.65$.

# Lecture

## A trap

Which is greater, 0.7 or 0.65?

Many people say 0.65, because 65 is more than 7. That is a trap.

Look at the squares. 0.7 is 7 full columns. 0.65 is 6 full columns and
5 more squares.

7 full columns cover more of the square. So 0.7 is greater.

```figure
(still (text 160 30 "0.7 or 0.65?" 'centre 'big 'bold))
(m4p3-hund 20 45 12 (if (>= (said) 2) 70 0) 'warm)
(m4p3-hund 180 45 12 (if (>= (said) 2) 65 0) 'cool)
(text 80 190 "0.7" 'centre 'big 'bold)
(text 240 190 "0.65" 'centre 'big 'bold)
(if (>= (said) 3) (text 160 215 "0.7 > 0.65" 'centre 'body 'bold))
```

---

## The same number of places

Here is a way to make it fair. Write both numbers with 2 places.

0.7 is 7 tenths. That is 70 hundredths, so you can write it as 0.70.

Now both are in hundredths: 70 hundredths and 65 hundredths.

70 is more than 65. So $0.7 > 0.65$.

```say
(say "70 is more than 65. So 0.7 is greater than 0.65.")
```

```figure
(still (text 160 40 "0.7 and 0.65" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 85 "0.7 = 0.70" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 125 "0.70: 70 hundredths" 'centre 'body)
    (text 160 150 "0.65: 65 hundredths" 'centre 'body)))
(if (>= (said) 3) (text 160 200 "0.70 > 0.65" 'centre 'big 'bold))
```

---

## Place by place

There is another way. Compare place by place, from the left.

Take 0.52 and 0.58. The ones are both 0. The tenths are both 5.

So go on to the hundredths. 2 is less than 8. So 0.52 is less
than 0.58.

Stop at the first place where the digits are different. That place
decides.

```figure
(still
  (m4p3-place 30 26 "0" "5" "2")
  (m4p3-place 30 106 "0" "5" "8"))
(if (>= (said) 1)
  (begin
    (frame 33 24 58 144 'cool 2)
    (frame 113 24 64 144 'cool 2)))
(if (>= (said) 2)
  (begin
    (frame 183 24 78 144 'warm 2)
    (text 160 195 "0.52 < 0.58" 'centre 'big 'bold)))
(if (>= (said) 3) (text 160 215 "the first different place decides" 'centre 'small))
```

---

## Tenths count more

The tenths place counts more than the hundredths place. Compare 0.91
and 0.19.

0.91 has 9 tenths. 0.19 has only 1 tenth. That already decides
it: 0.91 is greater.

The same digits in different places make different numbers.

```figure
(m4p3-hund 20 45 12 91 'warm)
(m4p3-hund 180 45 12 (if (>= (said) 1) 19 0) 'cool)
(text 80 190 "0.91" 'centre 'big 'bold)
(text 240 190 "0.19" 'centre 'big 'bold)
(if (>= (said) 1) (text 160 215 "9 tenths > 1 tenth" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 30 "same digits, different places" 'centre 'small))
```

---

## More digits is not more

Here is another trap. Some people think more digits means greater.
Compare 0.6 and 0.59.

0.59 has more digits. But 0.6 is 0.60, which is 60 hundredths.

60 is more than 59. So 0.6 is greater, by just 1 hundredth.

```figure
(define (X v) (+ 30 (* 13 v)))
(still
  (line 22 120 298 120 'ink 1.5)
  (for-range 0 21
    (lambda (k)
      (line (X k) (if (= 0 (modulo k 10)) 112 115) (X k) (if (= 0 (modulo k 10)) 128 125) 'ink 1)))
  (text (X 0) 146 "0.5" 'centre 'body)
  (text (X 10) 146 "0.6" 'centre 'body)
  (text (X 20) 146 "0.7" 'centre 'body))
(if (>= (said) 1)
  (begin
    (circle (X 9) 120 5 'cool)
    (text (- (X 9) 8) 98 "0.59" 'right 'small)))
(if (>= (said) 1)
  (begin
    (circle (X 10) 120 5 'warm)
    (text (+ (X 10) 8) 98 "0.60" 'left 'small)))
(if (>= (said) 2) (text 160 195 "0.6 > 0.59" 'centre 'big 'bold))
```

---

## An example, slowly

Let's compare 0.8 and 0.85, slowly.

First, write 0.8 with 2 places. 0.8 is 8 tenths, so it is 0.80.

Now compare 80 hundredths and 85 hundredths. 80 is less than 85.

So 0.8 is less than 0.85. Check with the places: both have 8 tenths,
and 0.85 has 5 hundredths more.

```figure
(still (text 160 40 "0.8 and 0.85" 'centre 'big 'bold))
(if (>= (said) 1) (text 60 85 "0.8 = 0.80" 'body))
(if (>= (said) 2) (text 60 115 "80 < 85" 'body))
(if (>= (said) 3)
  (begin
    (text 160 165 "0.8 < 0.85" 'centre 'big 'bold)
    (text 160 200 "both 8 tenths; 5 more hundredths" 'centre 'small)))
```

---

## Two bean plants

You compare decimals when you measure. Nora's bean plant is 0.4 meters
tall.

Kai's bean plant is 0.38 meters tall. Which plant is taller?

Write 0.4 as 0.40. 40 hundredths is more than 38 hundredths.

So Nora's plant is taller, by 2 hundredths of a meter. That is just 2
centimeters.

```figure
(still
  (line 60 190 280 190 'ink 1.5)
  (line 60 40 60 190 'ink 1.5)
  (for-range 1 6
    (lambda (k)
      (line 56 (- 190 (* 30 k)) 64 (- 190 (* 30 k)) 'ink 1)
      (text 50 (- 194 (* 30 k)) (string-append "0." (fmt k 0)) 'right 'small))))
(rect 110 70 50 120 'warm)
(text 135 212 "Nora" 'centre 'small)
(text 135 62 "0.40 m" 'centre 'small)
(if (>= (said) 1)
  (begin
    (rect 200 76 50 114 'cool)
    (text 225 212 "Kai" 'centre 'small)
    (text 225 62 "0.38 m" 'centre 'small)))
(if (>= (said) 3) (text 180 30 "Nora's is taller by 2 cm" 'centre 'small 'bold))
```

---

## In short

To compare decimals, give them the same number of places. Then compare
the hundredths.

Or go place by place from the left: the ones, then the tenths, then the
hundredths.

More digits does not mean greater. 0.7 is greater than 0.65.

```figure
(still (text 160 50 "0.7 = 0.70" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 110 "ones, tenths, hundredths" 'centre 'body))
(if (>= (said) 2) (text 160 180 "0.7 > 0.65" 'centre 'big 'bold))
```
