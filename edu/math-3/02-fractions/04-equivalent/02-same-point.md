# Same point

```lesson
(objective "Show that equivalent fractions are at the same point on a number line.")
(standards "3.NF.A.3a")
(minutes 20)
```

Equivalent fractions are at the same point on a number line.

Here are 2 number lines from 0 to 1, one above the other. The top one
is in halves. The bottom one is in fourths. $1/2$ and $2/4$ are at the
same point: the same distance from 0.

```figure
(fr-line 40 280 70 1 2 'whole)
(fr-point 1 2 'warm)
(fr-line 40 280 160 1 4 'frac)
(nl-mark (/ 2 4) 'warm)
(line 160 76 160 154 'ink 1)
(caption "1/2 and 2/4 are the same distance from 0.")
```

```check
(choice
  (ask "Why are" (math "1/2") "and" (math "2/4") "equivalent?")
  (right "They are the same distance from 0")
  (wrong "They both have a 2 in them"
    "Sharing a digit does not make fractions equal. They are equivalent because they are at the same point.")
  (wrong "2/4 has more parts, so it is bigger"
    "2/4 has more parts, but each fourth is half as long as a half. Both points are the same distance from 0.")
  (hint "Look at the line that joins the two points."))
```

---

## Find the same point

Choose 2 lines by the size of their parts: thirds and sixths, fourths
and eighths, or halves and sixths. Points that line up are
equivalent fractions.

```figure
(define c (choice 'lines '("1/3 1/6" "1/4 1/8" "1/2 1/6")))
(define t (list-ref '(3 4 2) c))
(define u (list-ref '(6 8 6) c))
(fr-line 40 280 60 1 t 'frac)
(fr-line 40 280 160 1 u 'frac)
(for-range 1 t (lambda (i) (line (+ 40 (* (/ 240 t) i)) 100 (+ 40 (* (/ 240 t) i)) 150 'cool 1)))
(caption "Points joined by a line are equivalent.")
```

```check
(fraction
  (ask "On a line in sixths, which fraction is at the same point as" (math "2/3") "? Write it in sixths.")
  (answer 4 6) (true "2/3 = 4/6")
  (wrong-if (2 6) "2/6 is closer to 0. It is at the same point as 1/3, not 2/3.")
  (wrong-if (3 6) "3/6 is at the same point as 1/2. Choose thirds and sixths in the figure.")
  (hint "Choose thirds and sixths in the figure. Follow the line down from 2/3."))
```

---

## Worked example

```example
(example
(problem "Show on number lines that 3/4 = 6/8.")
(step "Draw a line from 0 to 1 in fourths. Mark 3/4.")
(step "Under it, draw a line of the same length in eighths. Mark 6/8.")
(step "The 2 points line up: they are the same distance from 0.")
(answer "3/4 and 6/8 are at the same point, so 3/4 = 6/8."))
```

```example
(example
(problem "Show on number lines whether 1/3 and 1/2 are equivalent.")
(step "Draw a line from 0 to 1 in thirds and mark 1/3.")
(step "Under it, draw a line of the same length in halves and mark 1/2.")
(step (choice (ask "Do the points line up?")
  (right "No: 1/2 is farther from 0")
  (wrong "Yes: both are unit fractions"
    "Both are unit fractions, but the parts are different sizes. 1/2 is farther from 0 than 1/3.")))
(answer "1/3 and 1/2 are not equivalent."))
```

---

## Practice

```figure
(fr-line 40 280 70 1 4 'whole)
(nl-mark (/ 1 4) 'warm "A")
(fr-line 40 280 170 1 8 'whole)
(nl-mark (/ 2 8) 'cool "B")
(nl-mark (/ 4 8) 'cool "C")
(caption "Two lines from 0 to 1: fourths above, eighths below.")
```

```check
(choice
  (ask "Which point on the bottom line is equivalent to point A?")
  (right "B")
  (wrong "C"
    "C is at 4/8, the same as 1/2. A is at 1/4, which lines up with B.")
  (hint "Which point is the same distance from 0 as A?"))
```

---

```check
(choice
  (ask "Two number lines from 0 to 1 are drawn with different lengths. Can you use them to show that 1/2 = 2/4?")
  (right "No: the lines must use the same length for 0 to 1")
  (wrong "Yes: always"
    "If 0 to 1 is longer on one line, its points are farther out. The wholes must be the same length.")
  (hint "Think about strips of different lengths."))
```

