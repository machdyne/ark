# Sharing in a ratio

```lesson
(objective "Share an amount in a given ratio.")
(minutes 20)
```

When two people put in different amounts, they may share the takings
in a ratio: here is how to split an amount fairly that way.

To share 50 dollars in the ratio 2 : 3:

1. Add the parts: 2 + 3 = 5 parts.
2. Find one part: 50 ÷ 5 = 10 dollars.
3. Multiply: 2 parts is 20 dollars, 3 parts is 30 dollars.

Check: 20 + 30 = 50.

```figure
(nu1-strip 20 70 280 50 2 3 'warm 'cool)
(label 48 145 "10")
(label 104 145 "10")
(label 160 145 "10")
(label 216 145 "10")
(label 272 145 "10")
(label 76 60 "20")
(label 216 60 "30")
(caption "50 dollars in 5 equal parts: 2 parts and 3 parts.")
```

```check
(number
  (ask "Share 40 dollars in the ratio 1 : 3. How much is the larger share?")
  (answer 30) (unit "dollars") (from "40 / 4 * 3")
  (wrong-if 10 "10 dollars is the smaller share, 1 part. The larger share is 3 parts: 30 dollars.")
  (wrong-if 13.33 "There are 1 + 3 = 4 parts, not 3. One part is 40 ÷ 4 = 10.")
  (hint "How many parts in all?")
  (hint "One part is 40 ÷ 4."))
```

---

## Worked example

```example
(example
  (problem "Two friends put 300 and 200 dollars into a market stall. They share the 1000 dollar takings in the ratio 3 : 2. How much does each get?")
  (step "Parts: 3 + 2 = 5.")
  (step "One part: 1000 ÷ 5 = 200 dollars.")
  (step "3 parts: 600 dollars. 2 parts: 400 dollars.")
  (answer "600 dollars and 400 dollars (600 + 400 = 1000)"))
```

```example
(example
  (problem "Share 84 dollars in the ratio 4 : 3.")
  (step "Parts: 4 + 3 = 7. One part: 84 ÷ 7 = 12 dollars.")
  (step (number (ask "How much is 4 parts?") (answer 48) (unit "dollars") (from "84 / 7 * 4")
    (wrong-if 12 "12 dollars is one part. 4 parts is 4 times that.")))
  (answer "48 dollars and 36 dollars"))
```

---

## A common mistake

Do not split the amount into halves first. In 2 : 3, nobody gets half:
the parts are 2 fifths and 3 fifths of the whole.

```check
(choice
  (ask "Share 90 dollars in the ratio 1 : 2. Which is right?")
  (right "30 dollars and 60 dollars" (true "90 / 3 = 30"))
  (wrong "45 dollars and 45 dollars" "That is the ratio 1 : 1. In 1 : 2, one person gets twice what the other gets.")
  (wrong "45 dollars and 90 dollars" "45 + 90 = 135, more than the 90 there is. The shares must add up to 90.")
  (wrong "1 dollar and 2 dollars" "The ratio gives the parts, not the dollars. 3 parts in all, so one part is 30 dollars.")
  (hint "1 + 2 = 3 parts."))
```

---

## Practice

```check
(number
  (ask "A 120 dollar bill is shared in the ratio 3 : 1. How much is the smaller share?")
  (answer 30) (unit "dollars") (from "120 / 4")
  (wrong-if 40 "There are 3 + 1 = 4 parts, so one part is 120 ÷ 4 = 30, not 120 ÷ 3.")
  (wrong-if 90 "90 dollars is the larger share, 3 parts. The smaller is 1 part.")
  (hint "Add the parts first."))
```

```check
(number
  (ask "A concrete mix is 1 part cement to 5 parts sand and gravel. How many buckets of cement for 36 buckets of mix in all?")
  (answer 6) (from "36 / 6")
  (wrong-if 7.2 "There are 1 + 5 = 6 parts, not 5. One part is 36 ÷ 6 = 6 buckets.")
  (wrong-if 30 "30 buckets is the sand and gravel. Cement is 1 part.")
  (hint "1 + 5 = 6 parts."))
```

