# Comparing with a half

```lesson
(objective "Tell whether a fraction is less than, equal to or greater than 1/2 by comparing its numerator with half its denominator.")
(standards "4.NF.A.2")
(minutes 20)
(keywords "benchmark fraction")
```

You can tell quickly whether a fraction is more or less than a half.

A **benchmark fraction** is a fraction you know well, such as $1/2$.
You compare other fractions with it. The whole numbers 0 and 1 are
used the same way.

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 4, 4.NF.A.2: comparing with a benchmark fraction such as 1/2")
```

Move the point along the line in eighths. Is it before or after $1/2$?

```figure
(define k (slider 'k 0 8 3 "Eighths" 1))
(m4p2-line 30 290 110 1 8 'frac)
(line 160 82 160 124 'ink 2.5)
(math 160 66 "1/2" 18)
(nl-mark (/ k 8) 'warm)
(label 160 200 (cond ((< k 4) "less than 1/2") ((= k 4) "equal to 1/2") (else "greater than 1/2")) 'body 'bold)
```

```check
(choice
  (ask "Is" (math "3/8") "less than or greater than" (math "1/2") "?")
  (right "Less than 1/2" (true "3/8 < 1/2"))
  (wrong "Greater than 1/2" (false "3/8 > 1/2")
    "8 is a big number, but eighths are small. 3/8 is before the middle of the line, so it is less.")
  (hint "Set the slider to 3. Is the point before or after 1/2?"))
```

---

## Half the denominator

$1/2 = 4/8$, because 4 is half of 8. So compare the numerator with half
the denominator:

- numerator less than half: less than $1/2$;
- numerator equal to half: equal to $1/2$;
- numerator more than half: greater than $1/2$.

$5/8$: half of 8 is 4, and 5 is more than 4. So $5/8 > 1/2$.

```check
(choice (several)
  (ask "Which fractions are greater than" (math "1/2") "? Choose all.")
  (right "4/6" (true "4/6 > 1/2"))
  (right "7/12" (true "7/12 > 1/2"))
  (wrong "2/5" (false "2/5 > 1/2")
    "Half of 5 is 2 and a half. 2 is less than that, so 2/5 is less than 1/2.")
  (wrong "4/10" (false "4/10 > 1/2")
    "Half of 10 is 5. 4 is less than 5, so 4/10 is less than 1/2.")
  (hint "For each one, find half the denominator. Is the numerator more?"))
```

---

## Odd denominators

Half of 5 is 2 and a half. So $2/5$ is less than $1/2$, and $3/5$ is
more. No number of fifths is exactly $1/2$. The same is true of thirds:
$1/3 < 1/2 < 2/3$.

```check
(choice
  (ask "Is" (math "3/5") "less than, equal to or greater than" (math "1/2") "?")
  (right "Greater than 1/2" (true "3/5 > 1/2"))
  (wrong "Equal to 1/2" (false "3/5 = 1/2")
    "Half of 5 is 2 and a half, not 3. 3 is more than that, so 3/5 is a little more than 1/2.")
  (wrong "Less than 1/2" (false "3/5 < 1/2")
    "3 fifths is more than half of 5 fifths. 3/5 > 1/2.")
  (hint "Half of 5 is 2 and a half. Is 3 more or less?"))
```

---

## Exactly a half

When the numerator is exactly half the denominator, the fraction equals
$1/2$: $3/6$, $5/10$ and $6/12$ all equal $1/2$.

```check
(number
  (ask "?/10 = 1/2")
  (answer 5) (from "10 / 2") (true "5/10 = 1/2")
  (wrong-if 2 "2/10 is much less than a half. Half of 10 is 5.")
  (wrong-if 1 "1/10 is not 1/2: the parts are tenths. Half of 10 tenths is 5 tenths.")
  (hint "What is half of 10?"))
```

---

## Worked example

```example
(example
  (problem "Is 5/12 less than, equal to or greater than 1/2?")
  (step "Half of 12 is 6. So 1/2 = 6/12.")
  (step "5 is less than 6.")
  (step "5/12 has fewer twelfths than 6/12.")
  (answer "5/12 < 1/2."))
```

```example
(example
  (problem "Is 7/10 less than, equal to or greater than 1/2?")
  (step "Half of 10 is 5. So 1/2 = 5/10.")
  (step (choice (ask "Is 7 more or less than 5?")
    (right "More, so 7/10 > 1/2")
    (wrong "Less, so 7/10 < 1/2"
      "7 is more than 5. 7 tenths are more than 5 tenths, which is a half.")))
  (answer "7/10 > 1/2."))
```

---

## Practice

```check
(choice
  (ask "Which sign makes this true?" (math "4/8") "?" (math "1/2"))
  (right "=" (true "4/8 = 1/2"))
  (wrong ">" (false "4/8 > 1/2")
    "4/8 has bigger numbers, but its parts are small. 4 is exactly half of 8.")
  (wrong "<" (false "4/8 < 1/2")
    "4 is exactly half of 8, so 4/8 is exactly 1/2.")
  (hint "What is half of 8?"))
```

```check
(choice
  (ask "Which sign makes this true?" (math "2/3") "?" (math "1/2"))
  (right ">" (true "2/3 > 1/2"))
  (wrong "<" (false "2/3 < 1/2")
    "Half of 3 is 1 and a half. 2 is more than that, so 2/3 is more than 1/2.")
  (wrong "=" (false "2/3 = 1/2")
    "No number of thirds is exactly 1/2. 2/3 is more.")
  (hint "Half of 3 is 1 and a half."))
```

---

```check
(choice (several)
  (ask "Which fractions are less than" (math "1/2") "? Choose all.")
  (right "1/3" (true "1/3 < 1/2"))
  (right "5/12" (true "5/12 < 1/2"))
  (wrong "5/8" (false "5/8 < 1/2")
    "Half of 8 is 4. 5 is more than 4, so 5/8 is more than 1/2.")
  (wrong "3/6" (false "3/6 < 1/2")
    "Half of 6 is 3. So 3/6 is exactly 1/2, not less.")
  (hint "Compare each numerator with half its denominator."))
```

```check
(number
  (ask "?/12 = 1/2")
  (answer 6) (from "12 / 2") (true "6/12 = 1/2")
  (wrong-if 2 "That is 2/12, much less than a half. Half of 12 is 6.")
  (wrong-if 1 "1/12 is a small part. Half of 12 twelfths is 6 twelfths.")
  (hint "What is half of 12?"))
```

So: compare the numerator with half the denominator. That tells you
how the fraction compares with $1/2$.

# Lecture

## More than half?

A pizza is cut into 8 equal slices. You get 3 of them. Did you get more than half the pizza?

Half of the pizza is 4 slices. You got 3. So you got less than half.

Today you will learn a quick way to tell if any fraction is more or less than a half.

```figure
(still (frac-circle 160 95 70 8 3 'warm))
(if (>= (said) 1)
  (begin
    (line 160 20 160 170 'ink 2.5)
    (text 160 200 "half = 4 slices" 'centre 'body)
    (text 160 225 "3 slices: less than half" 'centre 'small 'bold)))
```

---

## A benchmark

A benchmark fraction is a fraction you know very well. One half is the most useful one.

You can hold other fractions up against it. Is this one more than a half, or less?

The whole numbers 0 and 1 work the same way. They are benchmarks too.

```figure
(m4p2-line 30 290 110 1 2 'none)
(text 30 135 "0" 'centre 'body)
(text 290 135 "1" 'centre 'body)
(math 160 140 "1/2" 18)
(if (>= (said) 1)
  (begin
    (text 95 80 "less" 'centre 'small)
    (text 225 80 "more" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (ring 30 110 8 'ink 1.5)
    (ring 290 110 8 'ink 1.5)))
(ring 160 110 8 'ink 2)
```

---

## Eighths on the line

Here is the line from 0 to 1, cut into eighths. The thick mark in the middle is one half.

Watch a point move along. Before the middle, it is less than a half. After the middle, it is more.

Right on the middle, at 4 eighths, it is exactly one half.

```figure
(define k (if (>= (said) 2) 4 (if (= (said) 1) (modulo (floor (seconds)) 9) 3)))
(m4p2-line 30 290 110 1 8 'frac)
(line 160 82 160 124 'ink 2.5)
(math 160 66 "1/2" 18)
(nl-mark (/ k 8) 'warm)
(if (>= (said) 1)
  (text 160 200 (cond ((< k 4) "less than 1/2") ((= k 4) "equal to 1/2") (else "greater than 1/2")) 'centre 'body 'bold))
```

---

## Half the denominator

Here is the quick way. Half of 8 is 4. So one half is the same as 4 eighths.

Now look at the numerator. If it is less than 4, the fraction is less than a half. If it is more than 4, the fraction is more than a half.

Try 5 eighths. 5 is more than 4. So 5 eighths is more than a half.

```figure
(define k (if (>= (said) 2) 5 4))
(frac-bar-at 40 50 240 40 8 k 'warm)
(line 160 40 160 100 'ink 2.5)
(text 160 32 "half" 'centre 'small)
(if (>= (said) 0) (text 160 130 "half of 8 = 4" 'centre 'body))
(if (>= (said) 1) (text 160 160 "numerator: more or less than 4?" 'centre 'small))
(if (>= (said) 2) (text 160 200 "5/8: 5 > 4, more than 1/2" 'centre 'body 'bold))
```

---

## Odd denominators

What about fifths? Half of 5 is 2 and a half. That is not a whole number.

So 2 fifths is a little less than a half. And 3 fifths is a little more.

No number of fifths is exactly a half. The same is true for thirds. One third is less than a half, and two thirds is more.

```figure
(still
  (frac-bar-at 40 50 240 40 5 0 'warm)
  (line 160 40 160 100 'ink 2.5)
  (text 160 32 "half" 'centre 'small))
(define k (if (>= (said) 1) (+ 2 (modulo (floor (/ (seconds) 1.5)) 2)) 0))
(if (> k 0) (frac-bar-at 40 50 240 40 5 k 'warm))
(line 160 40 160 100 'ink 2.5)
(text 160 130 "half of 5 = 2 and a half" 'centre 'body)
(if (>= (said) 1) (text 160 165 (if (= k 2) "2/5: less than 1/2" "3/5: more than 1/2") 'centre 'body 'bold))
(if (>= (said) 2) (text 160 205 "no fifths make exactly 1/2" 'centre 'small))
```

---

## Exactly a half

When the numerator is exactly half the denominator, the fraction is exactly one half.

3 sixths is a half, because 3 is half of 6. So is 5 tenths. So is 6 twelfths.

Look at the bars. The shading stops at the same place each time: right in the middle.

```figure
(frac-bar-at 40 40 240 30 6 3 'warm)
(text 34 60 "3/6" 'right 'small)
(if (>= (said) 1)
  (begin
    (frac-bar-at 40 90 240 30 10 5 'warm)
    (frac-bar-at 40 140 240 30 12 6 'warm)
    (text 34 110 "5/10" 'right 'small)
    (text 34 160 "6/12" 'right 'small)))
(if (>= (said) 2)
  (begin
    (line 160 30 160 180 'ink 2.5)
    (text 160 205 "all equal 1/2" 'centre 'body 'bold)))
```

---

## Big numbers, small parts

Here is a mistake people make. They think a fraction with big numbers must be big.

Take 4 eighths. The 4 and the 8 are bigger than the 1 and the 2 in one half. But 4 is exactly half of 8. So 4 eighths is the same as one half.

Big numbers just mean small parts. Always compare the numerator with half the denominator.

```figure
(frac-bar-at 40 50 240 40 2 1 'warm)
(text 160 110 "1/2" 'centre 'body)
(if (>= (said) 1)
  (begin
    (frac-bar-at 40 130 240 40 8 4 'warm)
    (text 160 190 "4/8 = 1/2" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 225 "big numbers, small parts" 'centre 'small))
```

---

## An example, slowly

Is 5 twelfths more or less than a half?

First, find half the denominator. Half of 12 is 6. So one half is 6 twelfths.

Now compare. 5 is less than 6.

So 5 twelfths is less than a half. It is just one twelfth short.

```figure
(define k (if (>= (said) 3) 5 (if (>= (said) 1) 6 0)))
(frac-bar-at 40 50 240 40 12 k 'warm)
(if (>= (said) 1)
  (begin
    (line 160 40 160 100 'ink 2.5)
    (text 160 130 "half of 12 = 6" 'centre 'body)))
(if (>= (said) 2) (text 160 165 "5 < 6" 'centre 'big))
(if (>= (said) 3) (text 160 205 "5/12 < 1/2" 'centre 'big 'bold))
```

---

## In short

To compare a fraction with one half, find half its denominator.

If the numerator is less, the fraction is less than a half. If it is equal, the fraction is a half. If it is more, the fraction is more than a half.

Next, you will practice with this quick test.

```figure
(text 160 50 "find half the denominator" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 160 100 "numerator less: < 1/2" 'centre 'body)
    (text 160 130 "numerator equal: = 1/2" 'centre 'body)
    (text 160 160 "numerator more: > 1/2" 'centre 'body)))
```
