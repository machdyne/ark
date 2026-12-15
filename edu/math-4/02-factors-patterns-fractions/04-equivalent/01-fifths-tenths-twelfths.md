# Fifths, tenths and twelfths

```lesson
(objective "Name and show fractions with the denominators 5, 10 and 12 with bars and number lines.")
(standards "4.NF.A.1")
(minutes 20)
(keywords "fifth (of a whole)" "tenth (of a whole)" "twelfth (of a whole)")
```

You can name fractions with 5, 10 and 12 equal parts.

Cut a whole into 5 equal parts. Each part is a **fifth** of the whole,
written $1/5$. This bar has 3 fifths shaded: $3/5$.

```figure
(frac-bar 1 5 3 'warm "3/5")
(caption "A whole cut into 5 equal parts")
```

```check
(fraction
  (ask "A bar is cut into 5 equal parts. 4 parts are shaded. What fraction is shaded?")
  (answer 4 5)
  (wrong-if (1 5) "1/5 is one part. 4 parts are shaded, so the numerator is 4.")
  (wrong-if (5 4) "The denominator is the number of equal parts, 5. The numerator is the parts shaded, 4.")
  (hint "Equal parts in the whole: 5. Parts shaded: 4."))
```

---

## Tenths

Cut a whole into 10 equal parts. Each part is a **tenth** of the whole,
written $1/10$. 10 tenths make 1 whole.

```figure
(frac-bar 1 10 7 'warm "7/10")
(caption "7 of 10 equal parts")
```

```check
(fraction
  (ask "What fraction of the bar in the figure is shaded?")
  (answer 7 10)
  (wrong-if (3 10) "3/10 is the part that is not shaded. Count the shaded parts: 7.")
  (wrong-if (7 3) "The denominator is all the parts, 10. The numerator is the shaded parts, 7.")
  (hint "Count the shaded parts. Then count all the parts."))
```

---

## Twelfths

Cut a whole into 12 equal parts. Each part is a **twelfth** of the
whole, written $1/12$.

```figure
(frac-bar 1 12 5 'warm "5/12")
(caption "5 of 12 equal parts")
```

```check
(number
  (ask "How many twelfths make 1 whole?")
  (answer 12)
  (wrong-if 1 "1 twelfth is one part. The whole is all the equal parts: 12 of them.")
  (wrong-if 10 "10 tenths make a whole. A whole cut into twelfths has 12 parts.")
  (hint "A twelfth is 1 of how many equal parts?"))
```

---

## On a number line

Cut the line from 0 to 1 into equal parts. Choose fifths, tenths or
twelfths.

```figure
(define c (choice 'parts '("fifths" "tenths" "twelfths")))
(define b (list-ref '(5 10 12) c))
(m4p2-line 30 290 110 1 b (if (= b 5) 'frac 'whole))
(nl-mark (/ 3 b) 'warm "A")
(caption (string-append "A is at 3/" (fmt b 0)))
```

```check
(fraction
  (ask "A number line from 0 to 1 is cut into tenths. A point is 7 marks after 0. What fraction is it at?")
  (answer 7 10)
  (wrong-if (7 1) "7 marks after 0, each mark is 1/10, not 1. The point is at 7/10.")
  (wrong-if (3 10) "3/10 is how far the point is from 1. From 0, it is 7 tenths.")
  (hint "Each interval is 1/10. Count 7 of them from 0."))
```

---

## Which part is bigger?

The more equal parts a whole has, the smaller each part is. A fifth is
bigger than a tenth, and a tenth is bigger than a twelfth.

```figure
(frac-bar 0 5 1 'warm "1/5")
(frac-bar 1 10 1 'warm "1/10")
(frac-bar 2 12 1 'warm "1/12")
```

```check
(choice
  (ask "Which is greatest:" (math "1/5") "," (math "1/10") "or" (math "1/12") "?")
  (right "1/5" (true "1/5 > 1/10") (true "1/5 > 1/12"))
  (wrong "1/12" (false "1/12 > 1/5")
    "12 is the biggest number, but a whole cut into 12 parts has the smallest parts. 1/12 is the least.")
  (wrong "1/10"
    "1/10 is bigger than 1/12, but a fifth is bigger still. Fewer parts means bigger parts.")
  (hint "Look at the shaded part of each bar."))
```

---

## Worked example

```example
(example
  (problem "Place 5/12 on a number line from 0 to 1.")
  (step "The denominator is 12: cut 0 to 1 into 12 equal parts.")
  (step "Each interval is 1/12.")
  (step "Count 5 intervals from 0 and mark the point.")
  (answer "5/12 is 5 twelfths from 0."))
```

