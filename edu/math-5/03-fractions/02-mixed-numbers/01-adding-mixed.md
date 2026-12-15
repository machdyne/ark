# Adding mixed numbers

```lesson
(objective "Add mixed numbers with unlike denominators by adding the wholes and the parts, and regroup when the parts make more than 1, such as 2 3/4 + 1 1/3 = 4 1/12.")
(standards "5.NF.A.1")
(minutes 25)
```

You can add mixed numbers with unlike denominators: add the wholes,
then add the parts with a common denominator.

$$ 2 1/2 + 1 1/3 $$

- Wholes: $2 + 1 = 3$.
- Parts: $1/2 + 1/3 = 3/6 + 2/6 = 5/6$.

So the sum is $3 5/6$.

```figure
(frac-bar-at 14 30 68 26 1 1 'cool)
(frac-bar-at 90 30 68 26 1 1 'cool)
(frac-bar-at 166 30 68 26 2 1 'cool)
(frac-bar-at 14 80 68 26 1 1 'cool)
(frac-bar-at 166 80 68 26 3 1 'cool)
(math 280 50 "2 1/2" 20)
(math 280 100 "1 1/3" 20)
(frac-bar-at 14 150 68 26 1 1 'cool)
(frac-bar-at 90 150 68 26 1 1 'cool)
(frac-bar-at 166 150 68 26 1 1 'cool)
(m5p3-thin 242 150 68 26 6 5 'cool)
(text 160 210 "3 wholes and 5/6" 'centre 'body)
```

```check
(fraction
  (ask "Find" (math "1 1/4 + 2 1/2") ".")
  (answer 15 4) (equivalent) (true "1 1/4 + 2 1/2 = 15/4")
  (wrong-if (13 4) "That is 3 1/4: the 1/2 is left out. Parts: 1/4 + 2/4 = 3/4. So 3 3/4.")
  (wrong-if (7 2) "That is 3 2/4. But 1/2 is 2 fourths, not 1. Parts: 1/4 + 2/4 = 3/4. So 3 3/4.")
  (hint "Wholes: 1 + 2. Parts: 1/4 + 1/2.")
  (hint "1/2 = 2/4."))
```

---

## When the parts make more than 1

$$ 2 3/4 + 1 1/3 $$

- Wholes: $2 + 1 = 3$.
- Parts: $3/4 + 1/3 = 9/12 + 4/12 = 13/12$.

$13/12$ is more than 1: $13/12 = 1 1/12$. Regroup: move the 1 whole to
the wholes.

$$ 3 + 1 1/12 = 4 1/12 $$

```check
(fraction
  (ask "Find" (math "1 2/3 + 2 1/2") ". Type it like 3 1/4.")
  (answer 25 6) (equivalent) (true "1 2/3 + 2 1/2 = 25/6")
  (wrong-if (19 6) "The parts make 7/6, which is more than 1. 7/6 = 1 1/6, so add 1 more whole: 4 1/6.")
  (wrong-if (18 5) "Do not add the denominators. Parts: 2/3 + 1/2 = 4/6 + 3/6 = 7/6.")
  (hint "Parts: 2/3 + 1/2 = 4/6 + 3/6.")
  (hint "7/6 = 1 1/6. Add that whole to 3."))
```

---

## Worked example

```example
(example
  (problem "Find 3 5/6 + 2 3/4.")
  (step "Wholes: 3 + 2 = 5.")
  (step "Parts: 5/6 + 3/4 = 10/12 + 9/12 = 19/12.")
  (step "19/12 = 1 7/12. Regroup: 5 + 1 7/12 = 6 7/12.")
  (answer "3 5/6 + 2 3/4 = 6 7/12."))
```

```example
(example
  (problem "Find 4 4/5 + 1 1/2.")
  (step "Wholes: 4 + 1 = 5. Parts: 4/5 + 1/2 = 8/10 + 5/10 = 13/10 = 1 3/10.")
  (step (fraction (ask "5 + 1 3/10 = ? Type it like 3 1/4.") (answer 63 10) (equivalent) (true "5 + 1 3/10 = 63/10")
    (wrong-if (53 10) "Do not lose the whole from 13/10. 5 + 1 = 6, so 6 3/10.")))
  (answer "4 4/5 + 1 1/2 = 6 3/10."))
```

---

## Practice

```check
(fraction
  (ask "Find" (math "3 1/6 + 1 1/3") ".")
  (answer 9 2) (equivalent) (true "3 1/6 + 1 1/3 = 9/2")
  (wrong-if (13 3) "1/3 is 2 sixths. Parts: 1/6 + 2/6 = 3/6. So 4 3/6, which is 4 1/2.")
  (wrong-if (38 9) "Do not add the denominators. 1/3 = 2/6.")
  (hint "1/3 = 2/6."))
```

```check
(fraction
  (ask "Find" (math "2 3/4 + 3 5/8") ". Type it like 3 1/4.")
  (answer 51 8) (equivalent) (true "2 3/4 + 3 5/8 = 51/8")
  (wrong-if (43 8) "The parts make 11/8, more than 1. 11/8 = 1 3/8. Add the whole: 6 3/8.")
  (hint "3/4 = 6/8.")
  (hint "6/8 + 5/8 = 11/8 = 1 3/8."))
```

