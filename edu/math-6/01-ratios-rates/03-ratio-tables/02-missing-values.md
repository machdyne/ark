# Missing values in ratio tables

```lesson
(objective "Find a missing value in a ratio table by finding the number that multiplies one quantity and using it on the other.")
(standards "6.RP.A.3a")
(minutes 25)
```

You can find a missing number in a ratio table by finding what the
known quantity was multiplied by.

A punch uses 3 cups of juice for every 5 cups of soda. How much juice
goes with 35 cups of soda?

- Soda went from 5 to 35: 35 ÷ 5 = 7, so it was multiplied by 7.
- Multiply the juice by 7 too: 3 × 7 = 21.

```figure
(m6p1-table 50 80 80 60 '(("juice" "3" "?") ("soda" "5" "35")))
(m6p1-hop 50 80 80 60 0 1 -1 "× 7")
(m6p1-hop 50 132 80 60 0 1 1 "× 7")
(caption "The same number multiplies both rows")
```

```check
(number
  (ask "How many cups of juice go with 35 cups of soda?")
  (answer 21) (from "3 * 7")
  (true "5 * 7 = 35")
  (wrong-if 33 "33 adds 30 to 3, as 5 + 30 = 35. The soda was multiplied by 7, so multiply the juice by 7.")
  (wrong-if 7 "7 is the number the soda was multiplied by. Use it on the juice: 3 × 7.")
  (hint "35 ÷ 5 = 7"))
```

---

## Dividing

The multiplier can take you down the table too. 24 : 40 and ? : 5. The
40 was divided by 8 to get 5, so divide 24 by 8 as well: 3.

```check
(number
  (ask "24 : 40 and ? : 5 are in one ratio table. What is the missing number?")
  (answer 3) (from "24 ÷ 8")
  (true "40 ÷ 8 = 5")
  (wrong-if 8 "8 is what you divide by. Use it on 24: 24 ÷ 8 = 3.")
  (wrong-if 19 "19 is 24 - 5. Subtracting does not keep the ratio. The 40 was divided by 8, so divide 24 by 8.")
  (hint "40 ÷ ? = 5"))
```

---

## Through a smaller column

Sometimes the multiplier is not a whole number. 4 : 6 and ? : 15: 6 does
not go into 15 evenly. Go through a smaller column first.

- Divide 4 : 6 by 2: 2 : 3.
- Multiply 2 : 3 by 5: 10 : 15.

```figure
(m6p1-table 30 80 80 60 '(("top" "4" "2" "10") ("bottom" "6" "3" "15")))
(m6p1-hop 30 80 80 60 0 1 -1 "÷ 2")
(m6p1-hop 30 132 80 60 1 2 1 "× 5")
(caption "Go down to 2 : 3, then up to 10 : 15")
```

```check
(number
  (ask "6 : 9 and ? : 15 are in one ratio table. What is the missing number?")
  (answer 10) (from "(6 ÷ 3) * 5")
  (true "(9 ÷ 3) * 5 = 15")
  (wrong-if 12 "12 adds 6 to 6, as 9 + 6 = 15. Divide 6 : 9 by 3 to get 2 : 3, then multiply by 5.")
  (hint "Divide 6 : 9 by 3 first.")
  (hint "2 : 3 times 5 is ? : 15."))
```

---

## Worked example

```example
(example
  (problem "A printer prints 8 pages every 3 minutes. How many pages does it print in 12 minutes?")
  (step "Minutes went from 3 to 12: 12 ÷ 3 = 4.")
  (step "Multiply the pages by 4 too: 8 × 4 = 32.")
  (step "8 : 3 and 32 : 12 are equivalent ratios.")
  (answer "32 pages"))
```

Now one to finish: the same printer prints 56 pages.

```check
(number
  (ask "How many minutes does the printer take for 56 pages?")
  (answer 21) (from "3 * 7") (unit "minutes")
  (true "8 * 7 = 56")
  (wrong-if 51 "51 adds 48 to 3, as 8 + 48 = 56. 56 is 8 × 7, so multiply 3 by 7.")
  (wrong-if 7 "7 is the multiplier. The minutes are 3 × 7.")
  (hint "56 ÷ 8 = ?"))
```

---

## Practice

```check
(number
  (ask "2 : 9 and 14 : ? are in one ratio table. What is the missing number?")
  (answer 63) (from "9 * 7")
  (true "2 * 7 = 14")
  (wrong-if 21 "21 adds 12 to 9, as 2 + 12 = 14. Multiply 9 by 7.")
  (hint "14 = 2 × ?"))
```

```check
(number
  (ask "A ratio table has 12 : 18. What goes with 30 in the bottom row?")
  (answer 20) (from "(12 ÷ 6) * 10")
  (true "(18 ÷ 6) * 10 = 30")
  (wrong-if 24 "24 adds 12 to 12, as 18 + 12 = 30. Go through 2 : 3 instead: divide by 6, then multiply by 10.")
  (hint "Divide 12 : 18 by 6 first.")
  (hint "2 : 3 times 10 is ? : 30."))
```