```example
(example
  (problem "Place 4/5 on a number line from 0 to 1.")
  (step "Cut 0 to 1 into 5 equal parts. Each interval is 1/5.")
  (step (number (ask "How many intervals do you count from 0?")
    (answer 4)
    (wrong-if 5 "5 intervals reach 5/5, which is 1. The numerator, 4, says how many to count.")))
  (answer "4/5 is 4 fifths from 0, 1 fifth before 1."))
```

---

## Practice

```check
(fraction
  (ask "A pizza is cut into 12 equal slices. Ana eats 5. What fraction of the pizza does she eat?")
  (answer 5 12)
  (wrong-if (7 12) "7/12 is what is left. Ana eats 5 of the 12 slices.")
  (wrong-if (5 7) "The denominator is all the equal slices, 12, not the slices left.")
  (hint "Slices she eats over all the slices."))
```

```check
(choice
  (ask "Which is less:" (math "3/5") "or" (math "3/10") "?")
  (right "3/10" (true "3/10 < 3/5"))
  (wrong "3/5" (false "3/5 < 3/10")
    "Both are 3 parts. A tenth is smaller than a fifth, so 3 tenths are less than 3 fifths.")
  (wrong "They are equal" (false "3/5 = 3/10")
    "Both have 3 parts, but the parts are different sizes. 3 tenths are less.")
  (hint "Same numerator. Which parts are smaller?"))
```

---

```check
(number
  (ask "How many fifths make 1 whole?")
  (answer 5)
  (wrong-if 1 "1 fifth is one part. The whole is all 5 parts: 5/5.")
  (hint "A whole cut into fifths has how many parts?"))
```

```check
(fraction
  (ask "A ribbon is cut into 10 equal pieces. 9 pieces are used. What fraction of the ribbon is used?")
  (answer 9 10)
  (wrong-if (1 10) "1/10 is the piece that is left. 9 of the 10 pieces are used.")
  (wrong-if (9 1) "The denominator is the number of equal pieces, 10.")
  (hint "Pieces used over all the pieces."))
```

So: fifths, tenths and twelfths are 5, 10 and 12 equal parts of a whole.

# Lecture

## Parts of a whole

A pizza is cut into 12 equal slices. You eat 5 of them. How much of the pizza did you eat?

You did not eat a whole pizza. You ate part of one. A fraction is a number that names a part of a whole.

Today you will meet three new kinds of parts: fifths, tenths and twelfths.

```figure
(define k (if (>= (said) 2) 5 (if (= (said) 1) (min 5 (floor (seconds))) 0)))
(still (frac-circle 160 100 70 12 0 'warm))
(if (> k 0) (frac-circle 160 100 70 12 k 'warm))
(if (>= (said) 1) (text 160 200 (string-append (fmt k 0) " of 12 slices") 'centre 'body 'bold))
```

---

## Fifths

Take a whole bar. Cut it into 5 equal parts.

Each part is one fifth of the whole. You write one fifth as 1 over 5.

Now shade the parts, one at a time. Three parts shaded is three fifths. You write it 3 over 5.

```figure
(define k (if (>= (said) 2) (min 3 (+ 1 (floor (seconds)))) (if (= (said) 1) 1 0)))
(frac-bar 1 5 k 'warm (m4p2-s k 5))
(if (>= (said) 1) (text 160 40 "one part: 1/5" 'centre 'small))
(if (>= (said) 2) (text 160 200 (string-append (fmt k 0) " fifths") 'centre 'body 'bold))
```

---

## The top and the bottom

A fraction has two numbers. Each one has a job.

The bottom number is the denominator. It tells how many equal parts the whole is cut into. Here it is 5.

The top number is the numerator. It tells how many of those parts you are counting. Here it is 3.

```figure
(still (math 90 130 "3/5" 60))
(if (>= (said) 1)
  (begin
    (arrow 180 160 120 160 'ink 1.5)
    (text 186 164 "equal parts" 'small)
    (text 186 180 "(denominator)" 'tiny)))
(if (>= (said) 2)
  (begin
    (arrow 180 95 120 95 'ink 1.5)
    (text 186 99 "parts counted" 'small)
    (text 186 115 "(numerator)" 'tiny)))
```

---

## Tenths

Now cut a whole into 10 equal parts. Each part is one tenth.

Seven parts shaded is seven tenths, or 7 over 10.

Keep shading. When all 10 tenths are shaded, you have the whole bar. 10 tenths make 1 whole.

