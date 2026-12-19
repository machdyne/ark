# Comparing with bars

```lesson
(objective "Read a grouped bar chart with a key.")
(minutes 20)
(keywords "key (of a chart)" "grouped bar chart")
```

You can read a bar chart that compares two sets of data side by side.

A **grouped bar chart** puts two or more bars side by side for each item, so you can compare them. A **key** (or legend) says which pattern stands for which set of data.

This made-up chart shows a small café's sales of hot and cold drinks each season.

```figure
(nu2-bars2 '(("Win" 80 20) ("Spr" 60 40) ("Sum" 30 90) ("Fall" 70 30)) 100 20 'warm 'cool)
(nu2-key 236 13 '(("Hot" warm) ("Cold" cool)))
(caption "Drinks sold per day")
```

```check
(number
  (ask "How many cold drinks a day were sold in summer?")
  (answer 90) (unit "drinks")
  (wrong-if 30 "30 is the hot drinks in summer. Look at the key: cold drinks have the pattern shown beside Cold.")
  (hint "Find the cold-drink pattern in the key.")
  (hint "Find that bar in the summer group."))
```

---

## Comparing within a group

In each group, compare the two bars to see which is bigger and by how much.

```figure
(nu2-bars2 '(("Win" 80 20) ("Spr" 60 40) ("Sum" 30 90) ("Fall" 70 30)) 100 20 'warm 'cool)
(nu2-key 236 13 '(("Hot" warm) ("Cold" cool)))
```

```check
(number
  (ask "In spring, how many more hot drinks than cold drinks were sold each day?")
  (answer 20) (unit "drinks") (from "60 - 40")
  (wrong-if 100 "That adds them. How many more is the difference: 60 - 40.")
  (hint "Spring: hot 60, cold 40."))
```

---

## Comparing across groups

You can also follow one pattern across the groups to see how it changes.

```check
(choice
  (ask "What happens to hot-drink sales from winter to summer?")
  (right "They fall, from 80 to 30" (true "80 > 30"))
  (wrong "They rise, from 20 to 90"
    "Those are the cold drinks. Follow the hot-drink pattern in the key: 80, 60, 30.")
  (wrong "They stay the same"
    "Read the hot bar in each season: 80 in winter, 30 in summer. They change a lot.")
  (hint "Follow only the hot-drink bars."))
```

---

## A worked example

```example
(example
  (problem "In which season were the most drinks sold in all?")
  (step "Winter: 80 + 20 = 100.")
  (step "Spring: 60 + 40 = 100. Fall: 70 + 30 = 100.")
  (step "Summer: 30 + 90 = 120.")
  (answer "Summer, with 120 drinks a day."))
```

```check
(number
  (ask "Now you: what fraction of fall's drinks were hot? Give a decimal.")
  (answer 0.7) (from "70 / (70 + 30)")
  (wrong-if 2.33 "That is hot divided by cold. Divide hot by the total: 70 / 100.")
  (hint "Fall: 70 hot out of 100 in all."))
```

---

## Practice

```figure
(nu2-bars2 '(("Win" 80 20) ("Spr" 60 40) ("Sum" 30 90) ("Fall" 70 30)) 100 20 'warm 'cool)
(nu2-key 236 13 '(("Hot" warm) ("Cold" cool)))
```

```check
(choice
  (ask "A grouped bar chart has no key. What is the problem?")
  (right "You cannot tell which bar in each group is which set of data")
  (wrong "You cannot read the values"
    "The scale still gives the values. Without a key, you just do not know which bar stands for what.")
  (wrong "Nothing; the key is only decoration"
    "The key is what tells the bars in each group apart. Without it, the chart cannot be read.")
  (hint "What does a key do?"))
```

```check
(number
  (ask "What is the mean number of cold drinks per day over the 4 seasons?")
  (answer 45) (unit "drinks") (from "(20 + 40 + 90 + 30) / 4")
  (wrong-if 180 "180 is the total. Divide by the 4 seasons.")
  (hint "Cold: 20, 40, 90, 30."))
```

In a grouped bar chart, use the key to tell the bars apart, then compare within each group or follow one pattern across the groups.

# Lecture

## Two sets side by side

A plain bar chart shows one set of data. Often you want to compare
two: this year and last, your bills and a neighbor's, hot drinks and
cold.

A grouped bar chart puts two bars side by side for each item. Here, a
made-up shop's sales of umbrellas and sun hats, in each season of one
year.

```figure
(still
  (nu2-axis 0 80 20)
  (let ((grp (lambda (i name a b)
               (let ((x (+ 60 (* i 60))) (ta (nu2-y a 0 80)) (tb (nu2-y b 0 80)))
                 (rect x ta 22 (- 200 ta) 'warm) (frame x ta 22 (- 200 ta) 'ink 1)
                 (rect (+ x 22) tb 22 (- 200 tb) 'cool) (frame (+ x 22) tb 22 (- 200 tb) 'ink 1)
                 (text (+ x 22) 212 name 'centre 'small)))))
    (grp 0 "Win" 50 10) (grp 1 "Spr" 40 30) (grp 2 "Sum" 20 70) (grp 3 "Fall" 60 20)))
(if (>= (said) 1) (nu2-key 70 45 '(("umbrellas" warm) ("sun hats" cool))))
```

