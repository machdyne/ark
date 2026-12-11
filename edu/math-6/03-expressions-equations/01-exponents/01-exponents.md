# Exponents for any base

```lesson
(objective "Write a product of equal factors with an exponent and back for any whole-number base, such as 3^4 = 3 · 3 · 3 · 3 = 81, and name the base and the power.")
(standards "6.EE.A.1")
(minutes 25)
```

You can write a product of equal factors in a short way, with an
exponent, for any number, not only for 10.

In grade 5 you wrote $10^3 = 10 * 10 * 10$. The same works for 3:

$$ 3^4 = 3 * 3 * 3 * 3 $$

The exponent 4 counts the equal factors: four 3s, multiplied.

```figure
(define n (slider 'n 1 5 4 "Exponent" 1))
(math 160 50 (string-append "3^" (fmt n 0)) 30)
(for-range 0 n (lambda (i) (label (+ 160 (* 44 (- i (/ (- n 1) 2)))) 120 "3" 'big 'bold)))
(for-range 1 n (lambda (i) (label (+ 160 (* 44 (- i 0.5 (/ (- n 1) 2)))) 120 "·" 'big 'bold)))
(label 160 180 (string-append "= " (fmt (expt 3 n) 0)) 'big 'bold)
(caption "The exponent counts the 3s")
```

```check
(number
  (ask "Write" (math "5 * 5 * 5") "with an exponent. Type the exponent.")
  (answer 3)
  (true "5 * 5 * 5 = 5^3")
  (wrong-if 5 "5 is the factor that repeats. The exponent counts how many times it appears: three 5s.")
  (wrong-if 15 "15 is 5 + 5 + 5. The exponent is a count of the factors, not a sum.")
  (hint "Count the 5s."))
```

---

## Base and power

In $3^4$, the number 3 is the **base**: the factor that repeats. The
exponent 4 says how many times it is a factor.

The whole $3^4$ is a **power** of 3. You read it "3 to the 4th
power".

$$ 3^4 = 81 $$

```check
(choice
  (ask "In" (math "7^2") ", which number is the base?")
  (right "7")
  (wrong "2" "2 is the exponent, the small raised number. The base is the factor that repeats: 7.")
  (wrong "49" "49 is the value of the power. The base is the number that is multiplied: 7.")
  (hint "The base is the big number, the one that repeats."))
```

---

## Not times the exponent

$3^4$ is not $3 * 4$. Write out the factors and multiply them in turn:

- $3 * 3 = 9$
- $9 * 3 = 27$
- $27 * 3 = 81$

So $3^4 = 81$, but $3 * 4 = 12$.

```check
(number
  (ask "Find the value of" (math "3^4") ".")
  (answer 81) (from "3^4")
  (wrong-if 12 "12 is 3 · 4. The exponent 4 says four 3s are multiplied: 3 · 3 · 3 · 3.")
  (wrong-if 7 "The exponent is not added to the base. It counts the 3s that are multiplied.")
  (hint "3 · 3 = 9. Then 9 · 3 = 27.")
  (hint "27 · 3 = ?"))
```

---

## A power with exponent 1

A power with exponent 1 has just one factor: $6^1 = 6$. There is
nothing to multiply it by.

```check
(choice
  (ask "What is the value of" (math "6^1") "?")
  (right "6" (true "6^1 = 6"))
  (wrong "1" (false "6^1 = 1") "The exponent 1 says there is one 6. One 6 is 6.")
  (wrong "7" (false "6^1 = 7") "The exponent is not added. It counts the factors: one 6.")
  (hint "How many 6s are there?"))
```

---

## Worked example

```example
(example
  (problem "Write 2 · 2 · 2 · 2 · 2 with an exponent and find its value.")
  (step "The factor 2 repeats, so the base is 2.")
  (step "There are five 2s, so the exponent is 5: $2^5$.")
  (step "Multiply in turn: 2, 4, 8, 16, 32.")
  (answer "$2^5 = 32$"))
```

Now you finish one: $4^3 = 4 * 4 * 4$. First $4 * 4 = 16$.

