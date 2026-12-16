# The same whole

```lesson
(objective "Explain why two fractions can be compared only when they are parts of the same whole.")
(standards "3.NF.A.3d")
(minutes 15)
```

You can compare two fractions only when they are parts of the same
whole, or of wholes the same size.

A fraction is a part of a whole. If the wholes are different sizes,
the parts are too. Move the slider to change the size of the second
pizza.

```figure
(define r (slider 'size 20 70 30 "Pizza B" 10))
(frac-circle 75 105 40 2 1 'warm)
(label 75 195 "1/2 of pizza A" 'small)
(frac-circle 225 105 r 4 1 'cool)
(label 225 195 "1/4 of pizza B" 'small)
(caption (if (= r 40) "Same size pizzas: 1/2 is more than 1/4." "The pizzas are different sizes."))
```

```check
(choice
  (ask "Make pizza B much bigger than pizza A. Can 1/4 of pizza B be more than 1/2 of pizza A?")
  (right "Yes: a part of a bigger whole can be bigger")
  (wrong "No: 1/2 is always more than 1/4"
    "1/2 is more than 1/4 only for the same whole. Move the slider: a fourth of a huge pizza beats half of a tiny one.")
  (hint "Move the slider all the way right. Compare the shaded parts."))
```

---

## Check the wholes first

Before you compare, ask: are the wholes the same? Look for words
like "the same size", "2 equal bars" or "the same ribbon".

```check
(choice
  (ask "Al eats" (math "2/3") "of a cake. Bo eats" (math "2/4") "of a cake. What must be true before you compare the fractions?")
  (right "The cakes are the same size")
  (wrong "The cakes are cut into the same number of parts"
    "The cakes can be cut in different ways: thirds and fourths. What must match is the size of the cakes.")
  (wrong "Nothing: just compare the fractions"
    "If one cake is much bigger, 2/4 of it could be more than 2/3 of a small one. The wholes must be the same size.")
  (hint "Think about a tiny cake and a huge cake."))
```

---

## Worked example

```example
(example
(problem "Eva drinks 1/2 of a small bottle. Ray drinks 1/3 of a big bottle. Eva says she drank more because 1/2 > 1/3. Is she sure to be right?")
(step "The fractions are parts of 2 different bottles.")
(step "The big bottle holds more, so 1/3 of it could be more than 1/2 of the small one.")
(answer "No. You cannot tell from the fractions, because the wholes are not the same."))
```

```example
(example
(problem "Two strips are the same length. Mo shades 3/8 of one. Kim shades 5/8 of the other. Can you compare the fractions?")
(step (choice (ask "Are the wholes the same?")
  (right "Yes: the strips are the same length")
  (wrong "No: Mo and Kim shade different amounts"
    "The amounts shaded are what you compare. The wholes, the strips, are the same length.")))
(answer "Yes. The wholes match, so you can compare 3/8 and 5/8."))
```

---

## Practice

```check
(choice
  (ask "Pia eats 1/4 of a large pizza. Ty eats 1/2 of a small pizza. Who ate more?")
  (right "You cannot tell: the pizzas are different sizes")
  (wrong "Ty, because 1/2 > 1/4"
    "1/2 > 1/4 is true for the same whole. These pizzas are different sizes, so the fractions alone cannot tell you.")
  (wrong "Pia, because 4 > 2"
    "A bigger denominator means smaller parts, not more. And the pizzas are not the same size anyway.")
  (hint "Are the 2 wholes the same?"))
```

---

```check
(choice
  (ask "Two ribbons are the same length. Ann cuts off 1/3 of hers. Dev cuts off 1/6 of his. Can you compare the pieces with the fractions?")
  (right "Yes: the ribbons are the same length")
  (wrong "No: 1/3 and 1/6 have different denominators"
    "Different denominators are fine. What matters is that the wholes, the 2 ribbons, are the same length.")
  (hint "Look at the wholes."))
```

So: compare fractions only when they are parts of the same whole, or
of wholes the same size.

# Lecture

## Two pizzas

Here are 2 pizzas. They are the same size.

Pizza A is cut in half. 1 half is shaded.

Pizza B is cut into fourths. 1 fourth is shaded.

The pizzas are the same size, so you can compare. 1 half is more than 1 fourth.

```figure
(still
  (label 75 44 "A" 'body 'bold)
  (label 225 44 "B" 'body 'bold))
(frac-circle 75 115 50 (if (>= (said) 1) 2 1) (if (>= (said) 1) 1 0) 'warm)
(frac-circle 225 115 50 (if (>= (said) 2) 4 1) (if (>= (said) 2) 1 0) 'cool)
(if (>= (said) 1) (text 75 194 "1/2" 'centre 'small))
(if (>= (said) 2) (text 225 194 "1/4" 'centre 'small))
(if (>= (said) 3) (text 160 216 "1/2 is more" 'centre 'body 'bold))
```