---

## The key

The key, sometimes called a legend, says which pattern stands for
which set of data. Read it first.

Here the dense pattern is umbrellas and the light one is sun hats. So
in summer, the tall bar is sun hats: 70 of them.

Without a key, you could read every bar and still not know what it
meant.

```figure
(still
  (nu2-axis 0 80 20)
  (let ((grp (lambda (i name a b)
               (let ((x (+ 60 (* i 60))) (ta (nu2-y a 0 80)) (tb (nu2-y b 0 80)))
                 (rect x ta 22 (- 200 ta) 'warm) (frame x ta 22 (- 200 ta) 'ink 1)
                 (rect (+ x 22) tb 22 (- 200 tb) 'cool) (frame (+ x 22) tb 22 (- 200 tb) 'ink 1)
                 (text (+ x 22) 212 name 'centre 'small)))))
    (grp 0 "Win" 50 10) (grp 1 "Spr" 40 30) (grp 2 "Sum" 20 70) (grp 3 "Fall" 60 20)))
(if (< (said) 2) (nu2-key 70 45 '(("umbrellas" warm) ("sun hats" cool))))
(if (= (said) 0) (frame 66 32 90 32 'ink 2.5))
(if (= (said) 1)
  (begin
    (frame 200 49 26 153 'ink 3)
    (line 52 51.25 200 51.25 'ink 1)))
(if (>= (said) 2) (text 110 50 "which is which?" 'centre 'small 'bold))
```

---

## Between the lines

To read a bar, go across from its top to the scale. The scale here is
marked every 20.

The spring sun hats bar stops halfway between 20 and 40. So it stands
for 30.

```figure
(still
  (nu2-axis 0 80 20)
  (let ((grp (lambda (i name a b)
               (let ((x (+ 60 (* i 60))) (ta (nu2-y a 0 80)) (tb (nu2-y b 0 80)))
                 (rect x ta 22 (- 200 ta) 'warm) (frame x ta 22 (- 200 ta) 'ink 1)
                 (rect (+ x 22) tb 22 (- 200 tb) 'cool) (frame (+ x 22) tb 22 (- 200 tb) 'ink 1)
                 (text (+ x 22) 212 name 'centre 'small)))))
    (grp 0 "Win" 50 10) (grp 1 "Spr" 40 30) (grp 2 "Sum" 20 70) (grp 3 "Fall" 60 20))
  (nu2-key 70 45 '(("umbrellas" warm) ("sun hats" cool))))
(if (>= (said) 1)
  (begin
    (frame 140 134 26 68 'ink 3)
    (line 52 136.25 140 136.25 'ink 1.5)
    (text 153 126 "30" 'centre 'small 'bold)))
```

---

## Within a group

In each group, compare the two bars: which is bigger, and by how much?

In spring, the shop sold 40 umbrellas and 30 sun hats. That is 10 more
umbrellas than hats.

How many more is a difference: take away. Adding, 40 plus 30, gives
70, which answers a different question: how many in all.

```figure
(still
  (nu2-axis 0 80 20)
  (let ((grp (lambda (i name a b)
               (let ((x (+ 60 (* i 60))) (ta (nu2-y a 0 80)) (tb (nu2-y b 0 80)))
                 (rect x ta 22 (- 200 ta) 'warm) (frame x ta 22 (- 200 ta) 'ink 1)
                 (rect (+ x 22) tb 22 (- 200 tb) 'cool) (frame (+ x 22) tb 22 (- 200 tb) 'ink 1)
                 (text (+ x 22) 212 name 'centre 'small)))))
    (grp 0 "Win" 50 10) (grp 1 "Spr" 40 30) (grp 2 "Sum" 20 70) (grp 3 "Fall" 60 20))
  (nu2-key 70 45 '(("umbrellas" warm) ("sun hats" cool))))
(frame 117 112 50 90 'ink 3)
(if (>= (said) 1) (text 258 36 "40 - 30 = 10" 'centre 'small 'bold))
(if (>= (said) 2) (text 258 52 "not 40 + 30" 'centre 'small))
```

---

## Across the groups

You can also follow one pattern from group to group, to see how it
changes.

Umbrellas go 50, 40, 20, then 60: they dip in summer and do best in
fall.

Sun hats go the other way: 10, 30, then 70 in summer, and down to 20
in fall.

