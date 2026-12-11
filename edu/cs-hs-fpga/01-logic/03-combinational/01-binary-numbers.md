# Binary numbers

```lesson
(objective "Read and write 4-bit binary numbers and add them by hand with carries.")
(minutes 25)
(keywords "binary number" "most significant bit" "MSB" "least significant bit" "LSB" "carry (in adding)")
```

To add numbers with gates, you first write numbers as bits.

A **binary number** uses only the digits 0 and 1. As in base ten, each
place is worth more than the one to its right, but each place is worth
twice as much, not ten times. In 4 bits the places are worth 8, 4, 2
and 1.

So 1011 is 8 + 0 + 2 + 1 = 11. Tick the bits to make other numbers.

```figure
(define b3 (if (toggle 'b3 "8") 1 0))
(define b2 (if (toggle 'b2 "4") 1 0))
(define b1 (if (toggle 'b1 "2") 1 0))
(define b0 (if (toggle 'b0 "1") 1 0))
(define v (+ (* 8 b3) (* 4 b2) (* 2 b1) b0))
(define (box k b)
  (let ((x (+ 60 (* k 50))))
    (if (= b 1) (rect (+ x 1) 61 38 38 'ink))
    (frame x 60 40 40 'ink 1.5)
    (text (+ x 20) 87 (fmt b 0) 'centre 'big (if (= b 1) 'paper 'ink))
    (text (+ x 20) 50 (fmt (list-ref '(8 4 2 1) k) 0) 'centre 'small)))
(box 0 b3) (box 1 b2) (box 2 b1) (box 3 b0)
(text 80 125 "MSB" 'centre 'tiny) (text 230 125 "LSB" 'centre 'tiny)
(text 160 170 (string-append (fp1-bin v 4) " = " (fmt v 0)) 'centre 'big)
(caption "A 4-bit binary number and its value")
```

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 1.4, number systems")
```

```check
(number
  (ask "What is the binary number 0110 in base ten?")
  (answer 6) (from "4 + 2")
  (wrong-if 110 "That reads the digits as base ten. In binary, the places are worth 8, 4, 2 and 1.")
  (wrong-if 2 "That counts the 1s. Each 1 is worth its place: here 4 and 2, so 6.")
  (hint "Add the place values where there is a 1: 4 and 2."))
```

---

## The ends of a number

The leftmost bit, worth the most, is the **most significant bit**, or
**MSB**. The rightmost bit, worth 1, is the **least significant bit**,
or **LSB**.

4 bits make 16 patterns, so they hold the numbers 0 to 15. The largest
is 1111, which is 8 + 4 + 2 + 1 = 15.

```check
(number
  (ask "What is the largest number 4 bits can hold?")
  (answer 15) (from "8 + 4 + 2 + 1")
  (wrong-if 16 "4 bits make 16 patterns, but one of them is 0000. So they reach 0 to 15.")
  (hint "1111 in base ten."))
```

```check
(text
  (ask "Write 9 as a 4-bit binary number.")
  (accept "1001")
  (wrong-if "0110" "That is 6: 4 + 2. 9 is 8 + 1.")
  (wrong-if "1100" "That is 12: 8 + 4. 9 is 8 + 1.")
  (hint "Which place values add up to 9?"))
```

---

## Adding bits

Bits add like digits, with these four facts:

- 0 + 0 = 0
- 0 + 1 = 1
- 1 + 1 = 10, which is 2: write 0 and carry 1
- 1 + 1 + 1 = 11, which is 3: write 1 and carry 1

A **carry** is the 1 that moves to the next place on the left, as when
9 + 1 carries in base ten.

```check
(choice
  (ask "In binary, what is 1 + 1?")
  (right "0, with a carry of 1: 10")
  (wrong "2"
    "There is no digit 2 in binary. Two is written 10: a 0 in the 1s place and a carry into the 2s place.")
  (wrong "1"
    "That is OR. Adding 1 and 1 gives two, written 10.")
  (hint "Two in binary is 10."))
```

---

## A worked sum

```example
(example
  (problem "Add 0101 + 0011 (5 + 3).")
  (step "1s place: 1 + 1 = 10. Write 0, carry 1.")
  (step "2s place: 0 + 1 + carry 1 = 10. Write 0, carry 1.")
  (step "4s place: 1 + 0 + carry 1 = 10. Write 0, carry 1.")
  (step "8s place: 0 + 0 + carry 1 = 1. Write 1.")
  (answer "1000, which is 8."))
