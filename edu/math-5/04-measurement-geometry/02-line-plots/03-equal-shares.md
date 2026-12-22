# Sharing out a total

```lesson
(objective "Find how much each container would hold if the total on a line plot were shared out equally, such as the water in 8 beakers.")
(standards "5.MD.B.2")
(minutes 25)
```

You can find how much each container would hold if the total were shared out equally.

8 beakers hold different amounts of water. The line plot shows each amount.

```figure
(m5p4-plot 40 280 160 0 8 8 '(0 1 2 1 1 1 0 1 1))
(caption "Water in 8 beakers (liters)")
```

```check
(number
  (ask "How many beakers hold 1/4 liter?")
  (answer 2) (unit "beakers") (from "2")
  (wrong-if 1 "Look above 1/4, not 1/8. There are 2 Xs above 1/4.")
  (hint "Count the Xs above 1/4."))
```

---

## Step 1: the total

First add all the amounts. Write them in eighths:

$1/8 + 2/8 + 2/8 + 3/8 + 4/8 + 5/8 + 7/8 + 8/8$

```check
(number
  (ask "How many liters of water are there in all?")
  (answer 4) (unit "L") (from "1/8 + 1/4 + 1/4 + 3/8 + 1/2 + 5/8 + 7/8 + 1")
  (wrong-if 8 "8 is the number of beakers. Add the amounts: 32 eighths in all.")
  (wrong-if 32 "32 eighths is right. In liters, that is 32/8 = 4.")
  (hint "Add the numerators: 1 + 2 + 2 + 3 + 4 + 5 + 7 + 8.")
  (hint "32/8 = ?"))
```

---

## Step 2: share it out

Now pour all the water into one jug. Then pour it back, the same amount into each beaker.

4 liters shared by 8 beakers is $4 ÷ 8 = 4/8$ liter each.

```figure
(for-range 0 8 (lambda (i) (let ((x (+ 24 (* i 36)))) (rect x 115 26 45 'cool) (frame x 70 26 90 'ink 1.5))))
(label 160 55 "the same in each: 4/8 liter")
(caption "8 beakers, each 1/2 full")
```

```check
(choice
  (ask "4 liters shared equally by 8 beakers. How much is in each?")
  (right "1/2 liter" (true "4 / 8 = 1/2"))
  (wrong "2 liters" (false "4 / 8 = 2") "That divides 8 by 4. The 4 liters are shared, so divide 4 by 8.")
  (wrong "4 liters" "4 liters is all the water. Each beaker gets only part of it.")
  (wrong "1/8 liter" "1/8 would be 1 liter shared by 8. Here 4 liters are shared.")
  (hint "A fraction is a division: 4 ÷ 8 = 4/8.")
  (hint "4/8 = 1/2"))
```

---

## A worked example

Each beaker would hold 1/2 liter, though some held more and some less before.

```example
(example
  (problem "5 cups hold 1/2, 1/2, 3/4, 3/4 and 1/2 cup of juice. 4 friends share all the juice equally. How much does each get?")
  (step "The total: 2/4 + 2/4 + 3/4 + 3/4 + 2/4 = 12/4 = 3 cups.")
  (step "Share 3 cups among 4 friends: 3 ÷ 4.")
  (step (number (ask "How much juice does each friend get? (cups)") (answer 0.75) (from "3 / 4")
          (wrong-if 1.333 "That divides 4 by 3. The 3 cups are shared by 4 friends: 3 ÷ 4.")))
  (answer "Each friend gets 3 ÷ 4 = 3/4 cup."))
```

---

## Practice

```figure
(m5p4-plot 40 280 160 0 4 4 '(0 1 2 1 2))
(caption "Sand in 6 bags (pounds)")
```

```check
(number
  (ask "How many pounds of sand are in the 6 bags in all?")
  (answer 4) (unit "lb") (from "1/4 + 1/2 + 1/2 + 3/4 + 1 + 1")
  (wrong-if 6 "6 is the number of bags. Add the amounts: 16 quarters in all.")
  (hint "In quarters: 1 + 2 + 2 + 3 + 4 + 4.")
  (hint "16/4 = ?"))
```