```check
(number
  (ask "Then 16 · 4 = ? So what is" (math "4^3") "?")
  (answer 64) (from "4^3")
  (wrong-if 12 "12 is 4 · 3. The exponent says three 4s are multiplied.")
  (wrong-if 16 "16 is 4 · 4, only two 4s. Multiply by the third 4.")
  (hint "16 · 4 = 64."))
```

---

## Practice

```check
(number
  (ask "Find the value of" (math "2^3") ".")
  (answer 8) (from "2^3")
  (wrong-if 6 "6 is 2 · 3. The exponent 3 says three 2s: 2 · 2 · 2.")
  (wrong-if 5 "The exponent is not added. Multiply three 2s.")
  (hint "2 · 2 · 2."))
```

```check
(choice
  (ask "Which is" (math "6 * 6 * 6 * 6") "written with an exponent?")
  (right "6 to the 4th power" (true "6 * 6 * 6 * 6 = 6^4"))
  (wrong "4 to the 6th power" (false "6 * 6 * 6 * 6 = 4^6")
    "The base is the factor that repeats, 6. The exponent counts the 6s: 4.")
  (wrong "6 · 4" (false "6 * 6 * 6 * 6 = 6 * 4")
    "6 · 4 is 24, four 6s added. Here four 6s are multiplied.")
  (hint "Which number repeats? How many times?"))
```

---

```check
(number
  (ask "Find the value of" (math "10^4") ".")
  (answer 10000) (from "10^4")
  (wrong-if 40 "40 is 10 · 4. Four 10s multiplied give a 1 with 4 zeros.")
  (hint "10 · 10 · 10 · 10."))
```

```check
(number
  (ask "Find the value of" (math "5^2") ".")
  (answer 25) (from "5^2")
  (wrong-if 10 "10 is 5 · 2. The exponent 2 says two 5s: 5 · 5.")
  (wrong-if 7 "The exponent is not added. Multiply 5 by 5.")
  (hint "5 · 5."))
```

So: an exponent counts the equal factors of its base, and $3^4 = 3 * 3 * 3 * 3 = 81$.

# Lecture

## Folding paper

Take a sheet of paper and fold it in half. Now it has 2 layers.

Fold it again. Each layer is doubled, so now there are 4. Fold
again: 8. Again: 16.

After 4 folds, you have 2 times 2 times 2 times 2 layers. Writing all
those 2s gets long. There is a shorter way.

```figure
(define k (if (>= (said) 1) (min 4 (+ 1 (floor (/ (seconds) 1.5)))) 1))
(define n (if (= k 1) 2 (if (= k 2) 4 (if (= k 3) 8 16))))
(for-range 0 n (lambda (i) (rect 110 (+ 50 (* 6 i)) 100 3 'ink)))
(text 160 36 (string-append "folds: " (fmt k 0) "   layers: " (fmt n 0)) 'centre 'small 'bold)
(if (>= (said) 2) (text 160 175 "2 x 2 x 2 x 2 = 16" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 205 "a shorter way?" 'centre 'small))
```

---

## Exponents

You can write 3 times 3 times 3 times 3 as 3 to the 4th power. The small
raised 4 is called the exponent.

The exponent counts the equal factors. Here there are four 3s,
multiplied together.

It works for any number, not just 10. Its value is 81.

```figure
(define n 4)
(math 160 50 "3^4" 30)
(if (>= (said) 1)
  (begin
    (for-range 0 n (lambda (i) (label (+ 160 (* 44 (- i 1.5))) 120 "3" 'big 'bold)))
    (for-range 1 n (lambda (i) (label (+ 160 (* 44 (- i 2))) 120 "x" 'big)))
    (text 160 150 "four 3s" 'centre 'small)))
(if (>= (said) 2) (label 160 190 "= 81" 'big 'bold))
```

---

## Base and power

Each part has a name. The 3 is the base. It is the factor that
repeats.

The 4 is the exponent. It says how many times the base is a factor.

The whole thing, 3 to the 4th, is a power of 3. You read it "3 to the
4th power".

```figure
(math 160 90 "3^4" 50)
(if (>= (said) 0)
  (begin
    (arrow 90 120 135 100 'ink 1.5)
    (text 80 134 "base" 'centre 'body 'bold)))
(if (>= (said) 1)
  (begin
    (arrow 230 50 185 65 'ink 1.5)
    (text 245 46 "exponent" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 190 "\"3 to the 4th power\"" 'centre 'body))
```

