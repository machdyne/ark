# Place value

```lesson
(objective "Read and write whole numbers using the value of each digit's place.")
(minutes 15)
(keywords "digit" "place value")
```

Every whole number is built from just ten symbols, and where each one
stands tells you what it is worth.

The ten symbols 0, 1, 2, 3, 4, 5, 6, 7, 8 and 9 are the **digits**.
The number 4072 has four digits: 4, 0, 7 and 2.

```check
(number
  (ask "How many digits does the number 30500 have?")
  (answer 5)
  (wrong-if 3 "Count the zeros too. 3, 0, 5, 0, 0 is five digits; a zero is a digit like any other.")
  (wrong-if 2 "3 and 5 are not the only digits. Each 0 is a digit too: 3, 0, 5, 0, 0.")
  (hint "Count every symbol, zeros included."))
```

---

## Each place is worth ten times the next

The value of a digit depends on its place. This is called **place
value**. From the right, the places are ones, tens, hundreds and
thousands. Each place is worth 10 times the place to its right.

| thousands | hundreds | tens | ones |
|---|---|---|---|
| 4 | 0 | 7 | 2 |

So 4072 is 4 thousands, 0 hundreds, 7 tens and 2 ones:

$$ 4072 = 4000 + 70 + 2 $$

```check
(choice
  (ask "In 4072, what is the 7 worth?")
  (right "70" (true "7 * 10 = 70"))
  (wrong "7" "The 7 is in the tens place, second from the right. So it stands for 7 tens, which is 70.")
  (wrong "700" "Count the places from the right: ones, then tens. The 7 is in the tens place, not the hundreds.")
  (hint "Count the places from the right: ones, tens, hundreds.")
  (hint "The 7 is second from the right."))
```

---

## Zero holds a place

A 0 says "none of this place", but it still matters. It keeps the
other digits in their places. 4072 and 472 are very different
amounts: without the 0, the 4 slides from thousands to hundreds.

```check
(choice
  (ask "A pay slip should say 1050 dollars, but it says 150. How much is missing?")
  (right "900 dollars" (true "1050 - 150 = 900"))
  (wrong "0 dollars" "The digits look almost the same, but they are in different places. 1050 is one thousand and fifty; 150 is one hundred and fifty.")
  (wrong "1000 dollars" (false "1050 - 150 = 1000") "Take 150 from 1050 carefully: 1050 - 150 = 900. The missing 0 moved the 1 from the thousands to the hundreds.")
  (hint "Work out 1050 - 150."))
```

---

## Writing a number from its parts

```example
(example
  (problem "Write the number with 6 thousands, 3 hundreds, 0 tens and 8 ones.")
  (step "Thousands: 6. Hundreds: 3. Tens: 0. Ones: 8.")
  (step "Write the digits in order, keeping the 0 for the empty tens place.")
  (answer "6308"))
```

```example
(example
  (problem "Write the number with 2 thousands, 0 hundreds, 5 tens and 0 ones.")
  (step "Thousands: 2. Hundreds: 0. Tens: 5. Ones: 0.")
  (step (number (ask "So the number is?") (answer 2050) (from "2000 + 50")
    (wrong-if 25 "The zeros keep the 2 in the thousands and the 5 in the tens. Write all four places: 2, 0, 5, 0.")))
  (answer "2050"))
```

---

## Practice

```check
(number
  (ask "Write the number that is 9 thousands, 4 tens and 1 one.")
  (answer 9041) (from "9000 + 40 + 1")
  (wrong-if 941 "There are no hundreds, so the hundreds place needs a 0. Otherwise the 9 is read as 9 hundreds.")
  (wrong-if 9410 "The 1 is ones, so it goes at the right end. 9 thousands, 0 hundreds, 4 tens, 1 one is 9041.")
  (hint "Write 4 places: thousands, hundreds, tens, ones.")
  (hint "There are no hundreds, so put 0 there."))
```

```check
(choice
  (ask "Which number is larger: 3099 or 3910?")
  (right "3910" (true "3910 > 3099"))
  (wrong "3099" (false "3099 > 3910") "Both have 3 thousands, so look at the next place. 3910 has 9 hundreds and 3099 has 0 hundreds, so 3910 is larger. The 9s further right are worth less.")
  (hint "Compare from the left. Both start with 3 thousands; which has more hundreds?"))
```

