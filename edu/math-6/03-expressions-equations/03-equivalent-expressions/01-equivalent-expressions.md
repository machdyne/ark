# Equivalent expressions

```lesson
(objective "Explain that two expressions are equivalent when they have the same value for every value of the variable, such as y + y + y and 3y.")
(standards "6.EE.A.4")
(minutes 20)
(keywords "equivalent expressions")
```

You can tell when two expressions always name the same number, even
though they look different.

$y + y + y$ adds three y's. $3y$ is 3 times y. Three y's added is the
same as 3 times y, whatever number y is.

```figure
(define y (slider 'y 1 6 4 "y" 1))
(m6p3-table 30 40 80 46
  (list (list "y" "1" "2" "5" (fmt y 0))
        (list "y + y + y" "3" "6" "15" (fmt (* 3 y) 0))
        (list "3y" "3" "6" "15" (fmt (* 3 y) 0))))
(m6p3-tape 40 150 240 30 3 "y" "y + y + y = 3y")
(caption "The two rows match for every y")
```

```check
(number
  (ask "Evaluate both y + y + y and 3y for y = 7. What value do they both have?")
  (answer 21) (from "7 + 7 + 7") (true "7 + 7 + 7 = 3 * 7")
  (wrong-if 10 "10 is 3 + 7. 3y is 3 times y: 3 · 7.")
  (hint "7 + 7 + 7 = ?"))
```

---

## Same value for every value

**Equivalent expressions** are expressions that have the same value
for every value of the variable. $y + y + y$ and $3y$ are equivalent.

It is not enough that they match for one value. They must match for
every number you could put in place of the variable.

```check
(choice
  (ask "Which expression is equivalent to" (math "n + n + n + n") "?")
  (right "4n")
  (wrong "n + 4" "n + 4 adds 4 once. n + n + n + n adds four n's: 4 times n.")
  (wrong "n^4" "n to the 4th power multiplies four n's. Here four n's are added.")
  (hint "Four n's added is how many times n?"))
```

---

## Equal once is not enough

$2x$ and $x + 2$ have the same value when $x = 2$: both are 4.

But for $x = 5$, $2x = 10$ and $x + 2 = 7$. So they are not
equivalent.

```check
(choice
  (ask "Are 2x and x + 2 equivalent expressions?")
  (right "No: they differ for x = 5, so they are not equal for every x." (true "2 * 5 != 5 + 2"))
  (wrong "Yes: for x = 2 both are 4." "They match for x = 2, but not for x = 5. Equivalent expressions match for every value.")
  (wrong "Yes: both have a 2 and an x." "Using the same numbers and letters does not make them equal. 2x doubles x; x + 2 adds 2.")
  (hint "Try x = 5 in both."))
```

---

## Worked example

```example
(example
  (problem "Are $a + a$ and $2a$ equivalent?")
  (step "$a + a$ is two a's added.")
  (step "Two a's added is 2 times a, for any number a.")
  (step "Check one value: for $a = 6$, $6 + 6 = 12$ and $2 * 6 = 12$.")
  (answer "Yes: $a + a$ and $2a$ are equivalent."))
```

Now you finish one: are $m + m + m$ and $m^3$ equivalent? Try $m = 2$.

```check
(choice
  (ask "For m = 2, m + m + m = 6. What is m cubed for m = 2, and are they equivalent?")
  (right "8, so they are not equivalent" (true "2^3 = 8") (true "2 + 2 + 2 = 6"))
  (wrong "6, so they are equivalent" (false "2^3 = 6")
    "2 cubed is 2 · 2 · 2 = 8, not 2 · 3. Adding three m's is 3m, not m cubed.")
  (hint "2 · 2 · 2 = ?"))
```

---

## Practice

```check
(choice
  (ask "Which pair are equivalent expressions?")
  (right "k + k + k + k + k and 5k")
  (wrong "5k and k + 5" "For k = 1, 5k = 5 but k + 5 = 6. They are not equal for every k.")
  (wrong "5k and k^5" "For k = 2, 5k = 10 but 2 to the 5th power is 32.")
  (hint "Which pair adds the same thing as it multiplies?"))
```

