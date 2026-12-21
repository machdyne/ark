# Numbers up to a million

```lesson
(objective "Read and write numbers up to 1,000,000, naming the hundred thousands place and the value of each digit.")
(standards "4.NBT.A.2")
(minutes 20)
```

You can read and write numbers with 6 digits, and even 1,000,000.

Left of the ten thousands comes the hundred thousands place. A 1 there
is worth 100,000.

In 254,870, the 2 is in the hundred thousands place. Its value is
200,000. Move the slider to see each digit.

```figure
(define k (slider 'k 0 5 5 "Place" 1))
(define d (m4p1-digit 254870 k))
(m4p1-chart 40 254870 6 k)
(label 160 150 (string-append (fmt d 0) " is in the " (list-ref '("ones" "tens" "hundreds" "thousands" "ten thousands" "hundred thousands") k) " place") 'small)
(label 160 180 (string-append "Its value is " (m4p1-num (* d (expt 10 k))) ".") 'body 'bold)
```

```check
(number
  (ask "What is the value of the 3 in 362,015?")
  (answer 300000) (from "3 * 100000")
  (wrong-if 30000 "The 3 is 6 places from the right: the hundred thousands place. Its value is 300,000.")
  (wrong-if 3 "3 is the digit. In the hundred thousands place it stands for 300,000.")
  (hint "Count the places from the right. The 3 is 6th.")
  (hint "The 3 is in the hundred thousands place."))
```

---

## Reading 6 digits

The comma splits 254,870 into 2 groups of 3 digits. Read the first
group like a 3-digit number. Then say "thousand". Then read the second
group.

"two hundred fifty-four thousand, eight hundred seventy"

```check
(choice
  (ask "How do you read 708,240?")
  (right "seven hundred eight thousand, two hundred forty")
  (wrong "seventy thousand, eight hundred twenty-four"
    "The first group has 3 digits: 708. So it is seven hundred eight thousand.")
  (wrong "seven hundred eighty thousand, two hundred forty"
    "The tens digit of 708 is 0, so it is seven hundred eight, not eighty.")
  (wrong "seven hundred eight, two hundred forty"
    "You need the word \"thousand\" where the comma is. 708 is the number of thousands.")
  (hint "Read 708 first, then say \"thousand\".")
  (hint "Then read 240."))
```

---

## Writing from words

To write a number you hear, write the thousands group, a comma, then
the last 3 digits. Every group after the comma has 3 digits. Use zeros
for places with nothing.

"four hundred six thousand, fifty-two" is 406,052.

```check
(number
  (ask "Write in digits: one hundred thirty thousand, nine.")
  (answer 130009)
  (wrong-if 1309 "The last group must have 3 digits. Nine is 009 after the comma: 130,009.")
  (wrong-if 130900 "Nine is 9 ones, not 9 hundreds. After the comma write 009.")
  (wrong-if 13009 "One hundred thirty thousand is 130 thousands: 130 before the comma.")
  (hint "Before the comma: 130. After the comma: 3 digits for nine.")
  (hint "Nine as 3 digits is 009."))
```

---

## One million

Count one more than 999,999. Every place is full, so every place
regroups. You get 1,000,000: **one million**.

999,999 + 1 = 1,000,000

It has 7 digits and 2 commas. One million is 1,000 thousands.

```figure
(define m (toggle 'm "Add 1"))
(label 160 60 "999,999" 'big 'bold)
(if m (begin (label 160 95 "+ 1" 'big) (line 100 108 220 108 'ink 2)
  (label 160 140 "1,000,000" 'big 'bold)))
(label 160 185 (if m "one million" "nine hundred ninety-nine thousand,") 'small)
(label 160 203 (if m "" "nine hundred ninety-nine") 'small)
```

```check
(number
  (ask "How many thousands make one million?")
  (answer 1000) (from "1000000 / 1000") (true "1000 * 1000 = 1000000")
  (wrong-if 100 "100 thousands is 100,000, one hundred thousand. You need 10 of those for a million.")
  (wrong-if 10 "10 thousands is only 10,000. One million is 1,000,000: 1,000 groups of 1,000.")
  (hint "1,000,000 has 1,000 before the last comma."))
```

---

## Worked example

```example
(example
  (problem "Write five hundred thousand, three hundred in digits.")
  (step "The thousands group is 500.")
  (step "The last group is three hundred: 300.")
  (step "Put a comma between them.")
  (answer "500,300"))
```