```check
(number
  (ask "If the sand were shared equally by the 6 bags, how many pounds would each hold?")
  (answer 0.66667) (within 0.01) (unit "lb") (from "4 / 6")
  (wrong-if 1.5 "That divides 6 by 4. The 4 pounds are shared by 6 bags: 4 ÷ 6 = 4/6.")
  (hint "4 pounds shared by 6 bags: 4 ÷ 6.")
  (hint "4 ÷ 6 = 4/6 = 2/3"))
```

To share a total equally, add all the measurements, then divide by how many share it.

# Lecture

## A new question

Last time, you found totals and differences on a line plot. Now there
is a new question.

Five friends picked blueberries. The line plot shows how many pounds
each friend picked.

What if they put all the berries together, and shared them out
equally? How much would each friend get?

```figure
(still
  (text 160 36 "Blueberries picked (pounds)" 'centre 'small)
  (m5p4-plot 40 280 160 0 8 8 '(0 0 1 1 1 0 0 1 1)))
(if (>= (said) 2) (text 160 80 "share it all equally?" 'centre 'body 'bold))
```

---

## Read the plot

Each X is one friend's berries. Read them from left to right.

One fourth, three eighths, one half, seven eighths, and one whole pound.

Some friends have much more than others. Sharing equally will make it
fair.

```figure
(still (m5p4-plot 40 280 160 0 8 8 '(0 0 1 1 1 0 0 1 1)))
(if (>= (said) 1) (text 160 50 "1/4, 3/8, 1/2, 7/8, 1" 'centre 'body))
(if (>= (said) 2) (text 160 80 "not fair yet" 'centre 'small 'bold))
```

---

## Step one: the total

Step one is the total. To add, write every amount in eighths.

One fourth is two eighths. One half is four eighths. One whole is eight
eighths.

Two plus three plus four plus seven plus eight is twenty-four. So the
total is twenty-four eighths.

Twenty-four eighths is three. The friends picked three pounds in all.

```figure
(still
  (for-range 0 5
    (lambda (i) (text (+ 50 (* 55 i)) 60 (list-ref '("1/4" "3/8" "1/2" "7/8" "1") i) 'centre 'body))))
(define (row l y)
  (for-range 0 5
    (lambda (i) (text (+ 50 (* 55 i)) y (list-ref l i) 'centre 'body))))
(if (>= (said) 1) (row '("2/8" "3/8" "4/8" "7/8" "8/8") 105))
(if (>= (said) 2) (text 160 150 "2 + 3 + 4 + 7 + 8 = 24 eighths" 'centre 'body))
(if (>= (said) 3) (math 160 200 "24/8 = 3" 22))
```

---

## Step two: share it

Step two is to share. Put all three pounds in one big bowl.

Then give each of the five friends the same amount. That is three
divided by five.

A fraction is a division. So each friend gets three fifths of a pound.

```figure
(if (>= (said) 2)
  (m5p3-share 40 40 240 26 3 5)
  (for-range 0 3 (lambda (i) (frac-bar-at 40 (+ 40 (* 34 i)) 240 26 1 0 'cool))))
(if (< (said) 2) (text 160 160 "3 pounds" 'centre 'body))
(if (>= (said) 1) (math 160 200 (if (>= (said) 2) "3 ÷ 5 = 3/5" "3 ÷ 5") 22))
```

---

## Making it level

Picture the berries in five buckets. Some are nearly full, and some are
nearly empty.

Pour from the fuller buckets into the others, until all are level.

Every bucket ends at the same height: three fifths of a pound.

