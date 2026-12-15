# Multiplying by tens, hundreds and thousands

```lesson
(objective "Multiply a one-digit number by a multiple of 10, 100 or 1,000, such as 6 x 400 = 2,400, with place value.")
(standards "4.NBT.B.5")
(minutes 20)
```

You can multiply by numbers like 400 or 3,000 with a fact you know.

400 is 4 hundreds. So 6 × 400 is 6 groups of 4 hundreds. That is 24
hundreds, and 24 hundreds is 2,400.

Move the slider to see the same fact in bigger places.

```figure
(define k (slider 'k 0 3 2 "Place" 1))
(define p (expt 10 k))
(for-range 0 4
  (lambda (i)
    (label 160 (+ 40 (* 32 i))
      (string-append "6 × " (m4p1-num (* 4 (expt 10 i))) " = " (m4p1-num (* 24 (expt 10 i))))
      'big (if (= i k) 'bold 'ink))))
(frame 60 (+ 20 (* 32 k)) 200 28 'ink 2)
(label 160 190 (string-append "6 × 4 " (list-ref '("ones" "tens" "hundreds" "thousands") k)
  " = 24 " (list-ref '("ones" "tens" "hundreds" "thousands") k)) 'body)
```

```check
(number
  (ask "3 × 500 = ?")
  (answer 1500) (from "3 * 500")
  (wrong-if 150 "3 × 5 = 15. But 500 is 5 hundreds, so the answer is 15 hundreds: 1,500.")
  (wrong-if 503 "That is 3 + 500. Multiply: 3 groups of 5 hundreds.")
  (hint "500 is 5 hundreds. What is 3 × 5?")
  (hint "15 hundreds = ?"))
```

---

## Thousands

The same works for thousands. 3,000 is 3 thousands.

7 × 3,000 is 7 groups of 3 thousands: 21 thousands, which is 21,000.

```check
(number
  (ask "8 × 6,000 = ?")
  (answer 48000) (from "8 * 6000")
  (wrong-if 4800 "8 × 6 = 48, and 6,000 is 6 thousands. So the answer is 48 thousands: 48,000.")
  (wrong-if 480000 "48 thousands is 48,000. There are only 3 zeros from the thousands.")
  (hint "8 × 6 = 48."))
```

---

## When the fact ends in 0

Count the zeros with care. 5 × 800: the fact 5 × 8 = 40 already ends in
0. So 40 hundreds is 4,000, with 3 zeros.

```check
(number
  (ask "4 × 5,000 = ?")
  (answer 20000) (from "4 * 5000")
  (wrong-if 2000 "4 × 5 = 20, and that is 20 thousands. 20 thousands is 20,000.")
  (wrong-if 200000 "20 thousands is 20,000. The fact's 0 and the 3 zeros of the thousands make 4 zeros.")
  (hint "4 × 5 = 20. How much is 20 thousands?"))
```

---

## Why it works

400 = 4 × 100. So by the associative property you can group the
factors in another way:

6 × 400 = 6 × (4 × 100) = (6 × 4) × 100 = 24 × 100 = 2,400

```check
(choice
  (ask "Which shows why 9 × 300 = 2,700?")
  (right "9 × 300 = (9 × 3) × 100 = 27 × 100" (true "9 * 300 = (9 * 3) * 100"))
  (wrong "9 × 300 = 9 × 3 + 100 = 127" (false "9 * 300 = 9 * 3 + 100")
    "300 is 3 × 100, not 3 + 100. Group the factors: (9 × 3) × 100.")
  (wrong "9 × 300 = (9 × 3) × 10 = 270" (false "9 * 300 = (9 * 3) * 10")
    "300 is 3 hundreds, so multiply by 100, not 10.")
  (hint "300 = 3 × 100."))
```

---

## Worked example

```example
(example
  (problem "Find 7 × 900.")
  (step "900 is 9 hundreds.")
  (step "7 × 9 = 63, so the answer is 63 hundreds.")
  (step "63 hundreds is 6,300.")
  (answer "7 × 900 = 6,300"))
```

```example
(example
  (problem "Find 6 × 5,000.")
  (step "5,000 is 5 thousands.")
  (step "6 × 5 = 30, so the answer is 30 thousands.")
  (step (number (ask "30 thousands = ?") (answer 30000) (from "6 * 5000")
    (wrong-if 3000 "30 thousands is 30 groups of 1,000: 30,000.")))
  (answer "6 × 5,000 = 30,000"))
```

