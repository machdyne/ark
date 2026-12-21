# Mixed number to fraction

```lesson
(objective "Write a mixed number as a fraction greater than 1, such as 2 1/4 = 9/4.")
(standards "4.NF.B.3b")
(minutes 20)
```

You can write a mixed number as a fraction greater than 1.

Take $2 1/4$. Each whole is $4/4$. So:

$$ 2 1/4 = 4/4 + 4/4 + 1/4 = 9/4 $$

Count the fourths: 4 + 4 + 1 = 9. A fraction whose numerator is
greater than its denominator, like $9/4$, is greater than 1.

```figure
(m4p3-wholes 60 30 220 32 9 4 'warm)
(math 30 47 "4/4" 16)
(math 30 87 "4/4" 16)
(math 30 127 "1/4" 16)
(math 160 200 "2 1/4 = 9/4" 22)
(caption "9 fourths in all")
```

```check
(fraction
  (ask "Write" (math "1 1/3") "as a fraction in thirds.")
  (answer 4 3) (true "1 1/3 = 4/3")
  (wrong-if (2 3) "1 1/3 is more than 1, so it is more than 3/3. 3 + 1 = 4 thirds.")
  (wrong-if (1 3) "Do not forget the whole. 1 whole is 3/3.")
  (hint "1 = 3/3. Add 1/3 more."))
```

---

## A short way

Each whole has as many parts as the denominator. So multiply the
wholes by the denominator. Then add the numerator.

For $3 2/5$: $3 * 5 = 15$ fifths, and $15 + 2 = 17$. So
$3 2/5 = 17/5$.

Move the slider to see more.

```figure
(define w (slider 'w 1 3 2 "Wholes" 1))
(m4p3-wholes 60 20 220 30 (+ (* w 5) 2) 5 'warm)
(math 160 205 (string-append (fmt w 0) " 2/5 = " (m4p3-s (+ (* w 5) 2) 5)) 22)
```

```check
(fraction
  (ask "Write" (math "2 3/5") "as a fraction in fifths.")
  (answer 13 5) (true "2 3/5 = 13/5")
  (wrong-if (5 5) "You added 2 + 3. But each whole is 5 fifths: 2 × 5 + 3.")
  (wrong-if (6 5) "You multiplied 2 × 3. Multiply the wholes by the denominator: 2 × 5 = 10. Then add 3.")
  (hint "2 wholes = 10 fifths."))
```

---

## Worked example

```example
(example
  (problem "Write 3 1/2 as a fraction.")
  (step "Each whole is 2 halves: 3 × 2 = 6 halves.")
  (step "Add the 1 half: 6 + 1 = 7.")
  (answer "3 1/2 = 7/2."))
```

```example
(example
  (problem "Write 1 5/8 as a fraction.")
  (step "1 whole is 8 eighths.")
  (step (fraction (ask "8/8 + 5/8 = ?")
    (answer 13 8) (true "8/8 + 5/8 = 13/8")
    (wrong-if (13 16) "Keep the denominator 8.")))
  (answer "1 5/8 = 13/8."))
```

---

## Practice

```check
(fraction
  (ask "Write" (math "4 1/2") "as a fraction in halves.")
  (answer 9 2) (true "4 1/2 = 9/2")
  (wrong-if (5 2) "4 + 1 = 5 counts each whole as 1 half. Each whole is 2 halves: 4 × 2 + 1.")
  (hint "4 wholes = 8 halves."))
```

```check
(fraction
  (ask "Write" (math "2 5/6") "as a fraction in sixths.")
  (answer 17 6) (true "2 5/6 = 17/6")
  (wrong-if (7 6) "You added 2 + 5. Each whole is 6 sixths: 2 × 6 + 5.")
  (hint "2 × 6 = 12. Then add 5."))
```

---

```check
(fraction
  (ask "Write" (math "1 9/10") "as a fraction in tenths.")
  (answer 19 10) (true "1 9/10 = 19/10")
  (wrong-if (10 10) "You added 1 + 9. But 1 whole is 10 tenths: 10 + 9.")
  (hint "1 = 10/10."))
```

```check
(choice
  (ask "Which is equal to" (math "3 3/4") "?")
  (right "15/4" (true "3 3/4 = 15/4"))
  (wrong "33/4" (false "3 3/4 = 33/4")
    "33/4 puts the digits side by side. Each whole is 4/4: 3 × 4 + 3 = 15.")
  (wrong "9/4" (false "3 3/4 = 9/4")
    "9 is 3 × 3. Multiply the wholes by the denominator 4.")
  (wrong "6/4" (false "3 3/4 = 6/4")
    "6/4 is only 1 2/4. Each whole is 4 fourths.")
  (hint "3 wholes = 12 fourths."))
```

So: to write a mixed number as a fraction, turn the wholes into parts
and add the parts of the fraction.

# Lecture

## Count every part

In the last lesson, you broke mixed numbers into wholes and a part.
Take 2 and 1 fourth.

