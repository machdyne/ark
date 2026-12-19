# Line charts

```lesson
(objective "Read a line chart and describe how something changes over time.")
(minutes 20)
(keywords "line chart" "trend")
```

You can read a line chart and say how something changed over time.

A **line chart** shows how a value changes over time. Each point is one value; a line joins the points in time order. Time goes along the bottom axis, the value up the side. This scale starts at 2, not 0, so read the numbers, not just the height.

```figure
(nu2-line '(("Jan" 3.2) ("Feb" 3.0) ("Mar" 3.4) ("Apr" 3.6) ("May" 3.8) ("Jun" 3.6)) 2 4 0.2)
(text 160 16 "Price of a gallon of fuel (\$), made up" 'centre 'small 'bold)
```

```check
(number
  (ask "What was the price in April, in dollars?")
  (answer 3.6) (unit "dollars")
  (wrong-if 3.8 "3.8 is May. April is the 4th point.")
  (wrong-if 3.4 "3.4 is March. April is the 4th point, on the 3.6 line.")
  (hint "Find April along the bottom, go up to the point, then across to the scale."))
```

---

## Up, down, flat

The direction of the line tells the story: a line going up means the value rose; going down, it fell; flat, it stayed the same. The steeper the line, the faster the change.

```check
(choice
  (ask "Between which two months did the price fall?")
  (right "January to February, and May to June" (true "3.0 < 3.2"))
  (wrong "February to March"
    "The line goes up from February to March: 3.0 to 3.4. A fall is a line going down.")
  (wrong "It never fell"
    "Look at January to February: the line goes down from 3.2 to 3.0.")
  (hint "Look for the parts where the line goes down."))
```

---

## The trend

A **trend** is the general direction over the whole chart, looking past small ups and downs. Here the price fell once and rose more, so the trend is upward.

```check
(choice
  (ask "What is the trend from January to June?")
  (right "Upward: the price rose overall, from 3.2 to 3.6" (true "3.6 > 3.2"))
  (wrong "Downward, because it fell in June"
    "One fall at the end does not decide the trend. Over the 6 months the price went from 3.2 to 3.6, mostly rising.")
  (wrong "No trend, because it went up and down"
    "Most charts go up and down a little. The trend is the overall direction: here, up.")
  (hint "Compare the start and the end, and the general direction between."))
```

---

## A worked example

```figure
(nu2-line '(("Mon" 40) ("Tue" 55) ("Wed" 50) ("Thu" 70) ("Fri" 85)) 0 100 10)
(text 160 16 "Visitors to a shop (made up)" 'centre 'small 'bold)
```

```example
(example
  (problem "By how much did visitors go up from Monday to Friday?")
  (step "Monday: 40. Friday: 85 (halfway between 80 and 90).")
  (step "85 - 40 = 45.")
  (answer "Up by 45 visitors."))
```

```check
(number
  (ask "Now you: by how much did visitors go up from Wednesday to Thursday?")
  (answer 20) (unit "visitors") (from "70 - 50")
  (wrong-if 120 "That adds them. Going up by is a difference: 70 - 50.")
  (hint "Wednesday 50, Thursday 70."))
```

---

## Practice

```figure
(nu2-line '(("Mon" 40) ("Tue" 55) ("Wed" 50) ("Thu" 70) ("Fri" 85)) 0 100 10)
(text 160 16 "Visitors to a shop (made up)" 'centre 'small 'bold)
```

```check
(choice
  (ask "Between which two days did visitors rise the fastest?")
  (right "Wednesday to Thursday, up 20" (true "70 - 50 = 20"))
  (wrong "Monday to Tuesday, up 15"
    "Up 15 is less than Wednesday to Thursday, which is up 20. The steepest part of the line is the fastest rise.")
  (wrong "Thursday to Friday, up 15"
    "Thursday to Friday is up 15. Wednesday to Thursday is steeper: up 20.")
  (hint "Look for the steepest part going up."))
```

```check
(choice
  (ask "Which would a line chart show well?")
  (right "A child's height measured every year")
  (wrong "The favorite fruit of 30 people"
    "Fruits are not in time order, so a line joining them means nothing. A bar chart suits that.")
  (wrong "The number of red, blue and green cars in a lot"
    "Colors have no order in time. A line chart is for a value that changes over time.")
  (hint "A line chart is for change over time."))
```

A line chart shows a value over time: read each point against the scale, and look at the overall direction for the trend.

# Lecture

## A value over time

A line chart shows how one value changes over time. Time runs along
the bottom. The value goes up the side.

Each point is one value, measured once. A line joins the points in
time order, so your eye can follow the change.

This one shows the members of a made-up swimming club, counted at the
start of each month.

