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
