# Joining parts

```lesson
(objective "Explain adding fractions as joining parts of the same whole, such as 2/5 + 1/5 = 3/5, with a bar and a number line.")
(standards "4.NF.B.3a")
(minutes 20)
```

You can add fractions by joining parts of the same whole.

A bar is cut into 5 equal parts. Each part is $1/5$. Mia paints 2
parts. Then she paints 1 more part. Now 3 parts are painted.

$$ 2/5 + 1/5 = 3/5 $$

```figure
(frac-bar 0 5 2 'warm "2/5")
(frac-bar 1 5 1 'cool "1/5")
(frac-bar-at 80 132 216 30 5 2 'warm)
(rect (+ 80 (* 216 (/ 2 5))) 132 (/ 216 5) 30 'cool)
(frame 80 132 216 30 'ink 1.5)
(for-range 1 5 (lambda (i) (line (+ 80 (* i (/ 216 5))) 132 (+ 80 (* i (/ 216 5))) 162 'ink 1)))
(math 40 153 "3/5" 22)
(caption "2 fifths joined with 1 fifth make 3 fifths.")
```

```check
(fraction
  (ask "A bar is cut into 6 equal parts. You shade 2 parts, then 3 more. What fraction is shaded?")
  (answer 5 6) (equivalent) (true "2/6 + 3/6 = 5/6")
  (wrong-if (5 12) "You added the denominators too. The bar still has 6 parts, so the parts are still sixths.")
  (hint "Count the shaded parts. The bar has 6 parts in all."))
```

---

## The parts stay the same size

When you join $2/5$ and $1/5$, the parts are fifths before and after.
You count fifths: 2 fifths and 1 fifth are 3 fifths. The whole does
not change, so the denominator does not change.

```check
(choice
  (ask "Leo says" (math "1/4 + 2/4 = 3/8") ". What is wrong?")
  (right "The parts are still fourths, so the sum is 3/4" (true "1/4 + 2/4 = 3/4"))
  (wrong "Nothing: 1 + 2 = 3 and 4 + 4 = 8"
    "Adding 4 + 4 says the whole now has 8 parts. But you joined parts of one whole cut in 4. The sum is 3 fourths.")
  (wrong "The sum should be 2/4"
    "1 fourth and 2 fourths are 3 fourths, not 2. Count every part you join.")
  (hint "Into how many parts is the whole cut? Does joining change that?"))
```

---

## On a number line

On a number line from 0 to 1 cut into fifths, start at $2/5$. Jump
$1/5$ to the right. You land on $3/5$.

```figure
(m4p3-line 30 290 120 1 5 'frac)
(nl-mark (/ 2 5) 'cool)
(m4p3-jumps 2 1 5 'warm)
(nl-mark (/ 3 5) 'warm)
(caption "Start at 2/5 and jump 1/5.")
```

```check
(fraction
  (ask "Start at" (math "3/8") "on a number line. Jump" (math "4/8") "to the right. Where do you land?")
  (answer 7 8) (equivalent) (true "3/8 + 4/8 = 7/8")
  (wrong-if (7 16) "The line is cut in eighths, and your jumps are eighths. You land on 7 eighths.")
  (wrong-if (1 8) "You jumped to the left. Adding moves to the right.")
  (hint "Each small jump is 1/8. Count 4 jumps from 3/8."))
```

---

## Worked example

```example
(example
  (problem "A pizza is cut into 8 equal slices. Sam eats 3/8. Ann eats 2/8. How much do they eat together?")
  (step "Both parts are from the same pizza, cut in eighths.")
  (step "Join the slices: 3 eighths and 2 eighths are 5 eighths.")
  (answer "3/8 + 2/8 = 5/8 of the pizza."))
```

```example
(example
  (problem "Find 1/6 + 4/6.")
  (step "The parts are sixths.")
  (step (fraction (ask "1 sixth and 4 sixths make how much?")
    (answer 5 6) (equivalent) (true "1/6 + 4/6 = 5/6")
    (wrong-if (5 12) "The parts are still sixths. Keep the 6.")))
  (answer "1/6 + 4/6 = 5/6."))
```

---

## Practice

```check
(fraction
  (ask "Find" (math "1/3 + 1/3") ".")
  (answer 2 3) (equivalent) (true "1/3 + 1/3 = 2/3")
  (wrong-if (2 6) "The parts are thirds. 1 third and 1 third are 2 thirds.")
  (hint "Count thirds."))
```

```check
(fraction
  (ask "Find" (math "4/10 + 5/10") ".")
  (answer 9 10) (equivalent) (true "4/10 + 5/10 = 9/10")
  (wrong-if (9 20) "The parts are tenths. Keep the denominator 10.")
  (hint "4 tenths and 5 tenths are how many tenths?"))
```