```figure
(still
  (nu2-axis 100 180 20)
  (text 62 212 "Jan" 'centre 'small) (text 102 212 "Feb" 'centre 'small)
  (text 142 212 "Mar" 'centre 'small) (text 182 212 "Apr" 'centre 'small)
  (text 222 212 "May" 'centre 'small) (text 262 212 "Jun" 'centre 'small))
(if (>= (said) 1)
  (begin
    (for-each (lambda (p) (circle (car p) (cadr p) 3.5 'ink))
      '((62 157.5) (102 125.6) (142 136.25) (182 93.75) (222 61.9) (262 72.5)))
    (path '(62 157.5 102 125.6 142 136.25 182 93.75 222 61.9 262 72.5) 'ink 2)))
(if (>= (said) 2) (text 60 48 "swim club members (made up)" 'left 'small 'bold))
```

---

## Reading a point

To read a point, find its month along the bottom. Go up to the point,
then across to the scale.

April's point sits halfway between the lines for 140 and 160. So in
April the club had 150 members.

```figure
(still
  (nu2-axis 100 180 20)
  (text 62 212 "Jan" 'centre 'small) (text 102 212 "Feb" 'centre 'small)
  (text 142 212 "Mar" 'centre 'small) (text 182 212 "Apr" 'centre 'small)
  (text 222 212 "May" 'centre 'small) (text 262 212 "Jun" 'centre 'small)
  (for-each (lambda (p) (circle (car p) (cadr p) 3.5 'ink))
    '((62 157.5) (102 125.6) (142 136.25) (182 93.75) (222 61.9) (262 72.5)))
  (path '(62 157.5 102 125.6 142 136.25 182 93.75 222 61.9 262 72.5) 'ink 2))
(arrow 182 198 182 99 'warm 2)
(if (>= (said) 1)
  (begin
    (arrow 178 93.75 56 93.75 'warm 2)
    (text 120 86 "150" 'centre 'small 'bold)))
```

---

## Up, down, flat

The direction of the line tells the story. Going up, the value rose.
Going down, it fell. Flat, it stayed the same.

The steeper the line, the faster the change. The steepest climb here is
March to April: up 20 members in a month.

And there are two small dips, February to March and May to June: down
5 members each time.

```figure
(still
  (nu2-axis 100 180 20)
  (text 62 212 "Jan" 'centre 'small) (text 102 212 "Feb" 'centre 'small)
  (text 142 212 "Mar" 'centre 'small) (text 182 212 "Apr" 'centre 'small)
  (text 222 212 "May" 'centre 'small) (text 262 212 "Jun" 'centre 'small)
  (for-each (lambda (p) (circle (car p) (cadr p) 3.5 'ink))
    '((62 157.5) (102 125.6) (142 136.25) (182 93.75) (222 61.9) (262 72.5)))
  (path '(62 157.5 102 125.6 142 136.25 182 93.75 222 61.9 262 72.5) 'ink 2))
(if (>= (said) 1)
  (begin
    (line 142 136.25 182 93.75 'warm 5)
    (text 200 140 "up 20" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (line 102 125.6 142 136.25 'bad 4)
    (line 222 61.9 262 72.5 'bad 4)
    (text 120 160 "down 5" 'centre 'small)))
```

---

## The trend

A trend is the general direction over the whole chart, looking past
the small ups and downs.

The club grew from 120 members in January to 160 in June. It dipped
twice, but it rose much more. The trend is upward.

A single dip at the end does not reverse the trend. Look at the whole
chart, not just the last step.

```figure
(still
  (nu2-axis 100 180 20)
  (text 62 212 "Jan" 'centre 'small) (text 102 212 "Feb" 'centre 'small)
  (text 142 212 "Mar" 'centre 'small) (text 182 212 "Apr" 'centre 'small)
  (text 222 212 "May" 'centre 'small) (text 262 212 "Jun" 'centre 'small)
  (for-each (lambda (p) (circle (car p) (cadr p) 3.5 'ink))
    '((62 157.5) (102 125.6) (142 136.25) (182 93.75) (222 61.9) (262 72.5)))
  (path '(62 157.5 102 125.6 142 136.25 182 93.75 222 61.9 262 72.5) 'ink 2))
(if (>= (said) 1)
  (begin
    (arrow 62 165 262 80 'warm 3)
    (text 220 150 "trend: up" 'centre 'body 'bold)))
(if (>= (said) 2) (ring 262 72.5 9 'ink 2))
```

---

## Watch the scale

Look at the side. This scale starts at 100, not at 0. That makes the
changes look bigger than they are.