---

```check
(number
  (ask "A car uses 3 gallons of gas for every 90 miles. How many miles does it go on 7 gallons?")
  (answer 210) (from "90 ÷ 3 * 7") (unit "miles")
  (wrong-if 94 "94 adds 4, as 3 + 4 = 7. Go through 1 gallon: 90 ÷ 3 = 30 miles, then 30 × 7.")
  (wrong-if 270 "270 is 90 × 3. Find the miles for 1 gallon first: 90 ÷ 3.")
  (hint "1 gallon: 90 ÷ 3 = 30 miles."))
```

So: find the number that multiplies (or divides) the known quantity, use it on the other quantity, and go through a smaller column when it is not a whole number.

# Lecture

## A gap in the table

Last time, you built ratio tables by multiplying and by adding columns.
Now a column has a gap in it.

A punch uses 3 cups of juice for every 5 cups of soda. For a party, you
have 35 cups of soda. How much juice do you need?

You could add columns, one batch at a time, until you reach 35. But
there is a faster way.

```figure
(still (text 160 34 "punch" 'centre 'body 'bold))
(m6p1-table 50 80 84 60 (if (>= (said) 1) '(("juice" "3" "?") ("soda" "5" "35")) '(("juice" "3") ("soda" "5"))))
(if (>= (said) 2)
  (begin
    (text 160 176 "add columns up to 35? slow" 'centre 'small)
    (text 160 204 "a faster way" 'centre 'body 'bold)))
```

---

## Find the multiplier

Look at the row where you know both numbers. The soda went from 5 to
35.

What times 5 is 35? 35 divided by 5 is 7. So the soda was multiplied
by 7.

Both rows must be multiplied by the same number. So multiply the juice
by 7 too: 3 times 7 is 21.

You need 21 cups of juice for 35 cups of soda.

```figure
(still (text 160 34 "find the multiplier" 'centre 'body 'bold))
(m6p1-table 50 80 84 60 (if (>= (said) 2) '(("juice" "3" "21") ("soda" "5" "35")) '(("juice" "3" "?") ("soda" "5" "35"))))
(if (>= (said) 1) (m6p1-hop 50 132 84 60 0 1 1 "x 7"))
(if (>= (said) 2) (m6p1-hop 50 80 84 60 0 1 -1 "x 7"))
(text 160 186 (cond ((>= (said) 2) "3 x 7 = 21") ((>= (said) 1) "35 ÷ 5 = 7") (else "soda: from 5 to 35")) 'centre 'body)
(if (>= (said) 3) (text 160 210 "21 cups of juice for 35 of soda" 'centre 'small 'bold))
```

---

## Why the same number

Why must it be the same number? Think in batches. One batch is 3 cups
of juice and 5 cups of soda.

35 cups of soda is 7 batches of 5.

Seven batches need 7 lots of 3 cups of juice. That is 21 cups. Use a
different number on each row, and the punch tastes different.

```figure
(still (text 160 34 "in batches" 'centre 'body 'bold))
(define n (if (>= (said) 1) 7 1))
(m6p1-tapes 70 60 30 (list (list "juice" n "3") (list "soda" n "5")))
(text 160 150 (if (>= (said) 1) "7 batches of 5 = 35 cups of soda" "1 batch: 3 juice, 5 soda") 'centre 'small)
(if (>= (said) 2)
  (begin
    (text 160 176 "7 batches of 3 = 21 cups of juice" 'centre 'small 'bold)
    (text 160 204 "the same number on both rows" 'centre 'small)))
```

---

## Going down the table

The multiplier can take you down the table too. A big tub of trail mix
has 18 cups of nuts and 30 cups of raisins. How many nuts go with 5
cups of raisins?

The raisins went from 30 down to 5. 30 divided by 6 is 5.

So divide the nuts by 6 as well. 18 divided by 6 is 3. You need 3 cups
of nuts.

```figure
(still (text 160 34 "trail mix" 'centre 'body 'bold))
(m6p1-table 50 80 84 60 (if (>= (said) 2) '(("nuts" "18" "3") ("raisins" "30" "5")) '(("nuts" "18" "?") ("raisins" "30" "5"))))
(if (>= (said) 1)
  (begin
    (m6p1-hop 50 132 84 60 0 1 1 "÷ 6")
    (text 160 186 "30 ÷ 6 = 5" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (m6p1-hop 50 80 84 60 0 1 -1 "÷ 6")
    (text 160 208 "18 ÷ 6 = 3 cups of nuts" 'centre 'small 'bold)))
```

---

## When it does not divide evenly

Sometimes the numbers do not divide evenly. A cocoa mix uses 6 scoops
of powder for 8 cups of milk. How much powder goes with 20 cups of
milk?

8 does not go into 20 a whole number of times. So go through a smaller
column first.

Divide 6 : 8 by 2, and you get 3 : 4. That is the smallest batch.

