# Rounding to any place

```lesson
(objective "Round a number to any place, up to the nearest 100,000, by looking at the digit to the right of that place.")
(standards "4.NBT.A.3")
(minutes 25)
```

You can round to any place by looking at just one digit.

1. Find the place you round to.
2. Look at the digit just to its right.
3. If it is 0 to 4, keep the digit in your place. If it is 5 to 9, add 1 to it.
4. Write zeros in every place to the right.

Move the slider to round 46,281 to different places.

```figure
(define k (slider 'k 1 4 4 "Round to" 1))
(define p (expt 10 k))
(define r (* p (floor (+ (/ 46281 p) 0.5))))
(m4p1-chart 20 46281 5 k)
(define x (+ 35 (* 50 (- 4 k)) 50 25))
(arrow x 125 x 98 'ink 1.5)
(label x 140 "look here" 'small)
(label 160 175 (string-append "nearest " (list-ref '("" "ten" "hundred" "thousand" "ten thousand") k)) 'body)
(label 160 205 (string-append "46,281 rounds to " (m4p1-num r)) 'body 'bold)
```

```check
(number
  (ask "Round 46,281 to the nearest ten thousand.")
  (answer 50000)
  (wrong-if 40000 "The digit to the right of the ten thousands is 6. 6 is 5 or more, so the 4 goes up to 5.")
  (wrong-if 46000 "46,000 is the nearest thousand. To the nearest ten thousand, the answer ends in 0,000.")
  (wrong-if 50281 "After rounding, every place to the right of the ten thousands becomes 0.")
  (hint "The ten thousands digit is 4. Look at the digit to its right.")
  (hint "6 is 5 or more, so round up."))
```

---

## The nearest hundred thousand

To round 349,500 to the nearest hundred thousand, look at the ten
thousands digit. It is 4, so keep the 3. The answer is 300,000.

Look at only that one digit. The 9 and the 5 further right do not
matter.

```check
(number
  (ask "Round 682,000 to the nearest hundred thousand.")
  (answer 700000)
  (wrong-if 600000 "The digit to the right of the 6 is 8. 8 is 5 or more, so the 6 goes up to 7.")
  (wrong-if 680000 "680,000 is the nearest ten thousand. To the nearest hundred thousand, it ends in 00,000.")
  (hint "Look at the ten thousands digit."))
```

---

## When a 9 goes up

Round 395,600 to the nearest ten thousand. The ten thousands digit is
9, and the digit to its right is 5. So the 9 goes up by 1.

But 9 + 1 = 10. Regroup: 39 ten thousands become 40 ten thousands. The
answer is 400,000.

```check
(number
  (ask "Round 97,520 to the nearest thousand.")
  (answer 98000)
  (wrong-if 97000 "The digit to the right of the thousands is 5. 5 is 5 or more, so round up: 97 thousands become 98.")
  (wrong-if 100000 "That rounds to the nearest ten thousand. To the nearest thousand, only the 7 changes, to 8.")
  (hint "The thousands digit is 7. The digit to its right is 5."))
```

---

## Different places, different answers

The same number rounds differently to different places.

| Round 253,718 to the nearest | Answer |
|---|---|
| ten | 253,720 |
| hundred | 253,700 |
| thousand | 254,000 |
| ten thousand | 250,000 |
| hundred thousand | 300,000 |

```check
(choice
  (ask "Which is 253,718 rounded to the nearest thousand?")
  (right "254,000")
  (wrong "253,000"
    "The digit to the right of the thousands is 7. 7 is 5 or more, so the 3 goes up to 4.")
  (wrong "250,000"
    "250,000 is the nearest ten thousand. The nearest thousand keeps 25 and changes only the 3.")
  (wrong "253,700"
    "253,700 is the nearest hundred. The nearest thousand ends in 000.")
  (hint "The thousands digit is 3. Look at the 7 to its right."))
```

---

## Worked example

```example
(example
  (problem "Round 804,962 to the nearest ten thousand.")
  (step "The ten thousands digit is 0.")
  (step "The digit to its right is 4. That is 0 to 4: keep the 0.")
  (step "Write zeros in every place to the right.")
  (answer "804,962 rounds to 800,000."))
```

