# Dot plots

```lesson
(objective "Make and read a dot plot of a data set, with one dot for each value above a number line.")
(standards "6.SP.B.4")
(minutes 25)
(keywords "dot plot")
```

A dot plot shows every value of a data set at once, so you can see how the values vary.

15 students said how many books they read last month:

3, 5, 2, 4, 3, 1, 6, 3, 4, 8, 2, 5, 3, 6, 4

A **dot plot** shows each value as a dot above its place on a number line. Dots for the same value stack up.

```figure
(number-line 30 290 190 0 10 1 1)
(m6p4-dots '(1 2 2 3 3 3 3 4 4 4 5 5 6 6 8) 'ink)
(text 160 222 "books read last month" 'centre 'small)
```

```check
(number
  (ask "How many students read 3 books?")
  (answer 4) (unit "students") (from "4")
  (wrong-if 3 "3 is the value, the number of books. Count the dots stacked above 3.")
  (hint "Count the dots above the 3."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.SP.B.4: display numerical data in plots on a number line, including dot plots")
```

---

## Reading a dot plot

Each dot is one observation. So the number of dots is the number of observations.

```check
(number
  (ask "How many students read more than 4 books?")
  (answer 5) (unit "students") (from "2 + 2 + 1")
  (wrong-if 8 "That counts the 3 students who read exactly 4. \"More than 4\" starts at 5.")
  (wrong-if 3 "That counts the stacks, not the dots. There are 2 dots at 5, 2 at 6 and 1 at 8.")
  (hint "Count the dots above 5, 6, 7, 8, 9 and 10.")
  (hint "2 + 2 + 0 + 1 = ?"))
```

```check
(number
  (ask "How many dots are in the whole plot?")
  (answer 15) (unit "dots") (from "1 + 2 + 4 + 3 + 2 + 2 + 1")
  (wrong-if 7 "7 is the number of stacks. Some stacks have more than one dot.")
  (hint "One dot for each student."))
```

---

## Making a dot plot

1. Draw a number line that covers the least and the greatest value, with even spaces.
2. Put one dot above the line for each value.
3. Name what the numbers measure, with the units.

```check
(choice
  (ask "Jumps, in feet: 4, 6, 5, 4, 7, 5, 4, 6, 5, 4. Which number line suits a dot plot of these?")
  (right "From 0 to 10, a mark every 1 foot")
  (wrong "From 4 to 7, marks only at 4, 5 and 7" "Leaving out 6 makes the spaces uneven. Every value on the line needs its place, evenly spaced.")
  (wrong "From 0 to 100, a mark every 10 feet" "Every value would land between 0 and 10, squashed together. Choose marks that fit the values.")
  (hint "The values are whole numbers from 4 to 7."))
```

---

## A worked example

```example
(example
  (problem "Make a dot plot of the jumps: 4, 6, 5, 4, 7, 5, 4, 6, 5, 4 feet.")
  (step "Count each value: 4 appears 4 times, 5 three times, 6 twice, 7 once.")
  (step "Check: 4 + 3 + 2 + 1 = 10 dots, one for each jump.")
  (step "Stack 4 dots over 4, 3 over 5, 2 over 6 and 1 over 7.")
  (answer "The dots pile up most at 4 and fewer toward 7."))
```

```figure
(number-line 40 280 190 0 10 1 1)
(m6p4-dots '(4 4 4 4 5 5 5 6 6 7) 'ink)
(text 160 222 "length of jump (feet)" 'centre 'small)
```

```check
(number
  (ask "In the jump plot, how many dots are above 5?")
  (answer 3) (unit "dots") (from "3")
  (wrong-if 5 "5 is the value. Count the jumps of 5 feet in the list.")
  (hint "Find every 5 in the list."))
```

---

## Practice

The dot plot shows how long 9 students ride the bus, in minutes.

