# Pie charts

```lesson
(objective "Read a pie chart in percents and work out the amount each slice stands for.")
(minutes 20)
(keywords "pie chart")
```

You can read a pie chart and turn a slice into an amount.

A **pie chart** is a circle cut into slices. The whole circle is the whole amount, 100%, and each slice is a part of it: the bigger the slice, the bigger the part. Pie charts show how a whole is shared out.

This is a made-up monthly budget of \$2000.

```figure
(nu2-pie 160 120 75 '(("Rent 40%" 40 cool) ("Food 25%" 25 warm) ("Travel 15%" 15 good) ("Other 20%" 20 paper)))
```

```check
(choice
  (ask "What does the whole circle stand for?")
  (right "The whole budget, \$2000 (100%)")
  (wrong "Rent"
    "Rent is one slice. The whole circle is everything together: the full \$2000.")
  (wrong "100 dollars"
    "The whole circle is 100 percent of the budget, which here is \$2000, not \$100.")
  (hint "All the slices together make the circle."))
```

---

## Slice to amount

To find what a slice stands for, find that percent of the whole:

$$ 40% * 2000 = 800 $$

So rent is \$800 a month.

```figure
(nu2-pie 160 120 75 '(("Rent 40%" 40 cool) ("Food 25%" 25 warm) ("Travel 15%" 15 good) ("Other 20%" 20 paper)))
```

```check
(number
  (ask "How much a month goes on food, in dollars?")
  (answer 500) (unit "dollars") (from "25% * 2000")
  (wrong-if 25 "25 is the percent. Find 25% of the \$2000 budget.")
  (wrong-if 50 "25% of 2000 is a quarter of 2000, which is 500.")
  (hint "25% is a quarter.")
  (hint "A quarter of 2000."))
```

---

## Quarters and halves

Some slices are easy to see: a quarter of the circle is 25%, a half is 50%. Use them to check a chart: a slice labeled 40% should be a little less than half.

```check
(choice
  (ask "A pie chart has a slice labeled 60% that looks smaller than half the circle. What do you think?")
  (right "The chart is wrong: 60% is more than half" (true "60 > 50"))
  (wrong "It is fine: labels matter, not size"
    "In a pie chart the size of the slice is the message. A 60% slice must be more than half the circle.")
  (wrong "It must be 60% of a different whole"
    "Every slice is a part of the same whole circle. 60% of it is more than half.")
  (hint "Half the circle is 50%."))
```

---

## A worked example

```example
(example
  (problem "How much more goes on rent than on travel?")
  (step "Rent: 40% of 2000 = \$800.")
  (step "Travel: 15% of 2000 = \$300.")
  (step "800 - 300 = 500.")
  (answer "\$500 more on rent."))
```

```check
(number
  (ask "Now you: how much is \"Other\", in dollars?")
  (answer 400) (unit "dollars") (from "20% * 2000")
  (wrong-if 20 "20 is the percent. Find 20% of 2000.")
  (hint "10% of 2000 is 200.")
  (hint "20% is twice that."))
```

---

## Practice

```check
(choice
  (ask "The slices of a pie chart add up to 110%. What does that tell you?")
  (right "Something is wrong: the slices of one whole make 100%")
  (wrong "Nothing; pie charts can add to more than 100%"
    "A pie chart cuts one whole into parts. The parts of a whole always add to 100%.")
  (wrong "The whole is bigger than usual"
    "Whatever the whole is, it is 100%. Slices adding to 110% means a mistake.")
  (hint "What percent is the whole circle?"))
```

```check
(number
  (ask "A pie chart of 400 survey answers has a slice of 35%. How many answers is that?")
  (answer 140) (unit "answers") (from "35% * 400")
  (wrong-if 35 "35 is the percent. Find 35% of 400.")
  (hint "10% of 400 is 40.")
  (hint "35% is 3.5 times that."))
```

A pie chart shows parts of one whole: each slice's percent of the whole gives its amount, and the slices add up to 100%.

# Lecture

## A whole, shared out

A pie chart is a circle cut into slices. The whole circle is the whole
amount: 100 percent. Each slice is one part of it.

Pie charts show how one whole is shared out. This one is a made-up
monthly budget of 3000.

```figure
(still
  (nu2-pie 105 118 65 '(("" 35 cool) ("" 20 warm) ("" 15 good) ("" 10 accent) ("" 20 paper))))
(if (= (said) 0) (text 230 122 "100%" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (nu2-key 190 70 '(("Rent 35%" cool) ("Food 20%" warm) ("Travel 15%" good) ("Bills 10%" accent) ("Other 20%" paper)))
    (text 105 210 "a budget of 3000 a month" 'centre 'small 'bold)))
```

---

## Reading the slices

The bigger the slice, the bigger the part. Rent is the biggest slice
here, at 35 percent.

All the slices together make the whole circle. So their percents must
add up to 100: 35, 20, 15, 10 and 20 do.

If the slices of a pie chart add up to more or less than 100, something
is wrong with the chart.

```figure
(still
  (nu2-pie 105 118 65 '(("" 35 cool) ("" 20 warm) ("" 15 good) ("" 10 accent) ("" 20 paper)))
  (nu2-key 190 70 '(("Rent 35%" cool) ("Food 20%" warm) ("Travel 15%" good) ("Bills 10%" accent) ("Other 20%" paper))))
(if (= (said) 0) (arc 105 118 70 -36 90 'ink 4))
(if (>= (said) 1) (text 160 210 "35 + 20 + 15 + 10 + 20 = 100" 'centre 'small 'bold))
```

