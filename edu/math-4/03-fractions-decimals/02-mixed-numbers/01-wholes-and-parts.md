# Wholes and parts

```lesson
(objective "Decompose a mixed number into wholes and a fraction, such as 2 1/8 = 1 + 1 + 1/8 = 8/8 + 8/8 + 1/8.")
(standards "4.NF.B.3b")
(minutes 20)
```

You can break a mixed number into wholes and a fraction.

A mixed number, like $2 1/8$, is a whole number and a fraction
together. It means 2 wholes and $1/8$ more:

$$ 2 1/8 = 1 + 1 + 1/8 $$

```figure
(m4p3-wholes 60 30 220 32 17 8 'warm)
(math 30 47 "1" 20)
(math 30 87 "1" 20)
(math 30 127 "1/8" 18)
(math 160 200 "2 1/8 = 1 + 1 + 1/8" 22)
```

```check
(number
  (ask "3 1/4 = 1 + 1 + 1 + 1/4. How many wholes are in" (math "3 1/4") "?")
  (answer 3) (true "3 1/4 = 1 + 1 + 1 + 1/4")
  (wrong-if 4 "The 4 is the denominator: the wholes are cut in fourths. The whole number is 3.")
  (wrong-if 1 "1 is the numerator of the fraction part. There are 3 wholes.")
  (hint "Look at the whole number in front."))
```

---

## Each whole as a fraction

A whole bar cut in eighths has 8 parts. So 1 whole is $8/8$. You can
write each 1 as eighths:

$$ 2 1/8 = 8/8 + 8/8 + 1/8 $$

```check
(fraction
  (ask "1 whole cut into fifths is how many fifths? Write it as a fraction.")
  (answer 5 5) (true "5/5 = 1")
  (wrong-if (1 5) "1/5 is one part. The whole has all 5 parts.")
  (hint "Count all the parts of the whole."))
```

---

## Write the sum

To decompose $1 3/5$ into fifths, write the 1 as $5/5$:

$$ 1 3/5 = 5/5 + 3/5 $$

```check
(fraction
  (ask "Finish: 2 2/3 = 3/3 + 3/3 + ?")
  (answer 2 3) (equivalent) (true "2 2/3 = 3/3 + 3/3 + 2/3")
  (wrong-if (3 3) "Each 3/3 is a whole. 2 wholes are done; now add the fraction part.")
  (hint "The part after the wholes is the fraction in 2 2/3."))
```

---

## Worked example

```example
(example
  (problem "Decompose 3 1/2 into wholes and halves.")
  (step "3 1/2 = 1 + 1 + 1 + 1/2.")
  (step "Each 1 is 2/2.")
  (answer "3 1/2 = 2/2 + 2/2 + 2/2 + 1/2."))
```

```example
(example
  (problem "Decompose 1 5/6 into sixths.")
  (step "1 5/6 = 1 + 5/6.")
  (step (fraction (ask "1 = ? sixths. Write it as a fraction.")
    (answer 6 6) (true "6/6 = 1")
    (wrong-if (1 6) "1/6 is one part. The whole has 6.")))
  (answer "1 5/6 = 6/6 + 5/6."))
```

---

## Practice

```check
(choice
  (ask "Which sum equals" (math "2 3/4") "?")
  (right "4/4 + 4/4 + 3/4" (true "4/4 + 4/4 + 3/4 = 2 3/4"))
  (wrong "2/4 + 3/4" (false "2/4 + 3/4 = 2 3/4")
    "2/4 is half of 1 whole, not 2 wholes. Each whole is 4/4.")
  (wrong "1 + 1 + 1 + 3/4" (false "1 + 1 + 1 + 3/4 = 2 3/4")
    "That is 3 wholes and 3/4. 2 3/4 has only 2 wholes.")
  (hint "Write each whole as 4/4."))
```

```check
(number
  (ask "1 + 1 + 1 + 1 + 5/8 is what mixed number? Type it like 2 1/4.")
  (answer 4.625) (from "4 + 5/8")
  (wrong-if 5 "There are 4 wholes and 5/8 more. 5 is the numerator.")
  (wrong-if 4 "Do not forget the 5/8.")
  (hint "Count the 1s. Then write the fraction after them."))
```

