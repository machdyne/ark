# Same size

```lesson
(objective "Show with fraction strips that two fractions are the same size.")
(standards "3.NF.A.3a")
(minutes 20)
(keywords "equivalent (fractions)")
```

Two different fractions can be the same size. Fraction strips show it.

Look at the 2 strips. They are the same length. The top one has $1/2$
shaded. The bottom one has $2/4$ shaded. The shaded parts end at the
same place.

```figure
(frac-bar 0 2 1 'warm "1/2")
(frac-bar 1 4 2 'warm "2/4")
(line 188 14 188 112 'ink 1)
(caption "The shaded parts are the same length.")
```

```check
(choice
  (ask "Is" (math "2/4") "of a strip the same length as" (math "1/2") "of the same strip?")
  (right "Yes: the shaded parts end at the same place")
  (wrong "No: 2/4 has more parts"
    "2/4 has 2 parts, but they are smaller parts. Together they are just as long as 1 half.")
  (wrong "No: 2/4 is bigger because 4 is bigger than 2"
    "The 4 makes the parts smaller, not bigger. Look at the strips: the shaded parts are the same length.")
  (hint "Look at where each shaded part ends."))
```

---

## Equivalent fractions

Fractions that are the same size are **equivalent**. $1/2$ and $2/4$
are equivalent. You write $1/2 = 2/4$.

Choose a pair. Are the shaded parts the same length?

```figure
(define c (choice 'pair '("1/2 3/6" "1/3 2/6" "3/4 6/8" "1/2 2/3")))
(define p (list-ref '((1 2 3 6) (1 3 2 6) (3 4 6 8) (1 2 2 3)) c))
(define a (car p)) (define b (cadr p)) (define d (caddr p)) (define e (cadddr p))
(frac-bar 0 b a 'warm (fr-s a b))
(frac-bar 1 e d 'cool (fr-s d e))
(text 188 160 (if (= (* a e) (* b d)) "Same length: equivalent" "Not the same length") 'centre 'body 'bold)
```

```check
(choice
  (ask "Which pair is NOT equivalent?")
  (right "1/2 and 2/3" (false "1/2 = 2/3"))
  (wrong "1/3 and 2/6" (true "1/3 = 2/6")
    "Choose that pair in the figure. 2 sixths fill the same length as 1 third, so they are equivalent.")
  (wrong "3/4 and 6/8" (true "3/4 = 6/8")
    "Choose that pair. 6 eighths fill the same length as 3 fourths, so they are equivalent.")
  (hint "Try each pair in the figure."))
```

---

## Equal size needs the same whole

Strips can show equivalent fractions only if they are the same
length. $1/2$ of a short strip is not as long as $2/4$ of a long one.

```check
(choice
  (ask "Tom shades 1/2 of a short strip. Ana shades 2/4 of a long strip. Can they use the strips to show that 1/2 = 2/4?")
  (right "No: the strips must be the same length")
  (wrong "Yes: any strips will do"
    "The wholes must be the same. Half of a short strip is shorter than 2/4 of a long strip, though 1/2 = 2/4.")
  (hint "What must be the same for the shaded parts to be compared?"))
```

---

## Worked example

```example
(example
(problem "Use strips to show that 1/3 and 2/6 are equivalent.")
(step "Take 2 strips of the same length.")
(step "Cut one into 3 equal parts and shade 1. Cut the other into 6 equal parts and shade 2.")
(step "The shaded parts end at the same place.")
(answer "1/3 = 2/6: they are equivalent."))
```

```example
(example
(problem "Use strips to check whether 2/3 and 2/4 are equivalent.")
(step "Take 2 strips of the same length. Shade 2/3 of one and 2/4 of the other.")
(step (choice (ask "The 2/3 part is longer. Are they equivalent?")
  (right "No")
  (wrong "Yes, both have 2 parts shaded"
    "Both have 2 parts, but thirds are bigger than fourths. The shaded parts are not the same length.")))
(answer "2/3 and 2/4 are not equivalent."))
```

---

## Practice

```figure
(frac-bar 0 4 1 'warm "1/4")
(frac-bar 1 8 0 'cool)
(caption "Two strips of the same length.")
```

```check
(fraction
  (ask "The bottom strip is in eighths. How many eighths are equivalent to" (math "1/4") "? Write it as a fraction.")
  (answer 2 8) (true "1/4 = 2/8")
  (wrong-if (1 8) "1/8 is only half as long as 1/4. You need 2 eighths to fill 1 fourth.")
  (wrong-if (4 8) "4/8 is as long as 1/2. Look at where 1/4 ends on the top strip.")
  (hint "How many eighths fit under the shaded fourth?"))
```

---

```check
(fraction
  (ask "How many sixths are equivalent to" (math "1/2") "? Write it as a fraction with denominator 6.")
  (answer 3 6) (true "1/2 = 3/6")
  (wrong-if (2 6) "2/6 is the same as 1/3. 1 half of a strip is as long as 3 sixths.")
  (wrong-if (1 6) "1/6 is much shorter than 1/2. Picture a strip in sixths: half of it is 3 parts.")
  (hint "6 sixths make the whole. Half of that is how many?"))
```

So: fractions that are the same size of the same whole are
equivalent, like $1/2 = 2/4$.

# Lecture

## Two strips

Here are 2 strips. They are the same length.

The top strip is cut into 2 equal parts. 1 part is shaded. That is 1 half.

The bottom strip is cut into 4 equal parts. 2 parts are shaded. That is 2 fourths.

Now look at where the shaded parts end. They end at the same place!

