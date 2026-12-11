# Ten times, and a tenth

```lesson
(objective "Explain that a digit in one place is worth 10 times what it is worth in the place to its right and 1/10 of what it is worth in the place to its left, such as 700 = 10 x 70 and 70 is 1/10 of 700.")
(standards "5.NBT.A.1")
(minutes 20)
```

You can explain what a digit is worth when it moves one place.

Put a 7 in the tens place: it is worth 70. Move it one place left, to
the hundreds: it is worth 700.

$$ 700 = 10 * 70 $$

Each place is worth 10 times the place to its right.

```figure
(define k (slider 'k 0 5 2 "Move the 7" 1))
(define v (* 7 (expt 10 k)))
(m5p1-chart 30 v 5 0 0 k)
(label 160 140 (string-append "the 7 is worth " (m5p1-num v)) 'body 'bold)
(if (> k 0) (label 160 168 (string-append (m5p1-num v) " = 10 × " (m5p1-num (/ v 10))) 'body))
(caption "Move the 7 with the slider")
```

```check
(number
  (ask "A 4 is in the hundreds place. It moves one place to the left. What is it worth now?")
  (answer 4000) (from "10 * 400")
  (wrong-if 40 "40 is one place to the right. One place to the left is 10 times as much: 10 × 400.")
  (wrong-if 40000 "That is 2 places to the left. One place is 10 times: 4,000.")
  (hint "In the hundreds place, the 4 is worth 400.")
  (hint "One place left is 10 times as much: 10 × 400."))
```

---

## A tenth of the place to the left

Now go the other way. Move the 7 from the hundreds to the tens. It is
worth 70, which is 1/10 of 700.

$$ 70 = (1/10) * 700 $$

1/10 of a number is one of 10 equal parts of it. 700 cut into 10 equal
parts gives parts of 70. So you can also write $700 ÷ 10 = 70$.

```check
(number
  (ask "A 3 is worth 3,000. It moves one place to the right. What is it worth now?")
  (answer 300) (from "(1/10) * 3000") (true "3000 ÷ 10 = 300")
  (wrong-if 30000 "That is one place to the left. To the right, a digit is worth 1/10 as much.")
  (wrong-if 30 "That is 2 places to the right. One place is 1/10: 3,000 ÷ 10 = 300.")
  (hint "One place to the right is worth 1/10 as much.")
  (hint "Find 3,000 ÷ 10."))
```

---

## Both at once

The two rules say the same thing from two sides.

- 700 is 10 times 70.
- 70 is 1/10 of 700.

```check
(choice
  (ask "Which sentence is true about the two 6s in 660?")
  (right "The first 6 is worth 10 times the second 6." (true "600 = 10 * 60"))
  (wrong "The two 6s are worth the same." (false "600 = 60")
    "The same digit is worth more in a place further left. The first 6 is worth 600, the second 60.")
  (wrong "The first 6 is worth 1/10 of the second 6." (false "600 = (1/10) * 60")
    "That has it the wrong way round. The second 6 is 1/10 of the first: 60 is 1/10 of 600.")
  (hint "What is each 6 worth?")
  (hint "600 and 60."))
```

---

## Two places apart

Two places to the left is 10 times, then 10 times again: 100 times.
Two places to the right is 1/10 of 1/10: 1/100.

In 5,050, the first 5 is worth 5,000 and the second 5 is worth 50.

$$ 5000 = 100 * 50 $$

```check
(number
  (ask "In 8,080, the first 8 is worth how many times as much as the second 8?")
  (answer 100) (from "8000 ÷ 80")
  (wrong-if 10 "The two 8s are 2 places apart: thousands and tens. That is 10 times, then 10 times again.")
  (wrong-if 7920 "7,920 is 8,000 - 80, how much more. Ask how many times: 8,000 = ? × 80.")
  (hint "The first 8 is worth 8,000. The second is worth 80.")
  (hint "10 × 10 = 100."))
```

---

## Worked example

```example
(example
  (problem "In 44,000, compare the two 4s.")
  (step "The first 4 is in the ten thousands place: it is worth 40,000.")
  (step "The second 4 is in the thousands place: it is worth 4,000.")
  (step "They are 1 place apart. 40,000 = 10 × 4,000, and 4,000 is 1/10 of 40,000.")
  (answer "The first 4 is worth 10 times the second."))
```

