# The mean

```lesson
(objective "Work out the mean of a set of numbers.")
(minutes 20)
(keywords "data" "average" "mean")
```

You can work out the mean of a set of numbers: the most common kind of average.

**Data** are facts collected to be looked at, often as numbers: a month of electricity bills, the times of a daily commute, the prices of a coffee in five cafés. An **average** is one number that sums up a set of data, a "typical" value.

The **mean** is the average most people mean by "average": add up all the numbers, then divide by how many numbers there are.

$$ (4 + 6 + 5 + 9) / 4 = 6 $$

```figure
(nu2-bars '(("Mon" 4) ("Tue" 6) ("Wed" 5) ("Thu" 9)) 0 10 2 'cool)
(line 52 (nu2-y 6 0 10) 296 (nu2-y 6 0 10) 'ink 2)
(text 60 91 "mean = 6" 'left 'small 'bold)
(caption "Hours worked each day")
```

```check
(number
  (ask "Find the mean of 3, 7 and 8.")
  (answer 6) (from "(3 + 7 + 8) / 3")
  (wrong-if 18 "18 is the total. Now divide by how many numbers there are: 3.")
  (wrong-if 7 "7 is the middle number. The mean adds all the numbers and divides by how many there are.")
  (hint "Add them up.")
  (hint "Then divide by 3."))
```

---

## Leveling out

The mean is what each would be if the total were shared out equally. In the picture of the first step, 24 hours over 4 days is 6 hours a day. Some days are above the line, some below; the extra above fills the gaps below.

```check
(choice
  (ask "Four friends pay \$10, \$20, \$15 and \$35 toward a meal. If they had shared the bill equally, what would each have paid?")
  (right "\$20, the mean" (true "(10 + 20 + 15 + 35) / 4 = 20"))
  (wrong "\$80"
    "\$80 is the whole bill. Shared equally among 4 people, each pays 80 / 4.")
  (wrong "\$22.50"
    "That is halfway between the smallest and biggest amounts, \$10 and \$35. Share the total equally: 80 / 4 = 20.")
  (hint "Add the amounts and divide by 4."))
```

---

## With a calculator

For many numbers, use a calculator. Add them all, press equals, then divide by the count. Count the numbers carefully: a missed one changes the answer.

```example
(example
  (problem "Electricity bills for 5 months: \$62, \$58, \$71, \$80, \$69. What is the mean?")
  (step "Total: 62 + 58 + 71 + 80 + 69 = 340.")
  (step "There are 5 bills.")
  (step "340 ÷ 5 = 68.")
  (answer "The mean bill is \$68."))
```

```check
(number
  (ask "Now you: commute times of 32, 28, 35, 30 and 25 minutes. What is the mean, in minutes?")
  (answer 30) (unit "minutes") (from "(32 + 28 + 35 + 30 + 25) / 5")
  (wrong-if 37.5 "That divides by 4. There are 5 times, so divide by 5.")
  (wrong-if 150 "150 is the total. Divide by the 5 times.")
  (hint "Add the 5 times.")
  (hint "Divide by 5."))
```

---

## The mean need not be in the data

The mean does not have to be one of the numbers, or even a whole number. The mean of 2, 3 and 3 is 8 / 3, about 2.67.

```check
(number
  (ask "A family's weekly grocery bills are \$95, \$110, \$102 and \$120. What is the mean, in dollars?")
  (answer 106.75) (unit "dollars") (from "(95 + 110 + 102 + 120) / 4")
  (wrong-if 427 "That is the total. Divide by 4.")
  (hint "Add the 4 bills and divide by 4."))
```

---

## Practice

```check
(number
  (ask "Find the mean of 12, 15, 9, 14 and 10.")
  (answer 12) (from "(12 + 15 + 9 + 14 + 10) / 5")
  (wrong-if 15 "15 is the biggest number. Add all 5 and divide by 5.")
  (hint "The total is 60."))
```

```check
(choice
  (ask "The mean of 4 test scores is 70. What is their total?")
  (right "280" (true "70 * 4 = 280"))
  (wrong "74"
    "The mean is the total divided by 4. So the total is the mean times 4, not plus 4.")
  (wrong "17.5"
    "That divides 70 by 4. Go back the other way: total = mean times count.")
  (hint "Mean = total / count. So total = mean * count."))
```

The mean is the total divided by how many numbers there are: what each would be if the total were shared equally.

# Lecture

## Data and averages

Data are facts collected to be looked at, often as numbers. A year of
electricity bills. The times of your daily commute. The price of a
coffee in five cafés.

A long list of numbers is hard to take in. An average sums it up in
one number: a typical value.

```figure
(still
  (text 160 60 "commute times, in minutes" 'centre 'small)
  (text 160 96 "22   35   28   30   40" 'centre 'body))
(if (>= (said) 1)
  (begin
    (arrow 160 112 160 140 'ink 1.5)
    (text 160 170 "one typical value" 'centre 'body 'bold)))
```

---

## The mean

The most common average is the mean. It is what most people mean when
they say average.

To find it, add up all the numbers, then divide by how many numbers
there are.

Here are the hours someone worked on four days: 4, 6, 5 and 9. They add
up to 24. There are 4 days, so the mean is 24 divided by 4: 6 hours a
day.

```figure
(if (< (said) 2) (text 160 80 "the mean" 'centre 'big 'bold))
(if (= (said) 1)
  (begin
    (text 160 124 "add them all up," 'centre 'body)
    (text 160 146 "then divide by how many" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (nu2-bars '(("Mon" 4) ("Tue" 6) ("Wed" 5) ("Thu" 9)) 0 12 4 'cool)
    (line 52 115 296 115 'ink 2)
    (text 56 108 "mean 6" 'left 'tiny)
    (text 160 50 "24 / 4 = 6" 'centre 'body 'bold)))
```

