# Twos, fives and tens

```lesson
(objective "Know the multiplication facts of 2, 5 and 10 and their multiples.")
(standards "3.OA.C.7")
(minutes 20)
(keywords "multiple (of a number)")
```

You can learn the facts of 2, 5 and 10 and spot their answers fast.

Skip count by 5: 5, 10, 15, 20 and so on. These numbers are
**multiples** of 5. Each is 5 times a whole number: 5 × 3 = 15.

Pick a number to see its multiples.

```figure
(define i (choice 'k '("2" "5" "10") "Multiples of"))
(define k (if (= i 0) 2 (if (= i 1) 5 10)))
(number-line 20 300 110 0 40 1 10)
(for-range 1 (+ (quotient 40 k) 1) (lambda (j) (circle (nl-x (* j k)) (- (nl-y) 9) 3 'ink)))
(label 160 170 (string-append "Multiples of " (fmt k 0) ": " (fmt k 0) ", " (fmt (* 2 k) 0) ", " (fmt (* 3 k) 0) ", " (fmt (* 4 k) 0) " ...") 'small)
```

```check
(choice
  (ask "Which number is a multiple of 5?")
  (right "35" (true "5 * 7 = 35"))
  (wrong "52"
    "52 is not on the 5s count: 45, 50, 55. Multiples of 5 end in 0 or 5.")
  (wrong "53"
    "53 has a 5 in it, but that does not make it a multiple. The 5s count goes 50, 55. Multiples of 5 end in 0 or 5.")
  (hint "Count by 5s: 5, 10, 15 ... Which number do you say?"))
```

---

## Twos

2 × a number is double the number. 2 × 7 = 7 + 7 = 14.

Multiples of 2 are all even. They end in 0, 2, 4, 6 or 8.

| 2 × 1 = 2 | 2 × 2 = 4 | 2 × 3 = 6 | 2 × 4 = 8 | 2 × 5 = 10 |
| 2 × 6 = 12 | 2 × 7 = 14 | 2 × 8 = 16 | 2 × 9 = 18 | 2 × 10 = 20 |

```check
(number
  (ask "2 × 8 = ?")
  (answer 16) (from "2 * 8")
  (wrong-if 10 "10 is 2 + 8. 2 × 8 is double 8: 8 + 8.")
  (wrong-if 18 "18 is 2 × 9. Double 8 is 8 + 8 = 16.")
  (hint "Double 8."))
```

---

## Fives

Multiples of 5 end in 0 or 5. An even number of fives ends in 0. An odd
number of fives ends in 5. 5 × 4 = 20, but 5 × 3 = 15.

Fives are also half of tens. 5 × 8 is half of 10 × 8 = 80, so it is 40.

```check
(number
  (ask "5 × 7 = ?")
  (answer 35) (from "5 * 7")
  (wrong-if 12 "12 is 5 + 7. Count by 5s, 7 times: 5, 10, 15, 20, 25, 30, 35.")
  (wrong-if 30 "30 is 5 × 6. One more 5 makes 35.")
  (hint "7 is odd, so the answer ends in 5.")
  (hint "Half of 70."))
```

---

## Tens

10 × 6 is 6 tens, which is 60. To multiply a number by 10, write a 0
after it. Multiples of 10 always end in 0.

```check
(number
  (ask "10 × 9 = ?")
  (answer 90) (from "10 * 9")
  (wrong-if 19 "19 is 10 + 9. 10 × 9 is 9 tens, which is 90.")
  (wrong-if 109 "Write the 9, then a 0: 90. 10 × 9 is 9 tens.")
  (hint "9 tens."))
```

---

## Worked example

```example
(example
  (problem "Is 45 a multiple of 2, of 5 and of 10?")
  (step "45 is odd, so it is not a multiple of 2.")
  (step "45 ends in 5, so it is a multiple of 5: 5 × 9 = 45.")
  (step "45 does not end in 0, so it is not a multiple of 10.")
  (answer "45 is a multiple of 5 only."))
```

```example
(example
  (problem "Is 30 a multiple of 2, of 5 and of 10?")
  (step "30 is even, so it is a multiple of 2: 2 × 15 = 30.")
  (step "30 ends in 0, so it is a multiple of 5: 5 × 6 = 30.")
  (step (choice (ask "Is 30 a multiple of 10?")
    (right "Yes: 10 × 3 = 30")
    (wrong "No" "30 ends in 0. It is 3 tens: 10 × 3 = 30.")))
  (answer "30 is a multiple of 2, of 5 and of 10."))
```

