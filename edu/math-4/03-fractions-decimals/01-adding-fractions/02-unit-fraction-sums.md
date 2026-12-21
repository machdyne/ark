# Sums of unit fractions

```lesson
(objective "Write a fraction as a sum of unit fractions, such as 3/8 = 1/8 + 1/8 + 1/8.")
(standards "4.NF.B.3b")
(minutes 20)
```

You can write any fraction as a sum of unit fractions.

A unit fraction has the numerator 1, like $1/8$. The fraction $3/8$ is
3 parts, and each part is $1/8$. So:

$$ 3/8 = 1/8 + 1/8 + 1/8 $$

```figure
(frac-bar 0 8 3 'warm "3/8")
(frac-bar-at 80 110 72 30 3 3 'warm)
(math 40 131 "=" 22)
(for-range 0 3 (lambda (i) (math (+ 92 (* i 24)) 172 "1/8" 13)))
(caption "3 parts of 1/8 each")
```

```check
(number
  (ask "How many times do you add" (math "1/8") "to make" (math "5/8") "?")
  (answer 5) (true "1/8 + 1/8 + 1/8 + 1/8 + 1/8 = 5/8")
  (wrong-if 8 "8 eighths make 1 whole. 5/8 has only 5 parts of 1/8.")
  (hint "The numerator says how many eighths."))
```

---

## The numerator counts the parts

In $4/5$, the denominator 5 says each part is $1/5$. The numerator 4
says how many parts there are. So $4/5$ is $1/5$ added 4 times.

$$ 4/5 = 1/5 + 1/5 + 1/5 + 1/5 $$

```figure
(define n (slider 'n 1 6 4 "Parts" 1))
(frac-bar-at 40 60 240 40 6 n 'warm)
(define (sum k) (if (= k 1) "1/6" (string-append "1/6 + " (sum (- k 1)))))
(math 160 160 (string-append (m4p3-s n 6) " = " (sum n)) (if (> n 4) 14 18))
(caption "Each shaded part is 1/6.")
```

```check
(choice
  (ask "Which sum equals" (math "4/6") "?")
  (right "1/6 + 1/6 + 1/6 + 1/6" (true "1/6 + 1/6 + 1/6 + 1/6 = 4/6"))
  (wrong "1/4 + 1/4 + 1/4 + 1/4 + 1/4 + 1/4" (false "1/4 + 1/4 + 1/4 + 1/4 + 1/4 + 1/4 = 4/6")
    "You swapped the numbers. The parts are sixths, so add 1/6. Add it 4 times.")
  (wrong "1/6 + 1/6 + 1/6 + 1/6 + 1/6 + 1/6" (false "1/6 + 1/6 + 1/6 + 1/6 + 1/6 + 1/6 = 4/6")
    "6 sixths is the whole bar. 4/6 is only 4 of those parts.")
  (hint "Each part is 1/6. How many parts?"))
```

---

## From a sum to a fraction

You can also go the other way. Count the unit fractions:

$$ 1/10 + 1/10 + 1/10 = 3/10 $$

```check
(fraction
  (ask "Write as one fraction:" (math "1/12 + 1/12 + 1/12 + 1/12 + 1/12"))
  (answer 5 12) (equivalent) (true "1/12 + 1/12 + 1/12 + 1/12 + 1/12 = 5/12")
  (wrong-if (5 60) "You added the 12s too. Each part is 1/12, and there are 5 of them: 5/12.")
  (wrong-if (1 12) "There are 5 twelfths, not 1. Count every 1/12.")
  (hint "Count how many times 1/12 is written."))
```

---

## Worked example

```example
(example
  (problem "Write 3/4 as a sum of unit fractions.")
  (step "The denominator is 4, so each part is 1/4.")
  (step "The numerator is 3, so there are 3 parts.")
  (answer "3/4 = 1/4 + 1/4 + 1/4."))
```

```example
(example
  (problem "Write 2/3 as a sum of unit fractions.")
  (step "Each part is 1/3.")
  (step (number (ask "How many times do you write 1/3?")
    (answer 2)
    (wrong-if 3 "3 thirds is the whole. 2/3 has 2 parts.")))
  (answer "2/3 = 1/3 + 1/3."))
```

---

## Practice

```check
(number
  (ask "7/10 = 1/10 + 1/10 + ... How many times is" (math "1/10") "added?")
  (answer 7) (true "7 * 1/10 = 7/10")
  (wrong-if 10 "10 tenths would be the whole. 7/10 is 7 tenths.")
  (hint "Look at the numerator."))
```

```check
(fraction
  (ask "Write as one fraction:" (math "1/2 + 1/2"))
  (answer 2 2) (equivalent) (true "1/2 + 1/2 = 2/2")
  (wrong-if (2 4) "The parts are halves. 2 halves are 2/2, which is 1 whole.")
  (hint "Count the halves."))
```

---

