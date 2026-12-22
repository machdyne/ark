# Benchmark percents

```lesson
(objective "Find 50%, 25%, 10% and 1% of a quantity with a double number line, and build other percents from them, such as 30% of 80 from 10% of 80.")
(standards "6.RP.A.3c")
(minutes 25)
```

You can find some percents of a number quickly and build others from
them.

On a double number line, put the percents on one line and the
quantity on the other. 100% lines up with the whole. For 80:

- 50% is half: 80 ÷ 2 = 40.
- 25% is a quarter: 80 ÷ 4 = 20.

```figure
(m6p1-dnl 80 290 80 4 "percent" "amount" '("0%" "25%" "50%" "75%" "100%") '("0" "20" "40" "60" "80"))
(caption "100% of 80 is 80")
```

```check
(number
  (ask "What is 50% of 64?")
  (answer 32) (from "64 ÷ 2")
  (wrong-if 50 "50% of 64 is not 50. It is half of the whole: 64 ÷ 2.")
  (wrong-if 14 "14 is 64 - 50. 50% of a number is half of it.")
  (hint "50% is half."))
```

---

## 10% and 1%

- 10% is 1 tenth: 80 ÷ 10 = 8.
- 1% is 1 hundredth: 80 ÷ 100 = 0.8.

```figure
(m6p1-dnl 80 290 80 10 "percent" "amount" '("0%" "10%" "" "30%" "" "50%" "" "" "" "" "100%") '("0" "8" "" "24" "" "40" "" "" "" "" "80"))
(caption "Each step is 10%, which is 8")
```

```check
(number
  (ask "What is 10% of 250?")
  (answer 25) (from "250 ÷ 10")
  (wrong-if 2.5 "2.5 is 1% of 250: 250 ÷ 100. 10% is 250 ÷ 10.")
  (wrong-if 240 "240 is 250 - 10. 10% of a number is a tenth of it.")
  (hint "Divide by 10."))
```

---

## Building other percents

Add or multiply the benchmarks. 30% is 3 steps of 10%:

$$ 30% * 80 = 3 * 8 = 24 $$

And 75% is 50% + 25%, so 75% of 80 is 40 + 20 = 60.

```check
(number
  (ask "Use 10% of 80, which is 8. What is 40% of 80?")
  (answer 32) (from "4 * 8")
  (true "40% * 80 = 32")
  (wrong-if 40 "40% of 80 is not 40. It is 4 steps of 10%: 4 × 8.")
  (wrong-if 12 "12 is 8 + 4. 40% is 4 times 10%: 4 × 8.")
  (hint "40% = 4 × 10%."))
```

---

## Worked example

```example
(example
  (problem "Find 60% of 45.")
  (step "10% of 45 is 45 ÷ 10 = 4.5.")
  (step "60% is 6 steps of 10%: 6 × 4.5 = 27.")
  (step "Check: 50% is 22.5, and 10% more is 22.5 + 4.5 = 27.")
  (answer "60% of 45 is 27."))
```

Now one to finish: find 15% of 60. 10% of 60 is 6, and 5% is half of
that.

```check
(number
  (ask "What is 15% of 60?")
  (answer 9) (from "6 + 3")
  (true "15% * 60 = 9")
  (wrong-if 15 "15% of 60 is not 15. It is 10% + 5%: 6 + 3.")
  (wrong-if 45 "45 is 60 - 15. Find 10% (6) and 5% (3), then add.")
  (hint "10% of 60 = 6. 5% is half of 6."))
```

---

## Practice

```check
(number
  (ask "What is 25% of 36?")
  (answer 9) (from "36 ÷ 4")
  (wrong-if 25 "25% is a quarter of the whole, not 25.")
  (wrong-if 11 "11 is 36 - 25. 25% of a number is a quarter of it.")
  (hint "Divide by 4."))
```

```check
(text
  (ask "What is 1% of 350? Give a decimal.")
  (accept "3.5") (accept "3.50")
  (true "1% * 350 = 3.5")
  (wrong-if "35" "35 is 10% of 350. 1% is 350 ÷ 100.")
  (wrong-if "349" "349 is 350 - 1. 1% is one hundredth of 350.")
  (hint "Divide by 100."))
```

---

