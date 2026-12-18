# Averages

```lesson
(objective "Choose between the mean and the median, and see how an outlier moves the mean.")
(minutes 20)
(keywords "the mean" "median" "outlier")
```

You can tell which "average" a number is, and when it misleads.

The word "average" can mean different things. The 2 most common are
these.

- **The mean**: add up all the values and divide by how many there are.
- The **median**: put the values in order; it is the middle one (with
  an even count, halfway between the middle 2).

Suppose, with made-up numbers, 5 friends spend \$4, \$5, \$5, \$6 and
\$10 on lunch.

```check
(number
  (ask "What is the mean spend, in dollars?")
  (answer 6) (from "(4 + 5 + 5 + 6 + 10) / 5")
  (wrong-if 5 "5 is the median: the middle value. The mean adds all 5 values, 30, and divides by 5.")
  (hint "Add them: 4 + 5 + 5 + 6 + 10.")
  (hint "30 divided by 5."))
```

---

## The median

In order, the spends are 4, 5, 5, 6, 10. The middle one, the 3rd of
5, is 5. So the median spend is \$5.

```check
(number
  (ask "Find the median of 3, 9, 1, 7, 5.")
  (answer 5)
  (wrong-if 1 "Put the values in order first: 1, 3, 5, 7, 9. Then take the middle one.")
  (wrong-if 9 "Put them in order first: 1, 3, 5, 7, 9. The middle one is 5.")
  (hint "Order them: 1, 3, 5, 7, 9."))
```

---

## Outliers

An **outlier** is a value far from the rest. Suppose a 6th friend
joins and spends \$70.

- Mean: (30 + 70) / 6, which is about \$16.67.
- Median: halfway between 5 and 6, which is \$5.50.

The one big value pulled the mean far up. The median hardly moved.
So when there are outliers, the median often describes a typical
value better.

```sources
(source "Freedman, D., Pisani, R. and Purves, R., Statistics (4th ed., 2007)")
```

```check
(choice
  (ask "In a made-up village, most homes cost about 200,000 dollars, and one mansion costs 9,000,000 dollars. Which average better shows a typical home?")
  (right "The median")
  (wrong "The mean"
    "The mansion is an outlier. It drags the mean far above what most homes cost; the median stays near the typical price.")
  (hint "Which average does one huge value pull?"))
```

---

## Worked example

```example
(example
  (problem "Suppose 4 players score 2, 3, 3 and 12 points. Find the mean and the median.")
  (step "Mean: (2 + 3 + 3 + 12) / 4 = 20 / 4 = 5.")
  (step "Median: the middle 2 are 3 and 3, so the median is 3.")
  (answer "Mean 5, median 3: the 12 pulls the mean up."))
```

```example
(example
  (problem "Suppose 4 test scores are 60, 70, 80 and 90. Find the median.")
  (step "There are 4 values, so the median is halfway between the middle 2: 70 and 80.")
  (step (number (ask "Halfway between 70 and 80?") (answer 75) (from "(70 + 80) / 2")
    (wrong-if 70 "With an even count there is no single middle. Take halfway between 70 and 80.")))
  (answer "75"))
```

---

## Practice

```check
(number
  (ask "Suppose 3 bags weigh 2, 4 and 9 kg. What is the mean weight in kg?")
  (answer 5) (unit "kg") (from "(2 + 4 + 9) / 3")
  (wrong-if 4 "4 is the median. The mean is the total, 15, divided by 3.")
  (hint "Add, then divide by 3."))
```

---

```check
(choice
  (ask "A news report says \"the average worker at a small firm earns a lot\", using the mean. The boss earns far more than everyone else. What should you ask?")
  (right "What the median pay is")
  (wrong "Nothing: the mean is the true average"
    "The mean is one kind of average. With one very high value, it can sit above what nearly everyone earns.")
  (wrong "How many bosses the firm has"
    "That may matter a little, but the key question is what a typical worker earns: the median.")
  (hint "Which average does an outlier not drag?"))
```

So: the mean adds and divides, the median takes the middle, and
outliers pull the mean but hardly move the median.

# Lecture

## One word, two meanings

You hear "average" all the time. The average price of a house. The
average pay at a firm. The average score in a test.