```example
(example
  (problem "What is 1/10 of 90,000?")
  (step "The 9 is in the ten thousands place.")
  (step "1/10 moves it one place to the right, to the thousands.")
  (step (number (ask "So what is 1/10 of 90,000?") (answer 9000) (from "90000 ÷ 10") (true "10 * 9000 = 90000")
    (wrong-if 900 "That moves the 9 two places right. 1/10 is one place: 9,000.")))
  (answer "1/10 of 90,000 is 9,000."))
```

---

## Practice

```check
(number
  (ask "Fill in the missing number: 10 × 600 = ?")
  (answer 6000) (from "10 * 600")
  (wrong-if 600 "10 times moves the 6 one place left: from hundreds to thousands.")
  (wrong-if 60 "60 is 1/10 of 600. 10 times is one place to the left: 6,000.")
  (hint "10 times moves each digit one place left."))
```

```check
(number
  (ask "What is 1/10 of 2,500?")
  (answer 250) (from "(1/10) * 2500") (true "10 * 250 = 2500")
  (wrong-if 25000 "That is 10 times 2,500. 1/10 is smaller: each digit moves one place right.")
  (wrong-if 25 "That is 1/100 of 2,500, two places right. 1/10 is one place: 250.")
  (hint "Move each digit one place to the right.")
  (hint "The 2 goes from thousands to hundreds, the 5 from hundreds to tens."))
```

---

```check
(choice
  (ask "In 3,333, what is the 3 in the tens place worth, compared with the 3 in the hundreds place?")
  (right "1/10 as much" (true "30 = (1/10) * 300"))
  (wrong "10 times as much" (false "30 = 10 * 300")
    "The tens place is to the right of the hundreds. A place to the right is worth less: 30 is 1/10 of 300.")
  (wrong "The same, since both are 3s" (false "30 = 300")
    "The digit is the same, but its place is not. 30 and 300 are different values.")
  (hint "What is each 3 worth?"))
```

```check
(number
  (ask "A digit is worth 60,000. What is the same digit worth one place to the right?")
  (answer 6000) (from "60000 ÷ 10") (true "10 * 6000 = 60000")
  (wrong-if 600000 "600,000 is one place to the left. One place to the right is 1/10 as much.")
  (wrong-if 600 "That is 2 places to the right. One place right is 6,000.")
  (hint "Find 1/10 of 60,000."))
```

So: one place left is 10 times as much, and one place right is 1/10 as
much.

# Lecture

## Ten for one

Picture a pile of one dollar bills. Count out ten of them. You can
trade the ten bills for one ten dollar bill.

Now count out ten of those ten dollar bills. You can trade them for one
hundred dollar bill.

Each time, ten of one kind make one of the next kind. Our numbers work
the same way. That is what this lesson is about.

```figure
(still
  (text 160 26 "ten $1 bills make one $10 bill" 'centre 'small)
  (for-range 0 10 (lambda (i) (frame (+ 10 (* 22 i)) 40 18 26 'ink 1) (text (+ 19 (* 22 i)) 57 "1" 'centre 'tiny)))
  (arrow 232 53 262 53 'ink 1.5)
  (frame 266 40 44 26 'ink 2)
  (text 288 57 "10" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 160 106 "ten $10 bills make one $100 bill" 'centre 'small)
    (for-range 0 10 (lambda (i) (frame (+ 10 (* 22 i)) 120 18 26 'ink 1) (text (+ 19 (* 22 i)) 137 "10" 'centre 'tiny)))
    (arrow 232 133 262 133 'ink 1.5)
    (frame 266 120 44 26 'ink 2)
    (text 288 137 "100" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 200 "10 of one = 1 of the next" 'centre 'body 'bold))
```

---

## A 7 on the move

Here is a place value chart. Each column is one place: ones, tens,
hundreds, and on up to the left.

Put a 7 in the tens place. It is worth 70, which is seven tens.

Now move the 7 one place to the left, into the hundreds. Now it is
worth 700.