```check
(choice
  (ask "Which fraction is" (math "1/5 + 1/5 + 1/5") "?")
  (right "3/5" (true "1/5 + 1/5 + 1/5 = 3/5"))
  (wrong "3/15" (false "1/5 + 1/5 + 1/5 = 3/15")
    "You added the denominators: 5 + 5 + 5. The parts are fifths, so keep the 5.")
  (wrong "1/15" (false "1/5 + 1/5 + 1/5 = 1/15")
    "Adding makes more, not less. 3 fifths is more than 1 fifth.")
  (hint "Count the fifths."))
```

```check
(number
  (ask "How many unit fractions are in the sum for" (math "6/8") "?")
  (answer 6) (true "6 * 1/8 = 6/8")
  (wrong-if 8 "8 eighths make the whole. 6/8 has 6 parts.")
  (wrong-if 3 "6/8 = 3/4, and 3/4 has 3 parts of 1/4. But in eighths, there are 6 parts of 1/8.")
  (hint "Each part is 1/8. How many parts?"))
```

So: a fraction is its unit fraction added as many times as the
numerator says.

# Lecture

## Taking a fraction apart

Last time, you joined parts of one whole. Today you take a fraction apart.

Look at 3 eighths. It is 3 parts, and each part is 1 eighth.

So 3 eighths is 1 eighth, plus 1 eighth, plus 1 eighth.

```figure
(still
  (text 160 35 "3 eighths" 'centre 'body 'bold)
  (frac-bar-at 52 50 216 40 8 3 'warm))
(if (>= (said) 1)
  (for-range 0 3 (lambda (i) (math (+ 65.5 (* 27 i)) 125 "1/8" 13))))
(if (>= (said) 2) (math 160 200 "3/8 = 1/8 + 1/8 + 1/8" 18))
```

---

## One single part

A fraction with 1 on top is a unit fraction. So 1 eighth is a unit fraction.

It is one single part of the whole. Every fraction in eighths is built from it.

2 eighths is 2 of them. 5 eighths is 5 of them. And 8 eighths is 8 of them: the whole.

```figure
(define k (if (>= (said) 2) (+ 1 (modulo (floor (seconds)) 8)) 1))
(frac-bar-at 52 50 216 40 8 k 'warm)
(if (<= (said) 1) (math 65.5 125 "1/8" 18))
(if (= (said) 0) (text 160 175 "1 on top: a unit fraction" 'centre 'body))
(if (= (said) 1) (text 160 175 "one single part" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 140 (string-append (fmt k 0) (if (= k 1) " eighth" " eighths")) 'centre 'big 'bold)
    (if (= k 8) (text 160 180 "the whole" 'centre 'body))))
```

---

## The numerator counts

Look at 4 fifths. The denominator, 5, says what the parts are: fifths.

The numerator, 4, says how many parts there are.

So 4 fifths is 1 fifth, added 4 times.

```figure
(still (math 160 58 "4/5" 22))
(frac-bar-at 40 68 240 40 5 (if (>= (said) 1) 4 0) 'warm)
(if (= (said) 0) (text 160 135 "fifths: 5 equal parts" 'centre 'body))
(if (>= (said) 1)
  (for-range 0 4 (lambda (i) (text (+ 64 (* 48 i)) 125 (fmt (+ i 1) 0) 'centre 'body 'bold))))
(if (>= (said) 2) (math 160 200 "4/5 = 1/5 + 1/5 + 1/5 + 1/5" 16))
```

---

## From a sum to a fraction

You can go the other way too. Look at 1 tenth plus 1 tenth plus 1 tenth.

Put the pieces together and count the tenths. There are 3. So the sum is 3 tenths.

The parts are still tenths. Only the count changes.

```figure
(define u (cond ((>= (said) 2) 1) ((= (said) 1) (clamp (/ (seconds) 1.5) 0 1)) (else 0)))
(if (>= (said) 1) (frac-bar-at 40 120 240 36 10 0 'warm))
(for-range 0 3
  (lambda (i)
    (let ((x (lerp (+ 70 (* 70 i)) (+ 40 (* 24 i)) u)) (y (lerp 40 120 u)))
      (rect x y 24 36 'warm)
      (frame x y 24 36 'ink 1.5))))
(if (= (said) 0)
  (begin
    (for-range 0 3 (lambda (i) (math (+ 82 (* 70 i)) 100 "1/10" 13)))
    (text 117 64 "+" 'centre 'big)
    (text 187 64 "+" 'centre 'big)))
(if (>= (said) 1) (math 160 200 "1/10 + 1/10 + 1/10 = 3/10" 16))
(if (>= (said) 2) (text 160 105 "still tenths" 'centre 'body 'bold))
```

---

## A common mistake

Here is a slip people make. They add the bottom numbers too.

For 1 sixth plus 1 sixth, they write 2 twelfths. But that adds the 6s together.

