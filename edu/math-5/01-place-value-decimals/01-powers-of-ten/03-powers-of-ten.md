# Powers of ten

```lesson
(objective "Write 10, 100, 1,000 and 10,000 as products of 10s, such as 1,000 = 10 x 10 x 10, and call them powers of ten.")
(standards "5.NBT.A.2")
(minutes 20)
(keywords "power of ten")
```

You can write 10, 100, 1,000 and 10,000 as products of 10s.

Start with 10. Multiply by 10, and you get 100. Multiply by 10 again,
and you get 1,000.

$$ 100 = 10 * 10 $$

$$ 1000 = 10 * 10 * 10 $$

```figure
(define n (slider 'n 1 4 3 "How many 10s" 1))
(define v (expt 10 n))
(label 160 60 (string-append "10" (list-ref '("" " × 10" " × 10 × 10" " × 10 × 10 × 10") (- n 1))) 'big 'bold)
(label 160 110 (string-append "= " (m5p1-num v)) 'big 'bold)
(label 160 160 (string-append (fmt n 0) (if (= n 1) " factor of 10, 1 zero" " factors of 10, ") (if (= n 1) "" (fmt n 0)) (if (= n 1) "" " zeros")) 'body)
(caption "Each 10 more makes the product 10 times as big")
```

```check
(number
  (ask "What is 10 × 10 × 10 × 10?")
  (answer 10000) (from "10 * 10 * 10 * 10")
  (wrong-if 40 "40 is 10 + 10 + 10 + 10. Here the 10s are multiplied: 10 × 10 = 100, then 1,000, then 10,000.")
  (wrong-if 1000 "That is only three 10s multiplied. Count the 10s: there are 4.")
  (hint "10 × 10 = 100.")
  (hint "100 × 10 = 1,000. Now multiply by 10 once more."))
```

---

## A name for them

A **power of ten** is a number you get by multiplying 10s together, and
nothing else. 10, 100, 1,000 and 10,000 are powers of ten. So is 10
alone: it is one 10.

$$ 10000 = 10 * 10 * 10 * 10 $$

```check
(choice
  (ask "Which number is a power of ten?")
  (right "100,000" (true "100000 = 10 * 10 * 10 * 10 * 10"))
  (wrong "500" (false "500 = 10 * 10")
    "500 = 5 × 10 × 10. It has a 5 as a factor, so it is not 10s alone.")
  (wrong "20" (false "20 = 10 * 10")
    "20 is 2 × 10, or 10 + 10. A power of ten has only 10s multiplied: 10, 100, 1,000 ...")
  (wrong "1,001" (false "1001 = 10 * 10 * 10")
    "1,001 is 1 more than 1,000. A power of ten is a 1 followed only by zeros.")
  (hint "Can you write it as 10 × 10 × ... with nothing else?"))
```

---

## Count the 10s

For these numbers, the count of 10s is the count of zeros.

| Number | Product of 10s | 10s |
| 10 | 10 | 1 |
| 100 | 10 × 10 | 2 |
| 1,000 | 10 × 10 × 10 | 3 |
| 10,000 | 10 × 10 × 10 × 10 | 4 |

Each 10 more moves the 1 one place to the left.

```check
(number
  (ask "How many 10s do you multiply to get 1,000,000?")
  (answer 6)
  (true "10 * 10 * 10 * 10 * 10 * 10 = 1000000")
  (wrong-if 7 "1,000,000 has 7 digits, but the 1 is not a 10. Count the zeros: 6.")
  (wrong-if 1000000 "That is the number itself. The question asks how many 10s make it.")
  (hint "Count the zeros in 1,000,000.")
  (hint "Each zero is one 10 multiplied."))
```

---

## Worked example

```example
(example
  (problem "Write 100,000 as a product of 10s.")
  (step "100,000 has 5 zeros after the 1.")
  (step "So it is five 10s multiplied.")
  (answer "100,000 = 10 × 10 × 10 × 10 × 10"))
```