```check
(number
  (ask "What is 90% of 50?")
  (answer 45) (from "50 - 5")
  (true "90% * 50 = 45")
  (wrong-if 40 "40 is 50 - 10. 10% of 50 is 5, not 10. So 90% is 50 - 5.")
  (wrong-if 90 "90% is less than the whole, so it is less than 50.")
  (hint "90% is 100% take away 10%."))
```

So: 50% is half, 25% a quarter, 10% a tenth and 1% a hundredth of the whole, and other percents are built from them.

# Lecture

## Along the trail

A bike trail is 80 kilometers long. How far is 50% of the trail? How
far is 30%?

You don't need to work hard for these. A few easy percents, the
benchmarks, get you there fast.

They are 50%, 25%, 10% and 1%. You find those first, then build
other percents from them.

```figure
(still
  (line 30 120 290 120 'ink 3)
  (text 30 142 "0 km" 'centre 'small)
  (text 290 142 "80 km" 'centre 'small))
(define t (modulo (seconds) 8))
(circle (+ 30 (* 260 (/ (min t 6) 6))) 112 6 'warm)
(if (>= (said) 1) (text 160 70 "50%? 30%?" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 190 "benchmarks: 50%, 25%, 10%, 1%" 'centre 'small 'bold))
```

---

## The whole is 100%

Put the trail on a double number line. Percents go on top, and
kilometers go below.

0% lines up with 0. And 100% is the whole trail, so it lines up
with 80.

Now every percent of the trail has a place on the line. You just have
to find what sits below it.

```figure
(define tops (if (>= (said) 1) '("0%" "" "" "" "100%") '("" "" "" "" "")))
(define bots (if (>= (said) 1) '("0" "" "" "" "80") '("" "" "" "" "")))
(m6p1-dnl 80 280 80 4 "percent" "km" tops bots)
(if (>= (said) 1) (text 160 180 "100% is the whole: 80" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 206 "every percent has a place" 'centre 'small))
```

---

## 50% is half

In the last lesson, you saw that 50% is fifty hundredths. That is one
half.

So 50% of 80 is half of 80. 80 divided by 2 is 40.

On the line, 50% sits halfway along the top. And 40 sits halfway along
the bottom.

```figure
(m6p1-dnl 80 280 70 2 "percent" "km" '("0%" "50%" "100%") (if (>= (said) 1) '("0" "40" "80") '("0" "" "80")))
(math 160 186 "50% = 1/2" 22)
(if (>= (said) 1) (text 160 216 "80 ÷ 2 = 40" 'centre 'small 'bold))
(if (>= (said) 2) (frame 163 44 34 106 'grey 2))
```

---

## 25% is a quarter

25% is twenty-five hundredths, which is one fourth. People also call
it a quarter.

So 25% of 80 is 80 divided by 4, which is 20.

Three quarters is 75%. That is 3 times 20, which is 60. Or add 50% and
25%: 40 plus 20 is 60.

```figure
(m6p1-dnl 80 280 70 4 "percent" "km" '("0%" "25%" "50%" "75%" "100%")
  (cond ((>= (said) 2) '("0" "20" "40" "60" "80"))
        ((>= (said) 1) '("0" "20" "40" "" "80"))
        (else '("0" "" "40" "" "80"))))
(math 160 176 "25% = 1/4" 22)
(if (>= (said) 1) (text 160 212 "80 ÷ 4 = 20" 'centre 'small 'bold))
(if (>= (said) 2) (frame 213 44 34 106 'grey 2))
```

---

## 10% is a tenth

10% is ten hundredths, which is one tenth.

So 10% of 80 is 80 divided by 10, which is 8. Cut the line into 10
equal steps. Each step is 10% on top and 8 below.

Now count steps. 30% is 3 steps of 10%, and 3 times 8 is 24. So 30% of
the trail is 24 kilometers.

```figure
(m6p1-dnl 80 280 70 10 "percent" "km"
  (if (>= (said) 2) '("0%" "10%" "" "30%" "" "" "" "" "" "" "100%") '("0%" "10%" "" "" "" "" "" "" "" "" "100%"))
  (cond ((>= (said) 2) '("0" "8" "" "24" "" "" "" "" "" "" "80"))
        ((>= (said) 1) '("0" "8" "" "" "" "" "" "" "" "" "80"))
        (else '("0" "" "" "" "" "" "" "" "" "" "80"))))
(math 160 176 "10% = 1/10" 22)
(if (>= (said) 1) (text 160 212 "80 ÷ 10 = 8" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 36 "3 x 8 = 24" 'centre 'small 'bold))
```