---

```check
(choice
  (ask "Which number line shows" (math "2/6 + 3/6") "?")
  (right "Start at 2/6 and make 3 jumps of 1/6 to the right")
  (wrong "Start at 2/6 and make 3 jumps of 1/6 to the left"
    "Jumping left takes parts away. Adding joins parts, so you jump to the right.")
  (wrong "Start at 0 and make 3 jumps of 1/6"
    "That shows only 3/6. Start at 2/6, then join 3 more sixths.")
  (hint "Where do you start, and which way does adding go?"))
```

```check
(fraction
  (ask "Kim paints" (math "5/12") "of a fence. Then she paints" (math "6/12") "more. How much of the fence is painted?")
  (answer 11 12) (equivalent) (true "5/12 + 6/12 = 11/12")
  (wrong-if (11 24) "It is one fence cut in twelfths. The parts are still twelfths.")
  (hint "5 twelfths and 6 twelfths."))
```

So: adding fractions of the same whole joins their parts, and the
size of the parts stays the same.

# Lecture

## Painting a strip

Mia has a strip of paper. It is cut into 5 equal parts.

She paints 2 of the parts.

Then she paints 1 more part. Now 3 parts are painted.

She joined 2 parts and 1 part, and got 3 parts. Today you will see how
that is adding fractions.

```figure
(still
  (text 160 40 "a strip in 5 equal parts" 'centre 'small)
  (for-range 0 5 (lambda (i) (math (+ 73.6 (* i 43.2)) 154 "1/5" 14))))
(frac-bar-at 52 90 216 40 5 (if (>= (said) 2) 3 0) 'cool)
(frac-bar-at 52 90 216 40 5 (if (>= (said) 1) 2 0) 'warm)
(if (>= (said) 3) (math 160 205 "2/5 + 1/5 = 3/5" 22))
```

---

## What a fifth is

First, what is a fifth? Take one whole thing. Cut it into 5 parts that
are all the same size.

Each part is one fifth. You write it with a 1 on top and a 5 below.

The bottom number is the denominator. It tells how many equal parts
make the whole.

The top number is the numerator. It counts the parts you have.

```figure
(still (frac-bar-at 60 40 200 36 5 0 'warm))
(if (>= (said) 1)
  (begin
    (frac-bar-at 60 40 200 36 5 1 'warm)
    (math 160 130 "1/5" 32)))
(if (>= (said) 2) (text 160 195 "bottom: parts in the whole" 'centre 'small))
(if (>= (said) 3) (text 160 215 "top: parts you have" 'centre 'small))
```

---

## Joining fifths

Mia had 2 fifths. Then she added 1 fifth.

Count the fifths: one, two, and three. So 2 fifths and 1 fifth make 3
fifths.

It is like counting apples. 2 apples and 1 apple make 3 apples. Here,
the things you count are fifths.

So, 2 fifths plus 1 fifth is 3 fifths: $2/5 + 1/5 = 3/5$.

```say
(say "So, 2 fifths plus 1 fifth is 3 fifths. 2 fifths plus 1 fifth equals 3 fifths.")
```

```figure
(still
  (frac-bar 0 5 2 'warm "2/5")
  (frac-bar 1 5 1 'cool "1/5"))
(if (>= (said) 1)
  (begin
    (frac-bar-at 80 132 216 30 5 3 'cool)
    (frac-bar-at 80 132 216 30 5 2 'warm)
    (text 101.6 126 "1" 'centre 'small 'bold)
    (text 144.8 126 "2" 'centre 'small 'bold)
    (text 188 126 "3" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 188 "count fifths, like apples" 'centre 'small))
(if (>= (said) 3) (math 160 215 "2/5 + 1/5 = 3/5" 22))
```

---

## The parts stay the same

Look at the size of each part. Before you join, the parts are fifths.
After you join, they are still fifths.

You did not cut the strip again. It is the same whole. So it still
has 5 parts.

That is why the bottom number stays 5. Only the top number grows,
because it counts the parts you have.

```figure
(still
  (frac-bar-at 52 60 216 40 5 3 'warm)
  (text 160 50 "3 parts painted" 'centre 'small))
(if (>= (said) 1)
  (begin
    (line 52 120 268 120 'ink 1)
    (line 52 114 52 126 'ink 1)
    (line 268 114 268 126 'ink 1)
    (text 160 142 "still 5 parts in the whole" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (math 160 185 "3/5" 30)
    (text 160 228 "top grows, bottom stays" 'centre 'small)))
```

---

## A common mistake

