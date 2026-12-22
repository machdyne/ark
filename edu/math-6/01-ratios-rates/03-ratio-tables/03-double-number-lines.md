# Double number lines

```lesson
(objective "Show equivalent ratios on a double number line and use it to find a missing value, such as the cost of 5 pounds at 3 dollars for 2 pounds.")
(standards "6.RP.A.3")
(minutes 25)
(keywords "double number line")
```

You can show equivalent ratios on two number lines, one above the
other.

Apples cost 3 dollars for 2 pounds. A **double number line** has a
line for each quantity. The two lines start at 0 together, and their
ticks line up. Each pair of numbers on one tick is an equivalent ratio.

```figure
(m6p1-dnl 80 290 80 6 "pounds" "dollars" '("0" "1" "2" "3" "4" "5" "6") '("0" "1.50" "3" "4.50" "6" "7.50" "9"))
(caption "3 dollars for every 2 pounds")
```

The tick for 2 pounds has 3 dollars. The tick for 4 pounds has 6
dollars. Each step along the top line is 1 pound; each step along the
bottom is 1.50 dollars.

```check
(number
  (ask "Read the double number line. How many dollars do 6 pounds cost?")
  (answer 9) (from "3 * 3") (unit "dollars")
  (wrong-if 7 "7 is 6 + 1. Read the number under the tick for 6 pounds.")
  (wrong-if 18 "18 is 3 × 6. But 3 dollars buys 2 pounds, not 1. 6 pounds is 3 times 2 pounds.")
  (hint "Find 6 on the top line and read the number below it."))
```

---

## Finding a missing value

What do 5 pounds cost? 5 is not a multiple of 2, so find 1 pound
first. Halfway from 0 to 2 pounds is 1 pound; halfway from 0 to 3
dollars is 1.50 dollars. Then 5 pounds is 5 × 1.50 = 7.50 dollars.

```check
(text
  (ask "What do 5 pounds of apples cost, in dollars?")
  (accept "7.50") (accept "7.5") (accept "$7.50") (accept "$7.5")
  (true "5 * 1.50 = 7.50")
  (wrong-if "15" "15 is 5 × 3. But 3 dollars is the price of 2 pounds. 1 pound is 1.50.")
  (wrong-if "6" "6 dollars is 4 pounds. Go one more step of 1.50.")
  (hint "1 pound costs 3 ÷ 2 = 1.50 dollars."))
```

---

## Making your own

To draw a double number line:

1. Draw two lines and write each quantity's name at the left.
2. Put 0 on both lines at the same place.
3. Write the ratio you know on one tick: 2 above, 3 below.
4. Add ticks at equal steps; each step adds the same to the top and the
   same to the bottom.

```check
(choice
  (ask "A double number line for 4 cups of flour to 3 eggs has a tick with 8 cups. What is under it?")
  (right "6 eggs" (true "3 * 2 = 6"))
  (wrong "7 eggs" "7 adds 4 to 3, the same as 4 cups to 8. But 8 cups is 2 times 4, so the eggs are 2 times 3.")
  (wrong "12 eggs" "12 eggs is 4 times 3. 8 cups is only 2 times 4 cups.")
  (hint "8 is 4 × 2."))
```

---

## Worked example

```example
(example
  (problem "A runner keeps a steady pace of 4 laps every 10 minutes. How many minutes for 6 laps?")
  (step "Top line: laps 0, 2, 4, 6. Bottom line: minutes 0, 5, 10, 15.")
  (step "2 laps is half of 4 laps, so it takes half of 10 minutes: 5.")
  (step "6 laps is 3 steps of 2 laps: 3 × 5 = 15 minutes.")
  (answer "15 minutes"))
```

```figure
(m6p1-dnl 80 290 80 3 "laps" "minutes" '("0" "2" "4" "6") '("0" "5" "10" "15"))
(caption "4 laps for every 10 minutes")
```

Now one to finish: the same runner for 10 laps.

```check
(number
  (ask "How many minutes for 10 laps?")
  (answer 25) (from "5 * 5") (unit "minutes")
  (wrong-if 16 "16 adds 6 to 10, as 4 + 6 = 10. Each 2 laps take 5 minutes: 5 steps of 5.")
  (wrong-if 100 "100 is 10 × 10. 10 minutes is for 4 laps, not 1.")
  (hint "10 laps is 5 steps of 2 laps."))
```

---

## Practice

```check
(number
  (ask "A recipe uses 2 cups of oats for every 12 cookies. How many cookies does 5 cups of oats make?")
  (answer 30) (from "6 * 5")
  (wrong-if 15 "15 adds 3 to 12, as 2 + 3 = 5. 1 cup makes 12 ÷ 2 = 6 cookies.")
  (wrong-if 60 "60 is 12 × 5. But 12 cookies need 2 cups. 1 cup makes 6.")
  (hint "1 cup of oats makes 12 ÷ 2 cookies."))
```