```check
(number
  (ask "In 5836, what is the 8 worth?")
  (answer 800) (from "8 * 100")
  (wrong-if 8 "The 8 is in the hundreds place, third from the right, so it is worth 8 hundreds.")
  (wrong-if 80 "Count from the right: 6 ones, 3 tens, 8 hundreds. So the 8 is worth 800.")
  (hint "Which place is the 8 in, counting from the right?"))
```

A digit's value is its place: ones, tens, hundreds, thousands, each 10
times the one to its right.

# Lecture

## Ten symbols

Every whole number you meet is built from just ten symbols. The price
on a shelf, a meter reading, the total on a pay slip: all of them.

The symbols are 0, 1, 2, 3, 4, 5, 6, 7, 8 and 9. They are called
digits.

Take the number 4072. It has four digits: 4, 0, 7 and 2. The zero
counts as a digit, like any other.

So how can ten digits write numbers in the thousands, or the
millions? The answer is where each digit stands.

```figure
(still
  (for-range 0 10 (lambda (i) (text (+ 52 (* 24 i)) 84 i 'centre 'big))))
(if (>= (said) 1) (text 160 50 "the ten digits" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (text 160 150 "4072" 32 'centre)
    (text 160 180 "four digits: 4, 0, 7, 2" 'centre 'small)))
(if (>= (said) 3) (text 160 210 "where a digit stands sets its worth" 'centre 'small 'bold))
```

---

## The places

Read a number's places from the right. The first place is the ones.
Next come the tens, then the hundreds, then the thousands.

In 4072, the 2 is in the ones place. The 7 is in the tens place. The
0 is in the hundreds place, and the 4 is in the thousands.

So the same digit can be worth very different amounts. A 7 in the
tens place is worth 70. One place further left, it would be worth 700.

```figure
(define (cell i d) (text (+ 70 (* 60 i)) 116 d 'centre 'big))
(still
  (for-range 0 4 (lambda (i) (frame (+ 40 (* 60 i)) 86 60 44 'ink 1)))
  (text 70 76 "thousands" 'centre 'tiny)
  (text 130 76 "hundreds" 'centre 'tiny)
  (text 190 76 "tens" 'centre 'tiny)
  (text 250 76 "ones" 'centre 'tiny))
(if (= (said) 0)
  (begin
    (arrow 270 154 50 154 'grey 1.5)
    (text 160 176 "read the places from the right" 'centre 'small)))
(if (>= (said) 1) (begin (cell 0 "4") (cell 1 "0") (cell 2 "7") (cell 3 "2")))
(if (>= (said) 2)
  (begin
    (text 160 168 "7 in the tens: 70" 'centre 'body)
    (text 160 196 "7 in the hundreds: 700" 'centre 'body)))
```

---

## Ten times the next

Why those places? Because each place is worth ten times the place to
its right.

Ten ones make one ten. Ten tens make one hundred. Ten hundreds make
one thousand.

It works like change. Ten 1s can be swapped for one 10, and ten 10s
for one 100. Nothing is lost; it is just written more briefly.

```figure
(still
  (for-range 0 4 (lambda (i) (frame (+ 30 (* 70 i)) 70 50 40 'ink 1.5)))
  (text 55 96 "1000" 'centre 'body)
  (text 125 96 "100" 'centre 'body)
  (text 195 96 "10" 'centre 'body)
  (text 265 96 "1" 'centre 'body)
  (for-range 0 3
    (lambda (i)
      (begin
        (arrow (+ 98 (* 70 i)) 90 (+ 82 (* 70 i)) 90 'ink 1.5)
        (text (+ 90 (* 70 i)) 134 "x 10" 'centre 'small)))))
(if (>= (said) 1)
  (begin
    (text 160 166 "10 ones make 1 ten" 'centre 'small)
    (text 160 184 "10 tens make 1 hundred" 'centre 'small)
    (text 160 202 "10 hundreds make 1 thousand" 'centre 'small)))
```

---

## Counting like a meter

A water meter, or the mileage counter in an older car, shows this
well. Each wheel counts from 0 up to 9.

When the ones wheel passes 9, it goes back to 0, and the tens wheel
moves on by one. That is ten ones becoming one ten.

Watch it go from 99 to 100. Two wheels roll over at once, and a 1
appears in the hundreds.