```check
(number
  (ask "6t is equivalent to t + t + t + t + t + t. What is the value of both for t = 1.5?")
  (answer 9) (from "6 * 1.5")
  (wrong-if 7.5 "7.5 is 6 + 1.5. 6t is 6 times t.")
  (hint "6 · 1.5."))
```

---

```check
(choice
  (ask "Two expressions have the same value for x = 0 and x = 1. What can you say?")
  (right "They might not be equivalent: they must match for every x.")
  (wrong "They are equivalent." "Two values are not every value. x squared and x match for 0 and 1, but not for 2.")
  (wrong "They are not equivalent." "They could still be equivalent. You need a reason that works for every x.")
  (hint "Equivalent is about every value of x."))
```

So: equivalent expressions have the same value for every value of the variable, such as $y + y + y$ and $3y$.

# Lecture

## Two ways to write it

Three bags each hold the same number of marbles. Call that number y.

Sam writes the total as y plus y plus y. Lee writes it as 3y.

They look different. But do they always give the same number? That is
the question of this lesson.

```figure
(for-range 0 3 (lambda (i)
  (frame (+ 50 (* 80 i)) 50 60 50 'ink 1.5)
  (text (+ 80 (* 80 i)) 82 "y" 'centre 'big 'bold)))
(if (>= (said) 1)
  (begin
    (text 160 140 "Sam:  y + y + y" 'centre 'body)
    (text 160 165 "Lee:  3y" 'centre 'body)))
(if (>= (said) 2) (text 160 210 "always the same?" 'centre 'body 'bold))
```

---

## Try some numbers

Try y equal to 1. Sam gets 1 plus 1 plus 1, which is 3. Lee gets 3
times 1, also 3.

Try 2: both get 6. Try 5: both get 15.

Whatever number you try, the two rows match.

```figure
(define y (if (>= (said) 2) (+ 1 (modulo (floor (seconds)) 9)) (if (>= (said) 1) 5 1)))
(still
  (frame 30 50 260 84 'ink 1)
  (line 110 50 110 134 'ink 1)
  (line 30 78 290 78 'ink 1)
  (line 30 106 290 106 'ink 1)
  (text 70 69 "y" 'centre 'body)
  (text 70 97 "y + y + y" 'centre 'small)
  (text 70 125 "3y" 'centre 'body)
  (text 140 69 "1" 'centre 'body) (text 180 69 "2" 'centre 'body) (text 220 69 "5" 'centre 'body)
  (text 140 97 "3" 'centre 'body) (text 180 97 "6" 'centre 'body) (text 220 97 "15" 'centre 'body)
  (text 140 125 "3" 'centre 'body) (text 180 125 "6" 'centre 'body) (text 220 125 "15" 'centre 'body))
(text 262 69 (fmt y 0) 'centre 'body 'bold)
(text 262 97 (fmt (* 3 y) 0) 'centre 'body 'bold)
(text 262 125 (fmt (* 3 y) 0) 'centre 'body 'bold)
(if (>= (said) 2) (text 160 160 "the rows match" 'centre 'body 'bold))
```

---

## Why they always match

Trying numbers shows a pattern. But why does it always work?

Because 3 times a number means 3 of that number, added. That is what
multiplying means.

So three y's added is 3 times y, whatever y is. The tape shows it: three
equal parts, each y.

```figure
(define t (seconds))
(define w (+ 180 (* 60 (sin (* 0.8 t)))))
(m6p3-tape (- 160 (/ w 2)) 80 w 34 3 "y" "")
(if (>= (said) 1) (text 160 150 "3 times y = 3 y's added" 'centre 'small))
(if (>= (said) 2) (text 160 190 "y + y + y = 3y" 'centre 'big 'bold))
```

---

## Equivalent expressions

Two expressions that have the same value for every value of the
variable are called equivalent.

y plus y plus y and 3y are equivalent.

Every value matters. It is not enough for them to match once.

