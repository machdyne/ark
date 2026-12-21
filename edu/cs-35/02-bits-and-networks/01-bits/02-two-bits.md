# Two bits, three bits

```lesson
(objective "List every pattern that 2 bits and 3 bits can make.")
(minutes 15)
```

Two bits together can make 4 different patterns.

One bit has 2 states: 0 or 1. Now take 2 bits side by side. The first
can be 0 or 1, and so can the second. Here are all the ways:

| first | second | pattern |
|---|---|---|
| 0 | 0 | 00 |
| 0 | 1 | 01 |
| 1 | 0 | 10 |
| 1 | 1 | 11 |

Choose a pattern to see it on the lamps.

```figure
(define p (choice 'p '("00" "01" "10" "11") "Pattern"))
(cs2-lamps 90 2 p 110)
(caption "2 bits: 4 patterns")
```

```sources
(source "Timeless Computing (Zeitlos docs, tc.md), Information: Bits")
```

```check
(number
  (ask "How many different patterns can 2 bits make?")
  (answer 4) (from "2 * 2")
  (wrong-if 2 "2 is the number of bits. Each bit can be 0 or 1, and that gives 00, 01, 10 and 11.")
  (wrong-if 3 "Did you miss one? Count 00, 01, 10 and 11.")
  (hint "Look at the table. Count its rows."))
```

---

## Order matters

The patterns 01 and 10 both have one 1 and one 0. But they are not the
same pattern. In 01 the first lamp is off. In 10 the first lamp is on.

```check
(choice
  (ask "Are the patterns 01 and 10 the same?")
  (right "No: the 1 is in a different place")
  (wrong "Yes: both have one 1 and one 0"
    "They have the same digits, but in a different order. Lamps off-on and on-off look different, so they are different patterns.")
  (hint "Picture the lamps. Which one is lit in 01? And in 10?"))
```

---

## Three bits

Add a third bit. Write the 4 patterns of 2 bits twice. Put a 0 in
front of the first 4, and a 1 in front of the next 4.

| 0 in front | 1 in front |
|---|---|
| 000 | 100 |
| 001 | 101 |
| 010 | 110 |
| 011 | 111 |

That makes 8 patterns, and none of them is left out.

```figure
(define n (slider 'n 1 8 6 "Pattern" 1))
(cs2-lamps 90 3 (- n 1) 90)
(caption (string-append "pattern " (fmt n 0) " of 8"))
```

```check
(number
  (ask "How many different patterns can 3 bits make?")
  (answer 8) (from "4 * 2")
  (wrong-if 6 "Did you add 2 for the new bit? The new bit can be 0 or 1 in front of every one of the 4 patterns: 4 and 4 more.")
  (wrong-if 3 "3 is the number of bits. Count the patterns in the table instead.")
  (hint "There are 4 patterns with a 0 in front, and 4 with a 1 in front."))
```

---

## Worked example

```example
(example
  (problem "Write the 4 patterns of 3 bits that start with 1.")
  (step "Take the 4 patterns of 2 bits: 00, 01, 10, 11.")
  (step "Put a 1 in front of each one.")
  (answer "100, 101, 110, 111."))
```

```example
(example
  (problem "Write the 4 patterns of 3 bits that start with 0.")
  (step "Take the 4 patterns of 2 bits: 00, 01, 10, 11.")
  (step (choice (ask "Which digit goes in front of each one?")
    (right "0")
    (wrong "1" "The question asks for the patterns that start with 0.")))
  (answer "000, 001, 010, 011."))
```

---

## Practice

```check
(text
  (ask "Here are 7 patterns of 3 bits: 000, 001, 010, 011, 100, 110, 111. One is missing. Which one?")
  (accept "101")
  (wrong-if "011" "011 is in the list already. Look at the patterns that start with 1.")
  (wrong-if "1000" "That has 4 bits. Every pattern here has 3.")
  (hint "Look at the patterns that start with 1: there should be 4 of them.")
  (hint "Those start 100 and end 111. What goes between 100 and 110?"))
```

---

```check
(choice
  (ask "Mia uses 2 lamps to send signals to her brother. How many different signals can she make?")
  (right "4" (true "2 * 2 = 4"))
  (wrong "2" (false "2 * 2 = 2")
    "Each lamp is on or off, and there are 2 lamps. Off-off, off-on, on-off and on-on are 4 signals.")
  (wrong "3" (false "2 * 2 = 3")
    "Off-off is a signal too: both lamps dark. Count it with the other 3.")
  (hint "Two lamps are 2 bits."))
```

