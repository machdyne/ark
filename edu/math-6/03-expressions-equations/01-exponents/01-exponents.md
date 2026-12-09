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
