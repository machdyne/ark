# How many parts fit?

```lesson
(objective "Divide a whole number by a unit fraction by counting how many unit fractions fit, such as 4 ÷ (1/5) = 20, on a number line.")
(standards "5.NF.B.7b")
(minutes 25)
```

$4 ÷ (1/5)$ asks: how many fifths fit in 4?

Each whole holds 5 fifths. 4 wholes hold $4 * 5 = 20$ fifths.

$$ 4 ÷ (1/5) = 20 $$

```figure
(define w (slider 'w 1 4 4 "Wholes" 1))
(m5p3-line 30 290 150 4 5 'whole)
(m5p3-hops (* w 5) 5 'cool)
(text 160 80 (string-append (fmt w 0) " wholes hold " (fmt (* 5 w) 0) " fifths") 'centre 'body 'bold)
```

```check
(number
  (ask "Move the slider to 2. How many fifths fit in 2? That is" (math "2 ÷ (1/5)") ".")
  (answer 10) (from "2 ÷ (1/5)")
  (wrong-if 0.4 "That is 2 x (1/5), a part of 2. The question asks how many fifths fit in 2: 5 in each whole.")
  (wrong-if 7 "That adds 2 and 5. Each of the 2 wholes holds 5 fifths: 2 x 5.")
  (hint "Each whole holds 5 fifths."))
```

---

## How many groups

Dividing can mean "how many groups of this size?" $12 ÷ 3$: how many
3s fit in 12? 4.

$3 ÷ (1/2)$: how many halves fit in 3? Each whole holds 2 halves, so 6.

```figure
(m5p3-line 30 290 150 3 2 'whole)
(for-range 0 6 (lambda (i) (nl-jump (/ i 2) (/ (+ i 1) 2) 'cool "1/2")))
(caption "6 jumps of 1/2 from 0 to 3")
```

```check
(number
  (ask "How many halves fit in 5? That is" (math "5 ÷ (1/2)") ".")
  (answer 10) (from "5 ÷ (1/2)")
  (wrong-if 2.5 "2 1/2 is half of 5. The question asks how many halves fit in 5: 2 in each whole.")
  (hint "2 halves in each whole."))
```

---

## A bigger answer

$4 ÷ (1/5) = 20$: the quotient is bigger than 4. That is right. The
fifths are small, so many of them fit.

Dividing does not always give a smaller number.

```check
(choice
  (ask "Without working it out: is" (math "6 ÷ (1/3)") "more or less than 6?")
  (right "More: many thirds fit in 6" (true "6 ÷ (1/3) > 6"))
  (wrong "Less: dividing always makes smaller"
    "Not when you divide by a fraction less than 1. 3 thirds fit in each whole, so 18 thirds fit in 6.")
  (wrong "Equal to 6"
    "Only dividing by 1 keeps 6 the same. 1/3 is smaller than 1.")
  (hint "How many thirds fit in 1 whole?"))
```

---

## Worked example

```example
(example
  (problem "Find 3 ÷ (1/4).")
  (step "How many fourths fit in 3?")
  (step "Each whole holds 4 fourths.")
  (step "3 wholes hold 3 x 4 = 12 fourths.")
  (answer "3 ÷ (1/4) = 12."))
```

```example
(example
  (problem "Find 2 ÷ (1/6).")
  (step "Each whole holds 6 sixths.")
  (step (number (ask "How many sixths fit in 2?") (answer 12) (from "2 ÷ (1/6)")
    (wrong-if 8 "That adds 2 and 6. Each of the 2 wholes holds 6: 2 x 6.")))
  (answer "2 ÷ (1/6) = 12."))
```

---

## Practice

```check
(number
  (ask "Find" (math "5 ÷ (1/3)") ".")
  (answer 15) (from "5 ÷ (1/3)")
  (wrong-if 1.6666666667 "That is 5 ÷ 3, how big each of 3 parts is. Count thirds in 5: 3 in each whole.")
  (hint "3 thirds in each whole."))
```

```check
(number
  (ask "Find" (math "7 ÷ (1/2)") ".")
  (answer 14) (from "7 ÷ (1/2)")
  (wrong-if 3.5 "3 1/2 is half of 7. Count halves in 7: 2 in each whole.")
  (hint "2 halves in each whole."))
```

---

