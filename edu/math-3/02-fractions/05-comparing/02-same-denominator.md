# Same denominator

```lesson
(objective "Compare two fractions with the same denominator.")
(standards "3.NF.A.3d")
(minutes 20)
```

When two fractions have the same denominator, the parts are the same
size. Then the fraction with more parts is greater.

$$ 3/4 > 2/4 $$

The sign > means "is greater than". The sign < means "is less than".
The open side faces the greater number.

```figure
(define a (slider 'a 1 8 5 "Top" 1))
(define c (slider 'c 1 8 3 "Bottom" 1))
(frac-bar 0 8 a 'warm (fr-s a 8))
(frac-bar 1 8 c 'cool (fr-s c 8))
(math 160 170 (string-append (fr-s a 8) (cond ((> a c) " > ") ((< a c) " < ") (else " = ")) (fr-s c 8)) 26)
(caption "Two strips of the same length, both in eighths.")
```

```check
(choice
  (ask "Which is greater:" (math "3/8") "or" (math "5/8") "?")
  (right "5/8" (true "5/8 > 3/8"))
  (wrong "3/8" (false "3/8 > 5/8")
    "Both are eighths, so every part is the same size. 5 parts are more than 3 parts.")
  (wrong "They are equal" (false "3/8 = 5/8")
    "The parts are the same size, but there are more of them in 5/8. So 5/8 is greater.")
  (hint "Set the sliders to 3 and 5. Which strip has more shaded?"))
```

---

## Writing it with a sign

Write the fractions with >, < or = between them. Read it from
left to right: "$2/6 < 5/6$" says "2 sixths is less than 5 sixths".

```check
(choice
  (ask "Which is true?")
  (right "2/6 < 5/6" (true "2/6 < 5/6"))
  (wrong "2/6 > 5/6" (false "2/6 > 5/6")
    "The open side of > faces the greater number. 5/6 is greater, so the open side must face 5/6.")
  (wrong "2/6 = 5/6" (false "2/6 = 5/6")
    "The parts are the same size, but 5 parts are more than 2. They are not equal.")
  (hint "Which has more sixths?"))
```

---

## Worked example

```example
(example
(problem "Compare 1/3 and 2/3.")
(step "Same denominator: both are thirds, so the parts are the same size.")
(step "2 parts are more than 1 part.")
(answer "2/3 > 1/3, or 1/3 < 2/3."))
```

```example
(example
(problem "Compare 7/8 and 4/8.")
(step "Same denominator: both are eighths.")
(step (choice (ask "Which has more parts?")
  (right "7/8")
  (wrong "4/8"
    "4 parts are fewer than 7 parts of the same size.")))
(answer "7/8 > 4/8."))
```

---

## Practice

```check
(choice
  (ask "Which sign makes this true?" (math "3/4") "?" (math "1/4"))
  (right ">" (true "3/4 > 1/4"))
  (wrong "<" (false "3/4 < 1/4")
    "3 fourths are more than 1 fourth. The open side faces the greater number, 3/4.")
  (wrong "=" (false "3/4 = 1/4")
    "The parts are the same size, but 3 is more than 1. They are not equal.")
  (hint "Both are fourths. Which has more?"))
```

```check
(fraction
  (ask "Write a fraction in sixths that is greater than" (math "4/6") "but less than 1 whole.")
  (answer 5 6) (true "4/6 < 5/6") (true "5/6 < 1")
  (wrong-if (3 6) "3/6 is less than 4/6. You need more sixths, but fewer than 6.")
  (wrong-if (6 6) "6/6 is the whole. The question asks for less than 1 whole.")
  (hint "Count on from 4 sixths, but stop before 6 sixths."))
```

---

```check
(choice
  (ask "Lily paints" (math "2/8") "of a fence. Ben paints" (math "5/8") "of the same fence. Who paints more?")
  (right "Ben" (true "5/8 > 2/8"))
  (wrong "Lily" (false "2/8 > 5/8")
    "Both are eighths of the same fence, so the parts are the same size. Ben paints 5 parts and Lily 2.")
  (hint "Same fence, same denominator. Compare the numerators."))
```