```figure
(still
  (nu2-axis 0 80 20)
  (let ((grp (lambda (i name a b)
               (let ((x (+ 60 (* i 60))) (ta (nu2-y a 0 80)) (tb (nu2-y b 0 80)))
                 (rect x ta 22 (- 200 ta) 'warm) (frame x ta 22 (- 200 ta) 'ink 1)
                 (rect (+ x 22) tb 22 (- 200 tb) 'cool) (frame (+ x 22) tb 22 (- 200 tb) 'ink 1)
                 (text (+ x 22) 212 name 'centre 'small)))))
    (grp 0 "Win" 50 10) (grp 1 "Spr" 40 30) (grp 2 "Sum" 20 70) (grp 3 "Fall" 60 20))
  (nu2-key 70 45 '(("umbrellas" warm) ("sun hats" cool))))
(if (>= (said) 1)
  (begin
    (path '(71 93.75 131 115 191 157.5 251 72.5) 'ink 2.5)
    (circle 71 93.75 3.5 'ink) (circle 131 115 3.5 'ink)
    (circle 191 157.5 3.5 'ink) (circle 251 72.5 3.5 'ink)))
(if (>= (said) 2)
  (begin
    (path '(93 178.75 153 136.25 213 51.25 273 157.5) 'ink 1.5)
    (ring 93 178.75 3.5 'ink 1.5) (ring 153 136.25 3.5 'ink 1.5)
    (ring 213 51.25 3.5 'ink 1.5) (ring 273 157.5 3.5 'ink 1.5)))
```

---

## Totals

To compare whole groups, add the bars in each one.

Winter: 50 and 10 make 60. Spring: 70. Summer: 20 and 70 make 90.
Fall: 60 and 20 make 80. So summer was the shop's busiest season for
these two things.

```figure
(still
  (nu2-axis 0 80 20)
  (let ((grp (lambda (i name a b)
               (let ((x (+ 60 (* i 60))) (ta (nu2-y a 0 80)) (tb (nu2-y b 0 80)))
                 (rect x ta 22 (- 200 ta) 'warm) (frame x ta 22 (- 200 ta) 'ink 1)
                 (rect (+ x 22) tb 22 (- 200 tb) 'cool) (frame (+ x 22) tb 22 (- 200 tb) 'ink 1)
                 (text (+ x 22) 212 name 'centre 'small)))))
    (grp 0 "Win" 50 10) (grp 1 "Spr" 40 30) (grp 2 "Sum" 20 70) (grp 3 "Fall" 60 20))
  (nu2-key 70 45 '(("umbrellas" warm) ("sun hats" cool))))
(if (>= (said) 1)
  (begin
    (text 82 86 "60" 'centre 'small 'bold)
    (text 142 107 "70" 'centre 'small 'bold)
    (text 202 44 "90" 'centre 'small 'bold)
    (text 262 65 "80" 'centre 'small 'bold)))
```

---

## An example, slowly

In which season were umbrella and sun hat sales closest?

Find the difference in each group. Winter: 50 take away 10 is 40.
Spring: 40 take away 30 is 10.

Summer: 70 take away 20 is 50. Fall: 60 take away 20 is 40.

The smallest difference is 10, in spring. That is where the two bars
are nearly the same height, and you can see it at a glance.

```figure
(still
  (nu2-axis 0 80 20)
  (let ((grp (lambda (i name a b)
               (let ((x (+ 60 (* i 60))) (ta (nu2-y a 0 80)) (tb (nu2-y b 0 80)))
                 (rect x ta 22 (- 200 ta) 'warm) (frame x ta 22 (- 200 ta) 'ink 1)
                 (rect (+ x 22) tb 22 (- 200 tb) 'cool) (frame (+ x 22) tb 22 (- 200 tb) 'ink 1)
                 (text (+ x 22) 212 name 'centre 'small)))))
    (grp 0 "Win" 50 10) (grp 1 "Spr" 40 30) (grp 2 "Sum" 20 70) (grp 3 "Fall" 60 20))
  (nu2-key 70 45 '(("umbrellas" warm) ("sun hats" cool))))
(if (>= (said) 1)
  (begin
    (text 82 86 "40" 'centre 'small 'bold)
    (text 142 107 "10" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 202 44 "50" 'centre 'small 'bold)
    (text 262 65 "40" 'centre 'small 'bold)))
(if (>= (said) 3) (frame 117 112 50 90 'ink 3))
```

---

## Read the frame first

Before reading any bar, read the frame around it. The title says what
is counted, and for what time: a day, a month, a year.

The scale says the units. And the key says which bar is which.

```figure
(still (text 160 50 "before the bars" 'centre 'body 'bold))
(text 160 95 "title: what, and per what time?" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 125 "scale: what units?" 'centre 'small)
    (text 160 155 "key: which bar is which?" 'centre 'small)))
```

---

## In short

A grouped bar chart puts bars side by side, and the key tells them
apart.

Compare the bars within a group, follow one pattern across the groups,
or add each group for its total.

Next, the practice: you will read a chart of your own.

```figure
(still
  (text 160 70 "key first" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 115 "within a group: the difference" 'centre 'small)
    (text 160 137 "across groups: the change" 'centre 'small)
    (text 160 159 "add a group: its total" 'centre 'small)))
```
