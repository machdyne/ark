# Reading binary

```lesson
(objective "Read a binary number using place values.")
(standards "3A-DA-09")
(minutes 20)
(keywords "binary" "decimal" "base (of numbers)")
```

You read a row of bits as a number the same way you read ordinary
numbers: each place has a value.

Ordinary numbers are written in **decimal**, or **base** 10: there are
ten digits, and each place is worth ten times the place to its right.
In 352, the 3 means 3 hundreds, the 5 means 5 tens and the 2 means 2
ones.

```sources
(source "Timeless Computing (docs/tc.md), Information: Counting in Binary")
```

```check
(number
  (ask "In the decimal number 4,705, what is the 7 worth?")
  (answer 700) (from "7 * 100")
  (wrong-if 7 "The 7 is in the hundreds place, so it is worth 7 hundreds.")
  (wrong-if 70 "Count the places from the right: ones, tens, hundreds. The 7 is third.")
  (hint "Ones, tens, hundreds, thousands: which place is the 7 in?"))
```

---

## Base 2

**Binary** is base 2. It has two digits, 0 and 1, so each place is
worth twice the place to its right: 1, 2, 4, 8, 16, 32, 64, 128.

To read a binary number, add the values of the places that hold a 1.

Move the slider and watch the sum.

```figure
(define n (slider 'n 0 255 140 "Number" 1))
(sy1-bits 28 70 8 n 32 #t)
(define s (let loop ((i 7) (acc ""))
  (if (< i 0) acc
      (loop (- i 1) (if (= 1 (sy1-bit n i))
        (string-append acc (if (string=? acc "") "" " + ") (fmt (expt 2 i) 0)) acc)))))
(text 160 140 (if (string=? s "") "0" s) 'centre 'small)
(text 160 170 (string-append "= " (fmt n 0)) 'centre 'big 'bold)
(caption "Add the place values of the 1 bits.")
```

```check
(number
  (ask "What is the binary number 1010 in decimal?")
  (answer 10) (from "8 + 2")
  (wrong-if 1010 "That reads the digits as decimal. In binary the places are worth 8, 4, 2 and 1.")
  (wrong-if 2 "Two digits are 1, but each is worth its place: 8 and 2.")
  (hint "The places from the left are worth 8, 4, 2, 1. Add the ones with a 1."))
```

---

## A worked example

```example
(example
  (problem "Read 1000 1100 as a decimal number.")
  (step "The places from the left are worth 128, 64, 32, 16, 8, 4, 2, 1.")
  (step "The 1s are in the 128, 8 and 4 places.")
  (step "128 + 8 + 4 = 140.")
  (answer "1000 1100 is 140."))
```

A space after every 4 bits only makes the number easier to read. It
does not change it.

```check
(number
  (ask "What is 0011 0110 in decimal?")
  (answer 54) (from "32 + 16 + 4 + 2")
  (wrong-if 108 "That reads the places one step too far left. The rightmost place is worth 1, so the first 1 from the left here is worth 32.")
  (wrong-if 4 "That counts the 1s. Each 1 is worth the value of its place.")
  (hint "The 1s are in the 32, 16, 4 and 2 places."))
```

---

## Odd or even?

Every place except the rightmost is worth an even amount. So a binary
number is odd exactly when its rightmost bit is 1.

```check
(choice
  (ask "Which of these binary numbers is odd?")
  (right "1101 0011")
  (wrong "1111 1110"
    "It has many 1s, but its rightmost bit is 0. All the other places are even, so the number is even.")
  (wrong "1000 0000"
    "Only the 128 place is 1, and 128 is even.")
  (hint "Look only at the rightmost bit."))
```

---

## Practice

```check
(number
  (ask "What is 1111 in decimal?")
  (answer 15) (from "8 + 4 + 2 + 1")
  (wrong-if 1111 "That reads it as decimal. In binary the four places are worth 8, 4, 2, 1.")
  (wrong-if 16 "16 would be 1 0000, five bits. 1111 is one less: 8 + 4 + 2 + 1.")
  (hint "Add 8, 4, 2 and 1."))
```

---

```check
(number
  (ask "What is 1000 0001 in decimal?")
  (answer 129) (from "128 + 1")
  (wrong-if 2 "Two bits are 1, but they are in the 128 place and the 1 place.")
  (wrong-if 81 "That reads each group of 4 as a decimal digit. Use the place values 128 down to 1.")
  (hint "The leftmost of 8 bits is worth 128."))
```

So: in binary each place is worth twice the one to its right, and you
read a number by adding the places that hold a 1.

# Lecture

## Places

You already read numbers that are built from places. Take three
hundred and fifty-two. The 3 means three hundreds, the 5 means five
tens, and the 2 means two ones.