Now 4 times 5 is 20. So multiply 3 : 4 by 5 to get 15 : 20. You need
15 scoops.

```figure
(still (text 160 34 "cocoa" 'centre 'body 'bold))
(m6p1-table 30 80 70 60
  (cond ((>= (said) 3) '(("powder" "6" "3" "15") ("milk" "8" "4" "20")))
        ((>= (said) 2) '(("powder" "6" "3" "?") ("milk" "8" "4" "20")))
        (else '(("powder" "6" "?") ("milk" "8" "20")))))
(if (= (said) 1) (text 160 186 "20 ÷ 8: not a whole number" 'centre 'small))
(if (>= (said) 2) (m6p1-hop 30 80 70 60 0 1 -1 "÷ 2"))
(if (>= (said) 3)
  (begin
    (m6p1-hop 30 132 70 60 1 2 1 "x 5")
    (text 160 198 "15 scoops for 20 cups of milk" 'centre 'small 'bold)))
```

---

## The adding slip

The most common slip is to add. In the punch, the soda went from
5 to 35. That is 30 more.

So some people add 30 to the juice too, and get 33 cups.

Check it. In 3 to 5, there is less juice than soda. But 33 to 35 is
nearly half and half. The right answer, 21 : 35, has the same share of
juice as 3 : 5.

A ratio table always multiplies or divides. It never adds the same
number to both rows.

```figure
(define (bar y lab f)
  (text 92 (+ y 15) lab 'right 'small 'bold)
  (rect 100 y (* 150 f) 20 'warm)
  (frame 100 y 150 20 'ink 1.5))
(still
  (text 160 34 "shaded: the share of juice" 'centre 'small)
  (bar 60 "3 : 5" 0.375))
(if (>= (said) 1)
  (begin
    (bar 100 "33 : 35" (/ 33 68))
    (text 160 186 "3 + 30 = 33: the slip" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (bar 140 "21 : 35" 0.375)
    (text 258 115 "more" 'left 'small)
    (text 258 155 "same" 'left 'small)))
(if (>= (said) 3) (text 160 208 "multiply or divide, never add" 'centre 'small 'bold))
```

---

## An example, slowly

A banner has 5 stars for every 2 stripes. A big banner has 45 stars.
How many stripes does it have?

Put what you know in a table: 5 stars and 2 stripes. Then 45 stars,
and a question mark.

Find the multiplier on the full row. The stars went from 5 to 45. 45
divided by 5 is 9.

Use it on the other row: 2 times 9 is 18 stripes.

Check: divide 45 : 18 by 9, and you are back at 5 : 2. And there are
still more stars than stripes.

```figure
(still (text 160 34 "a banner" 'centre 'body 'bold))
(if (= (said) 0)
  (begin
    (text 160 84 "5 stars for every 2 stripes" 'centre 'body)
    (text 160 114 "45 stars: how many stripes?" 'centre 'body)))
(if (>= (said) 1)
  (m6p1-table 50 80 84 60 (if (>= (said) 3) '(("stars" "5" "45") ("stripes" "2" "18")) '(("stars" "5" "45") ("stripes" "2" "?")))))
(if (>= (said) 2)
  (begin
    (m6p1-hop 50 80 84 60 0 1 -1 "x 9")
    (text 160 182 (if (>= (said) 4) "check: 45 : 18 ÷ 9 = 5 : 2" "45 ÷ 5 = 9") 'centre 'small)))
(if (>= (said) 3)
  (begin
    (m6p1-hop 50 132 84 60 0 1 1 "x 9")
    (text 160 206 "2 x 9 = 18 stripes" 'centre 'small 'bold)))
```

---

## In the kitchen

You use this every time you scale a recipe. A soup for 4 people needs
3 carrots. For 24 people, the number of people is 6 times as big, so
you need 6 times the carrots: 18.

Cooks do this all the time. Find the multiplier on one row, then use
it on the other.

```figure
(still
  (text 160 34 "soup" 'centre 'body 'bold)
  (m6p1-table 50 80 84 60 '(("people" "4" "24") ("carrots" "3" "18")))
  (m6p1-hop 50 80 84 60 0 1 -1 "x 6")
  (m6p1-hop 50 132 84 60 0 1 1 "x 6"))
(if (>= (said) 1) (text 160 200 "find the multiplier, use it again" 'centre 'small 'bold))
```

---

## In short

To fill a gap in a ratio table, find the multiplier on the row you
know.

Use the same number on the other row. Multiply to go up the table, or
divide to go down.

If it does not divide evenly, go through a smaller column first. And
never add the same number to both rows.

```figure
(still (text 160 44 "a gap in a ratio table" 'centre 'body 'bold))
(text 160 84 "find the multiplier" 'centre 'small)
(if (>= (said) 1) (text 160 116 "use it on the other row" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 148 "go through a smaller column" 'centre 'small)
    (text 160 186 "never add the same number" 'centre 'body 'bold)))
```