```figure
(still (frac-bar 0 2 1 'warm "1/2"))
(if (>= (said) 2) (frac-bar 1 4 2 'warm "2/4"))
(if (>= (said) 3)
  (begin
    (line 188 14 188 112 'ink 1)
    (text 188 150 "the same length" 'centre 'body 'bold)))
```

---

## Equivalent

Fractions that are the same size are called equivalent.

So 1 half and 2 fourths are equivalent. They are 2 names for the same amount.

You can write it with an equals sign: 1 half equals 2 fourths.

```figure
(still
  (frac-bar 0 2 1 'warm "1/2")
  (frac-bar 1 4 2 'warm "2/4"))
(text 160 150 "equivalent" 'centre 'big 'bold)
(if (>= (said) 1) (text 160 176 "the same amount" 'centre 'small))
(if (>= (said) 2) (math 160 204 "1/2 = 2/4" 24))
```

---

## Why it works

Why are they the same? Start with a strip in halves. 1 half is shaded.

Now cut each half into 2 equal parts. The strip now has 4 parts.

The shaded half is now 2 of those parts. You cut it, but it did not grow or shrink.

```figure
(define n (if (>= (said) 1) 4 2))
(define k (if (>= (said) 1) 2 1))
(frac-bar-at 60 70 200 50 n k 'warm)
(math 160 170 (fr-s k n) 30)
(if (>= (said) 2) (text 160 212 "the same shaded length" 'centre 'small 'bold))
```

---

## More pairs

There are many equivalent pairs. Here is 1 half and 3 sixths.

Here is 1 third and 2 sixths. The shaded parts end at the same place.

Here is 3 fourths and 6 eighths. They are equivalent too.

```figure
(define p (list-ref '((1 2 3 6) (1 3 2 6) (3 4 6 8)) (min (said) 2)))
(define a (car p)) (define b (cadr p)) (define d (caddr p)) (define e (cadddr p))
(frac-bar 0 b a 'warm (fr-s a b))
(frac-bar 1 e d 'cool (fr-s d e))
(line (+ 80 (* 216 (/ a b))) 14 (+ 80 (* 216 (/ a b))) 112 'ink 1)
(text 188 160 "equivalent" 'centre 'body 'bold)
```

---

## Not every pair

Here is a slip people make. Look at 2 thirds and 2 fourths.

Both have 2 parts shaded. So some people think they are the same.

But thirds are bigger parts than fourths. So 2 thirds is longer.

The shaded parts do not end at the same place. These fractions are not equivalent.

```figure
(still
  (frac-bar 0 3 2 'warm "2/3")
  (frac-bar 1 4 2 'cool "2/4"))
(if (>= (said) 1) (text 188 150 "2 parts and 2 parts" 'centre 'small))
(if (>= (said) 2) (text 188 176 "thirds are bigger" 'centre 'small))
(if (>= (said) 3) (text 188 206 "not equivalent" 'centre 'body 'bold))
```

---

## The same whole

There is one more rule. The strips must be the same length.

Here, 1 half of a short strip is shaded. And 2 fourths of a long strip.

The shaded parts are not the same length. But that is because the wholes are not the same.

To compare fractions, always use the same whole.

```figure
(if (>= (said) 1)
  (begin
    (frac-bar-at 60 50 120 30 2 1 'warm)
    (math 36 65 "1/2" 18)
    (frac-bar-at 60 110 220 30 4 2 'cool)
    (math 36 125 "2/4" 18)))
(if (>= (said) 2) (text 160 180 "a short whole, a long whole" 'centre 'small))
(if (>= (said) 3) (text 160 210 "use the same whole" 'centre 'body 'bold))
```

---

## An example, slowly

Let's show that 1 third and 2 sixths are equivalent.

Take 2 strips of the same length.

Cut one into 3 equal parts, and shade 1. Cut the other into 6 equal parts, and shade 2.

The shaded parts end at the same place. So 1 third equals 2 sixths.

```figure
(if (>= (said) 1)
  (begin
    (frac-bar 0 1 0 'warm)
    (frac-bar 1 1 0 'cool)))
(if (>= (said) 2)
  (begin
    (frac-bar 0 3 1 'warm "1/3")
    (frac-bar 1 6 2 'cool "2/6")))
(if (>= (said) 3)
  (begin
    (line 152 14 152 112 'ink 1)
    (math 188 170 "1/3 = 2/6" 24)))
```

---

## In the kitchen

You can use this when you cook.

A recipe needs 1 half cup of milk. But you only have a 1 fourth cup.

Fill the 1 fourth cup 2 times. 2 fourths is the same as 1 half. So you have just the right amount.

```figure
(define (cup x y w h fill)
  (begin
    (if (> fill 0) (rect x (- (+ y h) (* h fill)) w (* h fill) 'cool))
    (path (list x y x (+ y h) (+ x w) (+ y h) (+ x w) y) 'ink 2)))
(if (>= (said) 1)
  (begin
    (cup 60 60 60 120 0.5)
    (text 90 210 "1/2 cup" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (cup 180 60 60 120 0.5)
    (line 180 150 240 150 'ink 1)
    (text 210 210 "1/4 + 1/4 cup" 'centre 'small)))
```

---

## In short

Fractions that are the same size are equivalent.

Strips show it. The shaded parts end at the same place.

But the strips must be the same length: the same whole.

```figure
(still
  (frac-bar 0 2 1 'warm "1/2")
  (frac-bar 1 4 2 'warm "2/4"))
(text 188 150 "equivalent" 'centre 'body 'bold)
(if (>= (said) 1) (line 188 14 188 112 'ink 1))
(if (>= (said) 2) (text 188 190 "the same whole" 'centre 'small))
```