```example
(example
  (problem "What power of ten is 10 × 10 × 10?")
  (step "10 × 10 = 100.")
  (step (number (ask "100 × 10 = ?") (answer 1000) (from "100 * 10")
    (wrong-if 110 "That adds 10. Multiply: 100 × 10 moves the 1 one place left.")))
  (answer "10 × 10 × 10 = 1,000"))
```

---

## Practice

```check
(number
  (ask "What is 10 × 10?")
  (answer 100) (from "10 * 10")
  (wrong-if 20 "20 is 10 + 10. Multiplying 10 by 10 gives 10 tens: 100.")
  (hint "10 groups of 10."))
```

```check
(number
  (ask "How many 10s do you multiply to get 10,000?")
  (answer 4)
  (true "10 * 10 * 10 * 10 = 10000")
  (wrong-if 5 "10,000 has 5 digits, but the first digit is a 1. Count only the zeros: 4.")
  (hint "Count the zeros."))
```

---

```check
(choice
  (ask "Which is 1,000 written as a product of 10s?")
  (right "10 × 10 × 10" (true "10 * 10 * 10 = 1000"))
  (wrong "10 × 3" (false "10 * 3 = 1000")
    "10 × 3 is 30. 1,000 has three 10s multiplied together, not 10 times 3.")
  (wrong "10 + 10 + 10" (false "10 + 10 + 10 = 1000")
    "That adds to 30. A power of ten multiplies the 10s.")
  (wrong "100 × 100" (false "100 * 100 = 1000")
    "100 × 100 is 10,000: four 10s. 1,000 is three 10s.")
  (hint "Count the zeros in 1,000."))
```

```check
(number
  (ask "Multiply 10 × 10 × 10 × 10 × 10.")
  (answer 100000) (from "10 * 10 * 10 * 10 * 10")
  (wrong-if 50 "That adds five 10s. Multiply them: each 10 adds a zero.")
  (wrong-if 10000 "That is four 10s. There are five here.")
  (hint "Five 10s make a 1 with five zeros."))
```

So: 10, 100, 1,000 and 10,000 are powers of ten, made by multiplying
only 10s.

# Lecture

## Ten of one, one of the next

Ten ones make one ten. Ten tens make one hundred. Ten hundreds make
one thousand.

You have seen this rule on the place value chart. Each place is worth
10 times the place to its right.

So each new place comes from multiplying by 10. Start at 1 and keep
going: 10, 100, 1,000, then 10,000.

These numbers are made of 10s and nothing else. In this lesson, you
write them that way and learn their name.

```figure
(still (text 160 28 "10 of one kind make 1 of the next" 'centre 'small))
(define n (if (>= (said) 2) 5 4))
(for-range 0 n (lambda (i) (text 120 (+ 60 (* 35 i)) (list-ref '("1" "10" "100" "1,000" "10,000") i) 'right 'big 'bold)))
(if (>= (said) 1) (for-range 1 n (lambda (i) (text 135 (+ 46 (* 35 i)) "× 10" 'left 'small))))
(if (>= (said) 3)
  (begin
    (text 245 125 "only 10s," 'centre 'body 'bold)
    (text 245 145 "multiplied" 'centre 'body 'bold)))
```

---

## Ten times ten

Start with one 10. Here it is as a row of 10 small squares.

Now multiply by 10. That means 10 rows, with 10 squares in each.

Count by rows: 10, 20, 30, and on up to 100. So 10 times 10 is 100.

That makes 100 a product of two 10s.

```figure
(define r (if (>= (said) 1) 10 1))
(grid 30 40 10 r 14)
(frame 30 40 140 (* 14 r) 'ink 2)
(text 240 80 (if (>= (said) 1) "10 rows of 10" "1 row of 10") 'centre 'small)
(if (>= (said) 2) (text 240 125 "= 100" 'centre 'big 'bold))
(if (>= (said) 3) (math 160 212 "100 = 10 * 10" 22))
```

---

## Ten hundreds

Now multiply 100 by 10. Take 10 big squares, each one worth 100.