```figure
(define n (+ 92 (modulo (floor (* 2 (seconds))) 14)))
(define (wheel i d) (text (+ 72 (* 60 i)) 118 (fmt d 0) 'centre 'big))
(still
  (frame 44 80 236 54 'ink 2)
  (for-range 0 4 (lambda (i) (frame (+ 50 (* 60 i)) 86 44 42 'ink 1)))
  (text 72 70 "thousands" 'centre 'tiny)
  (text 132 70 "hundreds" 'centre 'tiny)
  (text 192 70 "tens" 'centre 'tiny)
  (text 252 70 "ones" 'centre 'tiny))
(wheel 0 (modulo (floor (/ n 1000)) 10))
(wheel 1 (modulo (floor (/ n 100)) 10))
(wheel 2 (modulo (floor (/ n 10)) 10))
(wheel 3 (modulo n 10))
(if (>= (said) 1) (text 160 170 "past 9, back to 0: carry 1 left" 'centre 'small))
(if (>= (said) 2) (text 160 198 "99, then 100" 'centre 'body 'bold))
```

---

## Breaking a number apart

So 4072 is 4 thousands, 0 hundreds, 7 tens and 2 ones.

Add up what each digit is worth: 4000, plus nothing, plus 70, plus 2.
That gives 4072 again.

This is also how we say it: four thousand and seventy-two. The empty
hundreds place is simply not said.

```figure
(still
  (text 160 44 "4072" 'centre 'big 'bold)
  (text 70 78 "4 thousands" 'left 'body)
  (text 250 78 "4000" 'right 'body)
  (text 70 100 "0 hundreds" 'left 'body)
  (text 250 100 "0" 'right 'body)
  (text 70 122 "7 tens" 'left 'body)
  (text 250 122 "70" 'right 'body)
  (text 70 144 "2 ones" 'left 'body)
  (text 250 144 "2" 'right 'body))
(if (>= (said) 1)
  (begin
    (line 196 154 252 154 'ink 1.5)
    (text 250 174 "4072" 'right 'body 'bold)))
(if (>= (said) 2) (text 160 206 "four thousand and seventy-two" 'centre 'small))
```

---

## Zero holds a place

A zero means none of this place. But it still does a job: it keeps the
other digits where they belong.

Take the zero out of 4072, and you are left with 472. The 4 slides from
the thousands place to the hundreds.

That is a big change. 4072 is more than eight times as much as 472.

```figure
(still
  (text 70 48 "thousands" 'centre 'tiny)
  (text 130 48 "hundreds" 'centre 'tiny)
  (text 190 48 "tens" 'centre 'tiny)
  (text 250 48 "ones" 'centre 'tiny)
  (for-range 0 4 (lambda (i) (frame (+ 40 (* 60 i)) 56 60 40 'ink 1)))
  (text 70 84 "4" 'centre 'big)
  (text 130 84 "0" 'centre 'big)
  (text 190 84 "7" 'centre 'big)
  (text 250 84 "2" 'centre 'big))
(if (= (said) 0) (frame 103 59 54 34 'warm 2))
(if (>= (said) 1)
  (begin
    (for-range 0 4 (lambda (i) (frame (+ 40 (* 60 i)) 130 60 40 'ink 1)))
    (text 130 158 "4" 'centre 'big 'bold)
    (text 190 158 "7" 'centre 'big)
    (text 250 158 "2" 'centre 'big)
    (arrow 76 100 122 136 'ink 1.5)))
(if (>= (said) 2) (text 160 204 "4072 is more than 8 times 472" 'centre 'small 'bold))
```

---

## A missing zero on a pay slip

Here is where it matters in real life. A pay slip should say 1050. By
mistake, it says 150.

The digits look almost the same. But in 1050 the 1 stands for one
thousand. In 150 it stands for only one hundred.

Take 150 from 1050, and you get 900. That much has gone missing, from
one dropped zero.

So when you check a bill or a slip, count the digits as well as
reading them. Four digits is not the same as three.

```figure
(still
  (frame 70 30 180 92 'ink 1.5)
  (text 160 50 "pay slip" 'centre 'small 'bold)
  (text 86 80 "should be" 'small)
  (text 234 80 "1050" 'right 'body 'bold)
  (text 86 108 "printed" 'small)
  (text 234 108 "150" 'right 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 146 "1050: the 1 is one thousand" 'centre 'small)
    (text 160 164 "150: the 1 is one hundred" 'centre 'small)))
(if (>= (said) 2) (text 160 192 "1050 - 150 = 900 missing" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 214 "4 digits, not 3" 'centre 'small))
```

---

## Writing a number from its parts

Now the other way round. Write the number with 6 thousands, 3
hundreds, 0 tens and 8 ones.

Set out the four places. Put each digit in its own place: 6, then 3,
then 0, then 8.

The number is 6308. The zero in the tens place must be written. Leave
it out and you get 638, which is far smaller.