```example
(example
  (problem "Name the place and the value of the 9 in 491,250.")
  (step "Count from the right: 0 ones, 5 tens, 2 hundreds, 1 thousand.")
  (step "The 9 is next: the ten thousands place.")
  (step (number (ask "What is the value of the 9?") (answer 90000) (from "9 * 10000")
    (wrong-if 900000 "The 4 is in the hundred thousands place. The 9 is in the ten thousands place.")))
  (answer "The 9 is in the ten thousands place. Its value is 90,000."))
```

---

## Practice

```check
(number
  (ask "What is the value of the 6 in 615,072?")
  (answer 600000) (from "6 * 100000")
  (wrong-if 60000 "615,072 has 6 digits. The 6 is the 6th from the right: hundred thousands.")
  (hint "The 6 is the first of 6 digits."))
```

```check
(number
  (ask "Write in digits: eight hundred two thousand, forty.")
  (answer 802040)
  (wrong-if 80240 "Eight hundred two thousand is 802 thousands. Then 040 for forty: 802,040.")
  (wrong-if 802400 "Forty is 4 tens: 040 after the comma, not 400.")
  (hint "Before the comma: 802. After it: forty as 3 digits."))
```

---

```check
(choice
  (ask "How do you read 1,000,000?")
  (right "one million")
  (wrong "one hundred thousand"
    "One hundred thousand is 100,000, with 6 digits. 1,000,000 has 7 digits.")
  (wrong "ten thousand thousand"
    "1,000,000 is 1,000 thousands. Its name is one million.")
  (hint "Count the digits: 7."))
```

```check
(number
  (ask "Which digit is in the hundred thousands place of 437,816?")
  (answer 4)
  (wrong-if 3 "3 is in the ten thousands place. The hundred thousands place is one more to the left.")
  (wrong-if 6 "6 is in the ones place. Count 6 places from the right.")
  (hint "Count 6 places from the right."))
```

So: read the thousands group, say "thousand", then read the last 3 digits.

# Lecture

## A city

Say a city has 254,870 people in it. That number has 6 digits.

It is bigger than the numbers you read last time. How do you read it?

By the end, you will read and write numbers like this. You will even meet one million.

```figure
(still (text 160 90 "254,870" 40 'centre))
(if (>= (said) 1) (text 160 140 "How do you read it?" 'centre 'body))
(if (>= (said) 2) (text 160 180 "up to 1,000,000" 'centre 'body 'bold))
```

---

## A new place

You know the places up to the ten thousands. Now count in ten thousands.

Ten of them make 100,000, one hundred thousand. That needs a new place.

