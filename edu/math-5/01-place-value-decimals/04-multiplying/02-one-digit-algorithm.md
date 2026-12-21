# The standard algorithm: one digit

```lesson
(objective "Multiply a number of up to 4 digits by a one-digit number with the standard algorithm, writing each regrouped digit above the next place.")
(standards "5.NBT.B.5")
(minutes 25)
```

You can multiply a number of up to 4 digits by a one-digit number with
the standard algorithm.

Find 2,436 × 7. Start at the ones and move left.

- Ones: $6 * 7 = 42$. Write 2. Regroup the 4 tens: write a small 4
  above the tens.
- Tens: $3 * 7 = 21$, plus 4 is 25. Write 5. Write a small 2 above the
  hundreds.
- Hundreds: $4 * 7 = 28$, plus 2 is 30. Write 0. Write a small 3 above
  the thousands.
- Thousands: $2 * 7 = 14$, plus 3 is 17. Write 17.

```figure
(define k (slider 'k 0 4 4 "Places done" 1))
(m5p1-mult 230 60 2436 7 (list-tail '("3" "2" "4" "") (- 3 (min k 3))) '() '() 0)
(m5p1-digits (substring "17052" (- 5 (if (= k 4) 5 k)) 5) 230 110 16 'body 'bold)
(label 160 170 (list-ref '("Start at the ones" "6 × 7 = 42" "3 × 7 + 4 = 25" "4 × 7 + 2 = 30" "2 × 7 + 3 = 17") k) 'body)
(caption "Small digits: the regrouped tens, hundreds, thousands")
```

```check
(number
  (ask "Find 2,436 × 7. What is the product?")
  (answer 17052) (from "2436 * 7")
  (wrong-if 14812 "Add the regrouped digits. 3 × 7 = 21, plus the 4 above, is 25.")
  (hint "Follow the figure one place at a time.")
  (hint "The last step is 2 × 7 + 3 = 17."))
```

---

## Add the regrouped digit after multiplying

The small digit above a place is added after you multiply that place.
It is not multiplied.

In 58 × 4: $8 * 4 = 32$, write 2, regroup 3. Then $5 * 4 = 20$, plus 3
is 23. So $58 * 4 = 232$.

```check
(choice
  (ask "In 67 × 3, you write 1 and regroup 2 from 7 × 3 = 21. What do you do next?")
  (right "6 × 3 = 18, then 18 + 2 = 20" (true "6 * 3 + 2 = 20"))
  (wrong "(6 + 2) × 3 = 24" (false "(6 + 2) * 3 = 20")
    "The regrouped 2 is 2 tens already made. Add it after you multiply the 6 tens.")
  (wrong "6 × 3 = 18, and forget the 2" (false "6 * 3 = 20")
    "The 2 tens from 7 × 3 must be counted. Add them to the 18 tens.")
  (hint "Multiply first, then add the small digit."))
```

---

## Zeros inside the number

A 0 times any digit is 0. You still add the regrouped digit.

In 304 × 6: $4 * 6 = 24$, write 4, regroup 2. Then $0 * 6 = 0$, plus
2 is 2. Then $3 * 6 = 18$.

$304 * 6 = 1824$, written 1,824.

```check
(number
  (ask "Find 405 × 8.")
  (answer 3240) (from "405 * 8")
  (wrong-if 3200 "0 × 8 = 0, but add the 4 regrouped from 5 × 8 = 40. The tens digit is 4.")
  (wrong-if 3204 "5 × 8 = 40: write 0 in the ones and regroup 4. Then 0 × 8 + 4 = 4 tens.")
  (hint "5 × 8 = 40. Write 0, regroup 4.")
  (hint "0 × 8 + 4 = 4."))
```

---

## Worked example

```example
(example
  (problem "Find 1,875 × 4.")
  (step "5 × 4 = 20. Write 0, regroup 2.")
  (step "7 × 4 = 28, plus 2 is 30. Write 0, regroup 3.")
  (step "8 × 4 = 32, plus 3 is 35. Write 5, regroup 3.")
  (step "1 × 4 = 4, plus 3 is 7. Write 7.")
  (answer "1,875 × 4 = 7,500"))
```

```example
(example
  (problem "Find 529 × 6.")
  (step "9 × 6 = 54. Write 4, regroup 5.")
  (step "2 × 6 = 12, plus 5 is 17. Write 7, regroup 1.")
  (step (number (ask "5 × 6 = 30, plus 1. What is 529 × 6?") (answer 3174) (from "529 * 6")
    (wrong-if 3074 "5 × 6 = 30, plus the regrouped 1 is 31. Write 31.")))
  (answer "529 × 6 = 3,174"))
```

---

## Practice