```example
(example
  (problem "Round 159,450 to the nearest hundred thousand.")
  (step "The hundred thousands digit is 1.")
  (step "The digit to its right is 5. That is 5 to 9: the 1 goes up to 2.")
  (step (number (ask "What is 159,450 rounded to the nearest hundred thousand?") (answer 200000)
    (wrong-if 100000 "The ten thousands digit is 5, so round up: 1 becomes 2.")))
  (answer "159,450 rounds to 200,000."))
```

---

## Practice

```check
(number
  (ask "Round 72,481 to the nearest hundred.")
  (answer 72500)
  (wrong-if 72400 "The digit to the right of the hundreds is 8. Round up: the 4 becomes 5.")
  (wrong-if 72480 "72,480 is the nearest ten. To the nearest hundred, the answer ends in 00.")
  (hint "The hundreds digit is 4. Look at the 8 to its right."))
```

```check
(number
  (ask "Round 449,999 to the nearest hundred thousand.")
  (answer 400000)
  (wrong-if 500000 "Look only at the ten thousands digit: 4. It is 0 to 4, so keep the 4. The 9s further right do not matter.")
  (hint "Which digit is just right of the hundred thousands?"))
```

---

```check
(number
  (ask "Round 69,700 to the nearest thousand.")
  (answer 70000)
  (wrong-if 69000 "The hundreds digit is 7, so round up. 69 thousands become 70 thousands.")
  (wrong-if 610000 "9 + 1 = 10 must be regrouped. 69 thousands + 1 thousand = 70 thousands: 70,000.")
  (hint "The thousands digit is 9. It goes up by 1.")
  (hint "69 thousands and 1 more thousand make 70 thousands."))
```

```check
(number
  (ask "Round 538,216 to the nearest ten thousand.")
  (answer 540000)
  (wrong-if 530000 "The digit to the right of the ten thousands is 8. Round up: the 3 becomes 4.")
  (wrong-if 538000 "538,000 is the nearest thousand. To the nearest ten thousand, it ends in 0,000.")
  (hint "The ten thousands digit is 3. Look at the 8."))
```

So: look at the digit just right of your place; 5 or more rounds up.

# Lecture

## One digit is enough

Last time, you rounded on a number line. You found the numbers on each side and the halfway point.

That works for any place. But there is a quicker way. You look at just one digit.

```figure
(still (m4p1-nl 45 275 100 4000 5000 100 500))
(dot (+ 45 (* 0.23 628)) 100 'warm)
(text (+ 45 (* 0.23 628)) 80 "4,628" 'centre 'small)
(if (>= (said) 1)
  (begin
    (m4p1-digits "4628" 190 180 18 'big 'bold)
    (arrow 154 212 154 192 'ink 1.5)
    (text 175 210 "just one digit" 'left 'small)))
```

---

## Why it works

Why is one digit enough? Look again at 4,628, rounded to the nearest thousand.

The digit just right of the thousands is the hundreds digit. Here it is 6.

The halfway point is 4,500. That is where the hundreds digit is 5.

So a hundreds digit of 0 to 4 is before halfway: keep. A digit of 5 to 9 is halfway or past it: round up, by the usual rule.

```figure
(define (xv v) (+ 45 (* 0.23 (- v 4000))))
(still
  (m4p1-nl 45 275 110 4000 5000 100 500)
  (for-range 0 10 (lambda (i) (text (xv (+ 4000 (* 100 i))) 92 (fmt i 0) 'centre 'small))))
(if (>= (said) 1)
  (begin
    (dot (xv 4628) 110 'warm)
    (text (xv 4628) 70 "4,628" 'centre 'small)))
(if (>= (said) 2) (line 160 100 160 122 'ink 2.5))
(if (>= (said) 3)
  (begin
    (text 102 165 "0 to 4: keep" 'centre 'small)
    (text 218 165 "5 to 9: up" 'centre 'small)
    (text 160 205 "4,628 rounds to 5,000" 'centre 'body 'bold)))
```

---

## The steps

Here are the steps. Round 46,281 to the nearest ten thousand.

First, find the place. The ten thousands digit is 4.

