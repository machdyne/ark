# Bar charts

```lesson
(objective "Read values from a bar chart with a scale and compare bars.")
(minutes 20)
(keywords "chart" "bar chart" "axis")
```

You can read the numbers off a bar chart and compare them.

A **chart** is a picture of data. In a **bar chart**, each value is a bar, and the taller the bar, the bigger the value.

An **axis** is the line along one edge of a chart. The bottom axis says what each bar is. The side axis has a scale, like a measuring tool: read across from the top of a bar to the scale.

```figure
(nu2-bars '(("Jan" 140) ("Feb" 120) ("Mar" 90) ("Apr" 60)) 0 160 20 'cool)
(text 160 16 "Gas bill (\$), made up" 'centre 'small 'bold)
```

```check
(number
  (ask "What was the gas bill in February, in dollars?")
  (answer 120) (unit "dollars")
  (wrong-if 6 "6 counts the grid lines. Each line on this scale is worth 20: read the number on the scale.")
  (wrong-if 140 "140 is January. February is the second bar.")
  (hint "Find the February bar and read across to the scale."))
```

---

## Find the interval

As on any scale, find what each line is worth first. Here the scale counts 0, 20, 40 ...: every line is 20. A bar halfway between two lines is 10 more than the lower one.

```check
(number
  (ask "How much less was the bill in April than in January, in dollars?")
  (answer 80) (unit "dollars") (from "140 - 60")
  (wrong-if 200 "That adds them. How much less is a difference: 140 - 60.")
  (hint "January is 140, April is 60.")
  (hint "Take the smaller from the bigger."))
```

---

## Reading between lines

```figure
(nu2-bars '(("A" 35) ("B" 50) ("C" 15) ("D" 25)) 0 60 10 'warm)
(text 160 16 "Customers per hour at 4 checkouts" 'centre 'small 'bold)
```

The scale counts by 10. Bar A stops halfway between 30 and 40.

```check
(number
  (ask "How many customers an hour does checkout A take?")
  (answer 35) (unit "customers") (from "(30 + 40) / 2")
  (wrong-if 30 "The bar goes past 30: it stops halfway to 40. Halfway between 30 and 40 is 35.")
  (wrong-if 31 "Each line is worth 10 here, so halfway between 30 and 40 is 35, not 31.")
  (hint "Halfway between 30 and 40."))
```

---

## A worked example

```figure
(nu2-bars '(("A" 35) ("B" 50) ("C" 15) ("D" 25)) 0 60 10 'warm)
(text 160 16 "Customers per hour at 4 checkouts" 'centre 'small 'bold)
```

```example
(example
  (problem "How many customers an hour do all 4 checkouts take together?")
  (step "Read each bar: A 35, B 50, C 15, D 25.")
  (step "Add: 35 + 50 + 15 + 25.")
  (answer "125 customers an hour."))
```

```check
(number
  (ask "Now you: how many times as many customers does B take as C? (B divided by C, to the nearest tenth)")
  (answer 3.3) (within 0.05) (from "50 / 15")
  (wrong-if 35 "That is the difference, 50 - 15. The question asks how many times as many: divide.")
  (hint "B is 50 and C is 15.")
  (hint "50 / 15."))
```

---

## Practice

```figure
(nu2-bars '(("Jan" 140) ("Feb" 120) ("Mar" 90) ("Apr" 60)) 0 160 20 'cool)
(text 160 16 "Gas bill (\$), made up" 'centre 'small 'bold)
```

```check
(choice
  (ask "Before you read any bar, what should you look at first on a bar chart?")
  (right "The title and the scale on the side axis")
  (wrong "The tallest bar"
    "The tallest bar shows the biggest value, but you cannot say how big until you know what the scale counts by and what the chart is about.")
  (wrong "The colors or patterns of the bars"
    "Patterns tell bars apart, but the numbers come from the scale, and the title tells you what they measure.")
  (hint "What tells you what the bars stand for and how much they are worth?"))
```

```check
(number
  (ask "On the gas bill chart, what was the mean monthly bill for the 4 months, in dollars?")
  (answer 102.5) (unit "dollars") (from "(140 + 120 + 90 + 60) / 4")
  (wrong-if 410 "410 is the total. Divide by the 4 months.")
  (hint "Jan 140, Feb 120, Mar 90, Apr 60.")
  (hint "Add and divide by 4."))
```

To read a bar chart, read the title, find what each line on the scale is worth, and read across from the top of each bar.

# Lecture

## A picture of data

A chart is a picture of data. You meet charts on bills, in the news,
and in reports at work.

In a bar chart, each value is a bar. The taller the bar, the bigger
the value.

This one shows four months of a made-up gas bill. At a glance, you can
see the bill fell each month from January to April. That is what a
chart is for: the shape of the data, before the numbers.

```figure
(still (nu2-bars '(("Jan" 140) ("Feb" 120) ("Mar" 90) ("Apr" 60)) 0 160 20 'cool))
(if (>= (said) 2) (text 290 46 "gas bill, made up" 'right 'small 'bold))
```

---

## The two axes

An axis is a line along one edge of a chart. This chart has two.

The bottom axis says what each bar is. Here, each bar is a month.