```figure
(text 160 50 "equivalent expressions:" 'centre 'body 'bold)
(text 160 75 "the same value for every value" 'centre 'small)
(if (>= (said) 1) (text 160 130 "y + y + y   and   3y" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 190 "every value, not just one" 'centre 'small 'bold))
```

---

## Equal once is not enough

Look at 2x and x plus 2. When x is 2, both are 4. They match!

But try x equal to 5. 2x is 10, and x plus 2 is 7. They do not match.

So 2x and x plus 2 are not equivalent. One value where they differ is
enough to show it.

```figure
(define x (if (>= (said) 1) 5 2))
(still
  (frame 90 40 140 84 'ink 1)
  (line 160 40 160 124 'ink 1)
  (line 90 68 230 68 'ink 1)
  (line 90 96 230 96 'ink 1)
  (text 125 59 "x" 'centre 'body)
  (text 125 87 "2x" 'centre 'body)
  (text 125 115 "x + 2" 'centre 'body))
(text 195 59 (fmt x 0) 'centre 'body)
(text 195 87 (fmt (* 2 x) 0) 'centre 'body)
(text 195 115 (fmt (+ x 2) 0) 'centre 'body)
(if (= (said) 0) (text 160 160 "4 and 4: a match" 'centre 'body))
(if (>= (said) 1) (text 160 160 "10 and 7: no match" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 200 "not equivalent" 'centre 'big 'bold))
```

---

## Adding or multiplying?

Some pairs look alike but do different things. m plus m plus m adds
three m's. m cubed multiplies three m's.

Try m equal to 2. m plus m plus m is 6. m cubed is 2 times 2 times 2,
which is 8.

So they are not equivalent. Adding three m's gives 3m, not m cubed.

```figure
(text 160 50 "m + m + m        m^3" 'centre 'body 'bold)
(if (>= (said) 0)
  (begin
    (text 110 80 "adds" 'centre 'small)
    (text 230 80 "multiplies" 'centre 'small)))
(if (>= (said) 1)
  (begin
    (text 110 130 "2 + 2 + 2 = 6" 'centre 'small)
    (text 230 130 "2 x 2 x 2 = 8" 'centre 'small)))
(if (>= (said) 2) (text 160 190 "m + m + m = 3m" 'centre 'body 'bold))
```

---

## Two matches are not enough either

Here is a tricky one. x squared and x match when x is 0. They match
again when x is 1.

But when x is 2, x squared is 4, and x is 2. So they are not
equivalent.

You need a reason that works for every number. A few tries can only
show that two expressions are different.

```figure
(define x (if (>= (said) 1) 2 (if (< (modulo (seconds) 3) 1.5) 0 1)))
(m6p3-table 50 50 90 60
  (list (list "x" (fmt x 0))
        (list "x squared" (fmt (* x x) 0))
        (list "x" (fmt x 0))))
(if (>= (said) 1) (text 160 160 "4 and 2: different" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 200 "you need a reason" 'centre 'small 'bold))
```

---

## An example, slowly

Are a plus a and 2a equivalent?

a plus a is two a's added. Two a's added is 2 times a, for any number
a. That is the reason.

Check one value, too. For a equal to 6, 6 plus 6 is 12, and 2 times 6
is 12.

So yes: a plus a and 2a are equivalent.

```figure
(text 160 40 "a + a  and  2a ?" 'centre 'big 'bold)
(if (>= (said) 1) (m6p3-tape 80 70 160 30 2 "a" "two a's added = 2a"))
(if (>= (said) 2) (text 160 150 "a = 6:  6 + 6 = 12,  2 x 6 = 12" 'centre 'small))
(if (>= (said) 3) (text 160 195 "equivalent" 'centre 'big 'bold))
```

---

## In short

Equivalent expressions have the same value for every value of the
variable.

y plus y plus y and 3y are equivalent, because 3 times y means three y's
added.

Matching for one or two values is not enough. But one value where they
differ shows they are not equivalent.

```figure
(text 160 50 "the same value, every value" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 100 "y + y + y = 3y" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 160 "one mismatch: not equivalent" 'centre 'small))
```