---

## Sharing out

There is a good way to picture the mean. It is what each would be if
the total were shared out equally.

Watch the tallest bar. Thursday's extra 3 hours fill the gaps on Monday
and Wednesday.

When everything is level, every day stands at 6. Some days were above
the mean and some below, and the extra above exactly fills the gaps
below.

```figure
(still
  (nu2-axis 0 12 4)
  (text 82 216 "Mon" 'centre 'small)
  (text 142 216 "Tue" 'centre 'small)
  (text 202 216 "Wed" 'centre 'small)
  (text 262 216 "Thu" 'centre 'small))
(define f (clamp (/ (- (modulo (seconds) 6) 1.5) 2.5) 0 1))
(define (bar i v)
  (let* ((h (lerp v 6 f)) (y (nu2-y h 0 12)))
    (begin (rect (+ 62 (* 60 i)) y 40 (- 200 y) 'cool) (frame (+ 62 (* 60 i)) y 40 (- 200 y) 'ink 1))))
(bar 0 4) (bar 1 6) (bar 2 5) (bar 3 9)
(line 52 115 296 115 'ink 2)
(text 56 108 "mean 6" 'left 'tiny)
(if (>= (said) 2) (text 160 50 "the extra fills the gaps" 'centre 'small 'bold))
```

---

## Sharing a bill

Five friends share a meal, but they pay unequal amounts: 12, 30, 18, 25
and 15. If they had split it equally, what would each pay?

Add them up: the bill is 100. Divide by 5 people: 20 each. That is
the mean.

A tempting shortcut is to go halfway between the smallest and the
biggest amounts, 12 and 30. That gives 21, which is wrong. The mean
uses every number, not just the two at the ends.

```figure
(still (nu2-bars '(("A" 12) ("B" 30) ("C" 18) ("D" 25) ("E" 15)) 0 40 10 'cool))
(if (>= (said) 1)
  (begin
    (line 52 115 296 115 'ink 2)
    (text 160 44 "100 / 5 = 20 each" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 62 "not halfway, 21" 'centre 'small))
```

---

## Many numbers

For a long list, use a calculator. Add every number, press equals, then
divide by how many there are.

Say five months of bills come to 50, 60, 40, 70 and 80. The total
is 300. Divide by 5, and the mean bill is 60.

Count the numbers carefully. Miss one bill from the total, or divide
by 4 instead of 5, and the answer comes out wrong.

```figure
(still (nu2-bars '(("Jan" 50) ("Feb" 60) ("Mar" 40) ("Apr" 70) ("May" 80)) 0 100 20 'cool))
(if (>= (said) 1)
  (begin
    (line 52 98 296 98 'ink 2)
    (text 160 44 "300 / 5 = 60" 'centre 'small 'bold)))
(if (>= (said) 2) (text 56 92 "count: 5" 'left 'tiny))
```

---

## Not always one of the numbers

The mean does not have to be one of the numbers. It does not even have
to be a whole number.

Take 2, 3 and 3. They add up to 8. Divide by 3, and the mean is 8
thirds: about 2.67.

None of the numbers is 2.67. The mean is a balance point, not a value
you have to find in the data.

```figure
(still
  (number-line 40 280 130 0 4 1)
  (circle 160 122 5 'ink)
  (circle 220 122 5 'ink)
  (circle 220 110 5 'ink))
(if (>= (said) 1)
  (begin
    (line 200 82 200 126 'warm 2)
    (text 200 72 "about 2.67" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (poly '(200 136 192 152 208 152) 'warm)
    (text 160 196 "the balance point" 'centre 'small)))
```

---

## Going backwards

Sometimes you know the mean and want the total. Then turn it around:
the total is the mean times how many.

Say you spent, on average, 12 a day over 5 days. The total is 12
times 5, which is 60.

A common slip is to add instead: 12 plus 5 is 17, which makes no
sense. Five days at about 12 a day must come to about 60.

```figure
(still (text 160 50 "total = mean x how many" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (for-range 0 5
      (lambda (i)
        (begin
          (frame (+ 42 (* 48 i)) 80 44 40 'ink 1.5)
          (text (+ 64 (* 48 i)) 105 "12" 'centre 'small))))
    (text 160 154 "12 x 5 = 60" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 190 "not 12 + 5" 'centre 'small))
```

---

## One big number

One last warning. A single unusual number can pull the mean a long way.

Four months of bills at 50, and one month at 250, give a total of 450.
The mean is 90.

But no month was anywhere near 90. When one number is far from the
rest, the mean can give the wrong picture. Look at the numbers, too.

```figure
(still (nu2-bars '(("Jan" 50) ("Feb" 50) ("Mar" 50) ("Apr" 50) ("May" 250)) 0 250 50 'cool))
(if (>= (said) 1)
  (begin
    (line 52 139 296 139 'ink 2)
    (text 140 50 "450 / 5 = 90" 'centre 'small 'bold)))
(if (>= (said) 2) (text 140 74 "no month near 90" 'centre 'small))
```

---

## In short

The mean is the total divided by how many numbers there are.

It is what each would be if the total were shared out equally. Turn it
around, and the total is the mean times the count.

Next, the practice: you will find some means yourself.

```figure
(still (text 160 70 "mean = total / how many" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 110 "the total, shared out equally" 'centre 'small)
    (text 160 132 "total = mean x how many" 'centre 'small)))
```