```check
(number
  (ask "Share 250 dollars in the ratio 2 : 3. How much is the larger share?")
  (answer 150) (unit "dollars") (from "250 / 5 * 3")
  (wrong-if 100 "100 dollars is the smaller share (2 parts). The larger is 3 parts.")
  (wrong-if 125 "That is half. In 2 : 3 the shares are 2 fifths and 3 fifths.")
  (hint "One part is 250 ÷ 5 = 50."))
```

To share in a ratio, add the parts, divide to find one part, then
multiply for each share.

# Lecture

## Fair, but not equal

Sometimes a fair share is not an equal share. Two friends run a stall
together, but one put in more money than the other. It seems fair that
the one who put in more takes more.

A ratio says how to split it. A ratio of 2 to 3 means that for every 2
parts one person gets, the other gets 3.

The parts are all the same size. One person simply gets more of them.

```figure
(still (text 160 50 "2 : 3" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (nu1-strip 20 80 280 50 2 3 'warm 'cool)
    (text 76 156 "2 parts" 'centre 'small)
    (text 216 156 "3 parts" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "every part the same size" 'centre 'small 'bold))
```

---

## Three steps

Share 50 dollars in the ratio 2 to 3. There are three steps.

First, add the parts. 2 and 3 make 5 parts in all.

Second, find one part. 50 divided by 5 is 10 dollars.

Third, multiply for each share. 2 parts is 20 dollars, and 3 parts is
30 dollars.

```figure
(still
  (text 160 40 "50 dollars, 2 : 3" 'centre 'body 'bold)
  (nu1-strip 20 80 280 50 2 3 'warm 'cool))
(if (>= (said) 1) (text 160 184 "2 + 3 = 5 parts" 'centre 'small))
(if (>= (said) 2)
  (for-range 0 5 (lambda (i) (text (+ 48 (* 56 i)) 154 "10" 'centre 'body 'bold))))
(if (>= (said) 3)
  (begin
    (text 76 70 "20" 'centre 'body 'bold)
    (text 216 70 "30" 'centre 'body 'bold)
    (text 160 208 "2 x 10 = 20, 3 x 10 = 30" 'centre 'small)))
```

---

## Check it

Always check that the shares add up to the whole amount. 20 and 30
make 50. Nothing is lost, and nothing is made up.

You can also check the ratio itself. 20 to 30 is the same as 2 to 3:
divide both by 10.

```figure
(still (nu1-strip 20 60 280 50 2 3 'warm 'cool))
(if (>= (said) 0) (text 160 150 "20 + 30 = 50" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 184 "20 : 30 is 2 : 3" 'centre 'body))
```

---

## A market stall

Two friends put 300 and 200 dollars into a market stall. At the end,
the takings are 1000 dollars. They share them in the ratio 3 to 2, the
same as what they put in.

Add the parts: 3 and 2 make 5. One part is 1000 divided by 5, which is
200 dollars.

So the first friend gets 3 parts, 600 dollars. The second gets 2
parts, 400 dollars. And 600 and 400 make 1000.

```figure
(still (nu1-strip 20 80 280 50 3 2 'warm 'cool))
(if (>= (said) 0) (text 160 50 "put in 300 and 200: 3 : 2" 'centre 'small))
(if (>= (said) 1)
  (for-range 0 5 (lambda (i) (text (+ 48 (* 56 i)) 156 "200" 'centre 'small))))
(if (>= (said) 2)
  (begin
    (text 104 70 "600" 'centre 'body 'bold)
    (text 244 70 "400" 'centre 'body 'bold)
    (text 160 196 "600 + 400 = 1000" 'centre 'body)))
```

---

## Sevenths

The parts need not be few. Share 84 dollars in the ratio 4 to 3.

