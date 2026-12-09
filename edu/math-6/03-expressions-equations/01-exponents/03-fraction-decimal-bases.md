# Powers of fractions and decimals

```lesson
(objective "Evaluate powers of fractions and decimals, such as (2/3)^2 = 4/9 and 0.5^3 = 0.125.")
(standards "6.EE.A.1")
(minutes 25)
```

You can find a power of a fraction or a decimal the same way as for a
whole number: multiply the base by itself.

The base can be a fraction. Put it in parentheses, so the exponent
belongs to the whole fraction:

$$ (2/3)^2 = (2/3) * (2/3) = 4/9 $$

A square with side length 2/3 unit covers 2 rows of 2 small parts of
a unit square cut into 9: so $4/9$ of it.

```figure
(rect 85 30 100 100 'cool)
(grid 85 30 3 3 50)
(frame 85 30 150 150 'ink 2)
(label 110 22 "1/3" 'small)
(label 160 22 "1/3" 'small)
(label 160 202 "Shaded: (2/3) squared = 4/9" 'body 'bold)
(caption "A unit square cut into 9 equal parts")
```

```check
(fraction
  (ask "Find" (math "(1/2)^2") ".")
  (answer 1 4) (equivalent) (true "(1/2)^2 = 1/4")
  (wrong-if (1 1) "1/2 + 1/2 = 1, but squared multiplies: (1/2) · (1/2).")
  (wrong-if (2 4) "Multiply both parts: the numerator 1 · 1 = 1 and the denominator 2 · 2 = 4.")
  (hint "(1/2) · (1/2): multiply the numerators, then the denominators."))
```

---

## Smaller than the base

When the base is between 0 and 1, each factor takes a part of a part.
So the power is less than the base: $4/9$ is less than $2/3$.

```check
(choice
  (ask "Which is the value of" (math "(3/4)^2") "?")
  (right "9/16" (true "(3/4)^2 = 9/16"))
  (wrong "6/8" (false "(3/4)^2 = 6/8")
    "6/8 multiplies the numerator and the denominator by 2, so it still equals 3/4. Squared multiplies 3/4 by itself: (3 · 3)/(4 · 4).")
  (wrong "9/4" (false "(3/4)^2 = 9/4")
    "Square the denominator too: 4 · 4 = 16. A fraction less than 1, squared, stays less than 1.")
  (hint "(3/4) · (3/4): numerators 3 · 3, denominators 4 · 4."))
```

---

## Decimal bases

Multiply decimals as in grade 5, factor by factor:

$$ 0.5^3 = 0.5 * 0.5 * 0.5 $$

$0.5 * 0.5 = 0.25$, then $0.25 * 0.5 = 0.125$.

```check
(text
  (ask "Find" (math "0.3^2") ".")
  (accept "0.09") (accept ".09")
  (true "0.3^2 = 0.09")
  (wrong-if "0.9" "3 tenths times 3 tenths is 9 hundredths, 0.09, not 9 tenths.")
  (wrong-if "0.6" "0.6 is 0.3 · 2. Squared multiplies 0.3 by itself.")
  (hint "3 · 3 = 9. Tenths times tenths make hundredths."))
```

---

## Worked example

```example
(example
  (problem "Find $1.2^2$.")
  (step "$1.2^2 = 1.2 * 1.2$.")
  (step "Multiply as whole numbers: $12 * 12 = 144$.")
  (step "Tenths times tenths make hundredths: 1.44.")
  (step "Check with an estimate: 1.2 is a bit more than 1, so its square is a bit more than 1.")
  (answer "$1.2^2 = 1.44$"))
```

Now you finish one: $(2/5)^3 = (2/5) * (2/5) * (2/5)$. The numerators
give $2 * 2 * 2 = 8$.

```check
(fraction
  (ask "The denominators give 5 · 5 · 5. So what is" (math "(2/5)^3") "?")
  (answer 8 125) (equivalent) (true "(2/5)^3 = 8/125")
  (wrong-if (6 15) "6/15 multiplies the numerator and the denominator by 3, so it still equals 2/5. Cubed multiplies three factors of 2/5.")
  (wrong-if (8 15) "The denominator is cubed too: 5 · 5 · 5 = 125.")
  (hint "5 · 5 = 25, and 25 · 5 = 125."))
```

---

## Practice

```check
(text
  (ask "Find" (math "0.5^3") ".")
  (accept "0.125") (accept ".125")
  (true "0.5^3 = 0.125")
  (wrong-if "1.5" "1.5 is 0.5 · 3. Cubed multiplies three 0.5s.")
  (wrong-if "0.25" "0.25 is 0.5 · 0.5, only two factors. Multiply by 0.5 once more.")
  (hint "0.5 · 0.5 = 0.25.")
  (hint "0.25 · 0.5 = ?"))
```

```check
(fraction
  (ask "Find" (math "(1/3)^3") ".")
  (answer 1 27) (equivalent) (true "(1/3)^3 = 1/27")
  (wrong-if (1 9) "1/9 is (1/3) squared. Cubed has three factors.")
  (wrong-if (3 9) "Multiply, do not add: 1 · 1 · 1 = 1 and 3 · 3 · 3 = 27.")
  (hint "3 · 3 · 3 = 27."))
```

---

```check
(text
  (ask "Find" (math "0.1^3") ".")
  (accept "0.001") (accept ".001")
  (true "0.1^3 = 0.001")
  (wrong-if "0.3" "0.3 is 0.1 · 3. Cubed: a tenth of a tenth of a tenth.")
  (wrong-if "0.01" "0.01 is 0.1 · 0.1. One more factor of 0.1 gives thousandths.")
  (hint "Each factor of 0.1 moves the digit 1 place to the right."))
```

```check
(choice
  (ask "Which is greater?")
  (right "0.9" (true "0.9 > 0.9^2"))
  (wrong "0.9 squared" (true "0.9^2 = 0.81")
    "0.9 squared is 0.81, which is less than 0.9. A number between 0 and 1 gets smaller when you square it.")
  (wrong "They are equal" (false "0.9^2 = 0.9")
    "0.9 · 0.9 is 9 tenths of 0.9, so it is less than 0.9.")
  (hint "Find 0.9 · 0.9."))
```

So: a power of a fraction or a decimal multiplies the base by itself, and for a base between 0 and 1 the power is smaller than the base.