```check
(fraction
  (ask "Write a fraction in eighths at the same point as" (math "1/2") ".")
  (answer 4 8) (true "1/2 = 4/8")
  (wrong-if (2 8) "2/8 is only 1/4 of the way. Halfway along a line in eighths is 4 parts.")
  (wrong-if (1 8) "1/8 is the first mark. Halfway is 4 of the 8 parts.")
  (hint "8 eighths make the whole. Half of 8 is ..."))
```

So: equivalent fractions, like $1/2$ and $2/4$, are at the same point
on a number line.

# Lecture

## From strips to lines

In the last lesson, strips showed that 1 half and 2 fourths are the same size.

A number line from 0 to 1 is like a strip. The shaded part starts at 0.

Where the shaded part ends, you get a point. The point for 1 half is at the end of the half.

```figure
(still (frac-bar-at 40 40 240 30 2 1 'warm))
(if (>= (said) 1)
  (begin
    (fr-line 40 280 130 1 2 'whole)
    (line 40 70 40 124 'grey 1)
    (line 280 70 280 124 'grey 1)))
(if (>= (said) 2)
  (begin
    (line 160 70 160 124 'ink 1)
    (fr-point 1 2 'warm)))
```

---

## Halves and fourths

Now put 2 number lines from 0 to 1, one above the other. They are the same length.

The top line is in halves. Mark 1 half. The bottom line is in fourths. Mark 2 fourths.

Look! The 2 points line up. They are the same distance from 0.

So 1 half and 2 fourths are at the same point. Equivalent fractions are at the same point on a number line.

```figure
(fr-line 40 280 70 1 2 'whole)
(if (>= (said) 1) (fr-point 1 2 'warm))
(fr-line 40 280 160 1 4 'frac)
(if (>= (said) 1) (nl-mark (/ 2 4) 'warm))
(if (>= (said) 2) (line 160 76 160 154 'ink 1))
(if (>= (said) 3) (text 160 214 "the same point: equivalent" 'centre 'small 'bold))
```

---

## One jump, two jumps

Here is why. On the top line, jump 1 half from 0.

On the bottom line, jump 1 fourth, then 1 fourth more. That is 2 fourths.

1 long jump and 2 short jumps cover the same distance. So you land at the same point.

```figure
(fr-line 40 280 100 1 2 'whole)
(nl-jump 0 (/ 1 2) 'warm "1 half")
(fr-line 40 280 180 1 4 'whole)
(define k (if (>= (said) 2) 2 (if (= (said) 1) (clamp (floor (+ 0.5 (/ (seconds) 1.2))) 0 2) 0)))
(if (>= k 1) (nl-jump 0 (/ 1 4) 'warm "1 fourth"))
(if (>= k 2) (nl-jump (/ 1 4) (/ 2 4) 'warm "1 fourth"))
(if (>= (said) 2)
  (begin
    (line 160 106 160 150 'ink 1)
    (text 250 60 "same distance" 'centre 'small 'bold)))
```

---

## Thirds and sixths

It works for other fractions too. Here are thirds on top, and sixths below.

1 third lines up with 2 sixths. So they are equivalent.

2 thirds lines up with 4 sixths. They are equivalent too.

```figure
(fr-line 40 280 70 1 3 'frac)
(if (>= (said) 1) (nl-mark (/ 1 3) 'warm))
(if (>= (said) 2) (nl-mark (/ 2 3) 'warm))
(fr-line 40 280 160 1 6 'frac)
(if (>= (said) 1)
  (begin
    (nl-mark (/ 2 6) 'warm)
    (line 120 104 120 152 'ink 1)))
(if (>= (said) 2)
  (begin
    (nl-mark (/ 4 6) 'warm)
    (line 200 104 200 152 'ink 1)))
```

---

## Fourths and eighths

Now fourths are on top, and eighths are below.

Watch the points line up: 1 fourth and 2 eighths. 2 fourths and 4 eighths. 3 fourths and 6 eighths.

Each fourth is as long as 2 eighths. So every fourth lines up with an eighth.