```check
(choice
  (ask "Which is a pattern of 3 bits?")
  (right "110")
  (wrong "12"
    "A bit is only 0 or 1. There is no 2 in a pattern of bits.")
  (wrong "1101"
    "That has 4 digits, so it is 4 bits. A pattern of 3 bits has 3 digits.")
  (hint "Three digits, each 0 or 1."))
```

So: 2 bits make 4 patterns and 3 bits make 8, and each pattern is a
different row of 1s and 0s.

# Lecture

## More than one bit

One bit has two states, 0 or 1. So it can answer just one yes-or-no question.

You saw that a computer puts many bits side by side. So let's start with two bits.

How many different patterns can two bits make? Let's find out.

```figure
(define n (modulo (floor (/ (seconds) 1.2)) 4))
(if (= (said) 0) (cs2-lamps 80 1 (modulo n 2) 110))
(if (= (said) 1) (cs2-lamps 80 2 2 110))
(if (>= (said) 2)
  (begin
    (cs2-lamps 80 2 n 110)
    (text 160 190 "how many patterns?" 'centre 'body 'bold)))
```

---

## Every way

The first bit can be 0 or 1. The second bit can be 0 or 1 too.

Both off is 0 0. First off and second on is 0 1.

First on and second off is 1 0. And both on is 1 1.

That is all of them. Two bits make 4 patterns.

```figure
(define (row k y)
  (cs2-lamp 100 y 10 (= 1 (cs2-bit k 1)))
  (cs2-lamp 170 y 10 (= 1 (cs2-bit k 0)))
  (text 250 (+ y 9) (cs2-bin k 2) 'centre 'big 'bold))
(still
  (text 100 24 "first" 'centre 'small 'bold)
  (text 170 24 "second" 'centre 'small 'bold))
(if (= (said) 0) (text 160 120 "0 or 1, and 0 or 1" 'centre 'body))
(if (>= (said) 1) (begin (row 0 50) (row 1 90)))
(if (>= (said) 2) (begin (row 2 130) (row 3 170)))
(if (>= (said) 3) (text 160 212 "2 bits: 4 patterns" 'centre 'body 'bold))
```

---

## A way to be sure

How can you be sure you have them all? Here is a trick. First, set the first bit to 0.

Now the second bit can be 0 or 1. That gives 00 and 01.

Then set the first bit to 1. Again, the second bit can be 0 or 1. That gives 10 and 11.

Two choices, and then two more for each one. That makes 4.

```figure
(still (circle 40 120 4 'ink))
(line 44 118 110 70 'ink 1.5)
(text 125 77 "0" 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (line 136 66 212 45 'ink 1.5)
    (line 136 74 212 95 'ink 1.5)
    (text 235 52 "00" 'centre 'big 'bold)
    (text 235 102 "01" 'centre 'big 'bold)))
(if (>= (said) 2)
  (begin
    (line 44 122 110 170 'ink 1.5)
    (text 125 177 "1" 'centre 'big 'bold)
    (line 136 166 212 145 'ink 1.5)
    (line 136 174 212 195 'ink 1.5)
    (text 235 152 "10" 'centre 'big 'bold)
    (text 235 202 "11" 'centre 'big 'bold)))
(if (>= (said) 3) (text 290 127 "4" 'centre 'big 'bold))
```

---

## Order matters

Look at 01 and 10. Both have one 1 and one 0.

But they are not the same pattern. In 01, the first lamp is off. In 10, the first lamp is on.

The lamps look different, so the patterns are different. Where the 1 sits matters.

```figure
(still
  (cs2-lamp 60 90 13 #f)
  (cs2-lamp 120 90 13 #t)
  (text 90 145 "01" 'centre 'big 'bold)
  (cs2-lamp 200 90 13 #t)
  (cs2-lamp 260 90 13 #f)
  (text 230 145 "10" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 90 175 "first lamp off" 'centre 'small)
    (text 230 175 "first lamp on" 'centre 'small)))
(if (>= (said) 2) (text 160 210 "different patterns" 'centre 'body 'bold))
```

---

## Both off counts

A common mistake is to forget 00. Both lamps off does not look like much.