It is the hundred thousands place. It sits just left of the ten thousands. A 1 there is worth 100,000.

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
(define n (min 10 (floor (* 1.5 (seconds)))))
(pv 30 (if (>= (said) 1) 100000 10000) (if (>= (said) 2) 5 4))
(for-range 0 n (lambda (i) (rect (+ 32 (* 26 i)) 125 22 22 'grey)))
(text 160 168 "each block is 10,000" 'centre 'small)
(if (>= (said) 1) (text 160 200 "10 ten thousands = 100,000" 'centre 'body 'bold))
```

---

## Six places

Here is 254,870 in the chart. It has 6 digits, so it fills all 6 places.

Read the places from the right. Ones, tens, hundreds, thousands, ten thousands, hundred thousands.

The 2 is at the front. It is in the hundred thousands place. Its value is 200,000.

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
(define names '("ones" "tens" "hundreds" "thousands" "ten thousands" "hundred thousands"))
(define hi (if (>= (said) 2) 5 (if (= (said) 1) (modulo (floor (seconds)) 6) -1)))
(pv 30 254870 hi)
(if (>= hi 0) (text 160 140 (list-ref names hi) 'centre 'body 'bold))
(if (>= (said) 2) (text 160 185 "2 hundred thousands = 200,000" 'centre 'body 'bold))
```

---

## Every digit

A digit's value is the digit times its place. That works in every place.

The 5 is 5 ten thousands, or 50,000. The 4 is 4 thousands, or 4,000.

The 8 is 8 hundreds, or 800. The 7 is 7 tens, or 70. The zero holds the ones place.

Add all the values, and you get the number back.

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
(still (pv 20 254870 -1))
(if (>= (said) 1)
  (begin
    (text 160 118 "5 ten thousands = 50,000" 'centre 'small)
    (text 160 134 "4 thousands = 4,000" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 150 "8 hundreds = 800" 'centre 'small)
    (text 160 166 "7 tens = 70" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (text 160 190 "200,000 + 50,000 + 4,000 + 800 + 70" 'centre 'small)
    (text 160 212 "= 254,870" 'centre 'body 'bold)))
```

---

## Reading in two groups

The comma splits 254,870 into two groups of 3 digits.

Read the first group like a 3-digit number: two hundred fifty-four. Then say "thousand".

Then read the second group: eight hundred seventy.

All together, it is two hundred fifty-four thousand, eight hundred seventy.

```figure
(still
  (text 100 80 "254" 40 'centre)
  (text 148 80 "," 40 'centre)
  (text 205 80 "870" 40 'centre))
(if (>= (said) 1)
  (begin
    (text 110 120 "two hundred fifty-four" 'centre 'small)
    (text 148 142 "thousand" 'centre 'small 'bold)))
(if (>= (said) 2) (text 205 164 "eight hundred seventy" 'centre 'small))
(if (>= (said) 3)
  (begin
    (text 160 194 "two hundred fifty-four thousand," 'centre 'small 'bold)
    (text 160 212 "eight hundred seventy" 'centre 'small 'bold)))
```

---

## Writing from words

Now go the other way. You hear: four hundred six thousand, fifty-two.

The part before "thousand" is four hundred six. Write 406, then a comma.

After the comma there are always 3 digits. Fifty-two has only 2, so a zero goes first: 052.

The number is 406,052.

```figure
(still (text 160 40 "four hundred six thousand, fifty-two" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 100 110 "406" 40 'centre)
    (text 148 110 "," 40 'centre)))
(if (>= (said) 2)
  (begin
    (text 205 110 "052" 40 'centre)
    (text 205 145 "3 digits" 'centre 'small)))
(if (>= (said) 3) (text 160 200 "406,052" 'centre 'big 'bold))
```

---

## A common mistake

Here is a slip people make. You hear: one hundred thirty thousand, nine.

Some people write 1,309. But the group after the comma needs 3 digits.

Nine is 9 ones. As 3 digits, it is 009.

So the number is 130,009. The number 1,309 is only one thousand, three hundred nine. That is far too small.

```figure
(still (text 160 40 "one hundred thirty thousand, nine" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 90 "1,309" 'centre 'big)
    (line 125 84 195 84 'ink 2)
    (text 160 112 "not this" 'centre 'small)))
(if (>= (said) 2) (text 160 145 "nine = 009" 'centre 'body))
(if (>= (said) 3)
  (begin
    (text 160 180 "130,009" 'centre 'big 'bold)
    (text 160 208 "1,309 is far too small" 'centre 'small)))
```

---

## One million

What is the greatest number with 6 digits? It is 999,999. Every place holds a 9.

Now add 1. Ten ones make a ten. Then ten tens make a hundred, and on it goes.

Every place regroups, all the way along. You get 1,000,000: one million.

It has 7 digits and 2 commas. One million is 1,000 thousands.

```figure
(still (text 160 55 "999,999" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 112 88 "+" 'centre 'big)
    (text 195 88 "1" 'right 'big)
    (line 100 100 210 100 'ink 2)))
(if (>= (said) 2)
  (begin
    (text 160 135 "1,000,000" 'centre 'big 'bold)
    (text 160 165 "one million" 'centre 'body)))
(if (>= (said) 3) (text 160 205 "1,000 thousands = 1,000,000" 'centre 'small 'bold))
```

---

## An example, slowly

Let's find the place and the value of the 9 in 491,250.

Count from the right. There are 0 ones, 5 tens, 2 hundreds and 1 thousand.

The 9 comes next. It is in the ten thousands place, not the hundred thousands.

So its value is 9 ten thousands. That is 90,000.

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
(define hi (if (>= (said) 2) 4 (if (= (said) 1) (modulo (floor (seconds)) 4) -1)))
(pv 20 491250 hi)
(if (>= (said) 1)
  (begin
    (text 160 125 "0 ones, 5 tens," 'centre 'small)
    (text 160 143 "2 hundreds, 1 thousand" 'centre 'small)))
(if (>= (said) 2) (text 160 175 "9 is in the ten thousands place" 'centre 'small))
(if (>= (said) 3) (text 160 208 "9 ten thousands = 90,000" 'centre 'body 'bold))
```

---

## In short

Six digits fill the chart, up to the hundred thousands place. A digit's value is the digit times its place.

To read, read the group before the comma, say "thousand", then read the rest. To write, put 3 digits after every comma.

One more than 999,999 is one million. Next, you will practice.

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
(still
  (pv 20 406052 -1)
  (text 160 125 "value = digit x place" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 155 "read: group, \"thousand\", group" 'centre 'small)
    (text 160 175 "3 digits after every comma" 'centre 'small)))
(if (>= (said) 2) (text 160 205 "999,999 + 1 = 1,000,000" 'centre 'body 'bold))
```