Next, look at the digit just to its right. It is 6.

6 is 5 or more, so the 4 goes up to 5.

Last, write zeros in every place to the right. The answer is 50,000.

```figure
(m4p1-chart 20 46281 5 (if (>= (said) 1) 4 -1))
(if (>= (said) 2)
  (begin
    (arrow 110 125 110 98 'ink 1.5)
    (text 110 140 "look here" 'centre 'small)))
(if (>= (said) 3) (text 160 170 "6 is 5 or more: 4 goes up to 5" 'centre 'small))
(if (>= (said) 4) (text 160 205 "46,281 rounds to 50,000" 'centre 'body 'bold))
```

---

## The nearest hundred thousand

Now a bigger place. Round 349,500 to the nearest hundred thousand.

The hundred thousands digit is 3. The digit just to its right is 4.

That is less than 5, so keep the 3. The answer is 300,000.

What about the 9 and the 5? They do not matter. 349,500 is still before halfway, which is 350,000.

```figure
(define (pv y n hi)
  (frame 27 y 266 74 'ink 1.5)
  (line 27 (+ y 30) 293 (+ y 30) 'ink 1)
  (let loop ((k 5) (x 27))
    (if (>= k 0)
      (let* ((w (list-ref '(36 36 44 50 50 50) k)) (cx (+ x (/ w 2))) (h (list-ref m4p1-heads k)))
        (if (< k 5) (line x y x (+ y 74) 'ink (if (= k 2) 2.5 1)))
        (label cx (+ y 12) (car h) 'tiny)
        (label cx (+ y 24) (cadr h) 'tiny)
        (if (< k (string-length (fmt n 0))) (label cx (+ y 62) (fmt (m4p1-digit n k) 0) 'big 'bold))
        (if (and (= k 3) (>= n 1000)) (label (+ cx 13) (+ y 66) "," 'big 'bold))
        (if (= k hi) (frame x y w 74 'ink 3))
        (loop (- k 1) (+ x w))))))
(pv 20 349500 (if (>= (said) 1) 5 -1))
(if (>= (said) 1)
  (begin
    (arrow 102 125 102 98 'ink 1.5)
    (text 102 140 "look here" 'centre 'small)))
(if (>= (said) 2) (text 160 170 "349,500 rounds to 300,000" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 205 "before halfway: 350,000" 'centre 'small))
```

---

## When a 9 goes up

Round 395,600 to the nearest ten thousand. The ten thousands digit is 9.

The digit to its right is 5. So the 9 must go up by 1.

But 9 and 1 make 10. A place cannot hold 10, so you regroup.

39 ten thousands and 1 more make 40 ten thousands. The answer is 400,000.

```figure
(define (pv y n hi)
  (frame 27 y 266 74 'ink 1.5)
  (line 27 (+ y 30) 293 (+ y 30) 'ink 1)
  (let loop ((k 5) (x 27))
    (if (>= k 0)
      (let* ((w (list-ref '(36 36 44 50 50 50) k)) (cx (+ x (/ w 2))) (h (list-ref m4p1-heads k)))
        (if (< k 5) (line x y x (+ y 74) 'ink (if (= k 2) 2.5 1)))
        (label cx (+ y 12) (car h) 'tiny)
        (label cx (+ y 24) (cadr h) 'tiny)
        (if (< k (string-length (fmt n 0))) (label cx (+ y 62) (fmt (m4p1-digit n k) 0) 'big 'bold))
        (if (and (= k 3) (>= n 1000)) (label (+ cx 13) (+ y 66) "," 'big 'bold))
        (if (= k hi) (frame x y w 74 'ink 3))
        (loop (- k 1) (+ x w))))))
(pv 20 395600 4)
(if (>= (said) 1) (arrow 152 125 152 98 'ink 1.5))
(if (>= (said) 2) (text 160 145 "9 + 1 = 10: regroup" 'centre 'body))
(if (>= (said) 3)
  (begin
    (text 160 175 "39 + 1 = 40 ten thousands" 'centre 'small)
    (text 160 205 "395,600 rounds to 400,000" 'centre 'body 'bold)))
```

---

## Different places

One number can round to many answers. It depends on the place.