---

```check
(fraction
  (ask "Finish: 1 7/10 = ? + 7/10. Write the whole as tenths.")
  (answer 10 10) (true "10/10 + 7/10 = 1 7/10")
  (wrong-if (1 10) "1/10 is one part. 1 whole is 10 tenths.")
  (hint "1 whole = how many tenths?"))
```

So: a mixed number is wholes and a fraction; each whole can be
written as $b/b$.

# Lecture

## Two pies and a slice

Picture 3 pies. Each one is cut into 8 equal slices.

Two of the pies are still whole. From the third pie, only 1 slice is
left.

How much pie is there? There are 2 whole pies, and 1 eighth of a pie
more.

We call that 2 and 1 eighth. It is a mixed number.

```figure
(frac-circle 60 90 42 8 8 'warm)
(frac-circle 160 90 42 8 8 'warm)
(frac-circle 260 90 42 8 (if (>= (said) 1) 1 8) 'warm)
(if (>= (said) 2) (text 160 162 "2 wholes and 1/8 more" 'centre 'small))
(if (>= (said) 3) (math 160 205 "2 1/8" 32))
```

---

## A mixed number

A mixed number has two parts: a whole number and a fraction.

In 2 and 1 eighth, the 2 counts the whole things.

The 1 eighth is the part left over. It is less than one whole.

```figure
(still (m4p3-wholes 70 30 220 30 17 8 'warm))
(if (>= (said) 1)
  (begin
    (text 40 50 "1" 'centre 'body 'bold)
    (text 40 88 "1" 'centre 'body 'bold)
    (text 180 160 "2 wholes" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (math 40 125 "1/8" 16)
    (text 180 180 "and a part" 'centre 'small)))
(math 160 218 "2 1/8" 26)
```

---

## Break it apart

You can break 2 and 1 eighth into its pieces.

There is one whole, then another whole, then 1 eighth.

As a sum, that is $2 1/8 = 1 + 1 + 1/8$.

```say
(say "As a sum, that is: 2 and 1 eighth equals 1, plus 1, plus 1 eighth.")
```

Put the pieces back together and you get the mixed number again.
Nothing is lost.

```figure
(define gap (if (and (>= (said) 1) (< (said) 3)) 14 8))
(frac-bar-at 80 30 200 28 8 8 'warm)
(frac-bar-at 80 (+ 58 gap) 200 28 8 8 'warm)
(frac-bar-at 80 (+ 86 (* 2 gap)) 200 28 8 1 'warm)
(if (>= (said) 1)
  (begin
    (math 45 46 "1" 18)
    (math 45 (+ 74 gap) "+ 1" 18)
    (math 45 (+ 102 (* 2 gap)) "+ 1/8" 16)))
(if (>= (said) 2) (math 160 200 "2 1/8 = 1 + 1 + 1/8" 22))
```

---

## A whole as a fraction

Now look at one whole bar. It is cut into 8 equal parts. Watch the
parts fill up.

All 8 parts are there. So 1 whole is 8 eighths.

Every whole works like this. 1 whole is 5 fifths, or 3 thirds, or 10
tenths.

When you have the whole thing, the top number and the bottom number
are the same.

```figure
(define n (min 8 (floor (* 1.5 (modulo (seconds) 8)))))
(frac-bar-at 52 30 216 30 8 n 'warm)
(text 160 80 (string-append (fmt n 0) " of 8 parts") 'centre 'small)
(if (>= (said) 1) (math 290 50 "8/8" 16))
(if (>= (said) 2)
  (begin
    (frac-bar-at 90 100 180 20 5 5 'cool) (math 50 114 "5/5" 16)
    (frac-bar-at 90 130 180 20 3 3 'cool) (math 50 144 "3/3" 16)
    (frac-bar-at 90 160 180 20 10 10 'cool) (math 50 174 "10/10" 16)))
(if (>= (said) 3) (text 160 220 "top = bottom: 1 whole" 'centre 'body 'bold))
```

---

## All in eighths

Now swap each 1 for 8 eighths.

Then 2 and 1 eighth is $8/8 + 8/8 + 1/8$.