```check
(text
  (ask "Grapes cost 5 dollars for 2 pounds. What do 3 pounds cost, in dollars?")
  (accept "7.50") (accept "7.5") (accept "$7.50") (accept "$7.5")
  (true "3 * (5 ÷ 2) = 7.50")
  (wrong-if "15" "15 is 5 × 3. 5 dollars buys 2 pounds. 1 pound costs 2.50.")
  (wrong-if "6" "6 adds 1 dollar for 1 more pound. 1 pound costs 5 ÷ 2 = 2.50.")
  (hint "1 pound: 5 ÷ 2 = 2.50 dollars."))
```

So: on a double number line, the two lines share 0, the ticks line up, and each tick shows an equivalent ratio you can read off.

# Lecture

## Apples by the pound

Apples cost 3 dollars for 2 pounds. How much do 5 pounds cost?

In the last lesson, you filled gaps in ratio tables. Here you could
start a table: 2 pounds for 3 dollars, 4 pounds for 6, and 6 pounds
for 9.

But 5 pounds is not in it. A new picture helps: the double number
line.

```figure
(still (text 160 30 "3 dollars for 2 pounds" 'centre 'body 'bold))
(if (= (said) 1)
  (m6p1-table 40 70 80 50 '(("pounds" "2" "4" "6") ("dollars" "3" "6" "9"))))
(if (>= (said) 2)
  (begin
    (m6p1-dnl 80 290 90 6 "pounds" "dollars" '("0" "1" "2" "3" "4" "5" "6") '("0" "" "3" "" "6" "?" "9"))
    (text 160 200 "5 pounds: how many dollars?" 'centre 'small 'bold)))
```

---

## Drawing one

Draw two lines, one above the other. Write the name of each amount at
the left: pounds on top, dollars below.

Put 0 on both lines, right above each other. 0 pounds cost 0 dollars.

Now mark the ratio you know on one tick: 2 above, 3 below.

Then add more ticks at equal steps. Each step adds 2 pounds on top and
3 dollars below. So you get 4 and 6, then 6 and 9.

```figure
(define tops
  (cond ((>= (said) 3) '("0" "2" "4" "6"))
        ((>= (said) 2) '("0" "2" "" ""))
        ((>= (said) 1) '("0" "" "" ""))
        (else '("" "" "" ""))))
(define bots
  (cond ((>= (said) 3) '("0" "3" "6" "9"))
        ((>= (said) 2) '("0" "3" "" ""))
        ((>= (said) 1) '("0" "" "" ""))
        (else '("" "" "" ""))))
(m6p1-dnl 80 280 90 3 "pounds" "dollars" tops bots)
(if (>= (said) 3)
  (for-range 0 3 (lambda (k)
    (text (+ 113 (* k 66.7)) 60 "+ 2" 'centre 'small)
    (text (+ 113 (* k 66.7)) 188 "+ 3" 'centre 'small))))
```

---

## Every tick is a ratio

Each tick shows a pair: 2 pounds for 3 dollars, 4 pounds for 6
dollars, 6 pounds for 9 dollars.

These are the same pairs as the columns of the ratio table. So each
tick shows an equivalent ratio. 2 : 3 times 2 is 4 : 6.

One step to the right is like adding a column: 2 more pounds and 3
more dollars. That is one more whole batch, so the ratio stays the
same.

```figure
(still (m6p1-dnl 80 280 70 3 "pounds" "dollars" '("0" "2" "4" "6") '("0" "3" "6" "9")))
(define k (+ 1 (modulo (floor (seconds)) 3)))
(frame (- (+ 80 (* k 66.7)) 17) 44 34 106 'grey 2)
(if (>= (said) 1) (text 160 180 "2 : 3 times 2 is 4 : 6" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 206 "one step: 2 more pounds, 3 more dollars" 'centre 'small))
```

---

## Halfway

Now, 5 pounds. It is not on a tick yet, because the ticks go 2, 4
and 6.

So split each step in half. Halfway from 0 to 2 pounds is 1 pound.
Halfway from 0 to 3 dollars is 1 dollar 50 cents.

Now each tick is 1 more pound on top, and 1 dollar 50 cents more
below. The ticks line up all the way along.

```figure
(cond
  ((>= (said) 2)
   (m6p1-dnl 80 290 80 6 "pounds" "dollars" '("0" "1" "2" "3" "4" "5" "6") '("0" "1.50" "3" "4.50" "6" "7.50" "9")))
  ((>= (said) 1)
   (m6p1-dnl 80 290 80 6 "pounds" "dollars" '("0" "1" "2" "" "4" "" "6") '("0" "1.50" "3" "" "6" "" "9")))
  (else
   (m6p1-dnl 80 290 80 3 "pounds" "dollars" '("0" "2" "4" "6") '("0" "3" "6" "9"))))
(if (= (said) 0) (text 255 50 "5?" 'centre 'small 'bold))
(if (>= (said) 1) (text 160 190 "half of 2 is 1, half of 3 is 1.50" 'centre 'small 'bold))
```

---

## Up to 5 pounds

Now find 5 pounds on the top line. Below it is 7 dollars 50 cents.