Each place is worth ten times the place to its right. That is because
there are ten digits, 0 to 9. This way of writing numbers is called
decimal, or base 10.

In the last lesson, bits made patterns. Now you will read those
patterns as numbers, with the very same idea of places.

```figure
(still
  (for-range 0 3
    (lambda (k)
      (frame (+ 80 (* 60 k)) 70 48 48 'ink 1.5)
      (text (+ 104 (* 60 k)) 102 (list-ref '("3" "5" "2") k) 'centre 'big 'bold)
      (text (+ 104 (* 60 k)) 60 (list-ref '("100" "10" "1") k) 'centre 'small)))
  (text 160 155 "300 + 50 + 2 = 352" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 36 "decimal: base 10" 'centre 'body 'bold)
    (text 160 180 "each place: 10 times the next" 'centre 'small)))
(if (>= (said) 2) (text 160 210 "bits next: the same idea" 'centre 'small))
```

---

## Running out of digits

Why ten times? Watch a counter, like the mileage counter in a car. The
right wheel counts on: 7, 8, 9.

Then it runs out of digits. It goes back to 0, and the wheel to its
left moves up by one. Nine becomes ten.

So one step of the left wheel stands for ten steps of the right one.
That is why each place is worth ten of the place before it.

```figure
(define n (modulo (+ 5 (floor (* 1.2 (seconds)))) 100))
(still
  (frame 110 64 44 56 'ink 1.5)
  (frame 166 64 44 56 'ink 1.5)
  (text 132 52 "tens" 'centre 'small)
  (text 188 52 "ones" 'centre 'small))
(text 132 100 (fmt (floor (/ n 10)) 0) 'centre 'big 'bold)
(text 188 100 (fmt (modulo n 10) 0) 'centre 'big 'bold)
(if (>= (said) 1) (text 160 160 "after 9: back to 0, carry 1" 'centre 'small))
(if (>= (said) 2) (text 160 200 "1 ten = 10 ones" 'centre 'body 'bold))
```

---

## Only two digits

Now build a counter with only two digits, 0 and 1. This is binary, or
base 2.

Count. First 0, then 1. Now the right wheel has run out already. It
goes back to 0 and the next wheel moves up: one zero. That is two.

Keep going. One one is three. Then both wheels run out at once, and
you get one zero zero: four.

So each binary place is worth twice the place to its right.

```figure
(define n (modulo (floor (/ (seconds) 1.2)) 16))
(sy1-bits 88 70 4 n 36 #f)
(text 160 150 (string-append "= " (fmt n 0)) 'centre 'big 'bold)
(if (>= (said) 3)
  (begin
    (for-range 0 4
      (lambda (k)
        (text (+ 106 (* 36 k)) 60 (fmt (expt 2 (- 3 k)) 0) 'centre 'small)))
    (text 160 200 "each place: 2 times the next" 'centre 'small 'bold)))
```

---

## The place values

Start at the right with 1, and double at each step to the left: 1, 2,
4, 8, 16, 32, 64, 128. Those are the values of eight places.

Here is a neat fact. Each place is worth one more than all the places
to its right put together. One plus two plus four is seven: one less
than eight.

To read a binary number, add the values of the places that hold a 1.
A place that holds a 0 adds nothing.

```figure
(still
  (for-range 0 8
    (lambda (k)
      (text (+ 44 (* 32 k) (* 6 (floor (/ k 4)))) 72 (fmt (expt 2 (- 7 k)) 0) 'centre 'small))))
(define n (cond ((>= (said) 2) 13) ((>= (said) 1) 7) (else 0)))
(sy1-bits 28 80 8 n 32 #f)
(if (= (said) 0) (text 160 150 "double at each step to the left" 'centre 'small))
(if (= (said) 1)
  (begin
    (text 160 150 "1 + 2 + 4 = 7" 'centre 'body 'bold)
    (text 160 175 "one less than 8" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 150 "8 + 4 + 1 = 13" 'centre 'body 'bold)
    (text 160 175 "the 0s add nothing" 'centre 'small)))
```

---

## An example, slowly

Read the number one zero zero zero, one one zero zero. The space after
four bits is only there to help your eyes. It does not change the
number.

Write the place values above the bits: 128, 64, 32 and 16, then 8, 4,
2 and 1.

The 1s sit under 128, 8 and 4.

Add them. 128 plus 8 is 136, and 136 plus 4 is 140. So this pattern of
eight bits is the number 140.

```figure
(still
  (text 160 42 "1000 1100" 'centre 'big 'bold)
  (sy1-bits 28 80 8 140 32 #f))
(if (= (said) 0) (text 160 160 "the space: only for your eyes" 'centre 'small))
(if (>= (said) 1)
  (for-range 0 8
    (lambda (k)
      (text (+ 44 (* 32 k) (* 6 (floor (/ k 4)))) 72 (fmt (expt 2 (- 7 k)) 0) 'centre 'small))))
(if (>= (said) 2)
  (begin
    (rect 28 118 32 4 'ink)
    (rect 162 118 32 4 'ink)
    (rect 194 118 32 4 'ink)))
(if (>= (said) 3) (text 160 160 "128 + 8 + 4 = 140" 'centre 'big 'bold))
```

