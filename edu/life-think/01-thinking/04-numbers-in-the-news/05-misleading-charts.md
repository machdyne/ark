# Misleading charts

```lesson
(objective "Spot a cut axis and other tricks in a chart.")
(minutes 20)
(keywords "axis (of a chart)" "truncated axis")
```

You can see when a chart makes a small difference look big.

A bar chart has an **axis** (a line with numbers along it) that shows
the scale. The height of each bar should match its number from 0 up.

Suppose 2 made-up cafes sell 52 and 55 cakes a day. Tick the box to
start the axis at 50 instead of 0.

```figure
(define cut (toggle 'cut "Cut axis"))
(th-bars '(("Cafe A" 52) ("Cafe B" 55)) (if cut 50 0) 56 'grey)
(caption (if cut "Misleading: the axis starts at 50, not 0." "Axis from 0: B is a little more than A."))
```

```sources
(source "Huff, D. (1954), How to Lie with Statistics")
```

```check
(choice
  (ask "With the axis starting at 50, Cafe B's bar is about 2.5 times as tall. Does Cafe B sell about 2.5 times as many cakes?")
  (right "No: 55 is only about 6% more than 52")
  (wrong "Yes: the bar is 2.5 times as tall"
    "The bars start at 50, not 0, so their heights show only the part above 50: 2 and 5. The real numbers are 52 and 55.")
  (hint "Read the numbers, not the heights."))
```

---

## A truncated axis

An axis that starts above 0 is a **truncated axis** (cut short). It
can make small differences look large. It is not always wrong: a chart
of body temperatures from 36 to 40 degrees Celsius (about 97 to 104 degrees Fahrenheit), for example, need
not start at 0. But on a bar chart, where the bar's length stands for
its size, a cut axis misleads.

Always read the numbers on the axis before you compare bars.

```check
(number
  (ask "Cafe A sells 52 cakes and Cafe B 55. How many more does Cafe B sell?")
  (answer 3) (from "55 - 52")
  (hint "Subtract."))
```

---

## Other tricks

- **No axis numbers at all**: you cannot tell the size of anything.
- **Odd time spans**: a line chart that shows only a week when prices
  fell, but not the year when they rose.
- **Pictures that grow both ways**: a coin drawn twice as tall is also
  twice as wide, so it looks 4 times as big.

```check
(choice
  (ask "A chart shows a made-up shop's sales for only the 3 best months of the year. What is the problem?")
  (right "Picking a time span can hide the rest of the story")
  (wrong "3 months is too long"
    "Length is not the issue. Choosing only the best months leaves out the months that might tell a different story.")
  (wrong "There is no problem: the numbers are real"
    "The numbers can be true and the picture still misleading, because of what is left out.")
  (hint "What do you not see?"))
```

---

## Worked example

```example
(example
  (problem "A made-up chart shows 2 bars: 81 and 84 marks, with the axis from 80 to 85. The second bar looks 4 times as tall. How do they really compare?")
  (step "Above 80, the bars show 1 and 4: that is why one looks 4 times the other.")
  (step "The real values are 81 and 84: a difference of 3 marks.")
  (answer "Almost the same: 84 is only about 4% more than 81."))
```

---

## Practice

```check
(choice
  (ask "What should you look at first when you read a bar chart?")
  (right "Where the axis starts and what its numbers are")
  (wrong "Which bar is tallest"
    "Heights can mislead if the axis is cut. Check the axis numbers first.")
  (wrong "The colors"
    "Colors help tell bars apart, but they say nothing about size.")
  (hint "What gives the bars their meaning?"))
```

---

```check
(number
  (ask "A chart's axis starts at 90. Bars show 92 and 98. Above the axis start, the bars are 2 and 8 units tall. How many times as tall is the second bar?")
  (answer 4) (from "8 / 2")
  (wrong-if 1.07 "That compares the real values, 98/92. The question asks about the drawn heights, 8 and 2.")
  (hint "Divide the heights: 8 / 2."))
```

So: check where the axis starts, read the numbers, and ask what the
chart leaves out.

# Lecture

## Two cafes

Two made-up cafes sit on the same street. Cafe A sells 52 cakes a day.
Cafe B sells 55.