Ten hundreds make 1,000. So 1,000 is 100 times 10.

And 100 is 10 times 10. Put that in, and 1,000 is
10 times 10 times 10. That is three 10s.

```figure
(still
  (for-range 0 10 (lambda (i)
    (let ((x (+ 45 (* 48 (modulo i 5)))) (y (if (< i 5) 40 78)))
      (frame x y 40 30 'ink 1.5)
      (text (+ x 20) (+ y 20) "100" 'centre 'small)))))
(if (>= (said) 1) (text 160 145 "100 × 10 = 1,000" 'centre 'big 'bold))
(if (>= (said) 2) (math 160 195 "1000 = 10 * 10 * 10" 22))
```

---

## One more 10

Ten thousands make 10,000. So 10,000 is 1,000 times 10.

Write out every 10, and you get 10 times 10 times 10 times 10. That is
four 10s.

You can keep going. Five 10s make 100,000. Six 10s make 1,000,000,
which is one million.

```figure
(still
  (text 105 45 "100" 'right 'body 'bold)
  (text 115 45 "= 10 × 10" 'left 'body)
  (text 105 72 "1,000" 'right 'body 'bold)
  (text 115 72 "= 10 × 10 × 10" 'left 'body))
(text 105 99 "10,000" 'right 'body 'bold)
(text 115 99 (if (>= (said) 1) "= 10 × 10 × 10 × 10" "= 1,000 × 10") 'left 'body 'bold)
(if (>= (said) 1) (text 160 122 "four 10s" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 105 160 "100,000" 'right 'body 'bold)
    (text 115 160 "= five 10s" 'left 'body)
    (text 105 186 "1,000,000" 'right 'body 'bold)
    (text 115 186 "= six 10s" 'left 'body)))
```

---

## A name for them

Numbers like these have a name. A power of ten is a number you get by
multiplying 10s, and nothing else.

So 100, 1,000 and 10,000 are powers of ten. So is 10 itself. It is
just one 10.

Each power of ten is 10 times the one before it.

```figure
(still
  (text 160 40 "power of ten" 'centre 'big 'bold)
  (text 160 64 "10s multiplied, nothing else" 'centre 'small))
(if (>= (said) 1)
  (for-range 0 4 (lambda (i)
    (let ((c (list-ref '(50 115 185 262) i)))
      (frame (- c 29) 100 58 30 'ink 1.5)
      (text c 120 (list-ref '("10" "100" "1,000" "10,000") i) 'centre 'body 'bold)))))
(if (>= (said) 2)
  (for-range 0 3 (lambda (i)
    (let ((a (list-ref '(50 115 185 262) i)) (b (list-ref '(50 115 185 262) (+ i 1))))
      (arrow (+ a 10) 145 (- b 10) 145 'ink 1)
      (text (/ (+ a b) 2) 165 "× 10" 'centre 'small)))))
```

---

## Count the 10s

Here is a quick way to count the 10s. Put 10 on the place value chart.
The 1 is in the tens place. One 10 gives one zero.

Multiply by 10, and the 1 moves one place left, to the hundreds.
Two 10s, two zeros.

Multiply again, and it moves to the thousands. Three 10s, three zeros.

Once more, and it is in the ten thousands. Four 10s, four zeros. For a
power of ten, each 10 adds one zero.

```figure
(still (m5p1-chart 30 0 4 0 99 99))
(define k (min 4 (+ (said) 1)))
(define w (list-ref '("" "one" "two" "three" "four") k))
(for-range 0 (+ k 1) (lambda (j) (label (m5p1-cx j 4 0) 84 (if (= j k) "1" "0") 'big 'bold)))
(if (> k 1) (arrow (m5p1-cx (- k 1) 4 0) 108 (m5p1-cx k 4 0) 108 'ink 1.5))
(text 160 140 (string-append (m5p1-num (expt 10 k)) " = " w " 10" (if (= k 1) "" "s")) 'centre 'body 'bold)
(text 160 165 (string-append w (if (= k 1) " zero" " zeros")) 'centre 'body)
(if (>= (said) 3) (text 160 200 "each 10 adds one zero" 'centre 'small 'bold))
```