So: with the same denominator, the fraction with the greater
numerator is greater.

# Lecture

## Two strips in eighths

Here are 2 strips. They are the same length, so the wholes are the same.

Both strips are cut into 8 equal parts. Each part is 1 eighth.

The top strip has 3 eighths shaded. The bottom strip has 5 eighths shaded.

Which is more? The bottom strip has more shaded.

```figure
(define n (if (>= (said) 1) 8 1))
(frac-bar-at 80 40 216 30 n (if (>= (said) 2) 3 0) 'warm)
(frac-bar-at 80 110 216 30 n (if (>= (said) 2) 5 0) 'cool)
(if (>= (said) 2)
  (begin
    (math 44 61 "3/8" 22)
    (math 44 131 "5/8" 22)))
(text 188 180 "the same length" 'centre 'small)
(if (>= (said) 3) (text 188 206 "5/8 is more" 'centre 'body 'bold))
```

---

## The same size parts

Both fractions have the same denominator, 8. The denominator tells you the size of the parts.

So every part on both strips is the same size. 1 eighth on top matches 1 eighth below.

Then you only need to count the parts. The numerator counts them.

The top has 3 parts. The bottom has 5 parts. 5 parts are more than 3 parts of the same size.

```figure
(still
  (frac-bar-at 80 40 216 30 8 3 'warm)
  (frac-bar-at 80 110 216 30 8 5 'cool)
  (math 44 61 "3/8" 22)
  (math 44 131 "5/8" 22))
(if (>= (said) 1)
  (begin
    (frame 77 37 33 36 'ink 3)
    (frame 77 107 33 36 'ink 3)
    (text 188 186 "each part is 1/8" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (for-range 0 3 (lambda (i) (text (+ 93.5 (* 27 i)) 87 (+ i 1) 'centre 'small)))
    (for-range 0 5 (lambda (i) (text (+ 93.5 (* 27 i)) 157 (+ i 1) 'centre 'small)))))
(if (>= (said) 3) (text 188 210 "5 parts > 3 parts" 'centre 'body 'bold))
```

---

## Two signs

To write a comparison, you use a sign. The sign > means "is greater than".

The sign < means "is less than".

The open side always faces the greater number. The point faces the smaller one.

So 5 eighths is greater than 3 eighths. You write it like this.

```figure
(still
  (math 100 90 ">" 40)
  (text 100 125 "is greater than" 'centre 'small))
(if (>= (said) 1)
  (begin
    (math 220 90 "<" 40)
    (text 220 125 "is less than" 'centre 'small)))
(if (>= (said) 2) (text 160 150 "the open side faces the greater" 'centre 'small 'bold))
(if (>= (said) 3) (math 160 205 "5/8 > 3/8" 26))
```

---

## Read it both ways

You can turn it around. 3 eighths is less than 5 eighths.

Read the sign from left to right, like words. This one says, "2 sixths is less than 5 sixths."

Both ways are right. Just make sure the open side faces the greater fraction.

```figure
(still
  (math 160 70 "5/8 > 3/8" 26)
  (math 160 125 "3/8 < 5/8" 26))
(if (>= (said) 1)
  (begin
    (math 160 180 "2/6 < 5/6" 26)
    (text 160 210 "2 sixths is less than 5 sixths" 'centre 'small)))
```

---

## A slip to watch for

Some people say, "Both are eighths, so they are equal."

But the same denominator only means the parts are the same size. It does not mean the same number of parts.

Another slip is a sign that points the wrong way. Always check that the open side faces the greater fraction.

```figure
(still (math 160 70 "3/8 = 5/8" 26))
(if (>= (said) 1)
  (begin
    (line 112 40 208 76 'ink 3)
    (text 160 106 "same size parts, not the same number" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (math 160 165 "3/8 > 5/8" 26)
    (line 112 135 208 171 'ink 3)
    (text 160 202 "the open side faces 5/8" 'centre 'small 'bold)))
```