---

## 1% is a hundredth

1% is one hundredth. So 1% of 80 is 80 divided by 100.

Dividing by 100 moves each digit two places to the right. So 80
becomes 0.80, which is 0.8.

So 1% of the trail is 0.8 kilometers, less than 1 kilometer. That
fits: 1% is a tiny part of the whole.

```figure
(still (math 160 50 "1% = 1/100" 22))
(text 160 100 "80 ÷ 100 = ?" 'centre 'body)
(if (>= (said) 1) (text 160 126 "= 0.80 = 0.8" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (frame 30 150 260 20 'ink 1.5)
    (rect 30 150 2.6 20 'ink)
    (text 40 190 "1%: 0.8 km" 'left 'small 'bold)
    (text 290 190 "100%: 80 km" 'right 'small)))
```

---

## Building other percents

Now build other percents from these. 70% is 7 steps of 10%. 7 times 8
is 56.

5% is half of 10%. Half of 8 is 4. So 15% is 10% and 5% together: 8
plus 4 is 12.

90% is the whole take away 10%. 80 minus 8 is 72.

```figure
(still (text 160 34 "10% of 80 = 8" 'centre 'body 'bold))
(text 160 72 "70% = 7 x 8 = 56" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 160 112 "5% = 8 ÷ 2 = 4" 'centre 'body)
    (text 160 140 "15% = 8 + 4 = 12" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 184 "90% = 80 - 8 = 72" 'centre 'body 'bold))
```

---

## Two slips

Watch for two slips. The first: 30% of 80 is 30. But 30% is 3 steps of
10%, and each step is 8, not 10.

The second: 80 minus 30, which is 50. Taking away 30 is not the same
as finding 30%.

Benchmarks help you check. 30% is less than 50%, so the answer must
be less than half of 80, which is 40. So 50 can't be right.

```figure
(text 20 40 "30% of 80 = 30?" 'body 'bold)
(text 20 62 "each 10% is 8, not 10" 'small)
(if (>= (said) 1)
  (begin
    (text 20 104 "80 - 30 = 50?" 'body 'bold)
    (text 20 126 "taking away is not a percent" 'small)))
(if (>= (said) 2)
  (begin
    (text 20 170 "30% is less than 50%" 'body)
    (text 20 194 "so less than 40: it is 24" 'body 'bold)))
```

---

## One more, slowly

Find 35% of 60.

Start with 10%: 60 divided by 10 is 6. So 30% is 3 times 6, which
is 18.

5% is half of 10%. Half of 6 is 3.

35% is 30% and 5% together: 18 plus 3 is 21.

Check another way. 25% of 60 is 15, and 10% is 6. 15 plus 6 is 21
again. And 21 is less than 30, which is half of 60, as it should be.

```figure
(text 20 34 "35% of 60?" 'body 'bold)
(if (>= (said) 1) (text 20 66 "10% = 6     30% = 3 x 6 = 18" 'body))
(if (>= (said) 2) (text 20 96 "5% = 6 ÷ 2 = 3" 'body))
(if (>= (said) 3) (text 20 130 "35% = 18 + 3 = 21" 'body 'bold))
(if (>= (said) 4)
  (begin
    (text 20 166 "check: 25% + 10% = 15 + 6 = 21" 'body)
    (text 20 192 "21 is less than 30, half of 60" 'small)))
```

---

## In short

Put the percents on one line and the whole on the other, with 100%
across from the whole.

50% is half, 25% is a quarter, 10% is a tenth and 1% is a hundredth.

Build other percents from these: count steps, add, or take away.

```figure
(still (m6p1-dnl 80 280 60 4 "percent" "km" '("0%" "25%" "50%" "75%" "100%") '("0" "20" "40" "60" "80")))
(if (>= (said) 1) (text 160 166 "half, a quarter, a tenth, a hundredth" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 196 "count steps, add, take away" 'centre 'small))
```