```

```example
(example
  (problem "Add 0110 + 0111 (6 + 7).")
  (step "1s place: 0 + 1 = 1. Write 1, no carry.")
  (step "2s place: 1 + 1 = 10. Write 0, carry 1.")
  (step "4s place: 1 + 1 + carry 1 = 11. Write 1, carry 1.")
  (step (text (ask "8s place: 0 + 0 + carry 1. What is the whole sum, in 4 bits?") (accept "1101")
    (wrong-if "0101" "The carry into the 8s place makes it 1, not 0.")))
  (answer "1101, which is 13."))
```

---

## Practice

```check
(text
  (ask "Add 0011 + 0001. Write the 4-bit sum.")
  (accept "0100") (accept "100")
  (wrong-if "0012" "There is no 2 in binary. 1 + 1 is 10: write 0 and carry 1.")
  (wrong-if "0010" "The 2s place gets 1 + the carry 1, which is 10 again: write 0 and carry once more.")
  (hint "3 + 1 = 4. What is 4 in binary?"))
```

```check
(number
  (ask "What is 1100 in base ten?")
  (answer 12) (from "8 + 4")
  (wrong-if 3 "That reads the bits from the right as the big end. The left bit is the MSB, worth 8.")
  (hint "8 + 4."))
```

---

```check
(choice
  (ask "Which bit of 1000 is the 1?")
  (right "The MSB")
  (wrong "The LSB"
    "The LSB is the rightmost bit, worth 1. In 1000 it is 0; the 1 is at the left end.")
  (hint "Most significant means worth the most."))
