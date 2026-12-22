# Equations from tables and words

```lesson
(objective "Write an equation for the dependent variable from a table or from words, such as d = 65t for a car at a constant speed of 65 miles per hour.")
(standards "6.EE.C.9")
(minutes 25)
```

You can find the rule in a table or a sentence, and write it as an
equation for the dependent variable.

A car moves at a constant speed of 65 miles per hour. Each hour adds
65 miles, so the distance d is 65 times the time t:

$$ d = 65t $$

Write the dependent variable alone on one side: d is given in terms of
t.

```check
(choice
  (ask "A cyclist rides at a constant speed of 15 miles per hour. Let t be the hours and d the miles. Which equation fits?")
  (right "d = 15t")
  (wrong "t = 15d" "That makes the time 15 times the distance. The distance grows by 15 for each hour: d = 15t.")
  (wrong "d = t + 15" "That adds 15 once. The cyclist goes 15 miles each hour: multiply.")
  (hint "Miles for each hour, times the hours."))
```

---

## Find the rule in a table

Look at how each y comes from its x.

| x | 1 | 2 | 3 | 4 |
|---|---|---|---|---|
| y | 5 | 10 | 15 | 20 |

Each y is 5 times its x, so $y = 5x$. Check one pair: $5 * 3 = 15$.

```figure
(m6p3-table 40 60 60 50
  (list (list "x" "1" "2" "3" "4")
        (list "y" "5" "10" "15" "20")))
(for-range 0 4 (lambda (i) (label (+ 125 (* 50 i)) 135 "· 5" 'small 'bold)))
(label 160 180 "y = 5x" 'big 'bold)
(caption "Each y is 5 times its x")
```

```check
(text
  (ask "x: 1, 2, 3, 4 and y: 7, 14, 21, 28. Write an equation for y.")
  (accept "y=7x") (accept "y = 7x") (accept "7x=y") (accept "7x = y")
  (accept "y=7*x") (accept "y = 7 * x")
  (wrong-if "y=x+7" "Check x = 2: 2 + 7 = 9, not 14. Each y is 7 times its x.")
  (wrong-if "y = x + 7" "Check x = 2: 2 + 7 = 9, not 14. Each y is 7 times its x.")
  (hint "Divide each y by its x."))
```

---

## Adding rules

Not every rule multiplies:

| x | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| y | 4 | 5 | 6 | 7 |

Here each y is 4 more than its x: $y = x + 4$. Test every pair, not
only one.

```check
(text
  (ask "x: 2, 3, 4, 5 and y: 8, 9, 10, 11. Write an equation for y.")
  (accept "y=x+6") (accept "y = x + 6") (accept "y=6+x") (accept "y = 6 + x")
  (accept "x+6=y") (accept "x + 6 = y")
  (wrong-if "y=4x" "4 · 2 = 8 works for the first pair, but 4 · 3 = 12, not 9. Each y is 6 more than its x.")
  (wrong-if "y = 4x" "4 · 2 = 8 works for the first pair, but 4 · 3 = 12, not 9. Each y is 6 more than its x.")
  (hint "Subtract each x from its y.")
  (hint "8 - 2 = 6, 9 - 3 = 6, ..."))
```

---

## Worked example

```example
(example
  (problem "Rolls come in bags of 6. Write an equation for the rolls r in b bags.")
  (step "The number of rolls depends on the number of bags: r is dependent, b independent.")
  (step "Each bag adds 6 rolls, so r is 6 times b.")
  (step "Check: 2 bags hold 12 rolls, and $6 * 2 = 12$.")
  (answer "$r = 6b$"))
```

Now you finish one: a plant is 3 centimeters tall and grows 2
centimeters each week. After w weeks its height h is 3 plus $2w$.

```check
(choice
  (ask "Which equation gives the height h after w weeks?")
  (right "h = 2w + 3")
  (wrong "h = 3w + 2" "That grows 3 each week from 2. The plant starts at 3 and grows 2 each week.")
  (wrong "h = 5w" "For w = 0, the plant is 3 tall, but 5 · 0 = 0. Start at 3 and add 2 each week.")
  (hint "Start: 3. Each week: + 2."))
```

---

## Practice

```check
(choice
  (ask "Which equation fits the table x: 1, 2, 3 and y: 0.5, 1, 1.5?")
  (right "y = 0.5x" (true "0.5 * 3 = 1.5"))
  (wrong "y = x - 0.5" "It works for x = 1, but 2 - 0.5 = 1.5, not 1. Each y is half its x.")
  (wrong "y = 2x" "2 · 1 = 2, not 0.5. Each y is half of x, not double.")
  (hint "Test every pair."))
```