You can see why. 5 pounds is 5 steps of 1 pound. And 5 times 1 dollar
50 cents is 7 dollars 50 cents.

Or start from 4 pounds, which cost 6 dollars. Add one more pound: 6
dollars plus 1 dollar 50 cents is 7 dollars 50 cents. Both ways agree.

```figure
(still (m6p1-dnl 80 290 70 6 "pounds" "dollars" '("0" "1" "2" "3" "4" "5" "6") '("0" "1.50" "3" "4.50" "6" "7.50" "9")))
(frame 238 44 34 106 'ink 2)
(if (>= (said) 1) (text 160 180 "5 x 1.50 = 7.50" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 206 "or 6 + 1.50 = 7.50" 'centre 'body))
```

---

## Two slips

Watch for two slips. The first: 5 times 3 is 15 dollars. But 3
dollars is the price of 2 pounds, not 1 pound.

The second: 5 pounds is 3 more than 2 pounds, so someone adds 3
dollars to 3 dollars and gets 6. But the line shows 6 dollars under 4
pounds, not 5.

Check any answer against the line. 7 dollars 50 cents sits between 6
and 9, just as 5 pounds sits between 4 and 6.

```figure
(text 20 40 "5 x 3 = 15?" 'body 'bold)
(text 20 62 "3 dollars buys 2 pounds, not 1" 'small)
(if (>= (said) 1)
  (begin
    (text 20 104 "3 + 3 = 6?" 'body 'bold)
    (text 20 126 "6 dollars buys 4 pounds, not 5" 'small)))
(if (>= (said) 2)
  (begin
    (text 20 172 "7.50 is between 6 and 9" 'body)
    (text 20 196 "5 is between 4 and 6" 'body)))
```

---

## One more, slowly

A juice press fills 8 bottles every 6 minutes, at a steady pace. How
many bottles does it fill in 15 minutes?

Draw minutes on top and bottles below. Mark 0 and 0. Then put 6
above 8.

15 is not a multiple of 6. So halve the step: 3 minutes fill 4
bottles.

Now count steps of 3 minutes: 3, 6, 9, 12, 15. That is 5 steps. Below
them are 4, 8, 12, 16 and 20 bottles.

So the press fills 20 bottles in 15 minutes. Check: 15 minutes is 5
steps of 3, and 20 bottles is 5 steps of 4. It fits.

```figure
(still (text 160 26 "8 bottles every 6 minutes" 'centre 'small 'bold))
(define tops
  (cond ((>= (said) 3) '("0" "3" "6" "9" "12" "15"))
        ((>= (said) 2) '("0" "3" "6" "" "" ""))
        ((>= (said) 1) '("0" "" "6" "" "" ""))
        (else '("" "" "" "" "" ""))))
(define bots
  (cond ((>= (said) 3) '("0" "4" "8" "12" "16" "20"))
        ((>= (said) 2) '("0" "4" "8" "" "" ""))
        ((>= (said) 1) '("0" "" "8" "" "" ""))
        (else '("" "" "" "" "" ""))))
(m6p1-dnl 80 280 70 5 "minutes" "bottles" tops bots)
(if (>= (said) 4)
  (begin
    (frame 263 44 34 106 'ink 2)
    (text 160 190 "20 bottles in 15 minutes" 'centre 'body 'bold)))
```

---

## A ruler with two edges

You may have seen one in real life. Some rulers have inches on one
edge and centimeters on the other.

Both edges start at 0, and the marks line up all the way along. That
ruler is a double number line.

Any two amounts that come in a fixed ratio can share a picture like
this: prices, recipes, or a steady pace.

```figure
(still
  (frame 30 60 260 80 'ink 1.5)
  (for-range 0 4 (lambda (i)
    (line (+ 40 (* 60.96 i)) 60 (+ 40 (* 60.96 i)) 80 'ink 1.5)
    (text (+ 40 (* 60.96 i)) 94 i 'centre 'small)))
  (for-range 0 11 (lambda (j)
    (line (+ 40 (* 24 j)) 140 (+ 40 (* 24 j)) 126 'ink 1)))
  (for-range 0 6 (lambda (j)
    (text (+ 40 (* 48 j)) 120 (* 2 j) 'centre 'small)))
  (text 290 50 "inches" 'right 'small)
  (text 290 158 "centimeters" 'right 'small))
(if (>= (said) 1) (text 160 190 "0 lines up with 0" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 212 "prices, recipes, a steady pace" 'centre 'small))
```

---

## In short

A double number line has a line for each amount. Both lines start at
0 together, and the ticks line up.

Each tick shows an equivalent ratio. Each equal step adds one whole
batch.

To find a value between ticks, split the steps. Find the value for 1
first, then count up.

```figure
(still (m6p1-dnl 80 280 60 3 "pounds" "dollars" '("0" "2" "4" "6") '("0" "3" "6" "9")))
(if (>= (said) 1) (text 160 166 "each tick: an equivalent ratio" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 196 "between ticks? find 1 first" 'centre 'small 'bold))
```
