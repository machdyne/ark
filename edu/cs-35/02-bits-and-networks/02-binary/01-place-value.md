# Place value

```lesson
(objective "Say what each place is worth in an everyday number and in a binary number.")
(minutes 15)
(keywords "place value" "binary (number)")
```

Each place in a number has its own worth, and here you learn to find
it.

First, look at a number you know: 352. The 3 means 3 hundreds. The 5
means 5 tens. The 2 means 2 ones.

What a place is worth is its **place value**. In our everyday numbers
the place values are 1, 10, 100 and so on. Each place is worth 10
times the place to its right.

```figure
(define vals '(100 10 1))
(define digs '("3" "5" "2"))
(for-range 0 3
  (lambda (k)
    (let ((x (+ 100 (* k 40))))
      (text (+ x 20) 72 (fmt (list-ref vals k) 0) 'centre 'body)
      (frame x 82 40 40 'ink 1.5)
      (text (+ x 20) 110 (list-ref digs k) 'centre 'big 'bold))))
(text 160 160 "300 + 50 + 2 = 352" 'centre 'big 'bold)
(caption "place values above, digits in the boxes")
```

```sources
(source "Timeless Computing (Zeitlos docs, tc.md), Information: Counting in Binary")
```

```check
(number
  (ask "In the number 352, what is the 5 worth?")
  (answer 50) (from "5 * 10")
  (wrong-if 5 "The 5 is in the tens place, so it means 5 tens.")
  (wrong-if 500 "That would be the hundreds place. The 5 is in the middle, the tens place.")
  (hint "The middle place is the tens place."))
```

---

## Binary numbers

A **binary** number uses only two digits, 0 and 1, just like bits.
Each place is worth **2 times** the place to its right.

The place on the right is worth 1. Then each place doubles: 1, 2, 4, 8,
16.

```figure
(cs2-places 90 5 0 48)
(arrow 270 170 50 170 'ink 1.5)
(text 160 195 "each place: 2 times the one on its right" 'centre 'small)
```

```check
(number
  (ask "In a binary number, the places are worth 1, 2, 4, 8, 16. What is the next place worth?")
  (answer 32) (from "16 * 2")
  (wrong-if 20 "That adds 4. Each place is worth 2 times the place before it.")
  (wrong-if 160 "That is 10 times, as in everyday numbers. In binary each place is 2 times the one on its right.")
  (hint "Double 16."))
```

---

## Worked example

```example
(example
  (problem "What is each place worth in a binary number of 4 digits?")
  (step "The place on the right is worth 1.")
  (step "Double for each place to the left: 2, then 4, then 8.")
  (answer "From left to right: 8, 4, 2, 1."))
```

```example
(example
  (problem "What is the place on the left of a binary number of 3 digits worth?")
  (step "The place on the right is worth 1.")
  (step "The next place is worth 2.")
  (step (number (ask "What is the third place worth?")
    (answer 4) (from "2 * 2")
    (wrong-if 3 "That adds 1. Each place is 2 times the one on its right.")))
  (answer "4."))
```

---

## Practice

```check
(choice
  (ask "In a binary number, how many times bigger is each place than the place to its right?")
  (right "2 times")
  (wrong "10 times"
    "That is our everyday numbers, with ten digits. Binary has two digits, 0 and 1, so each place is 2 times the one on its right.")
  (wrong "1 more"
    "The places go 1, 2, 4, 8, 16. 4 is not 1 more than 2. It is 2 times 2.")
  (hint "Look at 1, 2, 4, 8, 16."))
```

---

```check
(number
  (ask "A binary number has 5 digits. What is the place on the left worth?")
  (answer 16) (from "2 * 2 * 2 * 2")
  (wrong-if 5 "5 is how many places there are. Count the place values: 1, 2, 4, 8, 16.")
  (wrong-if 10000 "That is the everyday place of the fifth digit. In binary, the places double: 1, 2, 4, 8, 16.")
  (hint "Start at 1 on the right and double 4 times."))
```

```check
(choice
  (ask "Which number could be a binary number?")
  (right "10110")
  (wrong "10210"
    "A binary number uses only the digits 0 and 1. There is no 2 in binary.")
  (wrong "352"
    "352 uses the digits 3, 5 and 2. Binary uses only 0 and 1.")
  (hint "Binary has only two digits."))
```

So: in binary each place is worth 2 times the place to its right: 1,
2, 4, 8, 16.

# Lecture

## A number you know

Look at a number you know well: 352.

It has three digits. But each digit means something different. That is because of its place.

The 3 means 3 hundreds. The 5 means 5 tens. The 2 means 2 ones.

```figure
(define vals '(100 10 1))
(define digs '("3" "5" "2"))
(for-range 0 3
  (lambda (k)
    (let ((x (+ 100 (* k 40))))
      (if (>= (said) 1) (text (+ x 20) 62 (fmt (list-ref vals k) 0) 'centre 'body))
      (frame x 72 40 40 'ink 1.5)
      (text (+ x 20) 100 (list-ref digs k) 'centre 'big 'bold))))
(if (>= (said) 2) (text 160 170 "300 + 50 + 2 = 352" 'centre 'big 'bold))
```

---

## Place value

What a place is worth is called its place value.

In our everyday numbers, the place on the right is worth 1. The next is worth 10. Then 100, then 1,000.

Each place is worth 10 times the place to its right.