```check
(number
  (ask "Find" (math "1 ÷ (1/8)") ".")
  (answer 8) (from "1 ÷ (1/8)")
  (wrong-if 0.125 "That is 1/8 itself. How many eighths fit in 1 whole?")
  (hint "8 eighths make 1."))
```

```check
(number
  (ask "Find" (math "6 ÷ (1/4)") ".")
  (answer 24) (from "6 ÷ (1/4)")
  (wrong-if 1.5 "That is 6 x (1/4). Count fourths in 6: 4 in each whole.")
  (wrong-if 10 "That adds 6 and 4. 6 wholes of 4 fourths: 6 x 4.")
  (hint "4 fourths in each whole."))
```

To divide a whole number by a unit fraction, count how many of the
unit fractions fit: $n ÷ (1/b) = n * b$.

# Lecture

## The numbers swap places

Last time, you checked quotients like one third divided by four. There,
a fraction was shared by a whole number.

Now the numbers swap places: four divided by one fifth.

You cannot share among one fifth of a person! So this division asks a
different question.

```figure
(still (math 160 60 "(1/3) ÷ 4 = 1/12" 22))
(if (>= (said) 1) (math 160 125 "4 ÷ (1/5)" 28))
(if (>= (said) 2) (text 160 195 "share among 1/5 of a person?" 'centre 'body 'bold))
```

---

## How many fit?

Division has a second meaning. It can ask: how many groups of this size
fit?

Twelve divided by three asks: how many threes fit in twelve? Four of
them.

So four divided by one fifth asks: how many fifths fit in four?

```figure
(still
  (for-range 0 12 (lambda (i) (circle (+ 34 (* 21 i) (* 6 (floor (/ i 3)))) 90 7 'warm))))
(define (cx i) (+ 34 (* 21 i) (* 6 (floor (/ i 3)))))
(if (>= (said) 1)
  (begin
    (for-range 0 4 (lambda (g) (frame (- (cx (* 3 g)) 10) 78 62 24 'ink 1.5)))
    (text 160 140 "4 threes fit in 12" 'centre 'body)))
(if (>= (said) 2) (text 160 195 "how many fifths fit in 4?" 'centre 'body 'bold))
```

---

## Fifths in one whole

Start with just one whole. Hop along it, one fifth at a time.

Five hops fill the whole. So five fifths fit in one, and one divided by
one fifth is five.

```figure
(still (m5p3-line 30 290 140 1 5 'whole))
(define n (if (>= (said) 1) 5 (+ 1 (modulo (floor (seconds)) 5))))
(for-range 0 n
  (lambda (i)
    (arc (+ 56 (* 52 i)) 140 26 0 180 'warm 1.5)
    (text (+ 56 (* 52 i)) 130 (fmt (+ i 1) 0) 'centre 'small)))
(if (>= (said) 1)
  (math 160 70 "1 ÷ (1/5) = 5" 22)
  (text 160 60 "fifths in 1 whole" 'centre 'body))
```

---

## Four wholes

Now take four wholes. Each whole holds five fifths.

Count the hops: five, ten, fifteen, twenty. Four wholes hold four times
five fifths.

So four divided by one fifth is twenty.

```figure
(still (m5p3-line 30 290 150 4 5 'whole))
(define n (cond ((= (said) 0) 5) ((= (said) 1) (clamp (+ 5 (floor (* 3 (seconds)))) 5 20)) (else 20)))
(for-range 0 n
  (lambda (i) (arc (+ 36.5 (* 13 i)) 150 6.5 0 180 'warm 1.5)))
(text 160 80 (string-append (fmt n 0) " fifths") 'centre 'body 'bold)
(if (>= (said) 1) (text 160 105 "4 x 5 = 20" 'centre 'body))
(if (>= (said) 2) (math 160 210 "4 ÷ (1/5) = 20" 20))
```

---

## Halves

Try three divided by one half. How many halves fit in three?

Each whole holds two halves. Three wholes hold three times two: six
halves.

So three divided by one half is six.

```figure
(still (m5p3-line 30 290 150 3 2 'whole))
(define n (if (>= (said) 1) 6 2))
(for-range 0 n
  (lambda (i) (arc (+ 30 (* (/ 260 6) (+ i 0.5))) 150 (/ 130 6) 0 180 'warm 1.5)))
(text 160 60 (if (>= (said) 1) "6 halves in 3" "2 halves in 1 whole") 'centre 'body 'bold)
(if (>= (said) 2) (math 160 210 "3 ÷ (1/2) = 6" 20))
```