```figure
(define k (if (>= (said) 2) (min 10 (+ 7 (floor (seconds)))) (if (= (said) 1) 7 0)))
(frac-bar 1 10 k 'warm (m4p2-s k 10))
(if (>= (said) 1) (text 160 200 (string-append (fmt k 0) " tenths") 'centre 'body 'bold))
(if (and (>= (said) 2) (= k 10)) (text 160 225 "10 tenths = 1 whole" 'centre 'small))
```

---

## Twelfths

Now cut a whole into 12 equal parts. Each part is one twelfth.

These parts are small. Five of them shaded is five twelfths, or 5 over 12.

Just like before, 12 twelfths make 1 whole.

```figure
(define k (if (>= (said) 1) 5 0))
(frac-bar 1 12 k 'warm (m4p2-s k 12))
(text 160 40 "12 equal parts" 'centre 'small)
(if (>= (said) 1) (text 160 200 "5 twelfths" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 225 "12 twelfths = 1 whole" 'centre 'small))
```

---

## The parts must be equal

Here is a mistake people make. They cut a bar into 5 parts, but not equal parts.

Look at this top bar. It has 5 parts. But some are big and some are small. So they are not fifths.

The parts of a fraction must all be the same size. Only then can you name them.

```figure
(still
  (frame 40 50 240 36 'ink 2)
  (line 70 50 70 86 'ink 2)
  (line 150 50 150 86 'ink 2)
  (line 180 50 180 86 'ink 2)
  (line 255 50 255 86 'ink 2))
(if (>= (said) 1) (text 160 110 "5 parts, but not fifths" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (frac-bar-at 40 140 240 36 5 0 'warm)
    (text 160 200 "5 equal parts: fifths" 'centre 'small 'bold)))
```

---

## On a number line

Fractions live on the number line too. Take the line from 0 to 1. Cut it into 5 equal parts.

Each jump is one fifth. Start at 0 and make three jumps.

You land on 3 fifths. The numerator, 3, tells you how many jumps to make.

```figure
(define n (if (>= (said) 2) 3 (if (= (said) 1) (min 3 (floor (seconds))) 0)))
(m4p2-line 30 290 110 1 5 'frac)
(for-range 0 n (lambda (i) (nl-jump (/ i 5) (/ (+ i 1) 5) 'warm "1/5")))
(if (>= (said) 2)
  (begin
    (nl-mark (/ 3 5) 'ink)
    (text 160 190 "3 jumps: 3/5" 'centre 'body 'bold)))
```

---

## Which part is bigger?

Look at one fifth, one tenth and one twelfth.

The more parts a whole is cut into, the smaller each part is. So one fifth is the biggest. One twelfth is the smallest.

Do not be fooled by the 12. It is the biggest number, but it makes the smallest part.

```figure
(frac-bar 0 5 1 'warm "1/5")
(if (>= (said) 1)
  (begin
    (frac-bar 1 10 1 'warm "1/10")
    (frac-bar 2 12 1 'warm "1/12")))
(if (>= (said) 2) (caption "more parts, smaller parts"))
```

---

## An example, slowly

Let's place 5 twelfths on a number line.

The denominator is 12. So cut the line from 0 to 1 into 12 equal parts. Each part is one twelfth.

The numerator is 5. So count 5 jumps from 0.

Mark the point there. That is 5 twelfths.

```figure
(define n (if (>= (said) 3) 5 (if (= (said) 2) (min 5 (floor (* 1.5 (seconds)))) 0)))
(if (>= (said) 1) (m4p2-line 30 290 110 1 12 'whole) (m4p2-line 30 290 110 1 1 'whole))
(for-range 0 n (lambda (i) (nl-jump (/ i 12) (/ (+ i 1) 12) 'warm)))
(if (>= (said) 3)
  (begin
    (nl-mark (/ 5 12) 'ink)
    (text (nl-x (/ 5 12)) 80 "5/12" 'centre 'body 'bold)))
(text 160 200 "5/12 on a number line" 'centre 'body)
```

---

## In short

The denominator tells how many equal parts make the whole. The numerator tells how many parts you count.

Fifths, tenths and twelfths are 5, 10 and 12 equal parts. More parts means smaller parts.

Next, you will practice with pizzas, ribbons and number lines.

```figure
(still (math 160 80 "3/5" 40))
(text 160 140 "top: parts counted" 'centre 'small)
(text 160 160 "bottom: equal parts in the whole" 'centre 'small)
(if (>= (said) 1) (text 160 200 "more parts, smaller parts" 'centre 'body 'bold))
```
