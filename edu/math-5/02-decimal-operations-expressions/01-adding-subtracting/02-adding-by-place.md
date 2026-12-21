# Adding by place

```lesson
(objective "Add decimals by lining up the places, writing a 0 in an empty place and regrouping, such as 3.6 + 1.47 = 5.07.")
(standards "5.NBT.B.7")
(minutes 20)
```

You can add any decimals on paper by lining up the places.

Write the numbers one under the other, with the decimal points in one
column. Then ones are under ones, tenths under tenths and hundredths
under hundredths.

3.6 has no hundredths. Write a 0 there: 3.6 = 3.60. The 0 changes
nothing; it only keeps the column tidy.

```figure
(m5p2-column 110 60 '("3.60" "1.47") "+" "" '())
(text 140 60 "3 ones 6 tenths" 'left 'small)
(text 140 86 "1 one 4 tenths" 'left 'small)
(text 140 102 "7 hundredths" 'left 'small)
(caption "The decimal points in one column")
```

```check
(choice
  (ask "You add 2.5 and 0.34. Which way of lining them up is right?")
  (right "2.50 over 0.34, decimal points in one column")
  (wrong "2.5 over 0.34, both pushed to the right"
    "Then the 5 tenths sit over the 4 hundredths. Different places would be added together. Line up the decimal points.")
  (wrong "2.5 over .34, the 2 over the 3"
    "The 2 is 2 ones and the 3 is 3 tenths. They are different places. Line up the decimal points, then each place is under its own.")
  (hint "Which digits must be in the same column?"))
```

---

## Add from the right

Add the hundredths first, then the tenths, then the ones. Regroup as
in whole numbers: 10 of a place make 1 of the next place to the left.

For 3.60 + 1.47:

- Hundredths: 0 + 7 = 7.
- Tenths: 6 + 4 = 10 tenths. Write 0, regroup 1 one.
- Ones: 3 + 1 + 1 = 5.

```figure
(m5p2-column 200 60 '("3.60" "1.47") "+" "5.07" '("1" "" "" ""))
(caption "3.6 + 1.47 = 5.07")
```

Write the decimal point in the sum under the others.

```check
(text
  (ask "What is 2.8 + 4.35?")
  (accept "7.15") (accept "7.150")
  (true "2.8 + 4.35 = 7.15")
  (wrong-if "4.63" "The 8 is 8 tenths, but here it was added to the 5 hundredths. Write 2.8 as 2.80 and line up the decimal points.")
  (wrong-if "6.15" "8 + 3 = 11 tenths: write 1 and regroup 1 one. Ones: 2 + 4 + 1 = 7.")
  (hint "2.80 + 4.35. Hundredths first: 0 + 5.")
  (hint "Tenths: 8 + 3 = 11. Write 1, regroup 1."))
```

---

## Whole numbers and decimals

A whole number has its decimal point after the ones, even when you do
not write it: 6 = 6.00.

$$ 6 + 2.75 = 8.75 $$

```figure
(m5p2-column 200 60 '("6.00" "2.75") "+" "8.75" '())
(caption "6 = 6.00")
```

```check
(text
  (ask "What is 12 + 0.45?")
  (accept "12.45") (accept "12.450")
  (true "12 + 0.45 = 12.45")
  (wrong-if "0.57" "12 is 12 ones, not 12 hundredths. Write 12 as 12.00, then add.")
  (wrong-if "57" "The 0.45 is less than 1. Adding it to 12 gives a little more than 12.")
  (hint "12 = 12.00."))
```

---

## Worked example

```example
(example
  (problem "Add 15.08 + 3.94.")
  (step "Hundredths: 8 + 4 = 12. Write 2, regroup 1 tenth.")
  (step "Tenths: 0 + 9 + 1 = 10. Write 0, regroup 1 one.")
  (step "Ones: 5 + 3 + 1 = 9. Tens: 1.")
  (answer "15.08 + 3.94 = 19.02"))
```

```example
(example
  (problem "Add 7.6 + 2.58.")
  (step "Write 7.6 as 7.60, decimal points in one column.")
  (step "Hundredths: 0 + 8 = 8. Tenths: 6 + 5 = 11. Write 1, regroup 1 one.")
  (step (text (ask "Ones: 7 + 2 + 1 = 10. So 7.6 + 2.58 = ?")
    (accept "10.18") (accept "10.180")
    (true "7.6 + 2.58 = 10.18")
    (wrong-if "9.18" "Add the regrouped 1 to the ones: 7 + 2 + 1 = 10.")))
  (answer "7.6 + 2.58 = 10.18"))
```