```check
(number
  (ask "Find 763 × 5.")
  (answer 3815) (from "763 * 5")
  (wrong-if 3505 "Add the regrouped digits: 6 × 5 = 30, plus 1 is 31. Then 7 × 5 = 35, plus 3 is 38.")
  (hint "3 × 5 = 15. Write 5, regroup 1."))
```

```check
(number
  (ask "Find 3,208 × 9.")
  (answer 28872) (from "3208 * 9")
  (wrong-if 28802 "0 × 9 = 0, but add the 7 regrouped from 8 × 9 = 72. The tens digit is 7.")
  (hint "8 × 9 = 72. Write 2, regroup 7.")
  (hint "0 × 9 + 7 = 7."))
```

---

```check
(number
  (ask "A box holds 144 pencils. How many pencils are in 6 boxes?")
  (answer 864) (from "144 * 6") (unit "pencils")
  (wrong-if 150 "That adds 6. Equal boxes means multiply: 144 × 6.")
  (wrong-if 644 "4 × 6 = 24: write 4, regroup 2. 4 × 6 + 2 = 26: write 6, regroup 2. 1 × 6 + 2 = 8.")
  (hint "4 × 6 = 24. Write 4, regroup 2."))
```

```check
(number
  (ask "Find 6,047 × 3.")
  (answer 18141) (from "6047 * 3")
  (wrong-if 18121 "4 × 3 = 12, plus the 2 regrouped from 7 × 3 = 21, is 14. Write 4, regroup 1.")
  (hint "7 × 3 = 21. Write 1, regroup 2."))
```

So: multiply each place from the ones, add the regrouped digit, and
write it above the next place.

# Lecture

## Seven weeks of apples

A farm stand sells 2,436 apples each week. How many does it sell in 7
weeks?

That is 2,436 times 7. In the last lesson, you estimated products. Now
you will find the exact answer.

You will use the standard algorithm. It is a short way to write the
work, with the answer on one row.

```figure
(still (text 160 36 "2,436 apples a week, for 7 weeks" 'centre 'small))
(if (>= (said) 1) (m5p1-mult 200 80 2436 7 '() '() '() 0))
(if (>= (said) 2) (text 160 190 "the standard algorithm" 'centre 'body 'bold))
```

---

## Each place times 7

First, see what the algorithm does. 2,436 is 2 thousands, 4 hundreds, 3
tens and 6 ones.

Multiply each part by 7. 6 times 7 is 42. And 30 times 7 is 210.

Then 400 times 7 is 2,800. And 2,000 times 7 is 14,000.

Add the four parts, and you get 17,052. The standard algorithm finds
the same answer. It just adds as it goes.

```figure
(still (text 160 36 "2,436 = 2,000 + 400 + 30 + 6" 'centre 'small))
(if (>= (said) 1)
  (begin
    (m5p1-digits "42" 200 66 16 'body 'ink)
    (m5p1-digits "210" 200 88 16 'body 'ink)
    (text 222 66 "6 × 7" 'left 'small)
    (text 222 88 "30 × 7" 'left 'small)))
(if (>= (said) 2)
  (begin
    (m5p1-digits "2800" 200 110 16 'body 'ink)
    (m5p1-digits "14000" 200 132 16 'body 'ink)
    (text 222 110 "400 × 7" 'left 'small)
    (text 222 132 "2,000 × 7" 'left 'small)))
(if (>= (said) 3)
  (begin
    (line 120 140 208 140 'ink 1.5)
    (m5p1-digits "17052" 200 162 16 'body 'bold)
    (text 160 205 "the algorithm adds as it goes" 'centre 'small)))
```

---

## Ones first

Now the algorithm. Write 2,436, with the 7 under its ones. Start at the
ones.

6 times 7 is 42. That is 4 tens and 2 ones.

Write the 2 in the ones place of the answer.

The 4 tens cannot stay in the ones. Regroup them: write a small 4 above
the tens. You will add it in the next step.

```figure
(m5p1-mult 200 70 2436 7 (if (>= (said) 3) '("4" "") '()) '() '() 0)
(if (>= (said) 2) (m5p1-digits "2" 200 120 16 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 170 "6 × 7 = 42" 'centre 'body 'bold)
    (text 160 195 "4 tens and 2 ones" 'centre 'small)))
```

---

## Then the tens

Next come the tens. 3 tens times 7 is 21 tens.

Now add the small 4. 21 tens plus 4 tens is 25 tens.

That is 2 hundreds and 5 tens. Write the 5 in the tens. Write a small 2
above the hundreds.

```figure
(m5p1-mult 200 70 2436 7 (if (>= (said) 2) '("2" "4" "") '("4" "")) '() '() 0)
(m5p1-digits (if (>= (said) 2) "52" "2") 200 120 16 'body 'bold)
(text 160 170 (list-ref '("3 × 7 = 21" "21 + 4 = 25" "write 5, regroup 2") (min 2 (said))) 'centre 'body 'bold)
```