Some people add the tops and add the bottoms too. 2 and 1 make 3, and
5 and 5 make 10. They write 3 tenths.

Check it with a picture. A strip cut into 10 parts has small parts. 3
of them are less than 2 fifths!

But Mia painted more, so the answer must be more than 2 fifths. 3
tenths can not be right.

Adding 5 and 5 says the whole now has 10 parts. It does not. The
strip still has 5 parts, and 3 of them are painted.

```figure
(still (frac-bar 0 5 2 'warm "2/5"))
(if (>= (said) 1) (frac-bar 1 10 3 'bad "3/10"))
(if (>= (said) 2) (text 188 128 "less than 2/5: wrong" 'centre 'small 'bold))
(if (>= (said) 3) (frac-bar 2 5 3 'warm "3/5"))
(if (>= (said) 3) (text 188 184 "right: still fifths" 'centre 'small 'bold))
```

---

## On a number line

You can add on a number line too. This line goes from 0 to 1. It is
cut into 5 equal steps, so each step is one fifth.

Start at 2 fifths.

Adding means you move to the right. Jump one fifth.

You land on 3 fifths. It is the same answer as the strip.

```figure
(still (m4p3-line 30 290 120 1 5 'frac))
(set! %nl (list 30 290 120 0 1))
(if (>= (said) 1) (nl-mark (/ 2 5) 'cool))
(if (>= (said) 2)
  (begin
    (m4p3-jumps 2 1 5 'warm)
    (let* ((u (clamp (/ (modulo (seconds) 2.5) 1.5) 0 1))
           (xa (nl-x 0.4)) (xb (nl-x 0.6)) (r (/ (- xb xa) 2)))
      (circle (lerp xa xb u) (- 120 (* r (sin (* pi u)))) 4 'ink))))
(if (>= (said) 3)
  (begin
    (nl-mark (/ 3 5) 'warm)
    (math 160 200 "2/5 + 1/5 = 3/5" 20)))
```

---

## An example, slowly

A pizza is cut into 8 equal slices. Each slice is one eighth.

Sam eats 3 slices. That is 3 eighths.

Ann eats 2 slices. That is 2 eighths.

Together they eat 3 and 2 slices. That is 5 slices, so they eat 5
eighths of the pizza.

The bottom number stays 8. The pizza was cut one time, into 8 slices.

```figure
(still (frac-circle 100 115 80 8 0 'warm))
(frac-circle 100 115 80 8 (if (>= (said) 2) 5 0) 'cool)
(frac-circle 100 115 80 8 (if (>= (said) 1) 3 0) 'warm)
(if (>= (said) 1) (begin (text 255 45 "Sam" 'centre 'small) (math 255 72 "3/8" 22)))
(if (>= (said) 2) (begin (text 255 105 "Ann" 'centre 'small) (math 255 132 "2/8" 22)))
(if (>= (said) 3) (begin (text 255 165 "together" 'centre 'small) (math 255 194 "5/8" 26)))
(if (>= (said) 4) (caption "still 8 slices in the whole"))
```

---

## Where you see it

You add parts of a whole all the time. A cup for cooking often has
marks for fourths.

Pour in 1 fourth of a cup of milk. Then pour in 2 fourths more. The
milk comes up to the 3 fourths mark.

A ruler and a pizza work the same way. Join parts of one whole, and
count them.

```figure
(still
  (text 150 28 "a measuring cup" 'centre 'small)
  (frame 110 40 80 160 'ink 2)
  (for-range 1 5 (lambda (k) (math 225 (- 205 (* 40 k)) (m4p3-s k 4) 14))))
(define f (if (>= (said) 1) (+ 0.25 (* 0.5 (clamp (/ (modulo (seconds) 6) 3) 0 1))) 0.25))
(rect 112 (- 200 (* 160 f)) 76 (- (* 160 f) 2) 'cool)
(for-range 1 4 (lambda (k) (line 110 (- 200 (* 40 k)) 135 (- 200 (* 40 k)) 'ink 1)))
(if (>= (said) 1) (math 160 224 "1/4 + 2/4 = 3/4" 18))
```

---

## In short

To add fractions of the same whole, join the parts.

The top numbers add, because they count the parts.

The parts stay the same size, so the bottom number stays the same.

Next, you will practise with strips and number lines.

```figure
(still (math 160 60 "2/5 + 1/5 = 3/5" 26))
(if (>= (said) 1) (text 160 125 "join parts: add the tops" 'centre 'body))
(if (>= (said) 2) (text 160 155 "same parts: keep the bottom" 'centre 'body))
(if (>= (said) 3) (frac-bar-at 52 185 216 26 5 3 'warm))
```
