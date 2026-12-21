# A common numerator

```lesson
(objective "Compare two fractions by writing them as equivalent fractions with a common numerator.")
(standards "4.NF.A.2")
(minutes 20)
(keywords "common numerator")
```

You can compare 2 fractions by giving them the same number of parts.

Compare $2/5$ and $4/12$. Multiply the top and the bottom of $2/5$ by
2: $2/5 = 4/10$. Now both have 4 parts. When 2 fractions have the same
numerator, it is a **common numerator**.

With a common numerator, the bigger parts win. Tenths are bigger than
twelfths, so $4/10 > 4/12$. That means $2/5 > 4/12$.

```figure
(frac-bar 0 10 4 'warm "4/10")
(frac-bar 1 12 4 'cool "4/12")
(math 188 170 "4/10 > 4/12" 26)
(caption "Bars of the same length, 4 parts each")
```

```check
(choice
  (ask "Both fractions have 4 parts. Why is" (math "4/10") "greater than" (math "4/12") "?")
  (right "A tenth is bigger than a twelfth" (true "1/10 > 1/12"))
  (wrong "12 is more than 10, so twelfths are bigger"
    "More parts in the whole means each part is smaller. A tenth is bigger than a twelfth.")
  (wrong "It is not: they are equal"
    "Both have 4 parts, but the parts differ in size. 4 tenths reach farther on the bar.")
  (hint "Which is bigger: 1 tenth or 1 twelfth of the same bar?"))
```

---

## When to use it

A common numerator is quick when one numerator is a multiple of the
other. For $3/4$ and $6/10$, 6 is a multiple of 3. So write $3/4$ with
6 on top: $3/4 = 6/8$.

```check
(fraction
  (ask "Write" (math "3/4") "with the numerator 6.")
  (answer 6 8) (true "3/4 = 6/8")
  (wrong-if (6 4) "You changed only the numerator. 3 × 2 = 6, so multiply the 4 by 2 as well.")
  (wrong-if (6 7) "6/7 adds 3 to the top and the bottom. Multiply both by 2 instead.")
  (hint "3 × 2 = 6. Do the same to the 4."))
```

---

## Then compare the denominators

With a common numerator, the fraction with the smaller denominator has
bigger parts, so it is greater. $6/8$ and $6/10$: eighths are bigger, so
$6/8 > 6/10$. So $3/4 > 6/10$.

```check
(choice
  (ask "Which sign makes this true?" (math "3/4") "?" (math "6/10"))
  (right ">" (true "3/4 > 6/10"))
  (wrong "<" (false "3/4 < 6/10")
    "6/10 has bigger numbers, but 3/4 = 6/8. Eighths are bigger than tenths, so 6/8 is more.")
  (wrong "=" (false "3/4 = 6/10")
    "3/4 = 6/8. 6/8 and 6/10 have the same number of parts, but of different sizes.")
  (hint "Write 3/4 with 6 on top."))
```

---

## Check with a model

Choose a pair. Each pair has a common numerator. The bars show which is
greater.

```figure
(define c (choice 'pair '("6/8 6/10" "2/3 2/5" "4/6 4/12") "Pair"))
(define p (list-ref '((6 8 6 10) (2 3 2 5) (4 6 4 12)) c))
(frac-bar 0 (cadr p) (car p) 'warm (m4p2-s (car p) (cadr p)))
(frac-bar 1 (cadddr p) (caddr p) 'cool (m4p2-s (caddr p) (cadddr p)))
(caption "Bigger parts reach farther")
```

```check
(choice
  (ask "Which is greater:" (math "2/3") "or" (math "2/5") "?")
  (right "2/3" (true "2/3 > 2/5"))
  (wrong "2/5"
    "5 is more than 3, but fifths are smaller than thirds. 2 thirds reach farther.")
  (wrong "They are equal"
    "Both have 2 parts, but the parts are different sizes.")
  (hint "Choose the pair 2/3 2/5."))
```

---

## Worked example

```example
(example
  (problem "Compare 1/2 and 3/8 of the same rope with a common numerator.")
  (step "3 is a multiple of 1. Multiply 1/2 by 3 on top and bottom: 1/2 = 3/6.")
  (step "Compare 3/6 and 3/8: both are 3 parts.")
  (step "Sixths are bigger than eighths.")
  (answer "3/6 > 3/8, so 1/2 > 3/8."))
```

```example
(example
  (problem "Compare 2/6 and 4/10 of the same garden with a common numerator.")
  (step "4 is a multiple of 2. 2/6 = (2 × 2)/(2 × 6) = 4/12.")
  (step (choice (ask "Compare 4/12 and 4/10.")
    (right "4/12 < 4/10: twelfths are smaller")
    (wrong "4/12 > 4/10: 12 is more"
      "More parts in the whole means smaller parts. Twelfths are smaller than tenths.")))
  (answer "2/6 < 4/10."))
```

---

## Practice