But it is a pattern too. Think of two lamps in a window, used as signals. Dark and dark can mean: nobody is home.

So two bits make 4 patterns, not 3.

```figure
(still (cs2-lamps 70 2 0 110))
(text 160 145 "00 is easy to forget" 'centre 'body)
(if (>= (said) 1) (text 160 175 "dark, dark: nobody home" 'centre 'body))
(if (>= (said) 2) (text 160 208 "4 patterns, not 3" 'centre 'body 'bold))
```

---

## Three bits

Now add a third bit. Here is a neat way to list all its patterns.

Write the 4 patterns of two bits. Put a 0 in front of each one: 000, 001, 010, 011.

Write them again, with a 1 in front: 100, 101, 110, 111.

That makes 8 patterns, and none is left out.

```figure
(still (text 160 30 "3 bits" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 90 60 "0 in front" 'centre 'small 'bold)
    (for-range 0 4 (lambda (k) (text 90 (+ 88 (* 28 k)) (cs2-bin k 3) 'centre 'big)))))
(if (>= (said) 2)
  (begin
    (text 230 60 "1 in front" 'centre 'small 'bold)
    (for-range 0 4 (lambda (k) (text 230 (+ 88 (* 28 k)) (cs2-bin (+ k 4) 3) 'centre 'big)))))
(if (>= (said) 3) (text 160 208 "4 + 4 = 8 patterns" 'centre 'body 'bold))
```

---

## Not 6

Some people think a third bit adds just 2 more patterns. That would make 6.

But the new bit goes in front of every one of the 4 patterns. And each time, it can be 0 or 1.

So you get 4, and then 4 more. That is 8.

```figure
(if (= (said) 0) (text 160 40 "4 + 2 = 6 ?" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 40 "0 or 1 in front of each one" 'centre 'small 'bold))
(for-range 0 4
  (lambda (k)
    (text (+ 70 (* 60 k)) 95 (cs2-bin k 2) 'centre 'big 'bold)))
(if (>= (said) 1)
  (for-range 0 4
    (lambda (k)
      (line (+ 70 (* 60 k)) 102 (- (+ 70 (* 60 k)) 15) 126 'ink 1)
      (line (+ 70 (* 60 k)) 102 (+ (+ 70 (* 60 k)) 15) 126 'ink 1)
      (text (- (+ 70 (* 60 k)) 15) 140 (cs2-bin k 3) 'centre 'small)
      (text (+ (+ 70 (* 60 k)) 15) 140 (cs2-bin (+ k 4) 3) 'centre 'small))))
(if (>= (said) 2) (text 160 190 "4 and 4 more: 8" 'centre 'big 'bold))
```

---

## An example, slowly

Let's write the 4 patterns of three bits that start with 1.

First, take the 4 patterns of two bits: 00, 01, 10, 11.

Then put a 1 in front of each one.

That gives 100, 101, 110 and 111. Each one has three digits, and each starts with 1.

```figure
(if (= (said) 0) (text 160 100 "3 bits, starting with 1" 'centre 'body 'bold))
(if (>= (said) 1)
  (for-range 0 4 (lambda (k) (text (+ 70 (* 60 k)) 90 (cs2-bin k 2) 'centre 'big 'bold))))
(if (>= (said) 2)
  (begin
    (text 160 40 "put a 1 in front" 'centre 'small 'bold)
    (for-range 0 4 (lambda (k) (arrow (+ 70 (* 60 k)) 100 (+ 70 (* 60 k)) 130 'ink 1.5)))))
(if (>= (said) 3)
  (for-range 0 4 (lambda (k) (text (+ 70 (* 60 k)) 160 (cs2-bin (+ k 4) 3) 'centre 'big 'bold))))
```

---

## In short

Two bits make 4 patterns: 00, 01, 10 and 11.

Three bits make 8. Write the 4 patterns twice: once with 0 in front, and once with 1 in front.

Order matters, and 00 counts too.

```figure
(still (text 160 50 "2 bits: 4 patterns" 'centre 'big 'bold))
(text 160 78 "00  01  10  11" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 160 124 "3 bits: 8 patterns" 'centre 'big 'bold)
    (text 160 152 "000 001 010 011" 'centre 'body)
    (text 160 172 "100 101 110 111" 'centre 'body)))
(if (>= (said) 2) (text 160 210 "order matters; 00 counts" 'centre 'body))
```