```figure
(define k (if (= (said) 1) (+ 1 (modulo (floor (/ (seconds) 1.5)) 3)) 0))
(fr-line 40 280 70 1 4 'frac)
(fr-line 40 280 160 1 8 'frac)
(for-range 1 4
  (lambda (i)
    (if (or (= k i) (>= (said) 2))
      (begin
        (circle (+ 40 (* 60 i)) 70 4 'warm)
        (circle (+ 40 (* 60 i)) 160 4 'warm)
        (line (+ 40 (* 60 i)) 104 (+ 40 (* 60 i)) 152 'ink 1)))))
(if (>= (said) 2) (text 160 214 "1 fourth = 2 eighths" 'centre 'small 'bold))
```

---

## Not the same point

Here is a slip people make. They think 1 third and 1 half are equivalent, because both are unit fractions.

Put them on 2 lines. 1 third is on top, and 1 half is below.

The points do not line up. 1 half is farther from 0. So these fractions are not equivalent.

```figure
(fr-line 40 280 70 1 3 'whole)
(if (>= (said) 1) (fr-point 1 3 'warm))
(fr-line 40 280 160 1 2 'whole)
(if (>= (said) 1) (fr-point 1 2 'cool))
(if (>= (said) 2)
  (begin
    (line 120 76 120 154 'grey 1)
    (text 160 212 "not the same point" 'centre 'small 'bold)))
```

---

## The same length

There is one more rule. The 2 lines must use the same length from 0 to 1.

Here the bottom line is longer. Its 2 fourths is farther out than the top 1 half.

But 1 half and 2 fourths are still equivalent. These lines just cannot show it. Use the same whole.

```figure
(fr-line 40 200 70 1 2 'whole)
(fr-point 1 2 'warm)
(fr-line 40 280 160 1 4 'whole)
(if (>= (said) 1)
  (begin
    (nl-mark (/ 2 4) 'cool)
    (text 160 140 "2/4" 'centre 'small)
    (line 120 76 120 154 'grey 1)))
(if (>= (said) 2) (text 160 212 "use the same length" 'centre 'small 'bold))
```

---

## An example, slowly

Let's show that 3 fourths equals 6 eighths.

Draw a line from 0 to 1 in fourths. Mark 3 fourths.

Under it, draw a line of the same length in eighths. Mark 6 eighths.

The 2 points line up. They are the same distance from 0. So 3 fourths equals 6 eighths.

```figure
(if (>= (said) 1)
  (begin
    (fr-line 40 280 70 1 4 'whole)
    (fr-point 3 4 'warm)))
(if (>= (said) 2)
  (begin
    (fr-line 40 280 160 1 8 'whole)
    (fr-point 6 8 'warm)))
(if (>= (said) 3)
  (begin
    (line 220 76 220 112 'ink 1)
    (math 160 212 "3/4 = 6/8" 20)))
```

---

## On a trail

Two friends walk the same trail. It is 1 mile long.

Kai's map shows the trail in halves. Lin's map shows it in fourths.

Kai stops at 1 half mile. Lin stops at 2 fourths of a mile. They meet at the same spot!

```figure
(still
  (text 40 50 "Kai" 'left 'small 'bold)
  (text 40 140 "Lin" 'left 'small 'bold))
(define x (lerp 40 160 (clamp (/ (modulo (seconds) 6) 3) 0 1)))
(fr-line 40 280 70 1 (if (>= (said) 1) 2 1) 'whole)
(fr-line 40 280 160 1 (if (>= (said) 1) 4 1) 'whole)
(if (>= (said) 2)
  (begin
    (circle x 70 5 'warm)
    (circle x 160 5 'cool)
    (text 160 212 "1/2 mile = 2/4 mile" 'centre 'small 'bold)))
```

---

## In short

Equivalent fractions are at the same point on a number line.

They are the same distance from 0, like 1 half and 2 fourths.

To check, draw 2 lines of the same length, one above the other. See if the points line up.

```figure
(fr-line 40 280 70 1 2 'whole)
(fr-point 1 2 'warm)
(fr-line 40 280 160 1 4 'frac)
(nl-mark (/ 2 4) 'warm)
(if (>= (said) 1) (line 160 76 160 154 'ink 1))
(if (>= (said) 2) (text 160 214 "same length, same point" 'centre 'small 'bold))
```
