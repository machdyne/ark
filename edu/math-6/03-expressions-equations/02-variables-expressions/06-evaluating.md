# Evaluating expressions

```lesson
(objective "Evaluate an expression by substituting a value for its variable, including fractions and decimals, such as 3n + 2 for n = 1/3 is 3.")
(standards "6.EE.A.2c")
(minutes 25)
(keywords "substitute (a value)")
```

You can find the value of an algebraic expression once you know the
value of its variable.

To **substitute** a value is to put it in place of the variable. Then
the expression has numbers only, and you evaluate it.

Evaluate $3n + 2$ for $n = 4$:

$$ 3 * 4 + 2 = 12 + 2 = 14 $$

Write the times sign when you substitute: $3n$ with $n = 4$ is
$3 * 4$, not 34.

```figure
(define n (slider 'n 0 6 4 "n" 1))
(label 160 60 "3n + 2" 'big 'bold)
(label 160 110 (string-append "3 · " (fmt n 0) " + 2") 'big)
(label 160 160 (string-append "= " (fmt (+ (* 3 n) 2) 0)) 'big 'bold)
(caption "Substitute n, then evaluate")
```

```check
(number
  (ask "Evaluate" (math "5x - 3") "for x = 4.")
  (answer 17) (from "5 * 4 - 3")
  (wrong-if 51 "51 is 54 - 3: that writes 5 and 4 side by side. 5x is 5 times x: 5 · 4 = 20.")
  (wrong-if 6 "6 is 5 + 4 - 3. 5x multiplies: 5 · 4.")
  (hint "Substitute 4 for x: 5 · 4 - 3.")
  (hint "20 - 3 = ?"))
```

---

## Fractions

You can substitute a fraction. Evaluate $3n + 2$ for $n = 1/3$:

$$ 3 * (1/3) + 2 = 1 + 2 = 3 $$

```check
(number
  (ask "Evaluate" (math "6y") "for y = 2/3.")
  (answer 4) (from "6 * (2/3)")
  (wrong-if 12 "12 is 6 · 2. Multiply by the whole fraction: 6 · (2/3) = 12/3.")
  (wrong-if 9 "9 is 6 · (3/2), the fraction upside down. 6 · (2/3) = 12/3 = 4.")
  (hint "6 · (2/3) = 12/3.")
  (hint "12/3 = ?"))
```

---

## Decimals

Substitute decimals the same way. Evaluate $4x - 1$ for $x = 2.5$:

$$ 4 * 2.5 - 1 = 10 - 1 = 9 $$

```check
(text
  (ask "Evaluate" (math "2(a + 3)") "for a = 0.5.")
  (accept "7") (accept "7.0")
  (true "2 * (0.5 + 3) = 7")
  (wrong-if "4" "4 is 2 · 0.5 + 3: that leaves out the parentheses. Add first: 0.5 + 3 = 3.5.")
  (wrong-if "3.5" "3.5 is the value inside the parentheses. Multiply it by 2.")
  (hint "0.5 + 3 = 3.5.")
  (hint "2 · 3.5 = ?"))
```

---

## Exponents and two variables

The order of operations still holds. For $n^2 + 1$ with $n = 4$,
square first: $16 + 1 = 17$.

An expression can have two variables. Substitute each one:
$2a + b$ with $a = 3$ and $b = 5$ is $2 * 3 + 5 = 11$.

```check
(number
  (ask "Evaluate" (math "x^2 + y") "for x = 3 and y = 4.")
  (answer 13) (from "3^2 + 4")
  (wrong-if 10 "10 is 3 · 2 + 4. x squared is 3 · 3 = 9.")
  (wrong-if 49 "49 is (3 + 4) squared. The exponent belongs to x alone: 9 + 4.")
  (hint "3 squared = 9."))
```

---

## Worked example

```example
(example
  (problem "Evaluate $10 - 4k$ for $k = 3/4$.")
  (step "Substitute: $10 - 4 * (3/4)$.")
  (step "Multiply first: $4 * (3/4) = 3$.")
  (step "Subtract: $10 - 3 = 7$.")
  (answer "$10 - 4k = 7$ for $k = 3/4$"))
```

Now you finish one: $8m + 5$ for $m = 0.25$. First, $8 * 0.25 = 2$.

```check
(number
  (ask "So what is 8m + 5 for m = 0.25?")
  (answer 7) (from "8 * 0.25 + 5")
  (wrong-if 2 "2 is 8 · 0.25. Add the 5 too.")
  (wrong-if 13.25 "13.25 is 8 + 0.25 + 5. 8m multiplies: 8 · 0.25 = 2.")
  (hint "2 + 5 = ?"))
```

---

## Practice

```check
(number
  (ask "Evaluate" (math "3n + 2") "for n = 1/3.")
  (answer 3) (from "3 * (1/3) + 2")
  (wrong-if 1 "1 is 3 · (1/3). Add the 2 too.")
  (wrong-if 2 "3 · (1/3) is 1, not 0. Then 1 + 2 = 3.")
  (hint "3 · (1/3) = 1."))
```

```check
(text
  (ask "Evaluate" (math "1.5t") "for t = 4.2.")
  (accept "6.3") (accept "6.30")
  (true "1.5 * 4.2 = 6.3")
  (wrong-if "5.7" "5.7 is 1.5 + 4.2. 1.5t multiplies.")
  (wrong-if "63" "15 · 42 = 630, and tenths times tenths make hundredths: 6.30.")
  (hint "15 · 42 = 630. Place the decimal point: 2 places."))
```

---

```check
(number
  (ask "Evaluate" (math "(p + q) ÷ 2") "for p = 7 and q = 11.")
  (answer 9) (from "(7 + 11) ÷ 2")
  (wrong-if 12.5 "12.5 is 7 + 11 ÷ 2. The parentheses say: add first, 18, then divide by 2.")
  (wrong-if 18 "18 is the sum. Divide it by 2.")
  (hint "7 + 11 = 18."))
```

```check
(number
  (ask "Evaluate" (math "w^3 + 2") "for w = 2.")
  (answer 10) (from "2^3 + 2")
  (wrong-if 8 "8 is 2 cubed. Add the 2.")
  (wrong-if 64 "64 is (2 + 2) cubed. Cube first: 2 · 2 · 2 = 8.")
  (hint "2 cubed = 8."))
```

So: to evaluate an expression, substitute the value for the variable, then use the order of operations.