---

## Not times the exponent

Here is a common mistake. Some people think 3 to the 4th is 3
times 4, which is 12.

But the exponent is a count, not a factor. Write out the four 3s, and
multiply them in turn.

3 times 3 is 9. 9 times 3 is 27. 27 times 3 is 81. That is much more
than 12.

```figure
(text 160 40 "3^4 = 3 x 4 = 12 ?" 'centre 'body)
(line 70 36 250 36 'bad 2)
(if (>= (said) 1) (text 160 80 "3 x 3 x 3 x 3" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 160 115 "3 x 3 = 9" 'centre 'body)
    (text 160 140 "9 x 3 = 27" 'centre 'body)
    (text 160 165 "27 x 3 = 81" 'centre 'body 'bold)))
```

---

## Just one factor

What about an exponent of 1? Then there is just one factor.

6 to the 1st power is just 6. There is nothing to multiply it by.

It is not 1, and it is not 7. One 6 is 6.

```figure
(math 160 70 "6^1 = 6" 30)
(if (>= (said) 1) (text 160 130 "one 6, nothing else" 'centre 'body))
(if (>= (said) 2) (text 160 180 "not 1, not 7" 'centre 'small 'bold))
```

---

## Squares and cubes

Some powers have pictures. 5 to the 2nd power is 5 times 5. That is a
square of 5 rows of 5 dots: 25.

That is why you can also read an exponent of 2 as "squared".

And 2 to the 3rd power is 2 times 2 times 2. That is a cube made of 8
small cubes. So you can also read an exponent of 3 as "cubed".

```figure
(dot-array 50 60 5 5 16 'ink)
(text 82 160 "5^2 = 25" 'centre 'small 'bold)
(if (>= (said) 1) (text 82 185 "\"5 squared\"" 'centre 'small))
(if (>= (said) 2)
  (begin
    (m6p3-cube 190 140 2 32)
    (text 235 160 "2^3 = 8" 'centre 'small 'bold)
    (text 235 185 "\"2 cubed\"" 'centre 'small)))
```

---

## Powers grow fast

Look at the powers of 2. 2, 4, 8, 16, 32. Each one doubles the one
before.

By 2 to the 10th, it is over a thousand. That is the paper again: each
fold doubles the layers.

This fast growth is why exponents are so useful. They write huge
numbers in a small space.

```figure
(define m (if (>= (said) 1) 10 5))
(for-range 1 (+ m 1) (lambda (k)
  (let ((h (* 150 (/ (expt 2 k) (expt 2 m)))))
    (rect (+ 20 (* 28 (- k 1))) (- 190 h) 20 h 'cool)
    (text (+ 30 (* 28 (- k 1))) 205 (fmt k 0) 'centre 'tiny))))
(text 160 228 "exponent" 'centre 'tiny)
(text 160 30 (string-append "2^" (fmt m 0) " = " (fmt (expt 2 m) 0)) 'centre 'body 'bold)
(if (>= (said) 2) (text 300 60 "huge, fast" 'right 'small))
```

---

## An example, slowly

Write 2 times 2 times 2 times 2 times 2 with an exponent.

The factor that repeats is 2. So the base is 2.

Count the 2s. There are five. So the exponent is 5: 2 to the 5th power.

Now find its value. Multiply in turn: 2, 4, 8, 16, 32. So it is 32.

```figure
(text 160 40 "2 x 2 x 2 x 2 x 2" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 75 "base: 2" 'centre 'body))
(if (>= (said) 2) (math 160 120 "2^5" 30))
(if (>= (said) 3)
  (begin
    (text 160 170 "2, 4, 8, 16, 32" 'centre 'body)
    (math 160 210 "2^5 = 32" 24)))
```

---

## In short

An exponent counts the equal factors of its base.

3 to the 4th power is four 3s multiplied: 81. It is not 3 times 4.

And a power with exponent 1 is just the base.

```figure
(math 160 60 "3^4 = 3*3*3*3 = 81" 24)
(if (>= (said) 1) (text 160 120 "not 3 x 4" 'centre 'body 'bold))
(if (>= (said) 2) (math 160 180 "6^1 = 6" 24))
```