But the word "average" can mean different things. The two most common
are the mean and the median. Usually they are close. Sometimes they
are very far apart.

When they are far apart, which one a report picks can change the whole
story. This lesson shows you both, and when each one misleads.

```figure
(still (text 160 50 "\"the average\"" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (line 160 64 100 110 'ink 1)
    (line 160 64 220 110 'ink 1)
    (th-node 90 126 90 "the mean")
    (th-node 230 126 100 "the median")))
(if (>= (said) 2) (text 160 196 "which one did they use?" 'centre 'small 'bold))
```

---

## The mean

Five friends buy lunch. With made-up numbers, they spend 4, 5, 5, 6
and 10 dollars.

The mean is what most people learn first. Add up all the values, then
divide by how many there are.

Here the total is 30 dollars. Divide by 5 friends, and the mean is 6
dollars.

```figure
(still
  (line 40 140 280 140 'ink 1.5)
  (text 40 160 "0" 'centre 'small)
  (text 140 160 "5" 'centre 'small)
  (text 240 160 "10" 'centre 'small)
  (line 40 136 40 144 'ink 1) (line 140 136 140 144 'ink 1) (line 240 136 240 144 'ink 1))
(circle 120 128 7 'grey)
(circle 140 128 7 'grey)
(circle 140 112 7 'grey)
(circle 160 128 7 'grey)
(circle 240 128 7 'grey)
(if (>= (said) 1) (text 160 50 "add, then divide" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 74 "30 / 5 = 6" 'centre 'body 'bold)
    (line 160 90 160 144 'warm 2)
    (text 160 196 "mean: 6 dollars" 'centre 'small 'bold)))
```

---

## The fair share

Here is a good way to think of the mean. It is the fair share.

If the five friends put all their money in one pile, there would be 30
dollars. Split it evenly, and each would pay 6.

That is why the mean is useful for totals. If you know the mean and
how many there are, you know the total: 6 times 5 is 30.

```figure
(still (text 160 40 "the fair share" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (rect 120 70 80 40 'grey)
    (text 160 128 "30 dollars" 'centre 'small)
    (for-range 0 5
      (lambda (i)
        (frame (+ 50 (* 46 i)) 150 36 30 'ink 1)
        (text (+ 68 (* 46 i)) 170 "6" 'centre 'small 'bold)))))
(if (>= (said) 2) (text 160 210 "6 x 5 = 30" 'centre 'small 'bold))
```

---

## The median

The median is different. Put the values in order, and take the middle
one.

In order, the spends are 4, 5, 5, 6, 10. There are five values, so the
middle one is the third.

The third value is 5. So the median spend is 5 dollars: half the
friends spent less or the same, and half spent more or the same.

```figure
(still
  (text 160 50 "in order" 'centre 'small)
  (for-range 0 5
    (lambda (i) (frame (+ 50 (* 46 i)) 80 36 36 'ink 1)))
  (text 68 104 "4" 'centre 'body)
  (text 114 104 "5" 'centre 'body)
  (text 160 104 "5" 'centre 'body)
  (text 206 104 "6" 'centre 'body)
  (text 252 104 "10" 'centre 'body))
(if (>= (said) 1) (text 160 140 "5 values: the 3rd is the middle" 'centre 'small))
(if (>= (said) 2)
  (begin
    (frame 140 76 44 44 'warm 2)
    (text 160 190 "median: 5 dollars" 'centre 'body 'bold)))
```

---

## An even count

With an even number of values, there is no single middle. Then the
median is halfway between the middle two.

Take four test scores: 60, 70, 80 and 90. The middle two are 70
and 80.

Halfway between them is 75. So the median score is 75.

```figure
(still
  (for-range 0 4
    (lambda (i) (frame (+ 66 (* 50 i)) 70 40 36 'ink 1)))
  (text 86 94 "60" 'centre 'body)
  (text 136 94 "70" 'centre 'body)
  (text 186 94 "80" 'centre 'body)
  (text 236 94 "90" 'centre 'body))
(if (>= (said) 1)
  (begin
    (frame 112 66 98 44 'warm 2)
    (text 160 140 "no single middle" 'centre 'small)))
(if (>= (said) 2) (text 160 180 "halfway: 75" 'centre 'body 'bold))
```

