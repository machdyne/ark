# Dividing tens, hundreds and thousands

```lesson
(objective "Divide a multiple of 10, 100 or 1,000 by a one-digit number, such as 2,400 ÷ 6 = 400, with place value and related facts.")
(standards "4.NBT.B.6")
(minutes 20)
```

You can divide numbers like 2,400 with a fact you know.

2,400 is 24 hundreds. Share 24 hundreds into 6 equal groups: each gets
4 hundreds. So 2,400 ÷ 6 = 400.

Move the slider to see the same fact in other places.

```figure
(define k (slider 'k 0 2 2 "Place" 1))
(for-range 0 3
  (lambda (i)
    (label 160 (+ 50 (* 34 i))
      (string-append (m4p1-num (* 24 (expt 10 i))) " ÷ 6 = " (m4p1-num (* 4 (expt 10 i))))
      'big (if (= i k) 'bold 'ink))))
(frame 70 (+ 30 (* 34 k)) 180 28 'ink 2)
(label 160 180 (string-append "24 " (list-ref '("ones" "tens" "hundreds") k)
  " ÷ 6 = 4 " (list-ref '("ones" "tens" "hundreds") k)) 'body)
```

```check
(number
  (ask "3,500 ÷ 7 = ?")
  (answer 500) (from "3500 / 7") (true "7 * 500 = 3500")
  (wrong-if 50 "3,500 is 35 hundreds. 35 hundreds ÷ 7 is 5 hundreds: 500.")
  (wrong-if 5 "35 ÷ 7 = 5, but these are hundreds. 5 hundreds is 500.")
  (hint "3,500 is 35 hundreds.")
  (hint "35 ÷ 7 = 5. So 5 hundreds."))
```

---

## Use the related fact

Dividing is finding an unknown factor. To find 2,400 ÷ 6, think:
6 × ? = 2,400.

6 × 4 = 24, so 6 × 400 = 2,400. The answer is 400.

```check
(number
  (ask "Fill in the missing number: 8 × ? = 5,600")
  (answer 700) (from "5600 / 8") (true "8 * 700 = 5600")
  (wrong-if 70 "8 × 70 is only 560. 5,600 is 56 hundreds, so the missing factor is 7 hundreds.")
  (wrong-if 7 "8 × 7 = 56, but 5,600 is 56 hundreds. The missing factor is 700.")
  (hint "8 × 7 = 56."))
```

---

## Tens and thousands

It works for every place.

- 280 ÷ 4: 28 tens ÷ 4 = 7 tens, so 70.
- 12,000 ÷ 3: 12 thousands ÷ 3 = 4 thousands, so 4,000.

```check
(number
  (ask "18,000 ÷ 9 = ?")
  (answer 2000) (from "18000 / 9") (true "9 * 2000 = 18000")
  (wrong-if 200 "18,000 is 18 thousands. 18 thousands ÷ 9 = 2 thousands: 2,000.")
  (wrong-if 20000 "9 × 20,000 is 180,000. 18,000 is 18 thousands, so the answer is 2 thousands.")
  (hint "18,000 is 18 thousands."))
```

---

## When the fact has a 0

Count the places with care. 4,000 ÷ 5: 4,000 is 40 hundreds. 40 ÷ 5
= 8, so 8 hundreds: 800.

```check
(number
  (ask "3,000 ÷ 6 = ?")
  (answer 500) (from "3000 / 6") (true "6 * 500 = 3000")
  (wrong-if 5000 "6 × 5,000 is 30,000. 3,000 is 30 hundreds, and 30 ÷ 6 = 5: so 5 hundreds.")
  (wrong-if 50 "6 × 50 is only 300. 3,000 is 30 hundreds: the answer is 5 hundreds.")
  (hint "3,000 is 30 hundreds.")
  (hint "30 ÷ 6 = 5."))
```

---

## Worked example

```example
(example
  (problem "Find 4,200 ÷ 7.")
  (step "4,200 is 42 hundreds.")
  (step "42 ÷ 7 = 6, so 6 hundreds.")
  (step "Check: 7 × 600 = 4,200.")
  (answer "4,200 ÷ 7 = 600"))
```

```example
(example
  (problem "Find 450 ÷ 9.")
  (step "450 is 45 tens.")
  (step "45 ÷ 9 = 5, so 5 tens.")
  (step (number (ask "5 tens = ?") (answer 50) (from "450 / 9") (true "9 * 50 = 450")
    (wrong-if 5 "The answer is 5 tens, which is 50.")))
  (answer "450 ÷ 9 = 50"))
```

---

## Practice

```check
(number
  (ask "320 ÷ 8 = ?")
  (answer 40) (from "320 / 8") (true "8 * 40 = 320")
  (wrong-if 4 "320 is 32 tens. 32 tens ÷ 8 = 4 tens: 40.")
  (wrong-if 400 "8 × 400 is 3,200. 320 is 32 tens, so the answer is 4 tens.")
  (hint "320 is 32 tens."))
```