---

## Practice

```check
(number
  (ask "9 × 70 = ?")
  (answer 630) (from "9 * 70")
  (wrong-if 63 "9 × 7 = 63, and 70 is 7 tens. So 63 tens: 630.")
  (hint "9 × 7 = 63. How much is 63 tens?"))
```

```check
(number
  (ask "Fill in the missing number: 7 × ? = 2,800")
  (answer 400) (from "2800 / 7") (true "7 * 400 = 2800")
  (wrong-if 40 "7 × 40 is only 280. 2,800 is 28 hundreds, so the missing number is 4 hundreds.")
  (wrong-if 4 "7 × 4 = 28. But 2,800 is 28 hundreds, so the missing number is 400.")
  (hint "2,800 is 28 hundreds.")
  (hint "7 × 4 = 28."))
```

---

```check
(number
  (ask "A box holds 2,000 paper clips. How many clips are in 8 boxes?")
  (answer 16000) (unit "clips") (from "8 * 2000")
  (wrong-if 1600 "8 × 2 = 16, and the boxes hold thousands. 16 thousands is 16,000.")
  (wrong-if 2008 "That adds the 8. There are 8 groups of 2,000, so multiply.")
  (hint "8 × 2 = 16."))
```

```check
(number
  (ask "5 × 600 = ?")
  (answer 3000) (from "5 * 600")
  (wrong-if 300 "5 × 6 = 30, and that is 30 hundreds. 30 hundreds is 3,000.")
  (wrong-if 30000 "30 hundreds is 3,000. The fact's 0 and the 2 zeros of the hundreds make 3 zeros.")
  (hint "5 × 6 = 30. How much is 30 hundreds?"))
```

So: use the fact, then make it that many tens, hundreds or thousands.

# Lecture

## A fact you already know

What is 6 times 400? You may not know that one by heart.

But you do know 6 times 4. It is 24.

That small fact is the key. It can unlock 6 times 40, 6 times 400, and even 6 times 4,000.

```figure
(text 160 70 "6 × 400 = ?" 'centre 'big 'bold)
(if (>= (said) 1) (text 160 120 "6 × 4 = 24" 'centre 'big))
(if (>= (said) 2) (text 160 175 "the key to the big one" 'centre 'small))
```

---

## Hundreds are things you can count

Think of 400 as 4 hundreds. A hundred is a thing you can count, like an apple.

You can have 1 hundred, 2 hundreds, 3 hundreds, 4 hundreds.

So 400 is just 4 of them.

```figure
(define n (if (>= (said) 1) (min 4 (+ 1 (floor (seconds)))) 1))
(for-range 0 n
  (lambda (i)
    (frame (+ 70 (* 46 i)) 90 40 40 'ink 1.5)
    (text (+ 90 (* 46 i)) 115 "100" 'centre 'small)))
(text 160 175 (string-append (fmt n 0) (if (= n 1) " hundred" " hundreds")) 'centre 'body 'bold)
(if (>= (said) 2) (text 160 205 "4 hundreds = 400" 'centre 'body))
```

---

## Six groups

Now 6 times 400 means 6 groups of 4 hundreds.

Here they come, one group at a time.

Count them all. There are 6 times 4, which is 24 hundreds.

```figure
(define rows (if (>= (said) 1) (min 6 (+ 1 (floor (seconds)))) 1))
(for-range 0 rows
  (lambda (r)
    (for-range 0 4
      (lambda (c)
        (frame (+ 96 (* 32 c)) (+ 24 (* 26 r)) 30 22 'ink 1)
        (text (+ 111 (* 32 c)) (+ 39 (* 26 r)) "100" 'centre 'tiny)))))
(text 160 200 (string-append (fmt rows 0) (if (= rows 1) " group" " groups") " of 4 hundreds") 'centre 'small)
(if (>= (said) 2) (text 160 225 "6 × 4 = 24 hundreds" 'centre 'body 'bold))
```

---

## Twenty-four hundreds

How much is 24 hundreds? Put them in rows of ten.

Ten hundreds make one thousand. So two full rows make 2,000.

Four hundreds are left over. That is 400 more. So 24 hundreds is 2,400.