Add the parts: 4 and 3 make 7. One part is 84 divided by 7, which is
12 dollars.

4 parts is 48 dollars, and 3 parts is 36 dollars. Check: 48 and 36
make 84.

```figure
(still (nu1-strip 20 80 280 50 4 3 'warm 'cool))
(if (>= (said) 0) (text 160 40 "84 dollars, 4 : 3" 'centre 'body 'bold))
(if (>= (said) 1)
  (for-range 0 7 (lambda (i) (text (+ 40 (* 40 i)) 156 "12" 'centre 'small))))
(if (>= (said) 2)
  (begin
    (text 100 72 "48" 'centre 'body 'bold)
    (text 240 72 "36" 'centre 'body 'bold)
    (text 160 196 "48 + 36 = 84" 'centre 'body)))
```

---

## Not in halves

The most common mistake is to start by cutting the amount in half. But
in a ratio of 2 to 3, nobody gets half.

There are 5 parts in all. So one person gets two fifths of the whole,
and the other gets three fifths.

Share 250 dollars in the ratio 2 to 3. One part is 250 divided by
5, or 50. The shares are 100 and 150 dollars. Half would be 125, which is
neither.

```figure
(still (nu1-strip 20 70 280 50 2 3 'warm 'cool))
(if (>= (said) 0)
  (begin
    (line 160 60 160 130 'bad 2)
    (text 160 50 "not half" 'centre 'small)))
(if (>= (said) 1)
  (begin
    (text 76 150 "2/5" 'centre 'body)
    (text 216 150 "3/5" 'centre 'body)))
(if (>= (said) 2) (text 160 196 "250: 100 and 150" 'centre 'body 'bold))
```

---

## Divide by all the parts

Another slip is to divide by just one of the numbers. Share a 120
dollar bill in the ratio 3 to 1.

There are 3 and 1, so 4 parts, not 3. One part is 120 divided by 4,
which is 30 dollars. The shares are 90 and 30.

Dividing by 3 would give 40 for one part, and the shares would add up
to 160, more than the bill. The check catches it.

```figure
(still
  (text 160 40 "120 dollars, 3 : 1" 'centre 'body 'bold)
  (nu1-strip 20 64 280 50 3 1 'warm 'cool))
(if (>= (said) 1)
  (begin
    (text 160 140 "3 + 1 = 4 parts: 30 each" 'centre 'body)
    (text 160 164 "90 and 30" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 204 "120 / 3: shares add to 160" 'centre 'small))
```

---

## Beyond money

Ratios are not only for money. Concrete is often mixed by ratio. Say
the mix is 1 part cement to 5 parts sand and gravel.

You want 36 buckets of mix in all. Add the parts: 1 and 5 make 6. One
part is 36 divided by 6, so 6 buckets.

That is 6 buckets of cement, and 5 parts, or 30 buckets, of sand and
gravel. Recipes, paint and plant feed work the same way.

```figure
(still (nu1-strip 20 70 280 50 1 5 'warm 'cool))
(if (>= (said) 0)
  (begin
    (text 160 50 "cement 1 : 5 sand and gravel" 'centre 'small)))
(if (>= (said) 1) (text 160 150 "36 buckets / 6 parts = 6" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 43 64 "6" 'centre 'body 'bold)
    (text 160 184 "6 cement, 30 sand and gravel" 'centre 'body 'bold)))
```

---

## In short

To share in a ratio, add the parts. Divide the amount by that total to
find one part. Then multiply for each share.

Check that the shares add up to the whole. And remember that in a ratio
like 2 to 3, nobody gets half. Next, the practice.

```figure
(still
  (text 160 60 "1. add the parts" 'centre 'body)
  (text 160 88 "2. divide: one part" 'centre 'body)
  (text 160 116 "3. multiply for each share" 'centre 'body))
(if (>= (said) 1) (text 160 170 "check: the shares add up" 'centre 'body 'bold))
```