```figure
(number-line 40 280 190 0 35 5 5)
(m6p4-dots '(10 10 15 15 15 20 20 25 30) 'ink)
(text 160 222 "minutes on the bus" 'centre 'small)
```

```check
(number
  (ask "How many students ride more than 15 minutes?")
  (answer 4) (unit "students") (from "2 + 1 + 1")
  (wrong-if 7 "That counts the 3 students who ride exactly 15. \"More than 15\" starts above 15.")
  (hint "Count the dots above 20, 25 and 30."))
```

```check
(number
  (ask "What is the longest ride, in minutes?")
  (answer 30) (unit "minutes") (from "30")
  (wrong-if 15 "15 has the tallest stack, but the longest ride is the dot farthest right.")
  (hint "Look for the dot farthest to the right."))
```

A dot plot puts one dot for each value above a number line, so you can count values and see where they pile up.

# Lecture

## A list is hard to read

Last time, you described a data set: how many values, what was
measured, how, and in which units.

Here is a new one. A soccer team played 12 games. These are the goals
it scored in each game: 2, 0, 3, 1, 2, 4, 2, 1, 0, 2, 3 and 1.

In a list, it is hard to see much. Which number of goals came up most?
A picture can show it at once.

```figure
(still (text 160 45 "goals in 12 games" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 90 "2, 0, 3, 1, 2, 4," 'centre 'body)
    (text 160 115 "2, 1, 0, 2, 3, 1" 'centre 'body)))
(if (>= (said) 2) (text 160 175 "which came up most?" 'centre 'body 'bold))
```

---

## A number line first

Start with a number line. It must cover the least value, 0, and the
greatest, 4.

The marks must be evenly spaced, one for each number of goals. Leave
none out, even if no game had that many.

Under the line, say what the numbers measure: goals in a game.

```figure
(still
  (number-line 40 280 170 0 5 1 1)
  (text 160 45 "from 0 to 4, and a bit more" 'centre 'small))
(if (>= (said) 1) (text 160 110 "evenly spaced" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 210 "goals in a game" 'centre 'small))
```

---

## One dot for each value

Now go through the list. For each game, put one dot above its number
of goals.

When a number comes up again, stack the new dot on top. The first game
had 2 goals, and so did the fifth, the seventh and the tenth.

This picture is called a dot plot. It shows each value as a dot above
its place on a number line.

```figure
(still
  (text 160 40 "2, 0, 3, 1, 2, 4, 2, 1, 0, 2, 3, 1" 'centre 'small)
  (text 160 210 "goals in a game" 'centre 'small))
(define vals '(2 0 3 1 2 4 2 1 0 2 3 1))
(define k (if (>= (said) 1) 12 (min 12 (floor (/ (seconds) 0.7)))))
(define (cnt v)
  (let loop ((l vals) (i 0) (c 0))
    (if (or (not (pair? l)) (>= i k)) c
        (loop (cdr l) (+ i 1) (if (= (car l) v) (+ c 1) c)))))
(number-line 40 280 170 0 5 1 1)
(for-range 0 5 (lambda (v)
  (for-range 0 (cnt v) (lambda (j)
    (circle (nl-x v) (- (nl-y) 10 (* j 11)) 4.5 'ink)))))
(if (>= (said) 2) (text 160 75 "a dot plot" 'centre 'body 'bold))
```

---

## Reading it

Now the picture speaks. The tallest stack is over 2. So 2 goals came
up most often: in 4 games.

Count all the dots, and you get 12, one for each game. The number of
dots is the number of observations.

Do not mix up the value and the count. The 2 is how many goals. The 4
dots above it are how many games.

```figure
(still
  (number-line 40 280 170 0 5 1 1)
  (m6p4-dots '(0 0 1 1 1 2 2 2 2 3 3 4) 'ink)
  (text 160 210 "goals in a game" 'centre 'small)
  (text 136 112 "4 games" 'centre 'small 'bold))
(if (>= (said) 1) (text 160 50 "12 dots: 12 games" 'centre 'body))
(if (>= (said) 2) (text 160 80 "value: 2 goals   count: 4 games" 'centre 'small))
```