---

## Add or multiply?

Watch out for a slip here. Some people see three 10s and add them. But
10 plus 10 plus 10 is only 30.

A power of ten multiplies the 10s. 10 times 10 times 10 is 1,000. That
is far more than 30.

Another slip is to count every digit. 10,000 has 5 digits, but the 1 is
not a 10. Count only the zeros: 10,000 is four 10s.

```figure
(text 160 50 "10 + 10 + 10 = 30" 'centre 'big)
(if (>= (said) 1)
  (begin
    (text 160 90 "10 × 10 × 10 = 1,000" 'centre 'big 'bold)
    (text 160 112 "multiply, do not add" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 155 "10,000" 'centre 'big 'bold)
    (text 160 180 "5 digits, but 4 zeros" 'centre 'body)
    (text 160 204 "four 10s" 'centre 'body 'bold)))
```

---

## Zeros are not enough

Is 500 a power of ten? It ends in zeros, so it may look like one.

But 500 is 5 times 10 times 10. It has a 5 in it, so it is not 10s
alone.

What about 20? It is 2 times 10. That is not a power of ten either.

A power of ten is always a 1 followed by zeros. Any other digit, and it
is not one.

```figure
(still (text 80 60 "500" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 80 90 "= 5 × 10 × 10" 'centre 'small)
    (text 80 112 "a 5 in it" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 240 60 "20" 'centre 'big 'bold)
    (text 240 90 "= 2 × 10" 'centre 'small)
    (text 240 112 "a 2 in it" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (text 160 160 "a 1, then only zeros" 'centre 'body 'bold)
    (text 160 190 "10   100   1,000   10,000" 'centre 'body)))
```

---

## An example, slowly

Let us write 100,000 as a product of 10s.

First, count the zeros after the 1. There are 5.

So it is five 10s multiplied: 10 times 10 times 10 times 10 times 10.

Check by building it up. 10 times 10 is 100. Then 1,000, then 10,000,
then 100,000. That took five 10s.

```figure
(still (text 160 50 "100,000" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 78 "1 and 5 zeros" 'centre 'body))
(if (>= (said) 2) (text 160 118 "10 × 10 × 10 × 10 × 10" 'centre 'body 'bold))
(if (>= (said) 3)
  (begin
    (text 160 160 "10, 100, 1,000, 10,000, 100,000" 'centre 'small)
    (text 160 190 "100,000 = five 10s" 'centre 'body 'bold)))
```

---

## Where you meet them

Powers of ten are all around you. A dollar is 100 cents, and 100 is 10
times 10.

A kilometer is 1,000 meters. That is 10 times 10 times 10 meters.

Next, you will write some powers of ten yourself.

```figure
(text 160 65 "1 dollar = 100 cents" 'centre 'body 'bold)
(text 160 88 "100 = 10 × 10" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 135 "1 kilometer = 1,000 meters" 'centre 'body 'bold)
    (text 160 158 "1,000 = 10 × 10 × 10" 'centre 'small)))
```

---

## In short

A power of ten is a number made by multiplying 10s, and nothing else.

10, 100, 1,000 and 10,000 are powers of ten. They are one, two, three
and four 10s.

For each of them, the number of zeros tells you the number of 10s.

```figure
(still
  (text 160 40 "powers of ten" 'centre 'big 'bold)
  (text 160 62 "10s multiplied, nothing else" 'centre 'small))
(if (>= (said) 1)
  (for-range 0 4 (lambda (i)
    (text 110 (+ 106 (* 26 i)) (list-ref '("10" "100" "1,000" "10,000") i) 'right 'body 'bold)
    (text 125 (+ 106 (* 26 i)) (list-ref '("= 10" "= 10 × 10" "= 10 × 10 × 10" "= 10 × 10 × 10 × 10") i) 'left 'body))))
(if (>= (said) 2) (text 160 214 "zeros = number of 10s" 'centre 'small 'bold))
```