---

## Up to 1 whole

Here is a strip in sixths. 4 sixths are shaded.

Shade 1 more part. Now 5 sixths are shaded. So 5 sixths is greater than 4 sixths.

Shade 1 more, and all 6 sixths are shaded. That is the whole strip, 1 whole.

So 5 sixths sits in between. It is more than 4 sixths, but less than 1 whole.

```figure
(define k (if (= (said) 3) 5 (+ 4 (min (said) 2))))
(frac-bar-at 52 50 216 40 6 k 'warm)
(math 140 150 (fr-s k 6) 26)
(if (= (said) 2) (text 160 146 "= 1 whole" 'left 'body))
(if (>= (said) 3) (math 160 205 "4/6 < 5/6 < 1" 24))
```

---

## An example, slowly

Lily paints 2 eighths of a fence. Ben paints 5 eighths of the same fence. Who paints more?

First, check the whole. It is the same fence. Good.

Next, check the denominators. Both are eighths, so the parts are the same size.

Now compare the numerators. 5 is more than 2.

So Ben paints more. 5 eighths is greater than 2 eighths.

```figure
(still
  (for-range 0 8
    (lambda (i)
      (let ((x (+ 40 (* 30 i))))
        (ms-shape (list x 70 (+ x 13) 56 (+ x 26) 70 (+ x 26) 150 x 150)
                  (cond ((< i 2) 'warm) ((< i 7) 'cool) (else #f))))))
  (text 68 170 "Lily: 2/8" 'centre 'small)
  (text 173 170 "Ben: 5/8" 'centre 'small))
(if (>= (said) 1) (text 160 36 "the same fence" 'centre 'small))
(if (>= (said) 2) (text 160 192 "both eighths: same size parts" 'centre 'small))
(if (>= (said) 3) (text 90 214 "5 > 2" 'centre 'body))
(if (>= (said) 4) (text 220 214 "Ben paints more" 'centre 'body 'bold))
```

---

## On a running track

You can see this on a running track. A coach marks 1 lap into 4 equal parts.

Nia runs 3 fourths of the lap. Oz runs 2 fourths of the same lap.

The parts are the same size. So count them: 3 fourths is greater than 2 fourths. Nia runs farther.

```figure
(define (track cx)
  (ring cx 105 50 'ink 1)
  (for-range 0 4
    (lambda (i)
      (let ((d (deg->rad (- 90 (* 90 i)))))
        (line (+ cx (* 43 (cos d))) (- 105 (* 43 (sin d)))
              (+ cx (* 57 (cos d))) (- 105 (* 57 (sin d))) 'ink 2)))))
(still (track 90) (track 230))
(if (>= (said) 1)
  (begin
    (arc 90 105 50 -180 90 'warm 6)
    (arc 230 105 50 -90 90 'cool 6)
    (text 90 36 "Nia" 'centre 'body)
    (text 230 36 "Oz" 'centre 'body)
    (text 90 186 "3/4 of a lap" 'centre 'small)
    (text 230 186 "2/4 of a lap" 'centre 'small)))
(if (>= (said) 2) (text 160 212 "3/4 > 2/4" 'centre 'body 'bold))
```

---

## In short

When the denominators are the same, the parts are the same size.

Then the fraction with more parts is greater. That is the one with the greater numerator.

Write it with > or <. The open side faces the greater fraction.

```figure
(still
  (frac-bar-at 80 40 216 30 4 3 'warm)
  (frac-bar-at 80 90 216 30 4 2 'cool)
  (math 44 61 "3/4" 22)
  (math 44 111 "2/4" 22))
(if (>= (said) 1) (text 160 150 "more parts: greater" 'centre 'body))
(if (>= (said) 2) (math 160 205 "3/4 > 2/4" 26))
```