```check
(choice
  (ask "Which sign makes this true?" (math "2/3") "?" (math "4/8"))
  (right ">" (true "2/3 > 4/8"))
  (wrong "<" (false "2/3 < 4/8")
    "2/3 = 4/6. 4 sixths and 4 eighths: sixths are bigger, so 2/3 is greater.")
  (wrong "=" (false "2/3 = 4/8")
    "2/3 = 4/6, not 4/8. Same number of parts, different sizes.")
  (hint "Write 2/3 with 4 on top."))
```

```check
(fraction
  (ask "Write" (math "1/4") "with the numerator 3.")
  (answer 3 12) (true "1/4 = 3/12")
  (wrong-if (3 4) "You changed only the numerator. Multiply the 4 by 3 as well.")
  (wrong-if (3 6) "3/6 adds 2 to the top and the bottom. Multiply both by 3 instead.")
  (hint "1 × 3 = 3. Do the same to the 4."))
```

---

```check
(choice
  (ask "Which is greater:" (math "3/5") "or" (math "6/12") "?")
  (right "3/5" (true "3/5 > 6/12"))
  (wrong "6/12"
    "6/12 has bigger numbers, but 3/5 = 6/10. Tenths are bigger than twelfths.")
  (wrong "They are equal"
    "3/5 = 6/10, and 6/10 is more than 6/12.")
  (hint "Write 3/5 with 6 on top."))
```

```check
(choice
  (ask "With a common numerator, which fraction is greater?")
  (right "The one with the smaller denominator")
  (wrong "The one with the bigger denominator"
    "A bigger denominator means more parts in the whole, so each part is smaller.")
  (wrong "They are always equal"
    "They have the same number of parts, but the parts can differ in size.")
  (hint "Think of 1/3 and 1/8 of the same bar."))
```

So: write both fractions with a common numerator. Then the smaller
denominator gives the greater fraction.

# Lecture

## Another way

Last time, you made the parts the same size, with a common denominator. There is another way.

You can make the number of parts the same instead.

Then only the size of the parts is different. And sizes are easy to compare.

```figure
(still
  (frac-bar-at 80 40 200 34 5 2 'warm)
  (math 45 63 "2/5" 18)
  (frac-bar-at 80 110 200 34 12 4 'cool)
  (math 45 133 "4/12" 18))
(if (>= (said) 1) (text 160 182 "the same number of parts" 'centre 'body))
(if (>= (said) 2) (text 160 208 "then compare the sizes" 'centre 'body 'bold))
```

---

## The same number on top

Compare 2 fifths and 4 twelfths. The numerators are 2 and 4.

4 is a multiple of 2. So cut each fifth into 2 equal parts. Now 2 fifths is 4 tenths.

Both fractions now have 4 on top. When two fractions have the same numerator, it is a common numerator.

```figure
(define n (if (>= (said) 1) 2 1))
(still
  (frac-bar-at 80 110 200 34 12 4 'cool)
  (math 45 133 "4/12" 18))
(m4p2-bar 80 40 200 34 2 5 n 'warm)
(math 45 63 (if (>= (said) 1) "4/10" "2/5") 18)
(if (= (said) 0) (text 160 185 "numerators: 2 and 4" 'centre 'body))
(if (>= (said) 1) (text 160 185 "2 × 2 = 4 and 5 × 2 = 10" 'centre 'body))
(if (>= (said) 2) (text 160 210 "common numerator: 4" 'centre 'body 'bold))
```

---

## Bigger parts win

Now both have 4 parts. But a tenth is bigger than a twelfth.

So 4 tenths reach farther along the bar than 4 twelfths.

That makes 4 tenths greater. So 2 fifths is greater than 4 twelfths.

```figure
(still
  (frac-bar-at 80 40 200 34 10 4 'warm)
  (math 45 63 "4/10" 18)
  (frac-bar-at 80 110 200 34 12 4 'cool)
  (math 45 133 "4/12" 18))
(if (= (said) 0)
  (begin
    (frame 80 40 20 34 'ink 3)
    (frame 80 110 17 34 'ink 3)
    (text 160 185 "a tenth is bigger than a twelfth" 'centre 'small)))
(if (>= (said) 1)
  (begin
    (line 160 32 160 82 'ink 2)
    (line 147 102 147 152 'ink 2)
    (text 160 182 "4 tenths reach farther" 'centre 'body)))
(if (>= (said) 2) (math 160 212 "2/5 > 4/12" 24))
```

---

## Look at the denominators

With a common numerator, look at the denominators.

A smaller denominator means fewer parts in the whole. So each part is bigger.

So the fraction with the smaller denominator is greater.

```figure
(frac-bar-at 80 30 200 30 3 1 'warm)
(math 45 51 "1/3" 18)
(if (>= (said) 1)
  (begin
    (frac-bar-at 80 85 200 30 5 1 'warm)
    (math 45 106 "1/5" 18)
    (frac-bar-at 80 140 200 30 8 1 'warm)
    (math 45 161 "1/8" 18)))
(if (>= (said) 2) (text 160 205 "smaller denominator: bigger parts" 'centre 'small 'bold))
```