The side axis has a scale, just like a measuring tool. It tells you
how much each bar is worth.

```figure
(still
  (nu2-bars '(("Jan" 140) ("Feb" 120) ("Mar" 90) ("Apr" 60)) 0 160 20 'cool)
  (text 290 46 "gas bill, made up" 'right 'small 'bold))
(if (>= (said) 1) (line 52 200 298 200 'warm 3))
(if (>= (said) 2) (line 52 26 52 200 'warm 3))
```

---

## Read the title first

Before you read any bar, read the title. It tells you what the bars
measure, and in what unit.

Then look at the scale on the side. Only then look at the bars.

The tallest bar shows the biggest value. But until you know the title
and the scale, you cannot say what that value is.

```figure
(still
  (nu2-bars '(("Jan" 140) ("Feb" 120) ("Mar" 90) ("Apr" 60)) 0 160 20 'cool)
  (text 290 46 "gas bill, made up" 'right 'small 'bold))
(frame 166 32 130 20 'warm 1.5)
(if (>= (said) 1) (frame 22 24 28 182 'warm 1.5))
```

---

## Find the interval

As on any scale, find what each line is worth. The numbers go 0, 20,
40, and so on.

So every line is worth 20. A bar that stops halfway between two lines
is 10 more than the lower one.

A common slip is to count the lines instead. February's bar reaches the
sixth line, but its value is 120, not 6.

```figure
(still (nu2-bars '(("Jan" 140) ("Feb" 120) ("Mar" 90) ("Apr" 60)) 0 160 20 'cool))
(line 52 200 52 178.75 'warm 4)
(if (>= (said) 1) (text 290 46 "each line: 20" 'right 'small 'bold))
(if (>= (said) 2) (text 290 66 "120, not 6" 'right 'small))
```

---

## Reading a bar

To read a bar, go to its top. Then read straight across to the scale.

February's bar stops level with 120. So the February bill was 120.

Use a ruler, or the edge of a sheet of paper, if it helps. Reading
across by eye can slip up or down a line.

```figure
(still (nu2-bars '(("Jan" 140) ("Feb" 120) ("Mar" 90) ("Apr" 60)) 0 160 20 'cool))
(arrow 122 72.5 56 72.5 'ink 1.5)
(if (>= (said) 1) (text 290 46 "Feb: 120" 'right 'body 'bold))
```

---

## Between the lines

Here is a chart of customers per hour at four checkouts. Its scale
counts by 10.

Bar A stops between two lines: 30 and 40. It stops halfway, so read
halfway: 35 customers an hour.

Do not read it as 31. Each line is worth 10, so halfway between 30 and
40 is 5 more than 30.

```figure
(still
  (nu2-bars '(("A" 35) ("B" 50) ("C" 15) ("D" 25)) 0 60 10 'warm)
  (text 290 46 "customers per hour" 'right 'small 'bold))
(if (>= (said) 1)
  (begin
    (line 52 100.8 102 100.8 'ink 2)
    (text 290 74 "A: 35" 'right 'body 'bold)))
(if (>= (said) 2) (text 290 106 "not 31" 'right 'small))
```

---

## Comparing bars

Charts are made for comparing. Checkout B takes 50 customers an hour,
and checkout D takes 25.

How many more does B take? Take one from the other: 50 take away 25 is
25 more.

How many times as many? Divide: 50 divided by 25 is 2. B takes twice
as many as D. Take away for how many more; divide for how many times.

```figure
(still
  (nu2-bars '(("A" 35) ("B" 50) ("C" 15) ("D" 25)) 0 60 10 'warm)
  (text 290 46 "customers per hour" 'right 'small 'bold))
(line 162 58 288 58 'ink 1)
(if (>= (said) 1)
  (begin
    (line 288 58 288 129 'ink 2.5)
    (text 280 104 "25 more" 'right 'small)))
(if (>= (said) 2) (text 280 76 "50 / 25 = 2" 'right 'small 'bold))
```

---

## Adding bars up

You can also add bars together. How many customers an hour do all four
checkouts take?

Read each bar first: 35, 50, 15 and 25.

Then add: 35 and 50 make 85. Add 15: 100. Add 25: 125 customers an
hour in all.

```figure
(still
  (nu2-bars '(("A" 35) ("B" 50) ("C" 15) ("D" 25)) 0 60 10 'warm)
  (text 290 46 "customers per hour" 'right 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 82 96 "35" 'centre 'small)
    (text 142 52 "50" 'centre 'small)
    (text 202 152 "15" 'centre 'small)
    (text 262 124 "25" 'centre 'small)))
(if (>= (said) 2) (text 290 76 "total: 125" 'right 'body 'bold))
```

---

## In short

To read a bar chart, read the title first, then the scale.

Find what each line on the scale is worth. Then read straight across
from the top of each bar. To compare two bars, take away for how many
more, and divide for how many times.

Next, the practice: gas bills and checkouts.

```figure
(still (text 160 70 "reading a bar chart" 'centre 'body 'bold))
(text 160 106 "1: the title, then the scale" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 128 "2: what each line is worth" 'centre 'small)
    (text 160 150 "3: across from the top of the bar" 'centre 'small)))
```
