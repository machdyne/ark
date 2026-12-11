# Independent and dependent variables

```lesson
(objective "Tell the independent variable from the dependent variable in a situation where two quantities change together, such as the hours you work and the dollars you earn.")
(standards "6.EE.C.9")
(minutes 20)
(keywords "independent variable" "dependent variable")
```

You can tell which of two changing quantities depends on the other.

You earn 12 dollars for each hour you work. Let h be the hours you
work and y the dollars you earn. When h changes, y changes too:

| Hours h | 1 | 2 | 3 | 4 |
|---|---|---|---|---|
| Dollars y | 12 | 24 | 36 | 48 |

The dollars you earn depend on the hours. So y is the
**dependent variable**: a variable whose value depends on another
variable.

```check
(choice
  (ask "A plant grows taller each week. Let w be the number of weeks and t the plant's height. Which is the dependent variable?")
  (right "t, the height")
  (wrong "w, the weeks" "The weeks go on whatever the plant does. The height depends on how many weeks have passed.")
  (hint "Which one depends on the other?"))
```

---

## The independent variable

The hours h are the other variable. You choose them, or they change on
their own, and y follows.

The **independent variable** is the variable that changes on its own
and that the dependent variable depends on. Here, h is the independent
variable.

```figure
(define h (slider 'h 0 8 3 "Hours h" 1))
(frame 40 40 100 50 'ink 2)
(label 90 72 (string-append "h = " (fmt h 0)) 'body 'bold)
(arrow 145 65 175 65 'ink 2)
(frame 180 40 100 50 'ink 2)
(label 230 72 (string-append "y = " (fmt (* 12 h) 0)) 'body 'bold)
(label 90 115 "independent" 'small)
(label 230 115 "dependent" 'small)
(label 160 170 "y = 12h" 'big 'bold)
(caption "Change h, and y follows")
```

```check
(choice
  (ask "You buy apples at 2 dollars a pound. Let p be the pounds and c the cost. Which is the independent variable?")
  (right "p, the pounds")
  (wrong "c, the cost" "The cost depends on how many pounds you buy, so c is the dependent variable.")
  (hint "Which do you choose first?"))
```

---

## Asking the question

To decide, ask: "Does A depend on B, or B on A?" The one that depends
is the dependent variable.

The distance a car goes depends on the time it drives, at a constant
speed. Time is independent; distance is dependent.

```check
(choice
  (ask "A pool is filled with water. Let m be the minutes and g the gallons in the pool. Which sentence is right?")
  (right "g depends on m, so g is the dependent variable.")
  (wrong "m depends on g, so m is the dependent variable." "The minutes pass whatever is in the pool. The gallons go up as the minutes pass.")
  (wrong "Neither depends on the other." "As the minutes pass, the gallons go up. They change together, and g depends on m.")
  (hint "What makes the water go up?"))
```

---

## Worked example

```example
(example
  (problem "A school orders pizzas for a party. Let s be the number of students and z the number of pizzas. Which is which?")
  (step "Ask: does the number of pizzas depend on the students, or the other way?")
  (step "More students need more pizzas, so z depends on s.")
  (answer "s is the independent variable, and z is the dependent variable."))
```

Now you decide. You read 30 pages each day. Let d be the days and r
the pages read.

```check
(choice
  (ask "Which is the dependent variable?")
  (right "r, the pages read")
  (wrong "d, the days" "The days pass on their own. The pages you have read depend on the days.")
  (hint "What depends on what?"))
```

---

## Practice

```check
(choice
  (ask "A phone loses charge as you use it. Let u be the minutes of use and b the charge left. Which is the independent variable?")
  (right "u, the minutes of use")
  (wrong "b, the charge left" "The charge left depends on how long you use the phone.")
  (hint "Which one do you control?"))
```

```check
(choice
  (ask "Tickets cost 9 dollars each. Let n be the tickets and c the total cost. Which pair is right?")
  (right "independent: n; dependent: c")
  (wrong "independent: c; dependent: n" "The cost comes from the number of tickets, so c depends on n.")
  (wrong "both are independent" "c depends on n: more tickets cost more.")
  (hint "Does the cost depend on the tickets?"))
```

---

```check
(number
  (ask "Use the table: you earn 12 dollars an hour. What is y when h = 6?")
  (answer 72) (from "12 * 6") (unit "dollars")
  (wrong-if 18 "18 is 12 + 6. You earn 12 for each hour: 12 · 6.")
  (hint "12 · 6."))
```

So: the dependent variable depends on the independent variable, which changes on its own.

# Lecture

## A summer job

You get a summer job. You earn 12 dollars for each hour you work.

Two amounts change here. One is the hours you work. The other is the
dollars you earn.

Call the hours h and the dollars y. When h changes, y changes too.

```figure
(define h (if (>= (said) 2) (modulo (floor (/ (seconds) 1.2)) 9) 3))
(text 160 40 "12 dollars an hour" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 90 100 "hours" 'centre 'small)
    (text 230 100 "dollars" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 90 140 (string-append "h = " (fmt h 0)) 'centre 'big 'bold)
    (text 230 140 (string-append "y = " (fmt (* 12 h) 0)) 'centre 'big 'bold)))
```

---

## A table

Make a table. 1 hour gives 12 dollars. 2 hours give 24. 3 hours
give 36. 4 hours give 48.

Look at what happens. Each time the hours go up by 1, the dollars go
up by 12.

The dollars follow the hours. That is the key idea.