---

```check
(fraction
  (ask "Find" (math "1 2/5 + 1 1/2") ".")
  (answer 29 10) (equivalent) (true "1 2/5 + 1 1/2 = 29/10")
  (wrong-if (17 7) "Adding the tops and the bottoms gives sevenths. Use tenths: 4/10 + 5/10 = 9/10.")
  (hint "Use the denominator 10."))
```

```check
(choice
  (ask "Raj finds" (math "2 2/3 + 1 1/2 = 3 7/6") ". What should he do next?")
  (right "Regroup 6/6 as 1 whole: 4 1/6" (true "3 7/6 = 4 1/6"))
  (wrong "Nothing: 3 7/6 is done"
    "3 7/6 has the right value, but 7/6 is more than 1. Move the whole to the wholes: 4 1/6.")
  (wrong "Write 3 7/12"
    "7/6 is sixths, not twelfths. 7/6 = 1 1/6, so the sum is 4 1/6.")
  (hint "Is 7/6 more than 1?"))
```

So: add the wholes, add the parts with a common denominator, and
regroup when the parts make 1 or more.

# Lecture

## A long walk

On Saturday you walk two and a half miles.

On Sunday you walk one and a third miles.

How far did you walk in all? Numbers like these are called mixed
numbers. In this lesson you add them.

```figure
(number-line 30 290 110 0 5 1)
(text 290 150 "miles" 'right 'small)
(define goal (if (>= (said) 1) (+ 2.5 (/ 4 3)) 2.5))
(define p (min goal (* 0.9 (seconds))))
(if (>= p 2.5) (nl-jump 0 2.5 'cool "2 1/2"))
(if (>= p goal) (if (>= (said) 1) (nl-jump 2.5 goal 'warm "1 1/3")))
(circle (nl-x p) 100 5 'ink)
(if (>= (said) 2) (text 160 190 "2 1/2 + 1 1/3 = ?" 'centre 'body 'bold))
```

---

## What a mixed number is

A mixed number has two parts. Two and a half means two wholes and a
half more.

The big number counts the wholes. The fraction is the part that is
left.

One and a third is one whole and a third.

```figure
(still
  (frac-bar-at 30 40 70 26 1 1 'cool)
  (frac-bar-at 110 40 70 26 1 1 'cool)
  (frac-bar-at 190 40 70 26 2 1 'cool)
  (math 285 58 "2 1/2" 20))
(if (>= (said) 1)
  (begin
    (text 65 84 "whole" 'centre 'small)
    (text 145 84 "whole" 'centre 'small)
    (text 225 84 "part" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (frac-bar-at 30 120 70 26 1 1 'warm)
    (frac-bar-at 110 120 70 26 3 1 'warm)
    (math 285 138 "1 1/3" 20)))
```

---

## Two piles

To add mixed numbers, keep two piles. Wholes go with wholes. Parts go
with parts.

First the wholes. Two plus one is three.

Now the parts: a half and a third. They are unlike, so cut them into
sixths. Three sixths plus two sixths is five sixths.

Put the piles together. The sum is three and five sixths.

```figure
(define six (>= (said) 2))
(frac-bar-at 14 30 68 26 1 1 'cool)
(frac-bar-at 90 30 68 26 1 1 'cool)
(frac-bar-at 14 80 68 26 1 1 'cool)
(if six
  (begin
    (m5p3-thin 166 30 68 26 6 3 'cool)
    (m5p3-thin 166 80 68 26 6 2 'cool))
  (begin
    (frac-bar-at 166 30 68 26 2 1 'cool)
    (frac-bar-at 166 80 68 26 3 1 'cool)))
(math 280 50 "2 1/2" 20)
(math 280 100 "1 1/3" 20)
(if (= (said) 0)
  (begin
    (frame 8 22 152 90 'ink 1)
    (frame 162 22 78 90 'ink 1)
    (text 86 132 "wholes" 'centre 'small)
    (text 200 132 "parts" 'centre 'small)))
(if (>= (said) 1)
  (begin
    (frac-bar-at 14 150 68 26 1 1 'cool)
    (frac-bar-at 90 150 68 26 1 1 'cool)
    (frac-bar-at 166 150 68 26 1 1 'cool)))
(if six (m5p3-thin 242 150 68 26 6 5 'cool))
(if (>= (said) 3) (math 160 210 "3 5/6" 24))
```

---

## Too many parts

Now try two and three fourths plus one and a third.

The wholes make three, just as before.

The parts are fourths and thirds. Twelfths work for both. Three fourths
is nine twelfths. One third is four twelfths.

Nine twelfths plus four twelfths is thirteen twelfths. That is more
than one whole!