```check
(number
  (ask "A farmer packs 2,700 apples into 9 equal crates. How many apples go in each crate?")
  (answer 300) (unit "apples") (from "2700 / 9") (true "9 * 300 = 2700")
  (wrong-if 30 "2,700 is 27 hundreds. 27 hundreds ÷ 9 = 3 hundreds: 300.")
  (wrong-if 2709 "Sharing into equal crates means dividing: 2,700 ÷ 9.")
  (hint "27 ÷ 9 = 3."))
```

---

```check
(number
  (ask "Fill in the missing number: ? ÷ 4 = 600")
  (answer 2400) (from "4 * 600") (true "2400 / 4 = 600")
  (wrong-if 150 "150 is 600 ÷ 4. Here 600 is the answer: the missing number is 4 × 600.")
  (wrong-if 240 "240 ÷ 4 is only 60. The missing number is 4 × 600 = 2,400.")
  (hint "Use the related fact: 4 × 600 = ?"))
```

```check
(number
  (ask "35,000 ÷ 5 = ?")
  (answer 7000) (from "35000 / 5") (true "5 * 7000 = 35000")
  (wrong-if 700 "35,000 is 35 thousands. 35 thousands ÷ 5 = 7 thousands: 7,000.")
  (hint "35,000 is 35 thousands."))
```

So: name it in tens, hundreds or thousands, then divide with the fact.

# Lecture

## Sharing stickers

A school has 2,400 stickers. It shares them equally among 6 classes.

How many does each class get? That is 2,400 divided by 6.

You already used facts like 6 times 4 to multiply hundreds. Today the same facts help you divide.

```figure
(still
  (text 160 60 "2,400 stickers" 'centre 'big 'bold)
  (text 160 95 "6 classes" 'centre 'body))
(if (>= (said) 1) (text 160 145 "2,400 ÷ 6 = ?" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 190 "6 × 4 = 24 can help" 'centre 'body))
```

---

## Name it in hundreds

Think of 2,400 as hundreds. It is 24 hundreds.

Now share the 24 hundreds into 6 equal groups. Watch them go, one at a time.

Each group gets 4 hundreds. And 4 hundreds is 400.

```figure
(define n (if (>= (said) 2) 24 (if (= (said) 1) (min 24 (floor (* 3 (seconds)))) 0)))
(still
  (text 160 22 "2,400 = 24 hundreds" 'centre 'body 'bold)
  (for-range 0 6 (lambda (g) (frame (+ 25 (* 46 g)) 84 40 80 'ink 1))))
(for-range 0 24
  (lambda (i)
    (if (< i n)
      (rect (+ 38 (* 46 (modulo i 6))) (+ 90 (* 18 (quotient i 6))) 14 14 'grey)
      (rect (+ 52 (* 18 (modulo i 12))) (+ 30 (* 18 (quotient i 12))) 14 14 'grey))))
(if (>= (said) 2)
  (begin
    (for-range 0 6 (lambda (g) (text (+ 45 (* 46 g)) 182 "400" 'centre 'small)))
    (text 160 210 "2,400 ÷ 6 = 400" 'centre 'body 'bold)))
```

---

## The related fact

You can also think of dividing as finding an unknown factor.

2,400 divided by 6 asks: 6 times what makes 2,400?

You know 6 times 4 is 24. So 6 times 4 hundreds is 24 hundreds, or 2,400.

The unknown factor is 400. Sharing and the related fact give the same answer.

```figure
(still (text 160 45 "2,400 ÷ 6 = ?" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 90 "6 × ? = 2,400" 'centre 'big))
(if (>= (said) 2)
  (begin
    (text 160 130 "6 × 4 = 24" 'centre 'body)
    (text 160 155 "6 × 400 = 2,400" 'centre 'body)))
(if (>= (said) 3) (text 160 200 "? = 400" 'centre 'big 'bold))
```

---

## Every place

The same fact works in every place.

24 divided by 6 is 4. 24 tens divided by 6 is 4 tens, or 40. And 24 hundreds divided by 6 is 4 hundreds, or 400.

24 thousands divided by 6 is 4 thousands, or 4,000. The fact stays the same. Only the place changes.

```figure
(define rows '("24 ÷ 6 = 4" "240 ÷ 6 = 40" "2,400 ÷ 6 = 400" "24,000 ÷ 6 = 4,000"))
(define m (cond ((>= (said) 2) 4) ((>= (said) 1) 3) (else 1)))
(define k (if (= (said) 1) (modulo (floor (/ (seconds) 1.5)) 3) (- m 1)))
(for-range 0 m
  (lambda (i) (text 160 (+ 45 (* 34 i)) (list-ref rows i) 'centre 'big (if (= i k) 'bold 'ink))))
(frame 55 (+ 25 (* 34 k)) 210 28 'ink 2)
(if (>= (said) 2) (text 160 200 "the fact: 24 ÷ 6 = 4" 'centre 'body))
```