Take 253,718. To the nearest ten, it is 253,720. To the nearest hundred, it is 253,700.

To the nearest thousand, it is 254,000. To the nearest ten thousand, it is 250,000.

And to the nearest hundred thousand, it is 300,000. Each time, you look just right of the place.

```figure
(define rows '(("ten" "253,720") ("hundred" "253,700") ("thousand" "254,000")
  ("ten thousand" "250,000") ("hundred thousand" "300,000")))
(define n (cond ((>= (said) 3) 5) ((>= (said) 2) 4) ((>= (said) 1) 2) (else 0)))
(still (text 160 35 "253,718 to the nearest ..." 'centre 'body 'bold))
(for-range 0 n
  (lambda (i)
    (let ((r (list-ref rows i)))
      (text 170 (+ 70 (* 26 i)) (car r) 'right 'small)
      (text 190 (+ 70 (* 26 i)) (cadr r) 'left 'body 'bold))))
(if (>= (said) 3) (text 160 210 "look just right of the place" 'centre 'small))
```

---

## A common mistake

Here is a slip people make. Round 449,999 to the nearest hundred thousand.

Some people round from the right, one place at a time. They get 450,000, and then 500,000.

That is wrong. Look only at the digit just right of the place. It is a 4.

So the hundred thousands digit stays as it is. 449,999 rounds to 400,000. It is just before halfway.

```figure
(still (m4p1-digits "449999" 205 50 18 'big 'bold))
(if (>= (said) 1) (text 160 120 "450,000, then 500,000?" 'centre 'small))
(if (>= (said) 2)
  (begin
    (line 75 115 245 115 'ink 1.5)
    (arrow 133 90 133 62 'ink 1.5)
    (text 145 85 "look here" 'left 'small)))
(if (>= (said) 3)
  (begin
    (text 160 165 "449,999 rounds to 400,000" 'centre 'body 'bold)
    (text 160 195 "just before halfway, 450,000" 'centre 'small)))
```

---

## An example, slowly

Round 804,962 to the nearest ten thousand.

Find the place. The ten thousands digit is 0. A zero is a digit like any other.

Look just to its right. The thousands digit is 4.

That is less than 5, so the 0 stays a 0.

Write zeros in every place to the right. 804,962 rounds to 800,000.

```figure
(define (pv y n hi)
  (frame 27 y 266 74 'ink 1.5)
  (line 27 (+ y 30) 293 (+ y 30) 'ink 1)
  (let loop ((k 5) (x 27))
    (if (>= k 0)
      (let* ((w (list-ref '(36 36 44 50 50 50) k)) (cx (+ x (/ w 2))) (h (list-ref m4p1-heads k)))
        (if (< k 5) (line x y x (+ y 74) 'ink (if (= k 2) 2.5 1)))
        (label cx (+ y 12) (car h) 'tiny)
        (label cx (+ y 24) (cadr h) 'tiny)
        (if (< k (string-length (fmt n 0))) (label cx (+ y 62) (fmt (m4p1-digit n k) 0) 'big 'bold))
        (if (and (= k 3) (>= n 1000)) (label (+ cx 13) (+ y 66) "," 'big 'bold))
        (if (= k hi) (frame x y w 74 'ink 3))
        (loop (- k 1) (+ x w))))))
(pv 20 804962 (if (>= (said) 1) 4 -1))
(if (>= (said) 2)
  (begin
    (arrow 152 125 152 98 'ink 1.5)
    (text 152 140 "4" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 170 "less than 5: keep the 0" 'centre 'small))
(if (>= (said) 4) (text 160 205 "804,962 rounds to 800,000" 'centre 'body 'bold))
```

---

## In short

To round to any place, find that place. Then look at the digit just to its right.

From 0 to 4, keep the digit. From 5 to 9, add 1 to it, and regroup if it was a 9.

Then write zeros in every place to the right. Next, you will practice.

```figure
(still
  (text 160 50 "find the place" 'centre 'body)
  (text 160 75 "look one digit to the right" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 120 "0 to 4: keep" 'centre 'body 'bold)
    (text 160 145 "5 to 9: add 1" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 190 "zeros to the right" 'centre 'body))
```
