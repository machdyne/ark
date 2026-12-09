# Writing expressions with exponents

```lesson
(objective "Write numerical expressions with exponents for products and problems, such as 72 = 2^3 · 3^2 as a product of prime numbers, or a number doubled 5 times.")
(standards "6.EE.A.1")
(minutes 25)
```

You can use exponents to write long products and repeated doubling in
a short expression.

Any whole number greater than 1 is a prime number or a product of
prime numbers. Split 72 into factors until every factor is prime:

$$ 72 = 8 * 9 = 2 * 2 * 2 * 3 * 3 $$

There are three 2s and two 3s, so $72 = 2^3 * 3^2$.

```figure
(define (nd x y s) (label x y s 'body 'bold))
(define (ln x0 y0 x1 y1) (line x0 (+ y0 6) x1 (- y1 16) 'ink 1))
(nd 160 34 "72")
(ln 160 34 100 84) (ln 160 34 220 84)
(nd 100 84 "8") (nd 220 84 "9")
(ln 100 84 70 134) (ln 100 84 130 134)
(ln 220 84 195 134) (ln 220 84 245 134)
(nd 70 134 "2") (nd 130 134 "4") (nd 195 134 "3") (nd 245 134 "3")
(ln 130 134 110 184) (ln 130 134 150 184)
(nd 110 184 "2") (nd 150 184 "2")
(for-each (lambda (p) (ring (car p) (- (cadr p) 5) 11 'ink 1))
  '((70 134) (195 134) (245 134) (110 184) (150 184)))
(caption "The circled factors are prime: 2, 2, 2, 3, 3")
```

```check
(number
  (ask "36 = 2 · 2 · 3 · 3. So 36 = 2 to what power, times 3 squared? Type the exponent of 2.")
  (answer 2)
  (true "36 = 2^2 * 3^2")
  (wrong-if 4 "4 is the value of 2 · 2. The exponent counts the 2s: two of them.")
  (wrong-if 1 "There are two 2s in 2 · 2 · 3 · 3, so the exponent is 2.")
  (hint "Count the 2s."))
```

---

## From exponents back to a number

To find the value of $2^4 * 3$, evaluate the power first, then
multiply: $2^4 = 16$ and $16 * 3 = 48$.

```check
(number
  (ask "Evaluate" (math "2^2 * 5^2") ".")
  (answer 100) (from "2^2 * 5^2")
  (wrong-if 20 "20 is 2 · 2 · 5: it leaves out one 5. 2 squared is 4 and 5 squared is 25.")
  (wrong-if 14 "14 is 4 + 10. 5 squared is 25, not 10, and the two powers are multiplied.")
  (hint "4 · 25 = ?"))
```

---

## Doubling again and again

A recipe card is copied. Each hour, the number of copies doubles. One
card becomes 2, then 4, then 8.

After 5 hours there are 5 factors of 2: $2^5 = 32$ copies.

```figure
(define h (slider 'h 1 5 5 "Hours" 1))
(define n (expt 2 h))
(for-range 0 n (lambda (i)
  (rect (+ 40 (* 30 (modulo i 8))) (+ 40 (* 30 (quotient i 8))) 20 20 'cool)
  (frame (+ 40 (* 30 (modulo i 8))) (+ 40 (* 30 (quotient i 8))) 20 20 'ink 1)))
(label 160 200 (string-append "2 to the power " (fmt h 0) " = " (fmt n 0) " copies") 'body 'bold)
(caption "Each hour doubles the copies")
```

```check
(number
  (ask "A plant has 3 leaves. Each week, the number of leaves doubles. How many leaves after 4 weeks? Hint: that is 3 · 2 to the 4th power.")
  (answer 48) (from "3 * 2^4")
  (wrong-if 24 "24 is 3 · 8, only 3 doublings. Four weeks double 4 times: 3 · 16.")
  (wrong-if 11 "11 is 3 + 8. The leaves double each week: multiply, do not add.")
  (wrong-if 1296 "1296 is 6 to the 4th power: that multiplies 3 · 2 first. The exponent belongs to the 2 alone.")
  (hint "2 to the 4th power is 16.")
  (hint "3 · 16 = ?"))
```

---

## Worked example

```example
(example
  (problem "Write 200 as a product of prime numbers, with exponents.")
  (step "$200 = 2 * 100$, and $100 = 10 * 10$.")
  (step "$10 = 2 * 5$, so $200 = 2 * 2 * 5 * 2 * 5$.")
  (step "Put equal factors together: three 2s and two 5s.")
  (answer "$200 = 2^3 * 5^2$"))
```

Now you finish one: $90 = 2 * 3 * 3 * 5$.

```check
(choice
  (ask "Which is 90 written with an exponent?")
  (right "2 · 3 squared · 5" (true "90 = 2 * 3^2 * 5"))
  (wrong "2 · 3 · 5 squared" (false "90 = 2 * 3 * 5^2")
    "There is one 5 and two 3s. The exponent goes on the 3.")
  (wrong "2 · 3 cubed · 5" (false "90 = 2 * 3^3 * 5")
    "3 cubed is three 3s. 90 has only two 3s.")
  (hint "Which factor appears twice?"))
```

---

## Practice

```check
(number
  (ask "Evaluate" (math "2^3 * 3^2") ".")
  (answer 72) (from "2^3 * 3^2")
  (wrong-if 12 "12 is 2 · 3 + 3 · 2: that multiplies each base by its exponent. 2 cubed is 8 and 3 squared is 9. Then 8 · 9.")
  (wrong-if 17 "17 is 8 + 9. The powers are multiplied: 8 · 9.")
  (hint "2 cubed = 8, 3 squared = 9."))
```

```check
(number
  (ask "A message is sent to 3 people. Each of them sends it to 3 new people, and so on. In the 4th round, 3 to the 4th power people get it. How many is that?")
  (answer 81) (from "3^4")
  (wrong-if 12 "12 is 3 · 4. Each round multiplies by 3: 3 · 3 · 3 · 3.")
  (hint "3, 9, 27, ..."))
```

---

```check
(choice
  (ask "Which is 48 written as a product of prime numbers?")
  (right "2 to the 4th power · 3" (true "48 = 2^4 * 3"))
  (wrong "4 squared · 3" (true "48 = 4^2 * 3")
    "4 squared · 3 is 48, but 4 is not a prime number. Split 4 into 2 · 2.")
  (wrong "2 cubed · 3" (false "48 = 2^3 * 3")
    "2 cubed · 3 is 24. 48 has four factors of 2.")
  (hint "48 = 16 · 3, and 16 = 2 · 2 · 2 · 2."))
```

```check
(number
  (ask "A square tile has side length 12 inches. Its area is 12 squared square inches. How many square inches is that?")
  (answer 144) (from "12^2") (unit "square inches")
  (wrong-if 24 "24 is 12 · 2. 12 squared is 12 · 12.")
  (wrong-if 48 "48 is the perimeter, 4 sides of 12. The area is 12 · 12.")
  (hint "12 · 12."))
```

So: exponents write equal factors in a short way, for a product of prime numbers such as $72 = 2^3 * 3^2$ or for doubling again and again.