Here they are as a bar chart. The axis, the line with numbers on the
left, starts at 0. Each bar's height matches its number from 0 up.

B is a little ahead. The chart shows that honestly: the bars are almost
the same.

```figure
(define (bar x v lo hi lab)
  (let ((h (* 140 (/ (- v lo) (- hi lo)))))
    (rect x (- 180 h) 60 h 'grey)
    (frame x (- 180 h) 60 h 'ink 1)
    (text (+ x 30) (- 174 h) (fmt v 0) 'centre 'small)
    (text (+ x 30) 198 lab 'centre 'small)))
(if (>= (said) 1)
  (begin
    (line 70 30 70 180 'ink 1)
    (line 70 180 270 180 'ink 1.5)
    (text 64 184 "0" 'right 'small)
    (text 64 44 "56" 'right 'small)
    (bar 100 52 0 56 "Cafe A")
    (bar 190 55 0 56 "Cafe B")))
(if (= (said) 0) (text 160 110 "A: 52 cakes    B: 55 cakes" 'centre 'body))
(if (>= (said) 2) (text 160 215 "a little more" 'centre 'small 'bold))
```

---

## Cut the axis

Now watch the axis. Instead of 0, it starts at 50.

The numbers are the same. But now B's bar looks two and a half times
as tall as A's.

That is because the bars show only the part above 50: 2 for A, and 5
for B.

```figure
(define (bar x v lo hi lab)
  (let ((h (* 140 (/ (- v lo) (- hi lo)))))
    (rect x (- 180 h) 60 h 'grey)
    (frame x (- 180 h) 60 h 'ink 1)
    (text (+ x 30) (- 174 h) (fmt v 0) 'centre 'small)
    (text (+ x 30) 198 lab 'centre 'small)))
(define t (seconds))
(define lo (if (> (* 12 t) 50) 50 (* 12 t)))
(still
  (line 70 30 70 180 'ink 1)
  (line 70 180 270 180 'ink 1.5)
  (text 64 44 "56" 'right 'small))
(text 64 184 (fmt lo 0) 'right 'small 'bold)
(bar 100 52 lo 56 "Cafe A")
(bar 190 55 lo 56 "Cafe B")
(if (>= (said) 1)
  (text 160 215 (if (>= (said) 2) "above 50: only 2 and 5" "B looks 2.5 times as tall") 'centre 'small 'bold))
```

---

## Read the numbers

So go back to the numbers. 55 minus 52 is 3 cakes.

Three out of 52 is about 6 percent. B sells about 6 percent more than
A, not two and a half times as many.

The chart did not lie about any number. It only changed the picture
your eye compares.

```figure
(still (text 160 50 "52 and 55" 'centre 'big 'bold))
(text 160 95 "difference: 3 cakes" 'centre 'body)
(if (>= (said) 1) (text 160 130 "3 of 52: about 6% more" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 185 "true numbers, misleading picture" 'centre 'small))
```

---

## Why it fools us

An axis that starts above 0 is called a truncated axis: cut short.

On a bar chart, it fools us because we read a bar by its length. We
see one bar twice as long and think "twice as much", without looking at
the numbers.

So the first thing to read on a bar chart is not the tallest bar. It
is where the axis starts.

```figure
(still (text 160 40 "truncated: cut short" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (rect 90 140 40 30 'grey)
    (rect 190 110 40 60 'grey)
    (line 70 170 250 170 'ink 1.5)
    (text 160 100 "\"twice as much?\"" 'centre 'small)))
(if (>= (said) 2) (text 160 205 "first: where does the axis start?" 'centre 'small 'bold))
```

---

## When a cut is fine

A cut axis is not always wrong. Here is a made-up chart of a
child's temperature through a fever, from 36 to 40 degrees Celsius.

Starting at 0 would squash the line flat. The changes that matter, a
degree or two, would be invisible.

This is a line chart. Your eye follows how the line moves, not how long
a bar is. So a cut axis here helps rather than misleads.

```figure
(graph 70 75 220 95 0 6 36 40)
(graph-axes 1 1)
(text 24 36 "degrees C" 'small)
(text 180 205 "day" 'centre 'small)
(path (list (gx 0) (gy 37) (gx 1) (gy 37.2) (gx 2) (gy 38.5) (gx 3) (gy 39.1)
            (gx 4) (gy 38.2) (gx 5) (gy 37.4) (gx 6) (gy 37)) 'ink 2)
(if (>= (said) 1) (text 210 40 "from 0: flat" 'centre 'small))
(if (>= (said) 2) (text 210 60 "a line, not bars" 'centre 'small 'bold))
```