```check
(text
  (ask "A printer prints 20 pages per minute. Write an equation for the pages p printed in m minutes.")
  (accept "p=20m") (accept "p = 20m") (accept "20m=p") (accept "20m = p")
  (accept "p=20*m") (accept "p = 20 * m")
  (wrong-if "m=20p" "That makes the minutes 20 times the pages. The pages are 20 times the minutes.")
  (wrong-if "m = 20p" "That makes the minutes 20 times the pages. The pages are 20 times the minutes.")
  (hint "Pages each minute, times the minutes."))
```

---

```check
(number
  (ask "Use d = 65t. How many miles does the car go in 3 hours?")
  (answer 195) (from "65 * 3") (unit "miles")
  (wrong-if 68 "68 is 65 + 3. The car goes 65 miles each hour: 65 · 3.")
  (hint "65 · 3."))
```

So: to write an equation from a table or words, find how each value of the dependent variable comes from the independent one, and test every pair.

# Lecture

## The other way round

Last time, you started with an equation, such as y equals 4x, and
filled in a table.

Now you go the other way. You start with a table, or with words, and
find the equation.

The equation puts the dependent variable alone on one side. It tells
you how to get it from the independent variable.

```figure
(still
  (math 160 50 "y = 4x" 24)
  (arrow 160 60 160 84 'ink 1.5)
  (m6p3-table 55 92 50 40 '(("x" "1" "2" "3" "4") ("y" "4" "8" "12" "16"))))
(if (>= (said) 1) (text 160 180 "now: from the table to the equation" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 205 "the dependent variable alone" 'centre 'small))
```

---

## Find the rule

Here is a table. x is 1, 2, 3 and 4. y is 5, 10, 15 and 20.

Look down each column. How does each y come from its x? 1 gives 5, 2
gives 10, and 3 gives 15.

Each y is 5 times its x. So the equation is y equals 5x.

Check a pair: 5 times 4 is 20. It matches the table.

```figure
(still (m6p3-table 35 50 50 50 '(("x" "1" "2" "3" "4") ("y" "5" "10" "15" "20"))))
(if (= (said) 1)
  (frame (+ 85 (* 50 (modulo (floor (seconds)) 4))) 50 50 48 'ink 3))
(if (>= (said) 2)
  (begin
    (for-range 0 4 (lambda (i) (text (+ 110 (* 50 i)) 120 "· 5" 'centre 'small 'bold)))
    (math 160 165 "y = 5x" 26)))
(if (>= (said) 3) (text 160 205 "5 · 4 = 20" 'centre 'body 'bold))
```

---

## Not along the row

Here is a trap. Along the row, y goes up by 5 each time. So some people
write y equals x plus 5.

Test it. For x equal to 1, x plus 5 is 6, not 5. For x equal to 2, it
is 7, not 10.

The rule must turn each x into its own y. Going up by 5 each time is a
clue to try 5 times x. Then you test it.

```figure
(still
  (m6p3-table 35 40 50 50 '(("x" "1" "2" "3" "4") ("y" "5" "10" "15" "20")))
  (text 160 110 "y: up 5 each time" 'centre 'small)
  (text 160 138 "y = x + 5 ?" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 162 "x = 1:  6, not 5" 'centre 'body)
    (text 160 184 "x = 2:  7, not 10" 'centre 'body)))
(if (>= (said) 2) (text 160 210 "turn each x into its own y" 'centre 'small 'bold))
```

---

## An adding rule

Not every rule multiplies. Here x is 0, 1, 2 and 3, and y is 4, 5, 6
and 7.

Look at x equal to 0. Any number times 0 is 0, but y is 4. So this
rule cannot be just times.

Instead, each y is 4 more than its x. So y equals x plus 4.

Test every pair. 0 plus 4 is 4, 1 plus 4 is 5, 2 plus 4 is 6, and 3
plus 4 is 7. All four match.

```figure
(still (m6p3-table 35 45 50 50 '(("x" "0" "1" "2" "3") ("y" "4" "5" "6" "7"))))
(if (>= (said) 1) (text 160 120 "x = 0 gives y = 4: not times" 'centre 'small))
(if (>= (said) 2) (math 160 160 "y = x + 4" 24))
(if (>= (said) 3) (text 160 205 "4, 5, 6, 7: all match" 'centre 'body 'bold))
```

---

## One pair is not enough

Why test every pair? Here x is 2, 4 and 6, and y is 4, 6 and 8.

The first pair fits two rules. 2 times 2 is 4, and 2 plus 2 is also 4.