On that chart, June's point stood three times as high above the
bottom as January's. Drawn from 0, the same numbers make a much
gentler line. In fact the club grew by a third.

Neither chart is wrong. But read the numbers on the scale, not just
the height of the line.

```figure
(still
  (text 62 212 "Jan" 'centre 'small) (text 102 212 "Feb" 'centre 'small)
  (text 142 212 "Mar" 'centre 'small) (text 182 212 "Apr" 'centre 'small)
  (text 222 212 "May" 'centre 'small) (text 262 212 "Jun" 'centre 'small))
(if (= (said) 0)
  (begin
    (nu2-axis 100 180 20)
    (path '(62 157.5 102 125.6 142 136.25 182 93.75 222 61.9 262 72.5) 'ink 2)
    (text 200 170 "from 100" 'centre 'small 'bold)))
(if (>= (said) 1)
  (begin
    (nu2-axis 0 180 60)
    (path '(62 86.7 102 72.5 142 77.2 182 58.3 222 44.2 262 48.9) 'ink 2)
    (text 200 140 "from 0" 'centre 'small 'bold)))
(if (>= (said) 2) (text 200 165 "read the numbers" 'centre 'small))
```

---

## An example, slowly

By how much did the club grow from January to June?

Read the two points. January is on the line for 120, and June is on
the line for 160.

Take away: 160 take away 120 is 40 members.

Compared with the 120 it started with, 40 is a third. So the club grew
by a third in five months.

```figure
(still
  (nu2-axis 100 180 20)
  (text 62 212 "Jan" 'centre 'small) (text 102 212 "Feb" 'centre 'small)
  (text 142 212 "Mar" 'centre 'small) (text 182 212 "Apr" 'centre 'small)
  (text 222 212 "May" 'centre 'small) (text 262 212 "Jun" 'centre 'small)
  (for-each (lambda (p) (circle (car p) (cadr p) 3.5 'ink))
    '((62 157.5) (102 125.6) (142 136.25) (182 93.75) (222 61.9) (262 72.5)))
  (path '(62 157.5 102 125.6 142 136.25 182 93.75 222 61.9 262 72.5) 'ink 2))
(if (>= (said) 1)
  (begin
    (ring 62 157.5 8 'warm 2.5)
    (ring 262 72.5 8 'warm 2.5)))
(if (>= (said) 2) (text 215 150 "160 - 120 = 40" 'centre 'small 'bold))
(if (>= (said) 3) (text 215 172 "40 / 120 = 1/3" 'centre 'small))
```

---

## Between the points

The line joins the points, but only the points were measured. Nobody
counted the members in the middle of March.

The line helps your eye follow the change. It does not tell you what
happened between the counts.

```figure
(still
  (nu2-axis 100 180 20)
  (text 62 212 "Jan" 'centre 'small) (text 102 212 "Feb" 'centre 'small)
  (text 142 212 "Mar" 'centre 'small) (text 182 212 "Apr" 'centre 'small)
  (text 222 212 "May" 'centre 'small) (text 262 212 "Jun" 'centre 'small)
  (path '(62 157.5 102 125.6 142 136.25 182 93.75 222 61.9 262 72.5) 'grey 1.5))
(for-each (lambda (p) (circle (car p) (cadr p) 4.5 'ink))
  '((62 157.5) (102 125.6) (142 136.25) (182 93.75) (222 61.9) (262 72.5)))
(if (>= (said) 0) (text 162 140 "?" 'centre 'body 'bold))
(if (>= (said) 1) (text 170 165 "only the dots were counted" 'centre 'small))
```

---

## When to use a line chart

A line chart is for a value in time order: a child's height each
year, a bill each month, a price each week.

For things with no order in time, such as favorite fruits or car
colors, a line joining them means nothing. Use a bar chart instead.

```figure
(still
  (text 160 50 "line chart" 'centre 'body 'bold)
  (text 160 75 "a value over time" 'centre 'small)
  (path '(80 120 120 105 160 110 200 90 240 80) 'ink 2))
(if (>= (said) 1)
  (begin
    (text 160 150 "categories: bars" 'centre 'body 'bold)
    (rect 110 165 20 30 'cool) (rect 145 175 20 20 'cool) (rect 180 160 20 35 'cool)))
```

---

## In short

A line chart shows a value over time. Read each point against the
scale, and check where the scale starts.

The steepness shows how fast it changed. The trend is the overall
direction, past the small ups and downs.

Next, the practice: you will read a line chart yourself.

```figure
(still
  (text 160 70 "read the points" 'centre 'body 'bold)
  (text 160 92 "check where the scale starts" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 135 "steeper: faster" 'centre 'small)
    (text 160 157 "trend: the overall direction" 'centre 'small)))
```