```figure
(still
  (for-range 0 5 (lambda (i) (frame (+ 50 (* 50 i)) 80 30 100 'ink 1.5))))
(define amts '(0.25 0.375 0.5 0.875 1))
(define k (cond ((= (said) 0) 0) ((= (said) 1) (clamp (/ (modulo (seconds) 4) 2.5) 0 1)) (else 1)))
(for-range 0 5
  (lambda (i)
    (let ((h (* 100 (lerp (list-ref amts i) 0.6 k))))
      (rect (+ 52 (* 50 i)) (- 178 h) 26 h 'cool))))
(text 160 50 (if (>= (said) 2) "level" "before") 'centre 'body 'bold)
(if (>= (said) 2)
  (begin
    (line 40 118 290 118 'ink 1)
    (text 160 210 "3/5 pound each" 'centre 'body 'bold)))
```

---

## Not on the plot

Here is something to notice. Three fifths is not one of the marks on
the plot.

The marks are eighths. Three fifths falls between one half and five
eighths.

That is fine. An equal share does not have to be one of the amounts
you measured.

```figure
(m5p3-line 30 290 120 1 8 'none)
(math 30 144 "0" 14)
(math 160 144 "1/2" 14)
(math (nl-x 0.625) 144 "5/8" 14)
(math 290 144 "1" 14)
(text 160 50 "marks in eighths" 'centre 'body)
(if (>= (said) 1)
  (begin
    (nl-mark 0.6 'warm)
    (math (nl-x 0.6) 92 "3/5" 18)))
(if (>= (said) 2) (text 160 205 "a share need not be a mark" 'centre 'body 'bold))
```

---

## Check it

Check the share by multiplying. Five friends each get three fifths.

Five times three fifths is fifteen fifths. That is three pounds, the
whole total.

Also, the share is more than the smallest amount and less than the
biggest. An equal share always lands in between.

```figure
(still (math 160 60 "5 * (3/5)" 22))
(if (>= (said) 1) (math 160 110 "5 * (3/5) = 15/5 = 3" 22))
(if (>= (said) 2)
  (begin
    (math 160 165 "1/4 < 3/5 < 1" 20)
    (text 160 205 "the share lands in between" 'centre 'body 'bold)))
```

---

## The wrong way round

A common slip is to divide the wrong way: five divided by three. That
gives one and two thirds pounds.

But that is more than the biggest amount on the plot! An equal share
can never be more than the biggest amount.

The total is what you share, so it goes first. Three divided by five.

```figure
(still (math 160 60 "5 ÷ 3 = 1 2/3" 22))
(if (>= (said) 1)
  (begin
    (line 100 40 220 70 'bad 2)
    (text 160 110 "more than 1 pound: too much" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (text 160 155 "total ÷ how many share it" 'centre 'small)
    (math 160 195 "3 ÷ 5 = 3/5" 22)))
```

---

## One more, slowly

Here is one more. Three glasses hold one half, three fourths and three
fourths of a cup of lemonade.

Step one, the total. In fourths, two plus three plus three is eight
fourths. That is two cups.

Step two, share it. Two cups shared by three glasses is two divided by
three: two thirds of a cup.

Check: three times two thirds is six thirds, which is two cups. It
matches.

```figure
(still
  (text 160 30 "Lemonade in 3 glasses (cups)" 'centre 'small)
  (m5p4-plot 40 280 110 0 4 4 '(0 0 1 2 0)))
(if (>= (said) 1) (text 160 158 "2/4 + 3/4 + 3/4 = 8/4 = 2 cups" 'centre 'small))
(if (>= (said) 2) (math 160 188 "2 ÷ 3 = 2/3" 20))
(if (>= (said) 3) (text 160 212 "3 x (2/3) = 6/3 = 2" 'centre 'small 'bold))
```

---

## In short

To share a total equally, first add all the amounts on the plot. Use a
common denominator.

Then divide the total by how many share it. The answer can be a
fraction.

Check by multiplying, and make sure the share lands between the
smallest and the biggest. Next, you will try some yourself.

```figure
(still (text 160 50 "1. add every X" 'centre 'body))
(if (>= (said) 1) (text 160 90 "2. total ÷ how many" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 130 "3. check by multiplying" 'centre 'body)
    (text 160 190 "3 ÷ 5 = 3/5 pound each" 'centre 'body 'bold)))
```