---

## Let one pizza grow

Now let pizza B grow. It is still cut into fourths.

As it grows, its fourth grows too.

Now 1 fourth of the big pizza is more than 1 half of the small one!

```figure
(define r (cond ((= (said) 0) 40) ((= (said) 1) (min 70 (+ 40 (* 6 (seconds))))) (else 70)))
(still
  (frac-circle 75 115 40 2 1 'warm)
  (text 75 194 "1/2 of A" 'centre 'small))
(frac-circle 225 115 r 4 1 'cool)
(text 225 204 "1/4 of B" 'centre 'small)
(if (>= (said) 2) (text 160 32 "1/4 of B is more" 'centre 'body 'bold))
```

---

## Why the whole matters

A fraction is a part of a whole. So the size of the part depends on the size of the whole.

Half of a cookie is small. Half of a big cake is much more.

Both are 1 half. But they are halves of different wholes.

```figure
(if (>= (said) 1)
  (begin
    (frac-circle 80 120 22 2 1 'earth)
    (text 80 180 "half a cookie" 'centre 'small)
    (frac-circle 220 120 65 2 1 'earth)
    (text 220 210 "half a cake" 'centre 'small)))
(if (>= (said) 2) (text 160 36 "both 1/2" 'centre 'body 'bold))
```

---

## Check the wholes first

So before you compare, ask a question. Are the wholes the same?

Look for words that tell you. "The same size." "2 equal bars." "The same ribbon."

If the wholes are the same, you can compare the fractions. If not, the fractions alone cannot tell you.

```figure
(still (text 160 50 "Are the wholes the same?" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 90 "the same size" 'centre 'small)
    (text 160 112 "2 equal bars" 'centre 'small)
    (text 160 134 "the same ribbon" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 176 "yes: compare" 'centre 'body)
    (text 160 202 "no: you cannot tell" 'centre 'body)))
```

---

## A slip to watch for

Eva drinks 1 half of a small bottle. Ray drinks 1 third of a big bottle.

Eva says, "I drank more, because 1 half is more than 1 third."

But look at the bottles. The big bottle holds much more. Its third is more than the small bottle's half.

Eva cannot tell from the fractions. The wholes are not the same.

```figure
(define (bottle x w h part role)
  (begin
    (rect x (- 200 (* h part)) w (* h part) role)
    (frame x (- 200 h) w h 'ink 2)
    (rect (+ x (/ w 2) -6) (- 200 h 12) 12 12 'ink)))
(bottle 60 40 70 0.5 'warm)
(text 80 220 "Eva: 1/2" 'centre 'small)
(bottle 180 80 150 (/ 1 3) 'cool)
(text 220 220 "Ray: 1/3" 'centre 'small)
(if (>= (said) 3) (text 80 80 "?" 'centre 'big 'bold))
```

---

## The same whole: compare

Now 2 strips are the same length. Mo shades 3 eighths of one. Kim shades 5 eighths of the other.

The wholes are the same. So you can compare.

Kim's part is longer. 5 eighths is more than 3 eighths.

```figure
(still
  (frac-bar 0 8 3 'warm "3/8")
  (frac-bar 1 8 5 'cool "5/8"))
(if (>= (said) 1) (text 188 150 "the same length" 'centre 'small))
(if (>= (said) 2) (text 188 190 "5/8 is more" 'centre 'body 'bold))
```

---

## An example, slowly

Two cakes are the same size. Al eats 2 thirds of one. Bo eats 2 fourths of the other.

First, check the wholes. The cakes are the same size, so you can compare.

Both ate 2 parts. But thirds are bigger parts than fourths.

So Al ate more cake.

```figure
(if (>= (said) 0)
  (begin
    (frac-circle 85 110 55 3 2 'warm)
    (text 85 194 "Al: 2/3" 'centre 'small)
    (frac-circle 235 110 55 4 2 'cool)
    (text 235 194 "Bo: 2/4" 'centre 'small)))
(if (>= (said) 1) (text 160 36 "same size cakes" 'centre 'small))
(if (>= (said) 3) (text 160 218 "Al ate more" 'centre 'body 'bold))
```

---

## In short

A fraction is a part of a whole. A bigger whole has bigger parts.

So compare fractions only when the wholes are the same, or the same size.

Always check the wholes first.

```figure
(still
  (frac-circle 80 100 30 2 1 'warm)
  (frac-circle 220 100 60 4 1 'cool))
(if (>= (said) 1) (text 160 196 "same wholes: compare" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 218 "check the wholes first" 'centre 'small))
```