---

## Quarters and halves

Some slices are easy to judge by eye. A quarter of the circle is 25
percent. A half is 50 percent.

Use them to check a chart. Rent, at 35 percent, should be more than a
quarter of the circle but less than a half. It is.

```figure
(still
  (nu2-pie 105 118 65 '(("" 35 cool) ("" 20 warm) ("" 15 good) ("" 10 accent) ("" 20 paper)))
  (nu2-key 190 70 '(("Rent 35%" cool) ("Food 20%" warm) ("Travel 15%" good) ("Bills 10%" accent) ("Other 20%" paper))))
(line 105 48 105 188 'ink 1.5)
(line 35 118 175 118 'ink 1.5)
(text 105 210 "each quarter: 25%" 'centre 'small 'bold)
(if (>= (said) 1) (arc 105 118 70 -36 90 'ink 4))
```

---

## Slice to amount

To find what a slice stands for, find that percent of the whole. Rent
is 35 percent of 3000: $35% * 3000 = 1050$.

```say
(say "To find what a slice stands for, find that percent of the whole. Rent is 35 percent of 3000: 35 percent times 3000 is 1050.")
```

One way to work it out: 10 percent of 3000 is 300. Then 35 percent is
three and a half times that: 1050 a month on rent.

```figure
(still
  (nu2-pie 105 118 65 '(("" 35 cool) ("" 20 warm) ("" 15 good) ("" 10 accent) ("" 20 paper)))
  (nu2-key 190 70 '(("Rent 35%" cool) ("Food 20%" warm) ("Travel 15%" good) ("Bills 10%" accent) ("Other 20%" paper))))
(arc 105 118 70 -36 90 'ink 4)
(text 160 36 "35% of 3000 = 1050" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 235 165 "10% = 300" 'centre 'small)
    (text 235 185 "35% = 3.5 x 300" 'centre 'small)))
```

---

## Every slice

Do the same for each slice. Food, 20 percent, is 600. Travel, 15
percent, is 450.

Bills, 10 percent, are 300. Other, 20 percent, is 600.

Now add the amounts: 1050, 600, 450, 300 and 600 make 3000, the whole
budget. That is a good check that every slice is right.

```figure
(still
  (nu2-pie 105 118 65 '(("" 35 cool) ("" 20 warm) ("" 15 good) ("" 10 accent) ("" 20 paper)))
  (nu2-key 190 70 '(("Rent 1050" cool) ("Food 600" warm) ("Travel 450" good) ("Bills 300" accent) ("Other 600" paper))))
(if (>= (said) 0) (text 160 36 "percent of 3000" 'centre 'small))
(if (>= (said) 2) (text 160 210 "they add up to 3000" 'centre 'small 'bold))
```

---

## Same slice, different whole

A slice is a part of its own whole. So two pie charts can only be
compared slice by slice if their wholes are the same.

Twenty percent of a 3000 budget is 600. Twenty percent of a 2000
budget is 400. The slices look the same, but the amounts are not.

```figure
(still
  (nu2-pie 95 100 45 '(("" 20 warm) ("" 80 paper)))
  (nu2-pie 220 100 45 '(("" 20 warm) ("" 80 paper))))
(text 95 40 "whole: 3000" 'centre 'small 'bold)
(text 220 40 "whole: 2000" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 95 175 "20% = 600" 'centre 'small)
    (text 220 175 "20% = 400" 'centre 'small)
    (text 160 205 "same slice, not the same amount" 'centre 'small 'bold)))
```

---

## An example, slowly

How much more goes on rent than on travel?

Rent is 35 percent of 3000: 1050. Travel is 15 percent: 450.

Take away: 1050 take away 450 is 600 more on rent.

A shortcut gives a check. Rent takes 20 percent of the budget more
than travel: 35 take away 15. And 20 percent of 3000 is 600 as well.

```figure
(still
  (nu2-pie 105 118 65 '(("" 35 cool) ("" 20 warm) ("" 15 good) ("" 10 accent) ("" 20 paper)))
  (nu2-key 190 70 '(("Rent 35%" cool) ("Food 20%" warm) ("Travel 15%" good) ("Bills 10%" accent) ("Other 20%" paper))))
(if (>= (said) 1)
  (begin
    (arc 105 118 70 -36 90 'ink 4)
    (arc 105 118 70 -162 -108 'ink 4)
    (text 160 36 "1050 and 450" 'centre 'small)))
(if (>= (said) 2) (text 160 210 "1050 - 450 = 600" 'centre 'body 'bold))
(if (>= (said) 3) (text 235 170 "20% of 3000" 'centre 'small))
```

---

## In short

A pie chart shows how one whole is shared out. The slices add up to
100 percent.

To turn a slice into an amount, find its percent of the whole. Check
by eye with quarters and halves, and check that the amounts add up to
the whole.

Next, the practice: you will read a pie chart yourself.

```figure
(still
  (nu2-pie 80 110 45 '(("" 25 cool) ("" 25 warm) ("" 50 paper)))
  (text 210 90 "slices: 100%" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 210 125 "percent of the whole" 'centre 'small)
    (text 210 147 "quarters and halves" 'centre 'small)))
```