Each whole is 4 fourths. So you have 4 fourths, plus 4 fourths, plus 1
fourth.

Now count every fourth. You get 4, then 8, then 9.

So 2 and 1 fourth is 9 fourths. You can write it as one fraction: 9
over 4.

```figure
(still (m4p3-wholes 70 30 200 30 9 4 'warm))
(if (>= (said) 1)
  (begin
    (math 40 46 "4/4" 16)
    (math 40 84 "4/4" 16)
    (math 40 122 "1/4" 16)))
(if (>= (said) 2)
  (begin
    (text 300 50 "4" 'right 'small 'bold)
    (text 300 88 "8" 'right 'small 'bold)
    (text 300 126 "9" 'right 'small 'bold)))
(if (>= (said) 3)
  (begin
    (math 160 180 "2 1/4 = 9/4" 24)
    (text 160 212 "9 fourths in all" 'centre 'small)))
```

---

## More than 1

Look at 9 fourths. Its top number is bigger than its bottom number.

4 fourths make exactly 1 whole. So 9 fourths must be more than 1.

On a number line, 9 fourths is past 2. It is 1 fourth past 2, just
where 2 and 1 fourth should be.

When the numerator is bigger than the denominator, the fraction is
greater than 1.

```figure
(define (X v) (+ 30 (* v (/ 260 3))))
(still
  (line 22 120 298 120 'ink 1.5)
  (for-range 0 13
    (lambda (k)
      (let ((x (X (/ k 4))) (w (= 0 (modulo k 4))))
        (line x (- 120 (if w 7 5)) x (+ 120 (if w 7 5)) 'ink (if w 2 1)))))
  (for-range 0 4
    (lambda (n) (text (X n) 144 (fmt n 0) 'centre 'body))))
(if (>= (said) 1)
  (begin
    (circle (X 1) 120 5 'cool)
    (math (X 1) 96 "4/4" 16)))
(if (>= (said) 2)
  (begin
    (circle (X 2.25) 120 5 'warm)
    (math (X 2.25) 96 "9/4" 16)))
(if (>= (said) 3)
  (text 160 200 "top bigger than bottom: more than 1" 'centre 'small 'bold))
```

---

## Too many to count

Counting works. But try 5 and 3 eighths. That is a lot of eighths to
count one by one.

Here is the key idea. Every whole has as many parts as the denominator.

In eighths, each whole is 8 parts. So 5 wholes are 5 groups of 8. That
is 5 times 8, or 40 eighths.

Then add the 3 eighths. 40 plus 3 is 43. So 5 and 3 eighths is 43
eighths.

```figure
(still (m4p3-wholes 70 20 200 16 43 8 'warm))
(if (>= (said) 1)
  (for-range 0 5
    (lambda (i) (text 300 (+ 33 (* i 24)) "8" 'right 'small))))
(if (>= (said) 2) (text 160 176 "5 x 8 = 40" 'centre 'body))
(if (>= (said) 3)
  (begin
    (text 300 153 "3" 'right 'small 'bold)
    (math 160 212 "5 3/8 = 43/8" 22)))
```

---

## The short way

So here is a short way. First, multiply the wholes by the denominator.

Take 3 and 2 fifths. 3 wholes, each 5 fifths, is 3 times 5. That is 15
fifths.

Next, add the numerator. 15 plus 2 is 17.

Keep the denominator, 5. So $3 2/5 = 17/5$.

```say
(say "Keep the denominator, 5. So 3 and 2 fifths equals 17 fifths.")
```

```figure
(still (m4p3-wholes 70 30 200 24 17 5 'warm))
(if (>= (said) 1)
  (begin
    (text 45 47 "5" 'centre 'small)
    (text 45 79 "5" 'centre 'small)
    (text 45 111 "5" 'centre 'small)))
(if (>= (said) 2) (text 45 143 "2" 'centre 'small 'bold))
(if (>= (said) 1)
  (text 160 175 (if (>= (said) 2) "3 x 5 + 2 = 17" "3 x 5 = 15") 'centre 'body))
(if (>= (said) 3) (math 160 212 "3 2/5 = 17/5" 22))
```

---

## Why it works

Why multiply? The 3 wholes are 3 equal groups.

Each group holds 5 fifths. Counting equal groups is just what
multiplying does.

And the denominator stays 5. You are still counting fifths. Only how
many fifths changes.

```figure
(still
  (text 160 36 "3 equal groups" 'centre 'small 'bold)
  (m4p3-groups 20 50 80 30 3 5 5 10 'warm)
  (frac-bar-at 120 125 80 30 5 2 'warm))
(if (>= (said) 1)
  (begin
    (text 60 100 "5 fifths" 'centre 'small)
    (text 150 100 "5 fifths" 'centre 'small)
    (text 240 100 "5 fifths" 'centre 'small)
    (text 160 175 "15 fifths and 2 more" 'centre 'small)))
(if (>= (said) 2) (text 160 210 "the parts are still fifths" 'centre 'body 'bold))
```