```figure
(still (math 160 30 "2 3/4 + 1 1/3" 22))
(if (>= (said) 1) (text 160 62 "wholes: 2 + 1 = 3" 'centre 'small))
(if (>= (said) 2)
  (begin
    (m5p3-thin 70 76 200 22 12 9 'cool)
    (math 36 88 "9/12" 14)
    (m5p3-thin 70 106 200 22 12 4 'warm)
    (math 36 118 "4/12" 14)))
(if (>= (said) 3)
  (begin
    (m5p3-thin 70 148 200 22 12 12 'warm)
    (m5p3-thin 70 148 200 22 12 9 'cool)
    (m5p3-thin 70 176 200 22 12 1 'warm)
    (text 160 222 "13/12: more than 1 whole" 'centre 'small 'bold)))
```

---

## Regroup

Twelve twelfths make one whole. So thirteen twelfths is one whole and
one twelfth more.

Move that whole over to the wholes. Now there are four wholes.

One twelfth is left in the parts. The sum is four and one twelfth.

```figure
(still
  (text 20 30 "wholes" 'small)
  (frac-bar-at 20 40 52 26 1 1 'cool)
  (frac-bar-at 80 40 52 26 1 1 'cool)
  (frac-bar-at 140 40 52 26 1 1 'cool)
  (text 40 112 "parts" 'small)
  (m5p3-thin 180 120 120 26 12 1 'warm))
(define k (if (>= (said) 1) (clamp (/ (modulo (seconds) 3) 1.5) 0 1) 0))
(define bx (lerp 40 200 k))
(define by (lerp 120 40 k))
(define bw (lerp 120 52 k))
(m5p3-thin bx by bw 26 12 12 'warm)
(if (= (said) 0) (text 100 166 "12/12 = 1 whole" 'centre 'small 'bold))
(if (>= (said) 2) (math 160 206 "3 + 1 1/12 = 4 1/12" 22))
```

---

## Like trading tens

You have done this before, with whole numbers.

When the ones add up to ten or more, you trade ten ones for one ten.

Here, twelve twelfths make one whole. You trade them for one whole, the
same way. This is called regrouping.

```figure
(still
  (base-ten 60 40 0 0 13)
  (text 70 100 "13 ones" 'centre 'small))
(if (>= (said) 1)
  (begin
    (arrow 110 58 180 58 'ink 1.5)
    (base-ten 210 40 0 1 3)
    (text 230 100 "1 ten, 3 ones" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 150 "10 ones make 1 ten" 'centre 'body)
    (text 160 180 "12 twelfths make 1 whole" 'centre 'body 'bold)))
```

---

## Two traps

Watch out for two mistakes.

First, do not add the bottoms. Two and three fourths plus one and a
third is not three and four sevenths.

Second, do not stop at three and thirteen twelfths. Its value is right,
but the part is more than one. Regroup it to get four and one twelfth.

```figure
(still (math 160 34 "2 3/4 + 1 1/3" 22))
(if (>= (said) 1)
  (begin
    (math 90 92 "3 4/7" 24)
    (line 60 76 120 104 'bad 2)
    (line 60 104 120 76 'bad 2)
    (text 150 96 "added the bottoms" 'small)))
(if (>= (said) 2)
  (begin
    (math 90 150 "3 13/12" 24)
    (text 150 154 "not finished" 'small)
    (arrow 90 166 90 186 'ink 1.5)
    (math 90 210 "4 1/12" 24)
    (text 150 214 "regrouped" 'small 'bold)))
```

---

## One more, slowly

Here is one more, slowly. Four and four fifths plus one and a half.

Guess first. A bit under five, plus one and a half. The sum should be a
bit over six.

Wholes: four plus one is five.

Parts: fifths and halves. Use tenths. Eight tenths plus five tenths is
thirteen tenths.

Thirteen tenths is one whole and three tenths. Regroup: five plus one
is six.

The sum is six and three tenths. That matches the guess.

```figure
(text 20 30 "4 4/5 + 1 1/2" 'body 'bold)
(if (>= (said) 1) (text 20 56 "guess: a bit over 6" 'body))
(if (>= (said) 2) (text 20 82 "wholes: 4 + 1 = 5" 'body))
(if (>= (said) 3) (text 20 108 "parts: 8/10 + 5/10 = 13/10" 'body))
(if (>= (said) 4) (text 20 134 "13/10 = 1 3/10, so 5 + 1 = 6" 'body))
(if (>= (said) 5)
  (begin
    (text 20 160 "sum: 6 3/10" 'body 'bold)
    (for-range 0 6 (lambda (i) (frac-bar-at (+ 20 (* i 38)) 184 32 22 1 1 'cool)))
    (m5p3-thin 248 184 50 22 10 3 'cool)))
```

---

## In short

To add mixed numbers, add the wholes. Then add the parts.

If the parts have unlike bottoms, make them the same size first.

If the parts make one or more, trade a whole into the wholes. Next, you
will try some yourself.

```figure
(text 160 60 "wholes + wholes, parts + parts" 'centre 'body)
(if (>= (said) 1) (text 160 100 "unlike? same-size parts first" 'centre 'body))
(if (>= (said) 2) (text 160 140 "1 or more? regroup" 'centre 'body 'bold))
```