```figure
(define vals '(1000 100 10 1))
(for-range 0 4
  (lambda (k)
    (let ((x (+ 70 (* k 46))))
      (frame x 80 42 42 'ink 1.5)
      (if (>= (said) 1) (text (+ x 21) 70 (fmt (list-ref vals k) 0) 'centre 'body)))))
(if (>= (said) 2)
  (begin
    (arrow 250 150 80 150 'ink 1.5)
    (text 160 176 "each place: 10 times" 'centre 'body 'bold)))
```

---

## Why ten?

Why 10 times? Because we have ten digits, 0 to 9.

Watch the ones place count up. When it gets past 9, it runs out of digits.

So it goes back to 0, and the tens place gets 1 more. That is why 9 is followed by 10.

```figure
(define n (if (>= (said) 1) (modulo (floor (* 2 (seconds))) 20) 0))
(still
  (frame 110 70 46 46 'ink 1.5)
  (frame 164 70 46 46 'ink 1.5)
  (text 133 60 "10" 'centre 'body)
  (text 187 60 "1" 'centre 'body))
(text 133 103 (cs1-n (floor (/ n 10))) 'centre 'big 'bold)
(text 187 103 (cs1-n (modulo n 10)) 'centre 'big 'bold)
(text 160 30 "0 1 2 3 4 5 6 7 8 9" 'centre 'body)
(if (>= (said) 2) (text 160 170 "after 9: back to 0, carry 1" 'centre 'body 'bold))
```

---

## Binary numbers

Now think about bits. A bit has only two states, 1 and 0.

A binary number is written with only those two digits, 0 and 1. That is how a computer keeps its numbers, as bits.

So it has just two digits, not ten. That changes the place values.

```figure
(still (text 160 50 "binary: only 0 and 1" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 120 "10110" 'centre 'big 'bold))
(if (>= (said) 2)
  (begin
    (text 90 180 "everyday: 10 digits" 'centre 'small)
    (text 240 180 "binary: 2 digits" 'centre 'small 'bold)))
```

---

## Each place doubles

In binary, each place is worth 2 times the place to its right.

The place on the right is worth 1. Then each place doubles. 1, then 2, then 4, then 8, then 16.

```figure
(cs2-places 90 5 0 48)
(if (>= (said) 1)
  (begin
    (arrow 270 160 50 160 'ink 1.5)
    (text 160 190 "each place: 2 times the one on its right" 'centre 'small)))
```

---

## Why two?

Why 2 times? For the same reason as before. Watch a binary number count up.

The ones place goes 0, then 1. Then it runs out of digits! So it goes back to 0, and the next place gets a 1.

In binary, that next place is worth only 2. The place after it is worth 4, then 8, and so on.

```figure
(define n (if (>= (said) 1) (modulo (floor (/ (seconds) 1.2)) 8) 0))
(cs2-places 70 3 n 56)
(text 160 170 (string-append "counting: " (cs1-n n)) 'centre 'big 'bold)
(if (>= (said) 2) (text 160 214 "after 1: back to 0, carry 1" 'centre 'body))
```

---

## Not 10 times, not 1 more

Two mistakes are common. The first is to use 10 times, as in everyday numbers. That would give 1, 10, 100. Not in binary!

The second is to add 1 each time: 1, 2, 3, 4. But the places double. After 2 comes 4, not 3.

```figure
(still (text 160 40 "1    2    4    8    16" 'centre 'big 'bold))
(if (>= (said) 0) (text 160 100 "not 1, 10, 100" 'centre 'body))
(if (>= (said) 1) (text 160 140 "not 1, 2, 3, 4" 'centre 'body))
(if (>= (said) 1) (text 160 200 "double each time" 'centre 'body 'bold))
```

---

## An example, slowly

Let's try one together. A binary number has six digits. What is the place on the left worth?

Start on the right. That place is worth 1.

Now double, one place at a time: 2, then 4, then 8, then 16.

That is five places. The sixth place is 16 times 2. It is worth 32.

```figure
(define shown (if (>= (said) 3) 6 (if (>= (said) 2) 5 (if (>= (said) 1) 1 0))))
(still
  (for-range 0 6 (lambda (k) (frame (+ 28 (* 44 k)) 90 44 44 'ink 1.5))))
(for-range 0 shown
  (lambda (i)
    (let ((k (- 5 i)))
      (text (+ 50 (* 44 k)) 80 (fmt (expt 2 i) 0) 'centre 'body (if (= i 5) 'bold 'ink)))))
(if (>= (said) 3) (text 160 190 "16 x 2 = 32" 'centre 'big 'bold))
```

---

## Is it binary?

How can you tell if a number could be binary? Look at its digits.

If it has only 0s and 1s, it could be binary, like 10110.

If it has any other digit, like a 2, it is not binary. There is no 2 in binary.

```figure
(if (>= (said) 1)
  (begin
    (text 160 80 "10110" 'centre 'big 'bold)
    (text 160 104 "only 0 and 1: could be binary" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 160 "10210" 'centre 'big 'bold)
    (line 118 152 202 152 'ink 2)
    (text 160 184 "a 2: not binary" 'centre 'small)))
(if (= (said) 0) (text 160 120 "look at the digits" 'centre 'body))
```

---

## In short

Each place in a number has a place value.

In everyday numbers, each place is worth 10 times the one on its right: 1, 10, 100.

In binary, there are only two digits, 0 and 1. Each place is worth 2 times the one on its right: 1, 2, 4, 8, 16.

```figure
(if (>= (said) 1) (text 160 70 "everyday:  100   10   1" 'centre 'body))
(if (>= (said) 2) (cs2-places 140 5 0 40))
(if (>= (said) 2) (text 160 210 "binary: double each time" 'centre 'body 'bold))
(if (= (said) 0) (text 160 120 "place value" 'centre 'big 'bold))
```