---

## Practice

```check
(text
  (ask "What is 4.25 + 3.6?")
  (accept "7.85") (accept "7.850")
  (true "4.25 + 3.6 = 7.85")
  (wrong-if "4.61" "3.6 is 3 ones and 6 tenths. Line up the decimal points: 4.25 + 3.60.")
  (hint "3.6 = 3.60."))
```

```check
(text
  (ask "What is 9.47 + 0.86?")
  (accept "10.33") (accept "10.330")
  (true "9.47 + 0.86 = 10.33")
  (wrong-if "9.33" "4 + 8 + 1 = 13 tenths. Write 3 and regroup 1 one: 9 + 1 = 10 ones.")
  (wrong-if "9.1213" "Each column holds one digit. Regroup 13 hundredths and 13 tenths.")
  (hint "Hundredths: 7 + 6 = 13.")
  (hint "Tenths: 4 + 8 + 1 = 13."))
```

---

```check
(text
  (ask "What is 23.5 + 8 + 1.07?")
  (accept "32.57") (accept "32.570")
  (true "23.5 + 8 + 1.07 = 32.57")
  (wrong-if "24.65" "8 is 8 ones. Write it as 8.00 under the ones, not under the hundredths.")
  (hint "23.50 + 8.00 + 1.07."))
```

```check
(choice
  (ask "Lin adds 5.3 + 2.16 and gets 2.69. What went wrong?")
  (right "She lined up the last digits, so the 3 tenths went under the 6 hundredths")
  (wrong "She forgot to regroup"
    "No place here makes 10. The mistake is the lining up: 5.3 must be written as 5.30.")
  (wrong "Nothing: 2.69 is right" (false "5.3 + 2.16 = 2.69")
    "The sum must be more than 5, since 5.3 is more than 5. The right sum is 7.46.")
  (hint "Is 2.69 even more than 5.3?"))
```

So: line up the decimal points, write 0s in empty places, add from the right and regroup.

# Lecture

## Two runs

Rafi runs 3.6 kilometers on Monday. On Tuesday, Rafi runs 1.47
kilometers. How far is that in all?

You need 3.6 plus 1.47.

Shading squares works, but it gets slow with bigger numbers. Today you
will add on paper, place by place.

```figure
(still
  (text 160 60 "Monday: 3.6 km" 'centre 'body)
  (text 160 85 "Tuesday: 1.47 km" 'centre 'body))
(if (>= (said) 1) (text 160 135 "3.6 + 1.47 = ?" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 185 "place by place, on paper" 'centre 'body))
```

---

## Line up the decimal points

Write the numbers one under the other. Put the decimal points in one
column.

Now each place sits under its own place. Ones are under ones. Tenths
are under tenths.

And hundredths are under hundredths. You only ever add digits from the
same place.

```figure
(still (m5p2-column 200 70 '("3.6 " "1.47") "+" "" '()))
(if (= (said) 0) (frame 150 46 20 56 'ink 2))
(if (>= (said) 1)
  (begin
    (frame 130 46 20 56 'ink 2)
    (frame 170 46 20 56 'ink 2)
    (text 160 150 "ones under ones, tenths under tenths" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (frame 190 46 20 56 'ink 2)
    (text 160 172 "hundredths under hundredths" 'centre 'small)))
```

---

## Fill the empty place

Look at 3.6. It has no hundredths, so there is an empty spot.

Write a 0 there. Then 3.6 becomes 3.60.

You know that a zero at the end changes nothing. 3.60 is still 3 ones
and 6 tenths. The 0 just keeps the columns tidy.

```figure
(m5p2-column 200 70 (if (>= (said) 1) '("3.60" "1.47") '("3.6 " "1.47")) "+" "" '())
(if (= (said) 0) (frame 190 50 20 26 'ink 2))
(if (>= (said) 2) (text 160 160 "3.60 = 3.6" 'centre 'body 'bold))
```

---

## Add from the right

Now add, starting at the right. Hundredths: 0 plus 7 is 7.

Tenths: 6 plus 4 is 10 tenths. That is 1 whole. Write 0, and regroup
the 1 above the ones.

Ones: 3 plus 1, plus the regrouped 1, is 5.

Write the decimal point in the sum, right under the others. So 3.6
plus 1.47 is 5.07.