---

## Leaving things out

Other tricks hide in what a chart leaves out.

Some charts have no numbers on the axis at all. Then you cannot tell
the size of anything.

Others pick an odd time span. A made-up chart shows a price falling all
week. Zoom out, and the whole year rose. The numbers are true. The
choice of week tells the story.

```figure
(define (px m) (+ 40 (* 20 m)))
(define (nth l k) (if (= k 0) (car l) (nth (cdr l) (- k 1))))
(define v '(3 3.5 4.2 4.6 5.3 5.9 6.4 7.1 7.6 6.4 6.9 7.8 8.4))
(define (py m) (- 170 (* 14 (nth v m))))
(still (line 40 170 290 170 'ink 1))
(if (>= (said) 2)
  (begin
    (for-range 0 12
      (lambda (m) (line (px m) (py m) (px (+ m 1)) (py (+ m 1)) 'grey 1.5)))
    (frame (- (px 8) 6) 50 32 110 'ink 1)
    (text 160 205 "the week fell; the year rose" 'centre 'small 'bold)))
(line (px 8) (py 8) (px 9) (py 9) 'warm 3)
(if (>= (said) 1) (text 160 34 "no axis numbers: no sizes" 'centre 'small))
```

---

## Pictures that grow both ways

Some charts use pictures instead of bars. Say one shop's sales are
drawn as a small coin, and another shop sells twice as much.

So the second coin is drawn twice as tall. But it is also twice as
wide.

That makes it take up four times the space. Your eye sees four times
as much, when the number is only twice as much.

```figure
(still
  (circle 90 140 20 'grey)
  (ring 90 140 20 'ink 1)
  (text 90 190 "1" 'centre 'small))
(if (>= (said) 1)
  (begin
    (circle 220 120 40 'grey)
    (ring 220 120 40 'ink 1)
    (text 220 190 "2" 'centre 'small)
    (arrow 280 160 280 80 'ink 1)
    (arrow 180 172 260 172 'ink 1)))
(if (>= (said) 2)
  (begin
    (line 180 120 260 120 'paper 1.5)
    (line 220 80 220 160 'paper 1.5)
    (text 160 40 "twice as tall: 4 times the space" 'centre 'small 'bold)))
```

---

## One more, slowly

A made-up chart shows two test scores: 81 and 84 marks. The axis runs
from 80 to 85.

Above 80, the bars show 1 and 4. So the second bar looks four times as
tall.

The real scores are 81 and 84: a difference of 3 marks. That is only
about 4 percent more. Almost the same.

```figure
(define (bar x v lo hi lab)
  (let ((h (* 140 (/ (- v lo) (- hi lo)))))
    (rect x (- 180 h) 60 h 'grey)
    (frame x (- 180 h) 60 h 'ink 1)
    (text (+ x 30) (- 174 h) (fmt v 0) 'centre 'small)
    (text (+ x 30) 198 lab 'centre 'small)))
(still
  (line 70 30 70 180 'ink 1)
  (line 70 180 270 180 'ink 1.5)
  (text 64 184 "80" 'right 'small)
  (text 64 44 "85" 'right 'small)
  (bar 100 81 80 85 "first")
  (bar 190 84 80 85 "second"))
(if (>= (said) 1) (text 220 40 "4 times?" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 215 "really: 3 marks, about 4% more" 'centre 'small 'bold))
```

---

## Three habits

In 1954, Darrell Huff wrote a short, famous book about tricks like
these, called How to Lie with Statistics. They are still in use.

So, before you believe a chart: check where the axis starts. Read the
numbers, not just the shapes. And ask what the chart leaves out.

```figure
(still (text 160 40 "Before you believe a chart" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 90 "Where does the axis start?" 'centre 'small)
    (text 160 125 "Read the numbers." 'centre 'small)
    (text 160 160 "What is left out?" 'centre 'small)))
```

```sources
(source "Huff, D. (1954), How to Lie with Statistics")
```