```say
(say "Then 2 and 1 eighth is 8 eighths, plus 8 eighths, plus 1 eighth.")
```

Count all the eighths: 8, then 16, then 17. So 2 and 1 eighth is 17
eighths in all.

```figure
(still (m4p3-wholes 80 30 200 30 17 8 'warm))
(math 40 46 "8/8" 16)
(math 40 84 "8/8" 16)
(math 40 122 "1/8" 16)
(if (>= (said) 1) (math 160 175 "2 1/8 = 8/8 + 8/8 + 1/8" 20))
(if (>= (said) 2)
  (begin
    (text 300 50 "8" 'right 'small 'bold)
    (text 300 88 "16" 'right 'small 'bold)
    (text 300 126 "17" 'right 'small 'bold)
    (text 160 220 "17 eighths in all" 'centre 'body 'bold)))
```

---

## A mistake to watch for

Some people write 2 and 3 fourths as 2 fourths plus 3 fourths.

But 2 fourths is only half of one whole. It is not 2 wholes.

Each whole is 4 fourths. So 2 and 3 fourths is 4 fourths, plus 4
fourths, plus 3 fourths.

```figure
(still
  (frac-bar-at 80 30 200 26 4 2 'bad)
  (math 45 44 "2/4" 16))
(if (>= (said) 1) (text 180 76 "only half of 1 whole" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (m4p3-wholes 80 100 200 26 11 4 'warm)
    (math 45 114 "4/4" 16)
    (math 45 148 "4/4" 16)
    (math 45 182 "3/4" 16)
    (math 160 222 "2 3/4 = 4/4 + 4/4 + 3/4" 18)))
```

---

## An example, slowly

Let's break 1 and 3 fifths into fifths.

First, split it into 1 whole and 3 fifths.

The whole is cut into fifths, so it is 5 fifths.

So 1 and 3 fifths is 5 fifths plus 3 fifths. That is 8 fifths in all.

```figure
(still (math 160 30 "1 3/5" 24))
(if (>= (said) 1)
  (begin
    (m4p3-wholes 80 60 200 30 8 5 'warm)
    (math 45 76 "1" 18)
    (math 45 114 "3/5" 16)))
(if (>= (said) 2) (text 180 150 "1 whole = 5/5" 'centre 'small 'bold))
(if (>= (said) 3)
  (begin
    (math 160 185 "1 3/5 = 5/5 + 3/5" 22)
    (text 160 225 "8 fifths in all" 'centre 'small)))
```

---

## In the kitchen

Mixed numbers show up in the kitchen. A recipe may ask for 2 and a
half cups of flour.

That is 1 cup, and 1 more cup, and half a cup.

Say you only have a half cup scoop. Each whole cup is 2 halves. So you
fill it 2 times, then 2 more times, then 1 more time. That is 5 scoops.

```figure
(still
  (text 160 26 "2 and a half cups" 'centre 'small 'bold))
(define (cup x f)
  (rect (+ x 2) (- 120 (* 66 f)) 46 (* 66 f) 'warm)
  (frame x 50 50 70 'ink 2))
(cup 50 1) (cup 135 1) (cup 220 0.5)
(if (>= (said) 1)
  (begin
    (text 75 142 "1" 'centre 'body)
    (text 160 142 "1" 'centre 'body)
    (math 245 140 "1/2" 16)))
(if (>= (said) 2)
  (let ((k (min 5 (+ 1 (floor (modulo (seconds) 7))))))
    (for-range 0 k
      (lambda (i)
        (wedge (+ 56 (* i 52)) 180 18 180 360 'cool)
        (text (+ 56 (* i 52)) 215 (fmt (+ i 1) 0) 'centre 'small)))))
```

---

## In short

A mixed number is some wholes and a fraction.

You can break it into 1, plus 1, plus the fraction.

And each whole can be a fraction with the same top and bottom, like 8
eighths.

```figure
(still (math 160 50 "2 1/8" 30))
(if (>= (said) 1) (math 160 115 "= 1 + 1 + 1/8" 22))
(if (>= (said) 2) (math 160 175 "= 8/8 + 8/8 + 1/8" 22))
```