---

## An outlier

An outlier is a value far from the rest. Say a sixth friend joins the
lunch and spends 70 dollars.

Now the total is 100 dollars, shared over 6 friends. The mean jumps to
about 16 dollars and 67 cents.

The median? In order: 4, 5, 5, 6, 10, 70. The middle two are 5 and 6,
so the median is 5 dollars and 50 cents. It hardly moved.

```figure
(still
  (line 30 140 290 140 'ink 1.5)
  (text 30 160 "0" 'centre 'small)
  (text 117 160 "25" 'centre 'small)
  (text 205 160 "50" 'centre 'small)
  (text 275 160 "70" 'centre 'small))
(define (sx v) (+ 30 (* 3.5 v)))
(circle (sx 4) 128 5 'grey)
(circle (sx 5) 128 5 'grey)
(circle (sx 5) 116 5 'grey)
(circle (sx 6) 104 5 'grey)
(circle (sx 10) 128 5 'grey)
(circle (sx 70) 128 5 'bad)
(if (>= (said) 1)
  (begin
    (line (sx 16.67) 80 (sx 16.67) 144 'warm 2)
    (text (sx 16.67) 72 "mean 16.67" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (line (sx 5.5) 90 (sx 5.5) 144 'ink 1)
    (text 30 196 "median 5.50" 'small 'bold)))
```

---

## Why one moves and one stays

Why such a difference? The mean uses the size of every value. One huge
value adds a lot to the total, so it drags the mean up.

The median uses only the order. The 70 is just "the biggest". It would
be the biggest at 11 dollars or at 1,000, and the median would not
change.

So when there are outliers, the median often shows a typical value
better. Most of these friends spent about 5 dollars, not 17.

```figure
(still (text 160 40 "mean: every size counts" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 90 "median: only the order" 'centre 'small)
    (text 160 116 "70 or 1,000: still the biggest" 'centre 'small)))
(if (>= (said) 2) (text 160 180 "typical: about 5, not 17" 'centre 'body 'bold))
```

---

## One example, slowly

Let's take one slowly. Four players score 2, 3, 3 and 12 points.

First the mean. The total is 2 plus 3 plus 3 plus 12, which is 20.
Divide by 4: the mean is 5.

Then the median. The values are already in order. The middle two are 3
and 3, so the median is 3.

Mean 5, median 3. Three of the four players scored 3 or less. The one
score of 12 pulled the mean up.

```figure
(still (text 160 44 "2, 3, 3, 12" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 96 "mean: 20 / 4 = 5" 'centre 'body))
(if (>= (said) 2) (text 160 130 "median: 3 and 3, so 3" 'centre 'body))
(if (>= (said) 3) (text 160 190 "the 12 pulls the mean up" 'centre 'small 'bold))
```

---

## In the news

Now picture a small firm where the boss earns far more than everyone
else. A report says "the average worker here earns a lot", using the
mean. The boss's pay drags that mean above what nearly everyone earns.

The same goes for house prices. In a made-up village, most homes cost
about 200,000 dollars, and one mansion costs 9 million. The mean is
pulled up; the median stays near the typical home.

So when you see "average", ask: mean or median? And is there an
outlier?

```figure
(still (line 30 150 290 150 'ink 1.5))
(for-range 0 7
  (lambda (i) (rect (+ 40 (* 22 i)) 130 16 20 'grey)))
(rect 220 70 50 80 'bad)
(if (>= (said) 1) (text 245 172 "mansion" 'centre 'small))
(if (>= (said) 2) (text 160 205 "mean or median? an outlier?" 'centre 'small 'bold))
```

---

## In short

The mean adds and divides. It is the fair share, and it is right for
totals.

The median takes the middle. It shows a typical value, even with
outliers.

Outliers pull the mean but hardly move the median. Next, you will
practise finding both.

```figure
(still (text 160 60 "mean: add and divide" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 110 "median: the middle" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 170 "outliers pull the mean" 'centre 'small))
```

```sources
(source "Freedman, Pisani and Purves, Statistics (4th ed., 2007)")
```