---

## Three slips

Watch out for three slips. Take 2 and 3 fifths. The right way is 2
times 5, plus 3. That makes 13 fifths.

One slip is to add 2 and 3. That gives 5 fifths. But 5 fifths is only
1 whole.

Another slip is to multiply 2 by 3. That gives 6 fifths, just a little
more than 1.

Some people write the digits side by side: 23 fifths. That is more
than 4 wholes!

Here is a quick check. 2 and 3 fifths is between 2 and 3. So the answer
must be more than 10 fifths and less than 15 fifths.

```figure
(define (X v) (+ 30 (* v 52)))
(still
  (math 160 52 "2 3/5 = 13/5" 22)
  (line 22 120 298 120 'ink 1.5)
  (for-range 0 6
    (lambda (n)
      (line (X n) 113 (X n) 127 'ink 2)
      (text (X n) 144 (fmt n 0) 'centre 'body))))
(circle (X 2.6) 120 5 'good)
(math (X 2.6) 98 "13/5" 16)
(if (>= (said) 1) (circle (X 1) 120 4 'bad))
(if (= (said) 1) (begin (math (X 1) 98 "5/5" 16) (text 160 185 "5/5 is just 1 whole" 'centre 'small)))
(if (>= (said) 2) (circle (X 1.2) 120 4 'bad))
(if (= (said) 2) (begin (math (X 1.2) 98 "6/5" 16) (text 160 185 "6/5 is just over 1" 'centre 'small)))
(if (>= (said) 3) (circle (X 4.6) 120 4 'bad))
(if (= (said) 3) (begin (math (X 4.6) 98 "23/5" 16) (text 160 185 "23/5 is more than 4" 'centre 'small)))
(if (>= (said) 4)
  (begin
    (frame (X 2) 108 52 22 'cool 2)
    (text 160 185 "more than 10/5, less than 15/5" 'centre 'small 'bold)))
```

---

## An example, slowly

Let's write 3 and 3 eighths as a fraction, slowly.

The denominator is 8. So each whole is 8 eighths.

There are 3 wholes. 3 times 8 is 24 eighths.

Now add the 3 eighths. 24 plus 3 is 27.

So 3 and 3 eighths is 27 eighths. Check it: 24 eighths is 3 wholes,
and 27 is a little more. That fits.

```figure
(still (math 160 54 "3 3/8" 24))
(if (>= (said) 1) (text 50 90 "1 whole = 8 eighths" 'body))
(if (>= (said) 2) (text 50 116 "3 x 8 = 24" 'body))
(if (>= (said) 3) (text 50 142 "24 + 3 = 27" 'body))
(if (>= (said) 4)
  (begin
    (math 160 182 "3 3/8 = 27/8" 24)
    (text 160 212 "24/8 = 3, so 27/8 is just over 3" 'centre 'small)))
```

---

## Filling a jug

Fractions greater than 1 help with measuring. A jug holds 2 and 3
fourths liters of water.

You fill it with a small cup. The cup holds 1 fourth of a liter. How
many cups do you need?

Each liter takes 4 cups. 2 liters take 2 times 4, or 8 cups. Then 3
more cups make 11.

So 2 and 3 fourths liters is 11 fourths of a liter. That is 11 cups.

```figure
(still
  (frame 130 30 70 110 'ink 2)
  (line 130 100 140 100 'ink 1)
  (line 130 60 140 60 'ink 1)
  (text 208 104 "1 L" 'small)
  (text 208 64 "2 L" 'small))
(define k (if (>= (said) 1) (min 11 (floor (* 1.2 (modulo (seconds) 12)))) 0))
(if (> k 0) (rect 132 (- 140 (* 10 k)) 66 (* 10 k) 'warm))
(if (>= (said) 1)
  (for-range 0 k
    (lambda (i)
      (rect (+ 30 (* i 24)) 158 18 22 'cool)
      (text (+ 39 (* i 24)) 196 (fmt (+ i 1) 0) 'centre 'small))))
(if (>= (said) 2)
  (begin
    (text 65 70 "1 L = 4 cups" 'centre 'small)
    (text 65 96 "2 x 4 + 3" 'centre 'small)
    (text 65 114 "= 11" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 215 "11 cups of 1/4 liter" 'centre 'small 'bold))
```

---

## In short

A mixed number can also be written as one fraction greater than 1.

Multiply the wholes by the denominator. Then add the numerator.

Keep the denominator. The parts are the same size. There are just more
of them.

```figure
(still (math 160 72 "2 1/4 = 9/4" 30))
(if (>= (said) 1)
  (begin
    (text 160 120 "wholes x denominator" 'centre 'body)
    (text 160 145 "+ numerator" 'centre 'body)))
(if (>= (said) 2) (text 160 195 "keep the denominator" 'centre 'body 'bold))
```