---

## More than 2

Dot plots make questions quick. In how many games did the team score
more than 2 goals?

Look to the right of 2. There are 2 dots over 3, and 1 dot over 4.
That is 3 games.

Do not count the dots over 2 itself. 2 goals is not more than 2.

```figure
(still
  (number-line 40 280 170 0 5 1 1)
  (m6p4-dots '(0 0 1 1 1 2 2 2 2 3 3 4) 'ink)
  (text 160 210 "goals in a game" 'centre 'small)
  (text 160 50 "more than 2 goals?" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (frame 168 130 80 36 'warm 2)
    (text 248 100 "3 games" 'centre 'body 'bold)))
(if (>= (said) 2) (text 110 80 "not the 4 over 2" 'centre 'small))
```

---

## An example, slowly

Here is one to make slowly. 15 students said how many books they read
last month.

The least value is 1, and the greatest is 8. So draw a number line from
0 to 10, with a mark for every book.

Count each value. 1 comes up once, 2 twice, 3 four times, 4 three
times, 5 twice, 6 twice, and 8 once.

Check: 1 plus 2 plus 4 plus 3 plus 2 plus 2 plus 1 is 15, one dot for
each student. Then stack the dots.

Nobody read 7 books. The 7 still gets its place on the line, with no
dots above it.

```figure
(still
  (text 160 35 "3, 5, 2, 4, 3, 1, 6, 3," 'centre 'small)
  (text 160 52 "4, 8, 2, 5, 3, 6, 4" 'centre 'small))
(if (>= (said) 1)
  (begin
    (number-line 30 290 180 0 10 1 1)
    (text 160 214 "books read last month" 'centre 'small)))
(if (>= (said) 2) (text 160 80 "1:1  2:2  3:4  4:3  5:2  6:2  8:1" 'centre 'small))
(if (>= (said) 3)
  (begin
    (m6p4-dots '(1 2 2 3 3 3 3 4 4 4 5 5 6 6 8) 'ink)
    (text 160 102 "15 dots" 'centre 'body 'bold)))
(if (>= (said) 4) (text (nl-x 7) 140 "no dots" 'centre 'small))
```

---

## Why a dot plot?

Why draw a dot plot? It shows every value at once, and you can still
count each one.

You can see at a glance where the values pile up, and which are far
from the rest. Most students read 2 to 4 books. One student read 8.

A dot plot works best for small data sets, like a class or a team.
With thousands of values, the stacks would be far too tall.

```figure
(still
  (number-line 30 290 180 0 10 1 1)
  (m6p4-dots '(1 2 2 3 3 3 3 4 4 4 5 5 6 6 8) 'ink)
  (text 160 214 "books read last month" 'centre 'small)
  (text 160 50 "every value at once" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (frame 68 116 80 52 'warm 2)
    (text 108 106 "most: 2 to 4" 'centre 'small)
    (text 238 140 "8: far off" 'centre 'small)))
(if (>= (said) 2) (text 160 80 "best for small data sets" 'centre 'small))
```

---

## In short

A dot plot shows each value as a dot above its place on a number line.
Dots for the same value stack up.

Draw the line first, evenly spaced, from the least value to the
greatest. Say what it measures, with the units.

Each dot is one observation. Its place gives the value, and the height
of a stack gives how many.

```figure
(still
  (number-line 40 280 170 0 5 1 1)
  (m6p4-dots '(0 0 1 1 1 2 2 2 2 3 3 4) 'ink)
  (text 160 210 "goals in a game" 'centre 'small)
  (text 160 50 "a dot plot" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 85 "the line first, evenly spaced" 'centre 'small))
(if (>= (said) 2) (text 160 108 "1 dot = 1 observation" 'centre 'body))
```