One more: 2 thousands and 5 tens, and nothing else. Fill the empty
places with zeros: 2, 0, 5, 0. The number is 2050.

```figure
(define (put y ds)
  (for-range 0 4 (lambda (i) (text (+ 70 (* 60 i)) y (list-ref ds i) 'centre 'big))))
(still
  (text 160 36 "6 thousands, 3 hundreds, 0 tens, 8 ones" 'centre 'tiny)
  (text 70 56 "thousands" 'centre 'tiny)
  (text 130 56 "hundreds" 'centre 'tiny)
  (text 190 56 "tens" 'centre 'tiny)
  (text 250 56 "ones" 'centre 'tiny)
  (for-range 0 4 (lambda (i) (frame (+ 40 (* 60 i)) 62 60 36 'ink 1))))
(if (>= (said) 1) (put 88 '("6" "3" "0" "8")))
(if (>= (said) 2) (text 160 124 "6308, not 638" 'centre 'body 'bold))
(if (>= (said) 3)
  (begin
    (for-range 0 4 (lambda (i) (frame (+ 40 (* 60 i)) 144 60 36 'ink 1)))
    (put 170 '("2" "0" "5" "0"))
    (text 160 206 "2050" 'centre 'body 'bold)))
```

---

## Which is bigger?

To compare two numbers with the same number of digits, start from the
left.

Take 3099 and 3910. Both have 3 thousands, so the thousands do not
decide. Look at the next place, the hundreds.

3910 has 9 hundreds, and 3099 has none. So 3910 is bigger, even though
3099 has more nines.

The nines in 3099 sit further right, where they are worth less. The
first place that differs is the one that decides.

```figure
(define (put y ds)
  (for-range 0 4 (lambda (i) (text (+ 100 (* 40 i)) y (list-ref ds i) 'centre 'big))))
(still
  (text 160 40 "compare from the left" 'centre 'small 'bold)
  (put 100 '("3" "0" "9" "9"))
  (put 136 '("3" "9" "1" "0")))
(if (>= (said) 1)
  (begin
    (frame 86 76 28 72 'ink 1)
    (text 100 66 "same" 'centre 'tiny)))
(if (>= (said) 2)
  (begin
    (frame 126 76 28 72 'warm 2)
    (text 140 66 "differs" 'centre 'tiny)
    (text 160 178 "9 hundreds beat 0 hundreds" 'centre 'small)
    (text 160 202 "3910 is bigger" 'centre 'body 'bold)))
```

---

## Bigger numbers

The pattern does not stop at thousands. Next come ten thousands, then
hundred thousands, then millions. Each is ten times the one before.

Long numbers are easier to read in groups of three digits, counted
from the right. Many places mark the groups with commas, others with a
small space.

So 2450000 is 2 million and 450 thousand. You will meet numbers this
size in house prices, a town's population, or a company's accounts.

```figure
(still (text 160 56 "2450000" 'centre 'big))
(if (= (said) 0) (text 160 80 "hard to read at a glance" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 80 124 "2" 'centre 'big 'bold)
    (text 160 124 "450" 'centre 'big 'bold)
    (text 240 124 "000" 'centre 'big 'bold)
    (text 80 146 "millions" 'centre 'tiny)
    (text 160 146 "thousands" 'centre 'tiny)
    (text 240 146 "ones" 'centre 'tiny)))
(if (>= (said) 2)
  (begin
    (text 160 182 "2,450,000" 'centre 'body 'bold)
    (text 160 206 "2 million, 450 thousand" 'centre 'small)))
```

---

## In short

Every whole number is written with ten digits. What a digit is worth
depends on its place: ones, tens, hundreds, thousands.

Each place is worth ten times the one to its right. A zero keeps an
empty place open, so the other digits stay put.

Next, the practice: you will read and write numbers this way yourself.

```figure
(still
  (text 70 56 "thousands" 'centre 'tiny)
  (text 130 56 "hundreds" 'centre 'tiny)
  (text 190 56 "tens" 'centre 'tiny)
  (text 250 56 "ones" 'centre 'tiny)
  (for-range 0 4 (lambda (i) (frame (+ 40 (* 60 i)) 64 60 40 'ink 1)))
  (text 70 92 "4" 'centre 'big)
  (text 130 92 "0" 'centre 'big)
  (text 190 92 "7" 'centre 'big)
  (text 250 92 "2" 'centre 'big))
(if (>= (said) 1)
  (begin
    (text 160 144 "each place: 10 times the next" 'centre 'small)
    (text 160 166 "a zero holds an empty place" 'centre 'small 'bold)))
```