```figure
(still
  (for-range 0 24
    (lambda (i)
      (rect (+ 32 (* 22 (modulo i 10))) (+ 50 (* 26 (floor (/ i 10)))) 18 18 'grey))))
(if (>= (said) 1)
  (begin
    (frame 28 46 220 26 'ink 2)
    (frame 28 72 220 26 'ink 2)
    (text 280 64 "1,000" 'centre 'tiny)
    (text 280 90 "1,000" 'centre 'tiny)))
(if (>= (said) 2)
  (begin
    (text 280 116 "400" 'centre 'tiny)
    (text 160 165 "2,000 + 400" 'centre 'body)
    (text 160 200 "24 hundreds = 2,400" 'centre 'big 'bold)))
```

---

## Bigger and bigger

The same fact works in every place.

6 times 4 ones is 24. 6 times 4 tens is 24 tens, or 240. 6 times 4 hundreds is 2,400. And 6 times 4 thousands is 24,000.

Each time, the 24 just moves up one place.

```figure
(define k (if (= (said) 1) (modulo (floor (/ (seconds) 1.5)) 4) 2))
(for-range 0 4
  (lambda (i)
    (text 160 (+ 50 (* 32 i))
      (string-append "6 × " (m4p1-num (* 4 (expt 10 i))) " = " (m4p1-num (* 24 (expt 10 i))))
      'centre 'big (if (= i k) 'bold 'ink))))
(if (>= (said) 1) (frame 60 (+ 30 (* 32 k)) 200 28 'ink 2))
(if (>= (said) 2) (text 160 200 "the 24 moves up a place" 'centre 'small))
```

---

## Thousands

It works for thousands too. Try 7 times 3,000.

3,000 is 3 thousands. So you have 7 groups of 3 thousands.

7 times 3 is 21. So the answer is 21 thousands. That is 21,000.

```figure
(text 160 50 "7 × 3,000" 'centre 'big 'bold)
(if (>= (said) 1) (text 160 95 "7 groups of 3 thousands" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 135 "7 × 3 = 21" 'centre 'body)
    (text 160 175 "21 thousands = 21,000" 'centre 'big 'bold)))
```

---

## Watch the zeros

Here is a mistake people make. Try 5 times 800.

The fact is 5 times 8, which is 40. So the answer is 40 hundreds.

Some people write 400. But the fact already has a zero of its own. 40 hundreds is 4,000, with three zeros.

So count the zeros with care. Keep the zero from the fact, then add the zeros from the place.

```figure
(text 160 50 "5 × 800" 'centre 'big 'bold)
(if (>= (said) 1) (text 160 90 "5 × 8 = 40, so 40 hundreds" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 130 "not 400" 'centre 'body)
    (line 125 126 195 126 'ink 2)
    (text 160 170 "40 hundreds = 4,000" 'centre 'big 'bold)))
(if (>= (said) 3) (text 160 210 "the fact's 0, then 2 more" 'centre 'small))
```

---

## Why it works

Why is this allowed? 400 is the same as 4 times 100.

So 6 times 400 is 6 times 4 times 100. When you multiply, you can group the numbers any way you like. This is called the associative property.

Do 6 times 4 first. That is 24. Then 24 times 100 is 2,400.

```figure
(text 160 50 "6 × 400" 'centre 'big)
(if (>= (said) 1) (text 160 95 "= 6 × (4 × 100)" 'centre 'big))
(if (>= (said) 2)
  (begin
    (text 160 140 "= (6 × 4) × 100" 'centre 'big)
    (text 160 185 "= 24 × 100 = 2,400" 'centre 'big 'bold)))
```

---

## An example, slowly

Let's find 7 times 900.

First, name the unit. 900 is 9 hundreds.

Next, use the fact. 7 times 9 is 63. So the answer is 63 hundreds.

Last, write it as a number. 63 hundreds is 6,300.

```figure
(text 160 45 "7 × 900" 'centre 'big 'bold)
(if (>= (said) 1) (text 160 90 "900 = 9 hundreds" 'centre 'body))
(if (>= (said) 2) (text 160 130 "7 × 9 = 63, so 63 hundreds" 'centre 'body))
(if (>= (said) 3) (text 160 180 "63 hundreds = 6,300" 'centre 'big 'bold))
```

---

## In short

To multiply by tens, hundreds or thousands, first find the fact. Then make it that many tens, hundreds or thousands.

Watch the zeros when the fact ends in zero.

Next, you will practice with boxes of paper clips and more.

```figure
(text 160 60 "1. find the fact" 'centre 'body)
(text 160 90 "2. name the place" 'centre 'body)
(if (>= (said) 1) (text 160 140 "watch the fact's own zero" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 190 "8 × 2,000 = ?" 'centre 'big))
```