The digit is still a 7. Only its place changed. That made it worth 10
times as much.

```figure
(still (m5p1-chart 30 0 5 0 99 99))
(define k (if (>= (said) 2) 2 1))
(if (>= (said) 1)
  (begin
    (for-range 0 (+ k 1) (lambda (j) (label (m5p1-cx j 5 0) 84 (if (= j k) "7" "0") 'big 'bold)))
    (text 160 135 (string-append "the 7 is worth " (m5p1-num (* 7 (expt 10 k)))) 'centre 'body 'bold)))
(if (>= (said) 2) (arrow (m5p1-cx 1 5 0) 108 (m5p1-cx 2 5 0) 108 'ink 1.5))
(if (>= (said) 3) (text 160 175 "700 = 10 × 70" 'centre 'big 'bold))
```

---

## Why ten times?

Why is it ten times? Think about what 700 is made of.

700 is 7 hundreds. Each hundred is 10 tens, so 700 is also 70 tens.

Put those 70 tens into 10 equal groups. Each group gets 7 tens, which
is 70. So 700 is 10 groups of 70. That is 10 times 70.

```figure
(still (text 160 30 "what is 700 made of?" 'centre 'body 'bold))
(if (>= (said) 1)
  (for-range 0 7 (lambda (i) (frame (+ 20 (* 41 i)) 50 36 36 'ink 1.5) (text (+ 38 (* 41 i)) 72 "100" 'centre 'small))))
(if (>= (said) 2)
  (begin
    (m5p2-tape 20 150 280 30 10 "70" "700")
    (text 160 210 "10 groups of 70" 'centre 'body)))
```

---

## Going right: a tenth

Now go the other way. Move the 7 from the hundreds back to the tens.
It is worth 70 again.

70 is one tenth of 700. A tenth means one of 10 equal parts.

Cut 700 into 10 equal parts, and each part is 70. One part is one
tenth.

So one place to the right, a digit is worth one tenth as much. You can
also say 700 divided by 10 is 70.

```figure
(still (m5p2-tape 20 60 280 30 10 "70" "700"))
(if (>= (said) 1) (frame 20 60 28 30 'ink 3.5))
(if (>= (said) 2) (text 160 130 "one part of 10 equal parts: 70" 'centre 'small))
(if (>= (said) 3)
  (begin
    (text 160 170 "70 is 1/10 of 700" 'centre 'body 'bold)
    (text 160 195 "700 ÷ 10 = 70" 'centre 'body 'bold)))
```

---

## One rule, two ways

These two facts are really one fact, seen from two sides.

Go one place left, and a digit is worth 10 times as much.

Go one place right, and it is worth one tenth as much. That is the
same as dividing by 10.

```figure
(still
  (frame 40 90 80 44 'ink 1.5)
  (frame 200 90 80 44 'ink 1.5)
  (text 80 120 "700" 'centre 'big 'bold)
  (text 240 120 "70" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (arrow 196 100 124 100 'ink 1.5)
    (text 160 80 "× 10" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (arrow 124 124 196 124 'ink 1.5)
    (text 160 160 "÷ 10, or 1/10 of it" 'centre 'small 'bold)))
```

---

## Two places apart

What if the places are two apart? Look at 5,050. It has two 5s.

The first 5 is in the thousands place, so it is worth 5,000. The
second 5 is in the tens place, so it is worth 50.

From tens to hundreds is 10 times. From hundreds to thousands is 10
times again. And 10 times 10 is 100.

So two places to the left is 100 times as much. 5,000 is 100 times 50.

```figure
(still (m5p1-chart 30 5050 5 0 0 99))
(if (>= (said) 1)
  (begin
    (frame (- (m5p1-cx 3 5 0) 25) 30 51 64 'ink 3)
    (frame (- (m5p1-cx 1 5 0) 25) 30 51 64 'ink 3)
    (text (m5p1-cx 3 5 0) 110 "5,000" 'centre 'small 'bold)
    (text (m5p1-cx 1 5 0) 110 "50" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (arrow (- (m5p1-cx 1 5 0) 4) 128 (+ (m5p1-cx 2 5 0) 4) 128 'ink 1.5)
    (arrow (- (m5p1-cx 2 5 0) 4) 128 (+ (m5p1-cx 3 5 0) 4) 128 'ink 1.5)
    (text (- (m5p1-cx 1 5 0) 25) 146 "× 10" 'centre 'small)
    (text (- (m5p1-cx 2 5 0) 25) 146 "× 10" 'centre 'small)))
(if (>= (said) 3) (text 160 190 "5,000 = 100 × 50" 'centre 'big 'bold))
```