---

## Practice

```check
(number
  (ask "5 × 6 = ?")
  (answer 30) (from "5 * 6")
  (wrong-if 11 "11 is 5 + 6. 5 × 6 is 6 fives: 5, 10, 15, 20, 25, 30.")
  (hint "6 is even, so the answer ends in 0."))
```

```check
(number
  (ask "2 × 9 = ?")
  (answer 18) (from "2 * 9")
  (wrong-if 11 "11 is 2 + 9. 2 × 9 is double 9: 9 + 9.")
  (hint "Double 9."))
```

```check
(number
  (ask "10 × 4 = ?")
  (answer 40) (from "10 * 4")
  (wrong-if 14 "14 is 10 + 4. 10 × 4 is 4 tens: 40.")
  (hint "4 tens."))
```

---

```check
(choice (several)
  (ask "Which numbers are multiples of 10? Choose all.")
  (right "70")
  (right "20")
  (wrong "15"
    "15 is a multiple of 5, but not of 10. Multiples of 10 end in 0.")
  (wrong "101"
    "101 has a 0 in it, but it ends in 1. Multiples of 10 end in 0.")
  (hint "Multiples of 10 end in 0."))
```

```check
(number
  (ask "5 × 9 = ?")
  (answer 45) (from "5 * 9")
  (wrong-if 14 "14 is 5 + 9. Count by 5s, 9 times: 5, 10, 15 ... 45.")
  (hint "9 is odd, so the answer ends in 5.")
  (hint "Half of 90."))
```

So: 2s are doubles and even, 5s end in 0 or 5, and 10s end in 0.

# Lecture

## Skip counting

Count by 5s with me: 5, 10, 15, 20, 25, 30, 35, 40.

These numbers are called multiples of 5. Each one is 5 times a whole number.

5 times 3 is 15. So 15 is a multiple of 5.

```figure
(number-line 40 280 110 0 40 1 10)
(define j (if (>= (said) 1) 8 (clamp (floor (/ (seconds) 0.7)) 0 8)))
(for-range 1 (+ j 1) (lambda (i) (circle (nl-x (* 5 i)) (- (nl-y) 9) 3.5 'ink)))
(if (>= (said) 1) (text 160 170 "multiples of 5" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (ring (nl-x 15) (- (nl-y) 9) 7 'ink 1.5)
    (text (nl-x 15) 76 "5 × 3 = 15" 'centre 'small)))
```

---

## Twos are doubles

Now the 2s. 2 times a number is double the number.

2 times 7 is 7 plus 7. That is 14.

Shoes come in pairs. So 7 pairs of shoes is 14 shoes.

```figure
(still
  (dot-array 82 70 2 7 26 'ink)
  (text 160 44 "double 7" 'centre 'body))
(if (>= (said) 1) (text 160 150 "2 × 7 = 7 + 7 = 14" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 190 "7 pairs: 14 shoes" 'centre 'body))
```

---

## Twos are even

Count by 2s: 2, 4, 6, 8, 10, 12, 14, 16, 18, 20.

Look at the last digit of each one. It is always 0, 2, 4, 6 or 8.

Numbers like these are even. Every multiple of 2 is even.

So 17 is not a multiple of 2. It ends in 7.

```figure
(define n (if (>= (said) 1) 10 (clamp (+ 1 (floor (/ (seconds) 0.6))) 1 10)))
(for-range 0 n
  (lambda (i)
    (let ((x (+ 64 (* 48 (modulo i 5)))) (y (+ 70 (* 40 (quotient i 5)))) (v (* 2 (+ i 1))))
      (text x y (fmt v 0) 'centre 'big)
      (if (>= (said) 1)
        (if (< v 10) (line (- x 5) (+ y 5) (+ x 5) (+ y 5) 'ink 2)
                     (line x (+ y 5) (+ x 10) (+ y 5) 'ink 2))))))
(if (>= (said) 1) (text 160 160 "ends in 0, 2, 4, 6 or 8" 'centre 'body))
(if (>= (said) 2) (text 160 186 "even numbers" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 214 "17 ends in 7: not a multiple of 2" 'centre 'small))
```

---

## Fives

Now count by 5s again, and look at the last digit.

It goes 5, 0, 5, 0. Multiples of 5 end in 5 or in 0.