---

## Hundreds and thousands

Hundreds: 4 times 7 is 28. Add the small 2, and you get 30.

Write the 0 in the hundreds, and a small 3 above the thousands.

Thousands: 2 times 7 is 14. Add the small 3, and you get 17.

There is no place left to the left, so write all of 17. So the answer
is 17,052.

```figure
(m5p1-mult 200 70 2436 7 (if (>= (said) 1) '("3" "2" "4" "") '("2" "4" "")) '() '() 0)
(m5p1-digits (list-ref '("52" "052" "052" "17052") (min 3 (said))) 200 120 16 'body 'bold)
(text 160 170 (list-ref '("4 × 7 + 2 = 30" "write 0, regroup 3" "2 × 7 + 3 = 17" "2,436 × 7 = 17,052") (min 3 (said))) 'centre 'body 'bold)
```

---

## Multiply first, then add

Here is a common slip. Look at 58 times 4.

Ones: 8 times 4 is 32. Write 2, and regroup 3.

Some people add the small 3 first. 5 plus 3 is 8, and 8 times 4 is 32.
That gives 322, which is wrong.

The small 3 is 3 tens already made. So multiply first: 5 times 4 is 20.
Then add the 3 to get 23. So 58 times 4 is 232.

```figure
(m5p1-mult 150 70 58 4 (if (>= (said) 1) '("3" "") '()) '() '() 0)
(if (>= (said) 1) (m5p1-digits (if (>= (said) 3) "232" "2") 150 120 16 'body 'bold))
(if (= (said) 2)
  (begin
    (text 240 80 "(5 + 3) × 4 = 32" 'centre 'small)
    (text 240 102 "gives 322: wrong" 'centre 'small 'bold)))
(if (>= (said) 3)
  (begin
    (text 160 170 "5 × 4 = 20, then 20 + 3 = 23" 'centre 'body)
    (text 160 205 "58 × 4 = 232" 'centre 'big 'bold)))
```

---

## A zero inside

What if there is a 0 inside the number? Try 304 times 6.

Ones: 4 times 6 is 24. Write 4, and regroup 2.

Tens: 0 times 6 is 0. But do not forget the small 2. That makes 2 tens,
so write a 2.

Hundreds: 3 times 6 is 18. Write 18. The answer is 1,824, not 1,804.

```figure
(m5p1-mult 200 70 304 6 (if (>= (said) 1) '("2" "") '()) '() '() 0)
(if (>= (said) 1) (m5p1-digits (list-ref '("4" "4" "24" "1824") (min 3 (said))) 200 120 16 'body 'bold))
(if (>= (said) 1)
  (text 160 170 (list-ref '("" "4 × 6 = 24" "0 × 6 + 2 = 2" "304 × 6 = 1,824") (min 3 (said))) 'centre 'body 'bold))
```

---

## An example, slowly

Let us find 1,875 times 4, one place at a time.

Ones: 5 times 4 is 20. Write 0, and regroup 2.

Tens: 7 times 4 is 28, plus 2 is 30. Write 0, and regroup 3.

Hundreds: 8 times 4 is 32, plus 3 is 35. Write 5, and regroup 3.

Thousands: 1 times 4 is 4, plus 3 is 7. Write 7. The answer is 7,500.

```figure
(define s (min 4 (said)))
(m5p1-mult 200 70 1875 4 (list-ref '(() ("2" "") ("3" "2" "") ("3" "3" "2" "") ("3" "3" "2" "")) s) '() '() 0)
(if (>= s 1) (m5p1-digits (list-ref '("" "0" "00" "500" "7500") s) 200 120 16 'body 'bold))
(if (>= s 1)
  (text 160 170 (list-ref '("" "5 × 4 = 20" "7 × 4 + 2 = 30" "8 × 4 + 3 = 35" "1 × 4 + 3 = 7") s) 'centre 'body 'bold))
(if (>= s 4) (text 160 205 "1,875 × 4 = 7,500" 'centre 'big 'bold))
```

---

## Does it make sense?

Always ask if your answer makes sense. Go back to 2,436 times 7.

The first factor, 2,436, is between 2,000 and 3,000. So the product is
between 14,000 and 21,000.

The answer, 17,052, sits between them. It makes sense.

Start at the ones. Multiply each place, add the small digit, and
regroup to the next place. Next, you will try it yourself.

```figure
(still (text 160 40 "2,436 × 7 = 17,052" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (m5p1-nl 50 270 130 14000 21000 1000 7000 0)
    (text 62 105 "2,000 × 7" 'centre 'small)
    (text 258 105 "3,000 × 7" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (nl-mark 17052 'warm)
    (text (nl-x 17052) 118 "17,052" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 205 "multiply, add, regroup" 'centre 'body 'bold))
```