Look at the bar. 2 sixths is 2 parts of a bar cut into 6. The bar was never cut into 12.

And 2 twelfths is smaller than 2 sixths. Adding cannot give less! The answer is 2 sixths.

```figure
(still
  (frac-bar-at 80 40 200 34 6 2 'warm)
  (math 45 63 "2/6" 18))
(if (>= (said) 1) (text 160 182 "1/6 + 1/6 = 2/12?" 'centre 'body))
(if (>= (said) 2)
  (begin
    (line 80 177 240 177 'ink 2)
    (text 180 92 "the whole: still 6 parts" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (frac-bar-at 80 110 200 34 12 2 'cool)
    (math 45 133 "2/12" 18)
    (line 147 32 147 80 'ink 1.5)
    (line 147 104 147 152 'ink 1.5)
    (math 160 214 "1/6 + 1/6 = 2/6" 18)))
```

---

## An example, slowly

Let's write 3 fourths as a sum of unit fractions.

The denominator is 4. So each part is 1 fourth.

The numerator is 3. So there are 3 parts.

So 3 fourths is 1 fourth plus 1 fourth plus 1 fourth.

```figure
(define k (cond ((>= (said) 3) 3) ((= (said) 2) (min 3 (+ 1 (floor (seconds))))) (else 0)))
(still (text 160 38 "3 fourths" 'centre 'body 'bold))
(frac-bar-at 40 50 240 40 4 k 'warm)
(if (>= (said) 1) (for-range 0 4 (lambda (i) (math (+ 70 (* 60 i)) 125 "1/4" 16))))
(if (>= (said) 3) (math 160 200 "3/4 = 1/4 + 1/4 + 1/4" 18))
```

---

## Jumps on a line

On a number line, a unit fraction is one jump. From 0 to 1 in eighths, each jump is 1 eighth.

Make 5 jumps of 1 eighth, starting at 0. You land on 5 eighths.

So 5 eighths is 1 eighth, added 5 times. Each jump is one unit fraction.

```figure
(define n (cond ((>= (said) 2) 5) ((= (said) 1) (min 5 (+ 1 (floor (* 1.5 (seconds)))))) (else 1)))
(m4p3-line 30 290 110 1 8 'frac)
(m4p3-jumps 0 n 8 'warm)
(nl-mark (/ n 8) 'ink)
(if (= (said) 0) (text 160 200 "1 jump = 1/8" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 200 "5 jumps of 1/8 = 5/8" 'centre 'body 'bold))
```

---

## The whole, too

A whole can be written this way too. 1 whole is 4 fourths.

So 1 equals 1 fourth plus 1 fourth plus 1 fourth plus 1 fourth.

In the same way, 1 whole is 8 eighths: 1 eighth, added 8 times.

```figure
(still
  (frac-bar-at 40 30 240 36 4 4 'warm)
  (for-range 0 4 (lambda (i) (math (+ 70 (* 60 i)) 92 "1/4" 14))))
(if (>= (said) 1) (math 160 132 "1 = 1/4 + 1/4 + 1/4 + 1/4" 16))
(if (>= (said) 2)
  (begin
    (frac-bar-at 40 150 240 30 8 8 'cool)
    (text 160 208 "8 eighths = 1 whole" 'centre 'body 'bold)))
```

---

## A small scoop

Here is where this helps. A recipe needs 3 fourths of a cup of milk.

But you only have a scoop that holds 1 fourth of a cup.

No problem. Fill the scoop 3 times. 1 fourth plus 1 fourth plus 1 fourth is 3 fourths.

```figure
(define k (cond ((< (said) 2) 0) (else (min 3 (+ 1 (floor (/ (seconds) 1.2)))))))
(still
  (frame 110 40 80 140 'ink 2)
  (for-range 1 4 (lambda (j) (line 110 (- 180 (* 35 j)) 130 (- 180 (* 35 j)) 'ink 1)))
  (for-range 1 5 (lambda (j) (math 225 (- 186 (* 35 j)) (m4p3-s j 4) 14))))
(if (> k 0) (rect 112 (- 180 (* 35 k)) 76 (- (* 35 k) 2) 'cool))
(if (>= (said) 1) (text 60 110 "scoop: 1/4" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 208 (string-append (fmt k 0) (if (= k 1) " scoop" " scoops")) 'centre 'body 'bold))
```

---

## In short

A unit fraction has 1 on top. It is one part of the whole.

Any fraction is its unit fraction, added as many times as the numerator says.

The denominator stays the same. Next, you will practice.

```figure
(still
  (math 160 60 "3/8 = 1/8 + 1/8 + 1/8" 20)
  (frac-bar-at 52 85 216 30 8 3 'warm))
(if (>= (said) 1) (text 160 160 "numerator: how many times" 'centre 'body))
(if (>= (said) 2) (text 160 195 "denominator: stays the same" 'centre 'body 'bold))
```