An even number of fives ends in 0. 5 times 4 is 20.

An odd number of fives ends in 5. 5 times 3 is 15.

```figure
(still
  (for-range 1 11
    (lambda (i)
      (text (if (<= i 5) 60 190) (+ 50 (* 28 (modulo (- i 1) 5)))
        (string-append "5 × " (fmt i 0) " = " (fmt (* 5 i) 0)) 'left 'body))))
(if (= (said) 1) (text 160 204 "ends in 5 or 0" 'centre 'body 'bold))
(if (>= (said) 2)
  (for-range 1 11
    (lambda (i)
      (if (= (modulo i 2) (if (>= (said) 3) 1 0))
        (circle (if (<= i 5) 48 178) (+ 45 (* 28 (modulo (- i 1) 5))) 4 'ink)))))
(if (= (said) 2) (text 160 204 "even number of 5s: ends in 0" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 204 "odd number of 5s: ends in 5" 'centre 'body 'bold))
```

---

## Half of ten

Here is a trick for 5s. 5 is half of 10.

So 5 times a number is half of 10 times that number.

Try 5 times 8. 10 times 8 is 80. Half of 80 is 40. So 5 times 8 is 40.

```figure
(still
  (frame 40 70 240 26 'ink 1.5)
  (rect 40 130 120 26 'grey)
  (frame 40 130 120 26 'ink 1.5))
(text 160 60 (if (>= (said) 2) "10 × 8 = 80" "10") 'centre 'body)
(text 100 122 (if (>= (said) 2) "5 × 8 = 40" "5") 'centre 'body)
(if (>= (said) 1)
  (begin
    (line 160 66 160 100 'ink 1)
    (text 220 148 "half" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "half of 80 is 40" 'centre 'body 'bold))
```

---

## Tens

10 times 6 means 6 tens. And 6 tens is 60.

To multiply a number by 10, write the number. Then put a 0 after it.

So multiples of 10 always end in 0.

```figure
(still (md-ten 40 40 0 6 0 10))
(text 220 80 "6 tens = 60" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 190 130 "6" 'centre 'big)
    (arrow 204 124 236 124 'ink 1.5)
    (text 260 130 "60" 'centre 'big 'bold)))
(if (>= (said) 2) (text 160 190 "10, 20, 30, 40 ... all end in 0" 'centre 'small 'bold))
```

---

## Test a number

Let us test 45. Is it a multiple of 2? No. It is odd.

Is it a multiple of 5? Yes. It ends in 5. 5 times 9 is 45.

Is it a multiple of 10? No. It does not end in 0.

Now test 30. It is even, and it ends in 0. So it is a multiple of 2, of 5 and of 10.

```figure
(still
  (text 140 50 "of 2" 'centre 'small 'bold)
  (text 200 50 "of 5" 'centre 'small 'bold)
  (text 260 50 "of 10" 'centre 'small 'bold)
  (text 70 100 "45" 'centre 'big))
(text 140 98 "no" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 200 98 "yes" 'centre 'body 'bold)
    (text 160 206 "5 × 9 = 45" 'centre 'small)))
(if (>= (said) 2) (text 260 98 "no" 'centre 'body))
(if (>= (said) 3)
  (begin
    (text 70 160 "30" 'centre 'big)
    (text 140 158 "yes" 'centre 'body 'bold)
    (text 200 158 "yes" 'centre 'body 'bold)
    (text 260 158 "yes" 'centre 'body 'bold)))
```

---

## Only the last digit

Here is a trap. Only the last digit tells you.

53 has a 5 in it. But it ends in 3. So it is not a multiple of 5.

101 has a 0 in it. But it ends in 1. So it is not a multiple of 10.

```figure
(still (text 160 190 "look at the last digit" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 100 90 "53" 'centre 'big)
    (frame 98 70 14 26 'ink 1.5)
    (text 100 126 "ends in 3" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 220 90 "101" 'centre 'big)
    (frame 223 70 14 26 'ink 1.5)
    (text 220 126 "ends in 1" 'centre 'small)))
```

---

## In short

Facts of 2 are doubles. Their answers are even.

Facts of 5 end in 0 or 5. They are half of the facts of 10.

Facts of 10 end in 0. Just put a 0 after the number.

```figure
(text 160 70 "2s: doubles, even" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 120 "5s: end in 0 or 5" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 170 "10s: end in 0" 'centre 'body 'bold))
```
