# Percent and percentage points

```lesson
(objective "Tell a change in percent from a change in percentage points.")
(minutes 20)
(keywords "percentage point")
```

You can tell 2 very different ways of saying how much a percent
changed.

Suppose, with made-up numbers, 20% of students in a school walk to
school one year and 30% the next. How much did it go up?

- From 20% to 30% is a rise of 10 **percentage points**: the plain
  difference between 2 percents, 30 - 20.
- But 10 is half of 20, so the share of walkers grew by **50%**.

Both are true. They answer different questions.

```check
(number
  (ask "A team won 40% of its games last season and 50% this season. By how many percentage points did it rise?")
  (answer 10) (unit "points") (from "50 - 40")
  (wrong-if 25 "25% is the relative rise: 10 is a quarter of 40. Percentage points are the plain difference, 50 - 40.")
  (hint "Subtract the 2 percents."))
```

---

## The percent change

To find the percent change between 2 percents, divide the change in
points by where you started:

$$ (50 - 40) / 40 = 1/4 = 25% $$

So the team's win rate rose by 10 percentage points, which is a 25%
rise.

```check
(number
  (ask "Suppose a bus is on time 60% of the time, then 75%. By what percent did the on-time rate rise?")
  (answer 25) (unit "%") (from "(75 - 60) / 60 * 100")
  (wrong-if 15 "15 is the rise in percentage points. As a percent of the start: 15/60 = 25%.")
  (hint "The change is 15 points. Divide by 60."))
```

---

## Why it matters

A small number can be made to sound large. A rise from 2% to 3% is
only 1 percentage point, but it is a 50% rise. A headline may pick the
one that sounds more exciting.

When you read "up 50%", ask: "From what, to what?"

```check
(choice
  (ask "A made-up headline: \"Late trains up 100%!\" Late trains went from 1% to 2%. Which is the clearest way to say it?")
  (right "\"Late trains rose by 1 percentage point, from 1% to 2%.\"")
  (wrong "\"Late trains rose by 100 percentage points.\""
    "That would mean going from 1% to 101%, which is impossible. The rise is 1 point; 100% is the relative change.")
  (wrong "\"All trains are now late.\""
    "Doubling 1% gives 2%: 98 trains in 100 are still on time.")
  (hint "Give the start, the end, and the difference."))
```

---

## Worked example

```example
(example
  (problem "Suppose 8% of a town's shops sold bread last year and 12% this year. Give the change in points and in percent.")
  (step "Points: 12 - 8 = 4 percentage points.")
  (step "Percent: 4 / 8 = 1/2 = 50%.")
  (answer "Up 4 percentage points, which is a 50% rise."))
```

```example
(example
  (problem "Suppose a share falls from 50% to 40%. What is the change in percentage points?")
  (step "Subtract: 50 - 40.")
  (step (number (ask "How many percentage points down?") (answer 10) (from "50 - 40")
    (wrong-if 20 "20% is the relative fall: 10/50. In points, the fall is 50 - 40 = 10.")))
  (answer "Down 10 percentage points (a 20% fall)."))
```

---

## Practice

```check
(number
  (ask "Suppose a share rises from 5% to 15%. By how many percentage points?")
  (answer 10) (from "15 - 5")
  (wrong-if 200 "200% is the relative rise. The plain difference is 15 - 5 = 10 points.")
  (hint "Subtract."))
```

---

```check
(number
  (ask "Suppose a share rises from 5% to 15%. By what percent did it rise?")
  (answer 200) (unit "%") (from "(15 - 5) / 5 * 100")
  (wrong-if 10 "10 is the change in points. Divide it by the start, 5: 10/5 = 2, which is 200%.")
  (wrong-if 300 "15 is 300% of 5, but the rise is only 10, which is 200% of 5.")
  (hint "The rise is 10 points. 10 is how many times 5?"))
```

So: percentage points are the plain difference; a percent change
compares that difference with the start.

# Lecture

## One change, two numbers

Here is a made-up school. One year, twenty percent of its students walk
to school. The next year, thirty percent do.

How much did walking go up? One person says, "By ten." Another says,
"By fifty percent."

They are both right. They are answering two different questions. This
lesson is about telling them apart, because the news uses both.

```figure
(still (text 160 30 "students who walk" 'centre 'small 'bold))
(text 90 70 "year 1: 20%" 'centre 'body)
(if (>= (said) 0) (text 230 70 "year 2: 30%" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 90 130 "\"up 10\"" 'centre 'body 'bold)
    (text 230 130 "\"up 50%\"" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 190 "both true" 'centre 'small 'bold))
```

---

## Percentage points

The first answer is in percentage points. A change in points is the
plain difference between two percents: thirty minus twenty, which is
ten.

Picture a hundred students. Last year twenty walked. This year ten more
of every hundred walk.

So the share of walkers rose by ten percentage points. Points answer
the question: how much more of the whole?

```figure
(still (th-people 20 30 20 'grey))
(if (>= (said) 1)
  (for-range 20 30
    (lambda (i)
      (rect (+ 20 (* 16 (modulo i 10))) (+ 30 (* 16 (quotient i 10))) 14 14 'ink))))
(text 250 70 "20%" 'centre 'body)
(if (>= (said) 1) (text 250 110 "+ 10" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 250 150 "10 points" 'centre 'small 'bold)
    (text 250 170 "of the whole" 'centre 'small)))
```