```

So: in binary each place is worth twice the one to its right, and adding
works as in base ten, with a carry whenever a place reaches 2.

# Lecture

## Numbers from bits

One wire holds one bit: a 0 or a 1. That is enough for yes or no, but
not for a score of 11, or a count of 200.

The answer is the same one you already use for ordinary numbers. Put
several digits side by side, and let each place be worth a different
amount.

With four wires side by side, you can hold any whole number from 0
to 15. Here is how.

```figure
(define (box k b)
  (let ((x (+ 60 (* k 50))))
    (if (= b 1) (rect (+ x 1) 81 38 38 'ink))
    (frame x 80 40 40 'ink 1.5)
    (text (+ x 20) 107 (fmt b 0) 'centre 'big (if (= b 1) 'paper 'ink))))
(if (= (said) 0)
  (box 1 1)
  (begin (box 0 1) (box 1 0) (box 2 1) (box 3 1)))
(if (= (said) 0) (text 160 160 "one bit: yes or no" 'centre 'body))
(if (= (said) 1) (text 160 160 "digits side by side" 'centre 'body))
(if (>= (said) 2) (text 160 160 "4 bits: 0 to 15" 'centre 'body 'bold))
```

---

## Places in base ten

Think about the number 253. The 3 is worth 3. The 5 is in the tens
place, so it is worth 50. The 2 is in the hundreds place, worth 200.

Each place is worth ten times the place to its right. That is because
there are ten digits, 0 to 9. When a place runs out of digits, the
next place takes over.

```figure
(define (col x d p)
  (frame x 70 50 50 'ink 1.5)
  (text (+ x 25) 104 d 'centre 'big 'bold)
  (text (+ x 25) 60 p 'centre 'small))
(col 85 "2" "100s") (col 135 "5" "10s") (col 185 "3" "1s")
(text 160 160 "200 + 50 + 3 = 253" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 160 200 "each place: 10 times the next" 'centre 'small 'bold)
    (text 160 220 "ten digits, 0 to 9" 'centre 'small)))
```

---

## Places in binary

Binary has only two digits, 0 and 1. So each place is worth twice the
place to its right, not ten times.

In four bits, the places are worth 8, 4, 2 and 1.

To read a binary number, add up the places that hold a 1. Take 1 0 1 1.
That is 8, plus 0, plus 2, plus 1: eleven.

```figure
(define bs '(1 0 1 1))
(define (box k b)
  (let ((x (+ 60 (* k 50))))
    (if (= b 1) (rect (+ x 1) 71 38 38 'ink))
    (frame x 70 40 40 'ink 1.5)
    (text (+ x 20) 97 (fmt b 0) 'centre 'big (if (= b 1) 'paper 'ink))
    (if (>= (said) 1) (text (+ x 20) 60 (fmt (list-ref '(8 4 2 1) k) 0) 'centre 'body 'bold))))
(for-range 0 4 (lambda (k) (box k (list-ref bs k))))
(text 160 30 "each place: twice the next" 'centre 'small)
(if (>= (said) 2) (text 160 160 "8 + 0 + 2 + 1 = 11" 'centre 'big 'bold))
```

---

## Counting

Watch four bits count up, once a second.

The rightmost bit flips every time. The next one flips every second
time, the next every fourth time, and the leftmost every eighth time,
like the wheels of an old car's mileage counter.

Four bits make 16 patterns. One of them is 0 0 0 0, so they hold the
numbers 0 to 15. The largest is 1 1 1 1: 8 plus 4 plus 2 plus 1, which
is fifteen.

```figure
(define n (modulo (floor (seconds)) 16))
(define (box k)
  (let ((x (+ 60 (* k 50))) (b (fp1-bit n (- 3 k))))
    (if (= b 1) (rect (+ x 1) 71 38 38 'ink))
    (frame x 70 40 40 'ink 1.5)
    (text (+ x 20) 97 (fmt b 0) 'centre 'big (if (= b 1) 'paper 'ink))
    (text (+ x 20) 60 (fmt (list-ref '(8 4 2 1) k) 0) 'centre 'small)))
(for-range 0 4 box)
(text 160 160 (string-append (fp1-bin n 4) " = " (fmt n 0)) 'centre 'big 'bold)
(if (>= (said) 1) (text 160 200 "1s bit flips every step" 'centre 'small))
(if (>= (said) 2) (text 160 222 "16 patterns: 0 to 15" 'centre 'small 'bold))
```

---

## The two ends

The leftmost bit is worth the most. It is the most significant bit,
or MSB. The rightmost bit, worth 1, is the least significant bit, or
LSB.

Here is a common mistake. Take 0 1 1 0. Reading it as the ordinary
number one hundred and ten is wrong: those are not tens and hundreds.

Reading the places backwards, from the left as 1, 2, 4 and 8, is wrong
too. Here it happens to give the same answer, because 0 1 1 0 reads the
same both ways. But 1 1 0 0 read backwards gives 3, not twelve. The MSB
is on the left, worth 8.

Done right, 0 1 1 0 is 4 plus 2: six.

```figure
(define bs '(0 1 1 0))
(define (box k b)
  (let ((x (+ 60 (* k 50))))
    (if (= b 1) (rect (+ x 1) 61 38 38 'ink))
    (frame x 60 40 40 'ink 1.5)
    (text (+ x 20) 87 (fmt b 0) 'centre 'big (if (= b 1) 'paper 'ink))
    (text (+ x 20) 50 (fmt (list-ref '(8 4 2 1) k) 0) 'centre 'small)))
(for-range 0 4 (lambda (k) (box k (list-ref bs k))))
(text 80 118 "MSB" 'centre 'small 'bold)
(text 230 118 "LSB" 'centre 'small 'bold)
(if (>= (said) 1) (text 160 150 "not one hundred and ten" 'centre 'small))
(if (>= (said) 2) (text 160 172 "backwards, 1100 would be 3, not 12" 'centre 'small))
(if (>= (said) 3) (text 160 210 "4 + 2 = 6" 'centre 'big 'bold))
```

---

## Writing a number in binary

Going the other way, start with the biggest place that fits. Take 9.

Does 8 fit in 9? Yes. Write a 1 in the 8s place, and 1 is left over.

Does 4 fit in 1? No: write 0. Does 2 fit? No: write 0.

Does 1 fit? Yes: write 1. Nothing is left, so 9 is 1 0 0 1.

```figure
(define bs '(1 0 0 1))
(define at '(1 2 2 3))
(define (box k)
  (let ((x (+ 60 (* k 50))) (b (list-ref bs k)) (on (>= (said) (list-ref at k))))
    (if (and on (= b 1)) (rect (+ x 1) 71 38 38 'ink))
    (frame x 70 40 40 'ink 1.5)
    (if on (text (+ x 20) 97 (fmt b 0) 'centre 'big (if (= b 1) 'paper 'ink)))
    (text (+ x 20) 60 (fmt (list-ref '(8 4 2 1) k) 0) 'centre 'small)))
(for-range 0 4 box)
(text 160 30 "9 in binary?" 'centre 'body 'bold)
(text 160 160
  (cond ((= (said) 0) "biggest place first")
        ((= (said) 1) "8 fits: 1 left")
        ((= (said) 2) "4 and 2 do not fit")
        (else "1 fits: 0 left"))
  'centre 'body)
(if (>= (said) 3) (text 160 205 "9 = 1001" 'centre 'big 'bold))
```

---

## Adding bits

Adding binary works just like adding in base ten, column by column,
from the right. There are only four facts to know.

0 plus 0 is 0. And 0 plus 1 is 1.

1 plus 1 is two. But there is no digit 2. Two is written 1 0. So you
write 0, and carry 1 into the next place, just as 9 plus 1 carries in
base ten.

And 1 plus 1, plus a carry of 1, is three, written 1 1. Write 1, and
carry 1.

```figure
(text 160 40 "column by column, from the right" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 100 80 "0 + 0 = 0" 'body)
    (text 100 105 "0 + 1 = 1" 'body)))
(if (>= (said) 2)
  (begin
    (text 100 130 "1 + 1 = 10" 'body 'bold)
    (text 220 130 "write 0, carry 1" 'tiny)))
(if (>= (said) 3)
  (begin
    (text 100 155 "1 + 1 + 1 = 11" 'body 'bold)
    (text 240 155 "write 1, carry 1" 'tiny)))
(if (>= (said) 2) (text 160 210 "no digit 2 in binary" 'centre 'small 'bold))
```

---

## A sum, slowly

Let us add 0 0 1 1 and 0 1 1 0. That is 3 plus 6, so we expect 9.

The 1s place: 1 plus 0 is 1. Write 1, no carry.

The 2s place: 1 plus 1 is 1 0. Write 0, carry 1.

The 4s place: 0 plus 1, plus the carry, is 1 0 again. Write 0, carry 1.

The 8s place: just the carry, 1. Write 1.

The sum is 1 0 0 1. That is 8 plus 1: nine, as we hoped.

```figure
(define s (said))
(define (dg k y d) (text (+ 130 (* k 30)) y (fmt d 0) 'centre 'big))
(define a '(0 0 1 1))
(define b '(0 1 1 0))
(define r '(1 0 0 1))
(for-range 0 4 (lambda (k) (text (+ 130 (* k 30)) 50 (fmt (list-ref '(8 4 2 1) k) 0) 'centre 'tiny)))
(for-range 0 4 (lambda (k) (dg k 95 (list-ref a k)) (dg k 125 (list-ref b k))))
(text 90 125 "+" 'centre 'big)
(line 100 135 230 135 'ink 1.5)
(if (and (>= s 1) (<= s 4)) (frame (+ 116 (* (- 4 s) 30)) 74 28 90 'ink 1))
(for-range 0 4 (lambda (k) (if (>= s (- 4 k)) (dg k 160 (list-ref r k)))))
(if (>= s 2) (text 160 68 "1" 'centre 'small 'bold))
(if (>= s 3) (text 130 68 "1" 'centre 'small 'bold))
(if (>= s 2) (text 40 68 "carries" 'small))
(if (>= s 5) (text 160 210 "1001 = 8 + 1 = 9" 'centre 'big 'bold))
```

---

## Everywhere in a computer

Every number a computer holds is stored like this: a score, a
position on the screen, even a letter, which is kept as a number code.

More bits hold bigger numbers. Each extra bit doubles the count. Eight
bits make 256 patterns, so they hold 0 to 255.

And soon, you will build an adder from gates. It does exactly what you
just did by hand, one column at a time.

```figure
(text 160 40 "score, position, letter code" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 90 "4 bits: 16 patterns" 'centre 'body)
    (text 160 115 "5 bits: 32 patterns" 'centre 'body)
    (text 160 140 "8 bits: 256 patterns" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 200 "next: an adder made of gates" 'centre 'small))
```

---

## In short

In binary, each place is worth twice the place to its right: 8, 4, 2
and 1 in four bits. The MSB is on the left, the LSB on the right.

To add, go column by column from the right. Whenever a column reaches
two, carry 1: two is written 1 0, and three is 1 1.

Next, the practice.

```figure
(text 160 50 "8  4  2  1" 'centre 'big 'bold)
(text 70 80 "MSB" 'centre 'small)
(text 250 80 "LSB" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 140 "1 + 1 = 10" 'centre 'big 'bold)
    (text 160 165 "write 0, carry 1" 'centre 'small)))
```

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 1.4, number systems")
```