---

## The usual slips

The first slip is to read one zero one zero as one thousand and ten.
The digits look like decimal, but the places are not. In binary it is
eight plus two: ten.

The second slip is to count the 1s. There are two of them, but each 1
is worth its place, not just one.

When a number could be read either way, people mark it. Many
programming languages put 0b in front of binary, so 0b1010 is ten.

```figure
(still (text 160 50 "1010" 'centre 'big 'bold))
(text 160 88 "one thousand and ten?" 'centre 'small)
(line 82 84 238 84 'bad 2)
(text 160 112 "8 + 2 = 10" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 160 145 "count the 1s: 2?" 'centre 'small)
    (line 100 141 220 141 'bad 2)
    (text 160 168 "each 1 is worth its place" 'centre 'small)))
(if (>= (said) 2) (text 160 205 "0b1010 = 10" 'centre 'body 'bold))
```

---

## Odd or even

Every place except the rightmost is worth an even number: 2, 4, 8 and
up. Add up even numbers and you always get an even number.

So only the rightmost bit decides. If it is 1, the number is odd. If it
is 0, the number is even.

One one zero one, zero zero one one has a 1 on the right: it is 211,
odd. One one one one, one one one zero is 254, even, although it has
seven 1s.

```figure
(define n (modulo (* 37 (floor (/ (seconds) 1.5))) 256))
(if (< (said) 2)
  (begin
    (for-range 0 8
      (lambda (k)
        (text (+ 44 (* 32 k) (* 6 (floor (/ k 4)))) 62 (fmt (expt 2 (- 7 k)) 0) 'centre 'small)))
    (sy1-bits 28 70 8 n 32 #f)
    (text 160 140 (string-append "= " (fmt n 0)) 'centre 'big 'bold)))
(if (= (said) 1)
  (begin
    (frame 255 67 38 38 'warm 3)
    (text 160 185 (if (= 1 (sy1-bit n 0)) "odd" "even") 'centre 'big 'bold)))
(if (>= (said) 2)
  (begin
    (sy1-bits 28 60 8 211 32 #f)
    (text 160 122 "211: odd" 'centre 'body 'bold)
    (sy1-bits 28 140 8 254 32 #f)
    (text 160 202 "254: even" 'centre 'body 'bold)))
```

---

## The largest with eight bits

What is the largest number eight bits can hold? Fill every place with
a 1.

Add them all: 128, 64, 32, 16, 8, 4, 2 and 1 make 255.

That is one less than 256, the number of patterns eight bits make. The
patterns run from 0 to 255: 256 numbers in all, because 0 is one of
them.

So with n bits you can count from 0 up to two to the n, minus one.

```figure
(define k (min 8 (floor (* 1.5 (seconds)))))
(define n (- (expt 2 k) 1))
(still
  (for-range 0 8
    (lambda (j)
      (text (+ 44 (* 32 j) (* 6 (floor (/ j 4)))) 52 (fmt (expt 2 (- 7 j)) 0) 'centre 'small))))
(sy1-bits 28 60 8 n 32 #f)
(text 160 125 (string-append "= " (fmt n 0)) 'centre 'big 'bold)
(if (>= (said) 1) (text 160 155 "128+64+32+16+8+4+2+1 = 255" 'centre 'small))
(if (>= (said) 2) (text 160 180 "256 patterns: 0 to 255" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 210 "n bits: up to 2 to the n, less 1" 'centre 'small))
```

---

## In short

In decimal, each place is worth ten times the one to its right. In
binary, each place is worth twice as much.

To read binary, add the values of the places that hold a 1.

The rightmost bit tells odd from even, and eight 1s make 255.

Next, the practice: reading binary numbers yourself.

```figure
(define n (modulo (floor (* 3 (seconds))) 256))
(still
  (for-range 0 8
    (lambda (k)
      (text (+ 44 (* 32 k) (* 6 (floor (/ k 4)))) 42 (fmt (expt 2 (- 7 k)) 0) 'centre 'small))))
(sy1-bits 28 50 8 n 32 #f)
(text 160 112 (string-append "= " (fmt n 0)) 'centre 'big 'bold)
(if (>= (said) 1) (text 160 150 "add the places with a 1" 'centre 'small))
(if (>= (said) 2) (text 160 178 "rightmost bit: odd or even" 'centre 'small))
(if (>= (said) 2) (text 160 205 "1111 1111 = 255" 'centre 'body 'bold))
```