```figure
(m6p3-table 30 60 90 45
  (cond ((>= (said) 0) '(("hours h" "1" "2" "3" "4") ("dollars y" "12" "24" "36" "48")))))
(if (>= (said) 1)
  (begin
    (m6p1-hop 30 60 90 45 0 1 -1 "+ 1")
    (m6p1-hop 30 108 90 45 0 1 1 "+ 12")))
(if (>= (said) 2) (text 160 180 "the dollars follow the hours" 'centre 'body 'bold))
```

---

## The dependent variable

The dollars you earn depend on the hours you work. Work more, earn
more.

So y is called the dependent variable. Its value depends on another
variable.

```figure
(frame 40 50 100 50 'ink 2)
(label 90 82 "h" 'big 'bold)
(arrow 145 75 175 75 'ink 2)
(frame 180 50 100 50 'ink 2)
(label 230 82 "y" 'big 'bold)
(if (>= (said) 1)
  (begin
    (label 230 125 "dependent" 'body 'bold)
    (label 230 145 "depends on h" 'small)))
```

---

## The independent variable

The hours are the other variable. You choose them. Then the dollars
follow.

So h is called the independent variable. It changes on its own, and the
dependent variable depends on it.

Watch: change h, and y follows. y is always 12 times h.

```figure
(define h (if (>= (said) 2) (modulo (floor (/ (seconds) 1.2)) 9) 3))
(frame 40 40 100 50 'ink 2)
(label 90 72 (string-append "h = " (fmt h 0)) 'body 'bold)
(arrow 145 65 175 65 'ink 2)
(frame 180 40 100 50 'ink 2)
(label 230 72 (string-append "y = " (fmt (* 12 h) 0)) 'body 'bold)
(if (>= (said) 1) (label 90 115 "independent" 'small 'bold))
(label 230 115 "dependent" 'small)
(if (>= (said) 2) (label 160 170 "y = 12h" 'big 'bold))
```

---

## Ask the question

To tell them apart, ask: does A depend on B, or does B depend on A?

A car drives at a steady speed. Does the distance depend on the time,
or the time on the distance?

The longer it drives, the farther it goes. So distance depends on time.
Time is independent. Distance is dependent.

```figure
(text 160 40 "does A depend on B?" 'centre 'body 'bold)
(define t (modulo (seconds) 5))
(if (>= (said) 1)
  (begin
    (line 30 110 290 110 'ink 1.5)
    (rect (+ 30 (* 50 (min t 4.4))) 94 30 12 'grey)
    (circle (+ 37 (* 50 (min t 4.4))) 109 4 'ink)
    (circle (+ 53 (* 50 (min t 4.4))) 109 4 'ink)
    (text 160 140 (string-append "time: " (fmt (min t 4.4) 1) " h") 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 90 190 "time: independent" 'centre 'small 'bold)
    (text 230 190 "distance: dependent" 'centre 'small 'bold)))
```

---

## Which way round?

A common slip is to get it backwards. Think about filling a
pool. Let m be the minutes and g the gallons of water.

Do the minutes depend on the water? No. Time passes whatever is in the
pool.

The gallons go up as the minutes pass. So g depends on m. The water is
the dependent variable.

```figure
(define t (modulo (seconds) 6))
(define lvl (* 20 (min t 5)))
(still (frame 90 60 140 120 'ink 2))
(rect 92 (- 178 lvl) 136 lvl 'sky)
(text 160 40 (string-append "minutes: " (fmt (min t 5) 0)) 'centre 'small)
(if (>= (said) 1) (text 160 205 "time passes on its own" 'centre 'small))
(if (>= (said) 2) (text 160 228 "g depends on m" 'centre 'small 'bold))
```

---

## On a graph

You can draw this on a graph. By custom, the independent variable goes
along the bottom, on the horizontal axis.

The dependent variable goes up the side, on the vertical axis.

Each point shows some hours and the dollars that go with them.

```figure
(m6p3-plane 60 30 220 160 5 60 1 12 "h" "y")
(if (>= (said) 2)
  (for-range 1 5 (lambda (k) (plot-point k (* 12 k) 'warm ""))))
(if (>= (said) 0) (text 170 228 "independent: along the bottom" 'centre 'tiny))
(if (>= (said) 1) (text 14 110 "dependent" 'left 'tiny))
```

---

## An example, slowly

A school orders pizzas for a party. Let s be the number of students and
z the number of pizzas. Which is which?

Ask the question. Does the number of pizzas depend on the students, or
the other way?

More students need more pizzas. So z depends on s.

So s is the independent variable. z is the dependent variable.

```figure
(text 160 40 "students s, pizzas z" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 85 "which depends on which?" 'centre 'small))
(if (>= (said) 2)
  (begin
    (frame 40 110 100 40 'ink 2)
    (label 90 136 "s" 'big 'bold)
    (arrow 145 130 175 130 'ink 2)
    (frame 180 110 100 40 'ink 2)
    (label 230 136 "z" 'big 'bold)))
(if (>= (said) 3)
  (begin
    (label 90 175 "independent" 'small 'bold)
    (label 230 175 "dependent" 'small 'bold)))
```

---

## In short

When two amounts change together, one usually depends on the other.

The dependent variable is the one that depends. The independent
variable changes on its own.

To tell which is which, ask: what depends on what?

```figure
(frame 40 60 100 50 'ink 2)
(label 90 92 "h" 'big 'bold)
(arrow 145 85 175 85 'ink 2)
(frame 180 60 100 50 'ink 2)
(label 230 92 "y" 'big 'bold)
(if (>= (said) 1)
  (begin
    (label 90 135 "independent" 'small)
    (label 230 135 "dependent" 'small)))
(if (>= (said) 2) (label 160 190 "what depends on what?" 'body 'bold))
```