---

## When to use it

A common numerator is quick when one numerator is a multiple of the other.

Compare 3 fourths and 6 tenths. 6 is a multiple of 3.

Multiply the top and the bottom of 3 fourths by 2. You get 6 eighths.

Now compare 6 eighths and 6 tenths. Eighths are bigger, so 3 fourths is greater than 6 tenths.

```figure
(define n (if (>= (said) 2) 2 1))
(m4p2-bar 80 40 200 34 3 4 n 'warm)
(math 45 63 (if (>= (said) 2) "6/8" "3/4") 18)
(if (>= (said) 1)
  (begin
    (frac-bar-at 80 110 200 34 10 6 'cool)
    (math 45 133 "6/10" 18)))
(if (= (said) 0) (text 160 190 "is one numerator a multiple?" 'centre 'body))
(if (= (said) 1) (text 160 190 "6 = 3 × 2" 'centre 'body))
(if (>= (said) 2) (math 100 205 "3/4 = 6/8" 22))
(if (>= (said) 3) (math 225 205 "6/8 > 6/10" 22))
```

---

## A common mistake

Here is a slip people make. They see a bigger denominator and think the fraction is bigger.

Compare 2 thirds and 2 fifths. Some people say 2 fifths, because 5 is more than 3.

But 5 parts in the whole makes each part smaller. A fifth is smaller than a third.

So 2 thirds reach farther. 2 thirds is the greater fraction.

```figure
(still
  (frac-bar-at 80 40 200 34 3 2 'warm)
  (math 45 63 "2/3" 18)
  (frac-bar-at 80 110 200 34 5 2 'cool)
  (math 45 133 "2/5" 18))
(if (= (said) 1) (text 160 185 "5 > 3, so 2/5 is more?" 'centre 'body))
(if (>= (said) 2)
  (begin
    (frame 80 40 67 34 'ink 3)
    (frame 80 110 40 34 'ink 3)
    (text 160 182 "a fifth is smaller than a third" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (line 213 32 213 82 'ink 2)
    (line 160 102 160 152 'ink 2)
    (math 160 214 "2/3 > 2/5" 22)))
```

---

## An example, slowly

Let's compare 1 half and 3 eighths of the same rope.

3 is a multiple of 1. So multiply the top and the bottom of 1 half by 3.

1 times 3 is 3, and 2 times 3 is 6. So 1 half is 3 sixths.

Now compare 3 sixths and 3 eighths. Sixths are bigger than eighths.

So 3 sixths is greater. That means 1 half is greater than 3 eighths.

```figure
(define n (if (>= (said) 2) 3 1))
(still
  (frac-bar-at 80 110 200 34 8 3 'cool)
  (math 45 133 "3/8" 18))
(m4p2-bar 80 40 200 34 1 2 n 'warm)
(math 45 63 (if (>= (said) 2) "3/6" "1/2") 18)
(if (= (said) 1) (text 160 190 "× 3, top and bottom" 'centre 'body))
(if (= (said) 2) (math 160 205 "1/2 = 3/6" 22))
(if (>= (said) 3)
  (begin
    (line 180 32 180 82 'ink 2)
    (line 155 102 155 152 'ink 2)))
(if (= (said) 3) (text 160 190 "sixths are bigger than eighths" 'centre 'small))
(if (>= (said) 4) (math 160 205 "1/2 > 3/8" 24))
```

---

## Which way is quicker?

Why not use a common denominator for 2 fifths and 4 twelfths?

You would need a multiple of both 5 and 12. The first one is 60. That means sixtieths!

The numerators, 2 and 4, are much easier. So here, a common numerator is quicker.

```figure
(still
  (math 110 55 "2/5" 22)
  (text 160 50 "and" 'centre 'body)
  (math 210 55 "4/12" 22))
(if (>= (said) 1)
  (begin
    (text 160 100 "a multiple of 5 and 12: 60" 'centre 'body)
    (text 160 125 "sixtieths: hard!" 'centre 'small)))
(if (>= (said) 2) (text 160 180 "numerators 2 and 4: easy" 'centre 'body 'bold))
```

---

## In short

To use a common numerator, write both fractions with the same number on top.

Multiply the top and the bottom by the same number.

Then the smaller denominator has bigger parts, so its fraction is greater. Next, you will practice.

```figure
(still
  (m4p2-bar 80 40 200 34 2 5 2 'warm)
  (math 45 63 "4/10" 18)
  (frac-bar-at 80 110 200 34 12 4 'cool)
  (math 45 133 "4/12" 18))
(if (>= (said) 1) (text 160 185 "top and bottom: same number" 'centre 'small))
(if (>= (said) 2) (text 160 208 "smaller denominator wins" 'centre 'body 'bold))
```