The next pair decides. 2 times 4 is 8, not 6. But 4 plus 2 is 6. So
the rule is y equals x plus 2.

And 6 plus 2 is 8, so the last pair fits too.

```figure
(still (m6p3-table 70 45 50 50 '(("x" "2" "4" "6") ("y" "4" "6" "8"))))
(if (>= (said) 1)
  (begin
    (text 90 125 "y = 2x ?" 'centre 'body)
    (text 230 125 "y = x + 2 ?" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (text 90 150 "2 · 4 = 8, not 6" 'centre 'small)
    (text 230 150 "4 + 2 = 6" 'centre 'small)
    (math 160 188 "y = x + 2" 24)))
(if (>= (said) 3) (text 160 212 "6 + 2 = 8" 'centre 'small 'bold))
```

---

## From words

You can also write an equation from words. A car moves at a constant
speed of 65 miles per hour.

Let t be the time in hours and d the distance in miles. Each hour adds
65 miles, so d is 65 times t.

So d equals 65t. The dependent variable, d, stands alone on one side.

Be careful not to write t equals 65d. That would make the time 65
times the distance. Check instead: in 2 hours the car goes 130 miles,
and 65 times 2 is 130.

```figure
(still (text 160 35 "65 miles per hour" 'centre 'body 'bold))
(if (>= (said) 1)
  (m6p3-table 45 55 80 50 '(("t (hours)" "1" "2" "3") ("d (miles)" "65" "130" "195"))))
(if (>= (said) 2) (math 160 150 "d = 65t" 26))
(if (>= (said) 3)
  (begin
    (text 160 185 "not t = 65d" 'centre 'body)
    (text 160 208 "t = 2:  65 · 2 = 130" 'centre 'small 'bold)))
```

---

## A start and a steady change

Some rules have a start and a steady change. A jar holds 10 dollars,
and you add 4 dollars each week. Let w be the weeks and s the dollars.

After 0 weeks, it holds 10. After 1 week, 14. After 2 weeks, 18. After
3 weeks, 22.

Each week adds 4, so that part is 4w. The 10 was there at the start.
So s equals 4w plus 10.

Check: 4 times 3, plus 10, is 22. A common slip is to swap the
numbers. But s equals 10w plus 4 gives 4 at the start, not 10.

```figure
(still (text 160 35 "10 dollars, then 4 each week" 'centre 'small 'bold))
(if (>= (said) 1)
  (m6p3-table 40 55 70 42 '(("weeks w" "0" "1" "2" "3") ("dollars s" "10" "14" "18" "22"))))
(if (>= (said) 2) (math 160 145 "s = 4w + 10" 24))
(if (>= (said) 3)
  (begin
    (text 160 180 "4 · 3 + 10 = 22" 'centre 'body)
    (text 160 205 "not s = 10w + 4" 'centre 'small 'bold)))
```

---

## An example, slowly

Here is one to do slowly. Rolls come in bags of 6. Write an equation
for the rolls r in b bags.

First, which depends on which? The number of rolls depends on the
number of bags. So r is dependent, and b is independent.

Each bag adds 6 rolls. So r is 6 times b: r equals 6b.

Check: 2 bags hold 12 rolls, and 6 times 2 is 12.

```figure
(still (text 160 35 "bags of 6 rolls" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 90 75 "b: independent" 'centre 'small)
    (text 230 75 "r: dependent" 'centre 'small)))
(if (>= (said) 2) (math 160 125 "r = 6b" 26))
(if (>= (said) 3)
  (begin
    (frame 70 145 60 40 'ink 1.5)
    (frame 190 145 60 40 'ink 1.5)
    (for-range 0 3 (lambda (i)
      (circle (+ 85 (* 15 i)) 158 4 'ink) (circle (+ 85 (* 15 i)) 172 4 'ink)
      (circle (+ 205 (* 15 i)) 158 4 'ink) (circle (+ 205 (* 15 i)) 172 4 'ink)))
    (text 160 210 "2 bags: 6 · 2 = 12 rolls" 'centre 'small 'bold)))
```

---

## In short

To write an equation from a table, find how each y comes from its own
x.

Try multiplying, or adding. Then test every pair, not just one.

From words, look for what is added each time, and where it starts.
Write the dependent variable alone on one side, such as d equals 65t.

```figure
(still
  (math 160 50 "d = 65t" 26)
  (text 160 95 "each y from its own x" 'centre 'body))
(if (>= (said) 1) (text 160 130 "times? plus? test every pair" 'centre 'body))
(if (>= (said) 2) (text 160 175 "the dependent variable alone" 'centre 'body 'bold))
```