```figure
(define s (min 3 (said)))
(m5p2-column 200 70 '("3.60" "1.47") "+" (list-ref '("7" ".07" "5.07" "5.07") s) (if (>= s 1) '("1" "" "" "") '()))
(text 160 170 (list-ref '("0 + 7 = 7" "6 + 4 = 10 tenths" "3 + 1 + 1 = 5" "3.6 + 1.47 = 5.07") s) 'centre 'body 'bold)
(if (>= s 3) (frame 150 46 20 92 'ink 2))
```

---

## Why it works

Why does this work? It is the same as joining parts on the squares.

In the squares, 10 hundredths fill a column, which is 1 tenth. And 10
tenths fill a whole square.

On paper, that is regrouping. It works just like whole numbers, where
10 ones make 1 ten.

So you already know this method. The column of decimal points keeps
every place in line.

```figure
(still (m5p2-hund 30 40 12 100 'warm))
(if (>= (said) 1)
  (begin
    (text 230 70 "10 hundredths" 'centre 'small)
    (text 230 90 "= 1 tenth" 'centre 'small 'bold)
    (text 230 120 "10 tenths" 'centre 'small)
    (text 230 140 "= 1 whole" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 190 "like 10 ones = 1 ten" 'centre 'body))
(if (>= (said) 3) (text 160 212 "the same method, points in line" 'centre 'small 'bold))
```

---

## A common slip

Here is a common slip. Someone adds 5.3 and 2.16, and lines up the last
digits.

Then the 3 tenths sit over the 6 hundredths. The sum comes out as 2.69.

That cannot be right. The 5.3 alone is more than 5, so the sum must be
more than 5 too.

Line up the decimal points instead, and write 5.3 as 5.30. Now the sum
is 7.46.

```figure
(m5p2-column 120 70 '("5.3" "2.16") "+" (if (>= (said) 1) "2.69" "") '())
(if (>= (said) 2)
  (begin
    (line 30 140 130 100 'ink 2)
    (text 80 170 "more than 5!" 'centre 'small 'bold)))
(if (>= (said) 3)
  (begin
    (m5p2-column 270 70 '("5.30" "2.16") "+" "7.46" '())
    (text 160 205 "5.3 + 2.16 = 7.46" 'centre 'body 'bold)))
```

---

## Whole numbers

What about a whole number, like 6 plus 2.75?

A whole number has a decimal point too. You just do not write it. It
sits right after the ones.

So write 6 as 6.00. Then add as before: 6.00 plus 2.75 is 8.75.

```figure
(m5p2-column 200 70 (list-ref '(("6   " "2.75") ("6.  " "2.75") ("6.00" "2.75")) (min 2 (said))) "+" (if (>= (said) 2) "8.75" "") '())
(if (= (said) 1) (text 160 160 "6 = 6." 'centre 'body))
(if (>= (said) 2) (text 160 175 "6 + 2.75 = 8.75" 'centre 'body 'bold))
```

---

## An example, slowly

Let us add 15.08 and 3.94. Line up the decimal points first.

Hundredths: 8 plus 4 is 12. Write 2, and regroup 1 tenth.

Tenths: 0 plus 9, plus 1, is 10. Write 0, and regroup 1 one.

Ones: 5 plus 3, plus 1, is 9. Tens: just the 1.

So 15.08 plus 3.94 is 19.02.

```figure
(define s (min 4 (said)))
(m5p2-column 200 70 '("15.08" "3.94") "+"
  (list-ref '("" "2" ".02" "19.02" "19.02") s)
  (list-ref '(() ("1" "") ("1" "" "1" "") ("1" "" "1" "") ("1" "" "1" "")) s))
(if (>= s 1)
  (text 160 175 (list-ref '("" "8 + 4 = 12" "0 + 9 + 1 = 10" "5 + 3 + 1 = 9" "15.08 + 3.94 = 19.02") s) 'centre 'body 'bold))
```

---

## Does it make sense?

Always check with a quick estimate. 15.08 is about 15, and 3.94 is
about 4.

And 15 plus 4 is 19. The answer, 19.02, is very close. It makes sense.

To add decimals, line up the decimal points. Fill empty places with 0.
Then add from the right, and regroup. Next, you will try it yourself.

```figure
(still (text 160 40 "15.08 + 3.94 = 19.02" 'centre 'body 'bold))
(text 160 75 "about 15 + 4" 'centre 'body)
(if (>= (said) 1) (text 160 105 "= 19: close!" 'centre 'big 'bold))
(if (>= (said) 2)
  (begin
    (text 160 150 "line up the decimal points" 'centre 'small)
    (text 160 172 "fill empty places with 0" 'centre 'small)
    (text 160 194 "add from the right, regroup" 'centre 'small)))
```