---

## A common slip

Here is a slip some people make. They think two places apart means 20
times as much.

But the tens are not added. They are multiplied. Ten times, then ten
times again, is 100 times.

Another slip is to mix up the sides. Left is bigger. Right is smaller.
After you answer, ask: does my answer make sense?

```figure
(still (text 160 36 "two places apart:" 'centre 'body))
(text 160 76 "20 times?" 'centre 'big)
(if (>= (said) 1)
  (begin
    (line 110 70 210 70 'ink 2)
    (text 160 112 "10 × 10 = 100 times" 'centre 'big 'bold)))
(if (>= (said) 2)
  (begin
    (arrow 150 160 60 160 'ink 1.5)
    (arrow 170 160 260 160 'ink 1.5)
    (text 60 182 "bigger" 'centre 'body)
    (text 260 182 "smaller" 'centre 'body)))
```

---

## An example, slowly

Let us compare the two 4s in 44,000.

The first 4 is in the ten thousands place. It is worth 40,000.

The second 4 is in the thousands place. It is worth 4,000.

They are one place apart. So the first 4 is worth 10 times the second.
And the second 4 is worth one tenth of the first.

```figure
(still (m5p1-chart 30 44000 5 0 0 99))
(if (>= (said) 1)
  (begin
    (frame (- (m5p1-cx 4 5 0) 25) 30 51 64 'ink 3)
    (text 160 125 "first 4: 40,000" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (frame (- (m5p1-cx 3 5 0) 25) 30 51 64 'ink 3)
    (text 160 150 "second 4: 4,000" 'centre 'body)))
(if (>= (said) 3)
  (begin
    (text 160 185 "40,000 = 10 × 4,000" 'centre 'body 'bold)
    (text 160 207 "4,000 is 1/10 of 40,000" 'centre 'body 'bold)))
```

---

## Dimes and dollars

You use this rule with money. Ten dimes make one dollar. So a dime is
one tenth of a dollar.

Ten one dollar bills make ten dollars. Ten of those make one hundred
dollars. Each step is ten times.

Every step left is 10 times. Every step right is one tenth. Next, you
will try this yourself.

```figure
(still
  (for-range 0 4 (lambda (i) (frame (+ 10 (* 80 i)) 90 60 36 'ink 1.5)))
  (text 40 113 "$100" 'centre 'body 'bold)
  (text 120 113 "$10" 'centre 'body 'bold)
  (text 200 113 "$1" 'centre 'body 'bold)
  (text 280 113 "dime" 'centre 'body 'bold))
(if (>= (said) 1)
  (for-range 0 3 (lambda (i)
    (arrow (+ 100 (* 80 i)) 80 (+ 60 (* 80 i)) 80 'ink 1)
    (text (+ 80 (* 80 i)) 70 "× 10" 'centre 'tiny))))
(if (>= (said) 2)
  (for-range 0 3 (lambda (i)
    (arrow (+ 60 (* 80 i)) 136 (+ 100 (* 80 i)) 136 'ink 1)
    (text (+ 80 (* 80 i)) 154 "1/10" 'centre 'tiny))))
```

---

## In short

Each place is worth 10 times the place to its right.

Each place is worth one tenth of the place to its left.

Two places apart, it is 100 times as much, or one hundredth as much.

```figure
(still (m5p1-chart 20 0 5 0 99 99))
(if (>= (said) 0) (text 160 120 "one place left: 10 times" 'centre 'body))
(if (>= (said) 1) (text 160 150 "one place right: 1/10" 'centre 'body))
(if (>= (said) 2) (text 160 185 "two places: 100 times, or 1/100" 'centre 'small 'bold))
```