---

## The pattern

Do you see the pattern? Count the parts in one whole. Then multiply by
the number of wholes.

Four divided by one fifth is four times five. Three divided by one half
is three times two.

Two divided by one tenth is two times ten: twenty tenths.

```figure
(still (text 160 50 "wholes x parts in each whole" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (math 160 100 "4 ÷ (1/5) = 4 * 5 = 20" 20)
    (math 160 150 "3 ÷ (1/2) = 3 * 2 = 6" 20)))
(if (>= (said) 2) (math 160 200 "2 ÷ (1/10) = 2 * 10 = 20" 20))
```

---

## A bigger answer

Look at the answer. Four divided by one fifth is twenty. That is bigger
than four!

Dividing does not always give a smaller number. Fifths are small
pieces, so many of them fit.

The smaller the piece, the more of them fit. Four holds eight halves,
twenty fifths and forty tenths.

```figure
(if (>= (said) 2)
  (begin
    (math 160 52 "4 ÷ (1/2) = 8" 16)
    (m5p3-thin 40 60 240 18 8 0 'cool)
    (math 160 162 "4 ÷ (1/10) = 40" 16)
    (m5p3-thin 40 170 240 18 40 0 'cool)))
(math 160 107 "4 ÷ (1/5) = 20" 16)
(m5p3-thin 40 115 240 18 20 0 'cool)
(if (= (said) 1) (text 160 212 "small pieces: many fit" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 212 "smaller pieces: more fit" 'centre 'body 'bold))
```

---

## Two slips

A common slip is to multiply four by one fifth instead. That gives four
fifths.

But four fifths is a part of four. The question asks how many fifths fit
in four. That is a count, and it is twenty.

Another slip is to add: four and five make nine. Each whole holds five
fifths, so multiply.

```figure
(still
  (math 160 45 "4 ÷ (1/5)" 22)
  (math 90 115 "4/5" 26))
(if (>= (said) 1)
  (begin
    (line 65 85 115 128 'bad 2)
    (line 65 128 115 85 'bad 2)
    (text 90 155 "a part of 4" 'centre 'small)
    (math 230 115 "20" 26)
    (text 230 155 "how many fit" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 200 "not 4 + 5 = 9, but 4 x 5 = 20" 'centre 'body))
```

---

## One example, slowly

Mira has two liters of lemonade. Each glass holds one fourth of a
liter. How many glasses can she fill?

This asks: how many fourths fit in two? So it is two divided by one
fourth.

Each liter fills four glasses.

Two liters fill two times four glasses. That is eight glasses.

Does it make sense? Each glass holds less than a liter. So there are
more glasses than liters.

```figure
(still
  (text 40 52 "liter 1" 'left 'small)
  (text 40 107 "liter 2" 'left 'small))
(m5p3-thin 40 58 240 30 4 (if (>= (said) 2) 4 0) 'cool)
(m5p3-thin 40 113 240 30 4 (if (>= (said) 3) 4 0) 'cool)
(if (>= (said) 2)
  (for-range 0 4 (lambda (i) (text (+ 70 (* 60 i)) 78 (fmt (+ i 1) 0) 'centre 'body 'bold))))
(if (>= (said) 3)
  (for-range 0 4 (lambda (i) (text (+ 70 (* 60 i)) 133 (fmt (+ i 5) 0) 'centre 'body 'bold))))
(if (>= (said) 1) (math 160 180 (if (>= (said) 3) "2 ÷ (1/4) = 8" "2 ÷ (1/4)") 20))
(if (>= (said) 4) (text 160 212 "more glasses than liters" 'centre 'body 'bold))
```

---

## In short

To divide a whole number by a unit fraction, count how many of the
parts fit.

Each whole holds as many parts as the denominator says. Multiply that
by the number of wholes.

The answer is bigger than the number you started with. Next, you will
try some yourself.

```figure
(still (math 160 60 "4 ÷ (1/5)" 24))
(if (>= (said) 1) (math 160 125 "4 ÷ (1/5) = 4 * 5 = 20" 22))
(if (>= (said) 2) (text 160 195 "20 is more than 4" 'centre 'body 'bold))
```