---

## Tens and thousands

Try tens: 280 divided by 4. 280 is 28 tens. 28 tens divided by 4 is 7 tens, or 70.

Now thousands. Look at 12,000 divided by 3. 12,000 is 12 thousands.

12 thousands divided by 3 is 4 thousands. That is 4,000.

```figure
(still
  (text 160 40 "280 ÷ 4" 'centre 'big 'bold)
  (text 160 70 "28 tens ÷ 4 = 7 tens = 70" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 120 "12,000 ÷ 3" 'centre 'big 'bold)
    (text 160 150 "12,000 = 12 thousands" 'centre 'body)))
(if (>= (said) 2) (text 160 195 "12 thousands ÷ 3 = 4,000" 'centre 'body 'bold))
```

---

## When the first digit is too small

Sometimes the first digit is too small to share. Try 4,000 divided by 5.

You cannot share 4 thousands into 5 groups of whole thousands. So name it in hundreds: 40 hundreds.

40 divided by 5 is 8. So each group gets 8 hundreds, which is 800.

Check by multiplying. 5 times 800 is 4,000. It works.

```figure
(still (text 160 45 "4,000 ÷ 5" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 90 "4,000 = 40 hundreds" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 125 "40 ÷ 5 = 8" 'centre 'body)
    (text 160 160 "8 hundreds = 800" 'centre 'big 'bold)))
(if (>= (said) 3) (text 160 200 "check: 5 × 800 = 4,000" 'centre 'body))
```

---

## A common mistake

Here is a slip people make. Try 3,000 divided by 6.

They see that 30 divided by 6 is 5. Then they write 5,000, or 50.

Check by multiplying. 6 times 5,000 is 30,000, far too big. And 6 times 50 is only 300.

The right way: 3,000 is 30 hundreds. 30 hundreds divided by 6 is 5 hundreds. The answer is 500.

```figure
(still (text 160 40 "3,000 ÷ 6" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 110 85 "5,000?" 'centre 'body)
    (text 210 85 "50?" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (line 80 80 140 80 'ink 2)
    (line 190 80 230 80 'ink 2)
    (text 160 120 "6 × 5,000 = 30,000   6 × 50 = 300" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (text 160 160 "30 hundreds ÷ 6 = 5 hundreds" 'centre 'body)
    (text 160 200 "3,000 ÷ 6 = 500" 'centre 'big 'bold)))
```

---

## An example, slowly

Let's find 4,200 divided by 7.

First, name it. 4,200 is 42 hundreds.

Next, use the fact. 42 divided by 7 is 6. So the answer is 6 hundreds.

Six hundreds is 600. Check: 7 times 600 is 4,200. It works!

```figure
(still (text 160 40 "4,200 ÷ 7" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 85 "4,200 = 42 hundreds" 'centre 'body))
(if (>= (said) 2) (text 160 120 "42 ÷ 7 = 6, so 6 hundreds" 'centre 'body))
(if (>= (said) 3)
  (begin
    (text 160 165 "4,200 ÷ 7 = 600" 'centre 'big 'bold)
    (text 160 200 "check: 7 × 600 = 4,200" 'centre 'body)))
```

---

## Back to the stickers

Now back to the school. It shares 2,400 stickers among 6 classes.

24 hundreds divided by 6 is 4 hundreds. Each class gets 400 stickers.

Check: 6 classes with 400 each is 2,400. Every sticker is used.

```figure
(still
  (text 160 30 "2,400 stickers, 6 classes" 'centre 'body 'bold)
  (for-range 0 6 (lambda (g) (frame (+ 25 (* 46 g)) 60 40 60 'ink 1.5))))
(if (>= (said) 1)
  (begin
    (for-range 0 6 (lambda (g) (text (+ 45 (* 46 g)) 96 "400" 'centre 'small 'bold)))
    (text 160 160 "400 stickers each" 'centre 'big 'bold)))
(if (>= (said) 2) (text 160 200 "6 × 400 = 2,400" 'centre 'body))
```

---

## In short

To divide tens, hundreds or thousands, first name the number in that unit.

Then divide with the fact you know. The answer is in the same unit.

Check by multiplying. Next, you will practice.

```figure
(still (text 160 55 "name the unit" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 100 "divide with the fact" 'centre 'body 'bold)
    (text 160 125 "12 thousands ÷ 3 = 4 thousands" 'centre 'small)))
(if (>= (said) 2) (text 160 175 "check by multiplying" 'centre 'body 'bold))
```