---

## Percent change

The second answer is a percent change. It compares the change with
where you started.

The change was ten points. The start was twenty. Ten is half of
twenty. So the share of walkers grew by fifty percent.

Percent change answers a different question: how much bigger is it,
compared with before?

To find it, divide the change by the start, then multiply by a
hundred.

```figure
(still (text 160 36 "change / start" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 90 "10 / 20 = 1/2" 'centre 'body)
    (text 160 120 "= 50%" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 170 "compared with before" 'centre 'small))
(if (>= (said) 3) (text 160 200 "x 100 for a percent" 'centre 'small))
```

---

## A team's season

Try a second one. A team won forty percent of its games last season,
and fifty percent this season.

In points, that is fifty minus forty: up ten percentage points.

As a percent change, the change of ten is divided by the start, forty.
That is a quarter: a twenty-five percent rise.

The same ten points gave fifty percent for the walkers and twenty-five
percent for the team. The start was different.

```figure
(still (th-bars '(("last" 40) ("this" 50)) 0 100 'grey))
(if (>= (said) 1) (text 300 60 "+10 points" 'right 'small 'bold))
(if (>= (said) 2) (text 300 80 "10/40 = 25%" 'right 'small 'bold))
```

---

## Small numbers, big words

This is why it matters. A rise from two percent to three percent is
only one percentage point. But one is half of two, so it is also a
fifty percent rise.

The smaller the start, the bigger the percent change looks. From one
percent to two percent is a hundred percent rise: it doubled.

A headline writer may pick whichever sounds more exciting. "Late trains
up a hundred percent!" sounds like chaos.

But late trains went from one in a hundred to two in a hundred. Ninety
eight trains in every hundred are still on time.

```figure
(still (th-people 20 40 2 'ink))
(if (= (said) 0) (text 250 60 "2% to 3%" 'centre 'small 'bold))
(if (>= (said) 1) (text 250 60 "1% to 2%" 'centre 'small 'bold))
(if (>= (said) 1) (text 250 100 "1 point" 'centre 'small))
(if (>= (said) 1) (text 250 120 "= up 100%" 'centre 'small))
(if (>= (said) 2) (text 250 160 "\"chaos!\"" 'centre 'small 'bold))
(if (>= (said) 3) (text 250 200 "98 on time" 'centre 'small))
```

---

## Saying it clearly

How should that headline say it? The clearest way gives both ends: late
trains rose by one percentage point, from one percent to two.

Watch out for a mixed-up version: "up a hundred percentage points".
That would mean going from one percent to a hundred and one percent,
which is impossible.

Points go with the plain difference. Percent change goes with the
comparison. Do not swap the labels.

```figure
(still (frame 24 40 272 40 'ink 1))
(text 160 65 "up 1 point, from 1% to 2%" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 160 120 "\"up 100 points\"" 'centre 'small)
    (text 160 140 "1% + 100 = 101%: impossible" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 185 "points: the difference" 'centre 'small)
    (text 160 205 "percent: compared with start" 'centre 'small)))
```

---

## Bread, slowly

Here is a made-up town. Last year eight percent of its shops sold
bread. This year twelve percent do.

The change in points: twelve minus eight is four. Up four percentage
points.

The percent change: divide the four by the start, eight. Four eighths
is a half.

So the share of bread shops rose by four percentage points, which is a
fifty percent rise. Both numbers, and each with its own label.

```figure
(still (text 160 36 "8% to 12%" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 90 "12 - 8 = 4 points" 'centre 'body))
(if (>= (said) 2) (text 160 130 "4 / 8 = 1/2 = 50%" 'centre 'body))
(if (>= (said) 3) (text 160 185 "up 4 points: a 50% rise" 'centre 'small 'bold))
```

---

## Going down, and back up

The same works on the way down. A share falls from fifty percent to
forty. That is down ten points. Ten divided by fifty is a fifth, so it
is a twenty percent fall.

Now say it climbs back, from forty to fifty. Up ten points again. But
ten divided by forty is a quarter: a twenty-five percent rise.

The points are the same both ways. The percent change is not, because
the start has changed. That surprises a lot of people.

```figure
(still (text 160 36 "50% and 40%" 'centre 'body 'bold))
(text 40 90 "down:" 'small 'bold)
(text 100 90 "10 points, 10/50 = 20%" 'small)
(if (>= (said) 1)
  (begin
    (text 40 130 "up:" 'small 'bold)
    (text 100 130 "10 points, 10/40 = 25%" 'small)))
(if (>= (said) 2) (text 160 190 "the start decides the percent" 'centre 'small 'bold))
```

---

## From what, to what?

So when you read "up fifty percent", do not panic, and do not cheer
yet. Ask one question: from what, to what?

With the start and the end, you can work out both numbers yourself,
and decide how big the change really is.

Next, you will work out points and percent changes on your own.

```figure
(still (text 160 80 "From what, to what?" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 140 "points: end - start" 'centre 'small)
    (text 160 165 "percent: change / start" 'centre 'small)))
```
