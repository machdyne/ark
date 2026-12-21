# Subtracting mixed numbers

```lesson
(objective "Subtract mixed numbers with unlike denominators, regrouping 1 whole when there are too few parts, such as 3 1/4 - 1 2/3 = 1 7/12.")
(standards "5.NF.A.1")
(minutes 25)
```

To subtract mixed numbers, write the parts with a common denominator.
Then subtract the wholes and subtract the parts.

$$ 4 5/6 - 1 1/2 $$

- Parts: $5/6 - 1/2 = 5/6 - 3/6 = 2/6$.
- Wholes: $4 - 1 = 3$.

So the difference is $3 2/6$, which is $3 1/3$.

```check
(fraction
  (ask "Find" (math "5 3/4 - 2 1/2") ".")
  (answer 13 4) (equivalent) (true "5 3/4 - 2 1/2 = 13/4")
  (wrong-if (7 2) "1/2 is 2 fourths, not 1. Parts: 3/4 - 2/4 = 1/4. So 3 1/4.")
  (hint "1/2 = 2/4.")
  (hint "Wholes: 5 - 2. Parts: 3/4 - 2/4."))
```

---

## Too few parts

$$ 3 1/4 - 1 2/3 $$

In twelfths: $3 3/12 - 1 8/12$. But 3 twelfths is less than 8 twelfths.

Regroup 1 of the 3 wholes as $12/12$:

$$ 3 3/12 = 2 + 12/12 + 3/12 = 2 15/12 $$

Now subtract: $2 15/12 - 1 8/12 = 1 7/12$.

```figure
(define go (toggle 'go "Regroup a whole" #f))
(frac-bar-at 20 30 80 26 1 1 'cool)
(frac-bar-at 120 30 80 26 1 1 'cool)
(if go (m5p3-thin 220 30 80 26 12 12 'cool) (frac-bar-at 220 30 80 26 1 1 'cool))
(m5p3-thin 20 80 80 26 12 3 'cool)
(text 160 140 (if go "2 wholes and 15/12" "3 wholes and 3/12") 'centre 'body 'bold)
(text 160 170 "Take away 1 8/12:" 'centre 'body)
(text 160 195 (if go "now there are enough twelfths" "only 3 twelfths: too few") 'centre 'small)
```

```check
(fraction
  (ask "Regroup 1 whole of" (math "4 1/5") ". It becomes 3 wholes and how many fifths? Type the fraction.")
  (answer 6 5) (true "4 1/5 = 3 + 6/5")
  (wrong-if (11 5) "1 whole is 5 fifths, not 10. 5/5 + 1/5 = 6/5.")
  (wrong-if (1 5) "You took a whole from the 4. That whole must be added to the parts: 5/5 + 1/5.")
  (hint "1 whole = 5/5.")
  (hint "5/5 + 1/5 = ?"))
```

---

## A common mistake

Some people subtract the smaller part from the bigger one, whichever
comes first:

$3 1/4 - 1 2/3$: "$2/3 - 1/4$ is $5/12$, so $2 5/12$." That is wrong.
You must take $2/3$ away from $1/4$, and $1/4$ is the smaller.
Regroup instead.

```check
(choice
  (ask "Find" (math "5 1/6 - 2 1/2") ".")
  (right "2 2/3" (true "5 1/6 - 2 1/2 = 2 2/3"))
  (wrong "3 1/3"
    "That takes 1/6 from 3/6, the wrong way round. 1/6 is less than 3/6, so regroup: 4 7/6 - 2 3/6 = 2 4/6.")
  (wrong "3 2/3"
    "When you regroup a whole as 6/6, the 5 wholes become 4. So 4 7/6 - 2 3/6 = 2 4/6.")
  (hint "1/2 = 3/6. Is 1/6 enough to take 3/6 away?")
  (hint "5 1/6 = 4 7/6."))
```

---

## Worked example

```example
(example
  (problem "Find 6 1/3 - 2 3/4.")
  (step "In twelfths: 6 4/12 - 2 9/12. 4 twelfths are too few.")
  (step "Regroup: 6 4/12 = 5 16/12.")
  (step "5 16/12 - 2 9/12 = 3 7/12.")
  (answer "6 1/3 - 2 3/4 = 3 7/12."))
```

```example
(example
  (problem "Find 4 1/2 - 1 4/5.")
  (step "In tenths: 4 5/10 - 1 8/10. Regroup: 3 15/10 - 1 8/10.")
  (step (fraction (ask "3 15/10 - 1 8/10 = ? Type it like 2 1/4.") (answer 27 10) (equivalent) (true "3 15/10 - 1 8/10 = 27/10")
    (wrong-if (37 10) "You regrouped a whole, so 3 wholes are left, not 4. 3 - 1 = 2.")))
  (answer "4 1/2 - 1 4/5 = 2 7/10."))
```

---

## Practice

```check
(fraction
  (ask "Find" (math "3 2/3 - 1 1/4") ".")
  (answer 29 12) (equivalent) (true "3 2/3 - 1 1/4 = 29/12")
  (wrong-if (17 12) "That subtracts 2 wholes, not 1. Wholes: 3 - 1 = 2. Parts: 8/12 - 3/12 = 5/12.")
  (hint "2/3 = 8/12 and 1/4 = 3/12."))
```

```check
(fraction
  (ask "Find" (math "5 1/4 - 2 5/8") ". Type it like 2 1/4.")
  (answer 21 8) (equivalent) (true "5 1/4 - 2 5/8 = 21/8")
  (wrong-if (27 8) "That takes 2/8 from 5/8, the wrong way round. Regroup: 4 10/8 - 2 5/8.")
  (hint "1/4 = 2/8. Are 2 eighths enough?")
  (hint "5 2/8 = 4 10/8."))
```

---

```check
(fraction
  (ask "Find" (math "4 - 1 2/5") ".")
  (answer 13 5) (equivalent) (true "4 - 1 2/5 = 13/5")
  (wrong-if (17 5) "4 has no fifths to take 2/5 from. Regroup: 4 = 3 5/5, so 3 5/5 - 1 2/5.")
  (hint "4 = 3 5/5."))
```

```check
(choice
  (ask "To find" (math "7 1/6 - 3 3/4") ", which first step is right?")
  (right "Write 7 2/12 - 3 9/12, then regroup to 6 14/12" (true "7 1/6 = 6 14/12"))
  (wrong "Find 3/4 - 1/6, since it is the bigger minus the smaller"
    "You must take 3/4 away from 1/6, not the other way. Regroup a whole to get enough twelfths.")
  (wrong "Write 7 2/12 = 7 14/12"
    "Adding 12/12 adds a whole. Take it from the 7: 6 14/12.")
  (hint "1/6 = 2/12 and 3/4 = 9/12."))
```

When the first number has too few parts, regroup 1 whole as parts,
then subtract.

# Lecture

## A piece of ribbon

A ribbon is four and five sixths meters long. You cut off one and a
half meters.

How much ribbon is left? You need to subtract mixed numbers.

Last time, you added wholes and parts in two piles. Subtracting works
the same way, with one new trick.

```figure
(m5p3-line 30 290 140 5 6 'whole)
(nl-mark (/ 29 6) 'cool)
(math (nl-x (/ 29 6)) 80 "4 5/6" 16)
(if (>= (said) 1)
  (begin
    (nl-jump (/ 29 6) (/ 10 3) 'warm "cut")
    (text 160 200 "4 5/6 - 1 1/2 = ?" 'centre 'big 'bold)))
```

---

## Wholes and parts

Start with the parts. You have five sixths, and you take away one half.

The denominators are unlike. One half is three sixths. So five sixths
minus three sixths is two sixths.

Now the wholes: 4 minus 1 is 3.

So the difference is three and two sixths. That is the same as three
and one third. So three and one third meters of ribbon are left.

```figure
(still
  (for-range 0 4 (lambda (i) (frac-bar-at (+ 20 (* 50 i)) 40 44 26 1 1 'cool)))
  (text 107 85 "wholes" 'centre 'small)
  (text 265 85 "parts" 'centre 'small))
(m5p3-thin 230 40 70 26 6 (if (>= (said) 1) 2 5) 'cool)
(if (>= (said) 1)
  (begin
    (line 254 40 289 66 'ink 2)
    (line 254 66 289 40 'ink 2)
    (math 160 135 "5/6 - 3/6 = 2/6" 20)))
(if (>= (said) 2)
  (begin
    (line 20 40 64 66 'ink 2)
    (line 20 66 64 40 'ink 2)
    (text 160 168 "4 - 1 = 3" 'centre 'body)))
(if (>= (said) 3) (math 160 210 "3 2/6 = 3 1/3" 22))
```

---

## Too few parts

Now try three and one fourth minus one and two thirds.

The denominators are unlike, so use twelfths. One fourth is three
twelfths. Two thirds is eight twelfths.

So you have three and three twelfths. You must take away one and eight
twelfths.

But you have only three twelfths. You cannot take eight twelfths away
from three.

```figure
(still (math 160 46 "3 1/4 - 1 2/3" 22))
(if (>= (said) 1)
  (begin
    (math 100 88 "1/4 = 3/12" 18)
    (math 220 88 "2/3 = 8/12" 18)))
(if (>= (said) 2)
  (begin
    (for-range 0 3 (lambda (i) (frac-bar-at (+ 20 (* 100 i)) 110 80 26 1 1 'cool)))
    (m5p3-thin 20 146 80 26 12 3 'cool)
    (text 115 164 "only 3 twelfths" 'left 'small)))
(if (>= (said) 3) (text 160 205 "8 twelfths? too few!" 'centre 'body 'bold))
```

---

## Break a whole

So break one of the three wholes into twelfths. One whole is twelve
twelfths.

Now two wholes are left. The parts are twelve twelfths plus three
twelfths. That makes fifteen twelfths.

So three and three twelfths is the same as two and fifteen twelfths.
Nothing was lost. It was only regrouped.

```figure
(still
  (frac-bar-at 20 30 80 26 1 1 'cool)
  (frac-bar-at 120 30 80 26 1 1 'cool)
  (m5p3-thin 220 30 80 26 12 12 'cool)
  (m5p3-thin 20 80 80 26 12 3 'cool))
(text 160 140 (if (>= (said) 1) "2 wholes and 15/12" "1 whole = 12/12") 'centre 'body 'bold)
(if (>= (said) 1) (arrow 250 62 110 92 'ink 1.5))
(if (>= (said) 2) (math 160 195 "3 3/12 = 2 15/12" 22))
```

---

## Now subtract

Now subtract. Parts first: fifteen twelfths minus eight twelfths is
seven twelfths.

Then the wholes: 2 minus 1 is 1.

So $3 1/4 - 1 2/3 = 1 7/12$.

```say
(say "So three and one fourth minus one and two thirds equals one and seven twelfths.")
```

```figure
(still (math 160 50 "2 15/12 - 1 8/12" 22))
(math 160 105 "15/12 - 8/12 = 7/12" 20)
(if (>= (said) 1) (text 160 145 "2 - 1 = 1" 'centre 'body))
(if (>= (said) 2) (math 160 200 "1 7/12" 26))
```

---

## Like breaking a ten

You have done this with whole numbers. Think of 52 minus 18.

There are only 2 ones, and you must take away 8. So you break a ten
into 10 ones.

Now there are 4 tens and 12 ones. Then 12 minus 8 is 4, and 52 minus
18 is 34.

Breaking a whole into twelfths is the same move. Both are regrouping.

```figure
(still
  (for-range 0 5 (lambda (i) (rect (+ 30 (* 12 i)) 40 8 50 'grey) (frame (+ 30 (* 12 i)) 40 8 50 'ink 1)))
  (for-range 0 2 (lambda (i) (rect (+ 100 (* 12 i)) 82 8 8 'grey) (frame (+ 100 (* 12 i)) 82 8 8 'ink 1)))
  (text 75 120 "52" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (arrow 132 65 162 65 'ink 1.5)
    (for-range 0 4 (lambda (i) (rect (+ 170 (* 12 i)) 40 8 50 'grey) (frame (+ 170 (* 12 i)) 40 8 50 'ink 1)))
    (for-range 0 12 (lambda (i)
      (rect (+ 225 (* 12 (modulo i 4))) (+ 54 (* 12 (floor (/ i 4)))) 8 8 'grey)
      (frame (+ 225 (* 12 (modulo i 4))) (+ 54 (* 12 (floor (/ i 4)))) 8 8 'ink 1)))
    (text 230 120 "4 tens, 12 ones" 'centre 'small)))
(if (>= (said) 2) (text 160 160 "12 - 8 = 4, so 52 - 18 = 34" 'centre 'body))
(if (>= (said) 3) (text 160 200 "1 whole = 12 twelfths: the same move" 'centre 'small 'bold))
```

---

## A common mistake

Here is a common mistake. In three and one fourth minus one and two
thirds, some people flip the parts.

They take one fourth from two thirds, since two thirds is bigger. Then
they get two and five twelfths.

But the problem takes two thirds away, not one fourth. You must regroup
instead.

Check by adding back. One and seven twelfths plus one and two thirds is
three and one fourth. So one and seven twelfths is right.

```figure
(still (math 160 46 "3 1/4 - 1 2/3" 22))
(if (>= (said) 1)
  (begin
    (math 100 95 "2 5/12" 22)
    (line 70 75 130 105 'ink 2)
    (line 70 105 130 75 'ink 2)
    (text 160 98 "parts flipped" 'left 'small)))
(if (>= (said) 2) (text 160 140 "take 2/3 away: regroup" 'centre 'body))
(if (>= (said) 3) (math 160 200 "1 7/12 + 1 2/3 = 3 1/4" 20))
```

---

## A whole number first

What about four minus one and two fifths? The 4 has no fifths at all.

So regroup. Break one whole into five fifths. Then 4 is the same as
three and five fifths.

Now subtract. Five fifths minus two fifths is three fifths. And 3 minus
1 is 2. The answer is two and three fifths.

```figure
(still (math 160 46 "4 - 1 2/5" 22))
(for-range 0 3 (lambda (i) (frac-bar-at (+ 30 (* 70 i)) 75 60 26 1 1 'cool)))
(if (>= (said) 1)
  (begin
    (m5p3-thin 240 75 60 26 5 5 'cool)
    (math 160 145 "4 = 3 5/5" 20))
  (frac-bar-at 240 75 60 26 1 1 'cool))
(if (>= (said) 2) (math 160 200 "3 5/5 - 1 2/5 = 2 3/5" 20))
```

---

## An example, slowly

Let us find six and one third minus two and three fourths.

Use twelfths. One third is four twelfths, and three fourths is nine
twelfths.

You have only four twelfths, but you need nine. So regroup: six and
four twelfths becomes five and sixteen twelfths.

Parts: sixteen twelfths minus nine twelfths is seven twelfths. Wholes:
5 minus 2 is 3.

So the answer is three and seven twelfths.

```figure
(still (math 160 42 "6 1/3 - 2 3/4" 22))
(if (>= (said) 1) (math 160 86 "6 4/12 - 2 9/12" 20))
(if (>= (said) 2) (math 160 130 "5 16/12 - 2 9/12" 20))
(if (>= (said) 3) (text 160 168 "7 twelfths and 3 wholes" 'centre 'body))
(if (>= (said) 4) (math 160 210 "3 7/12" 26))
```

---

## Check, and in short

You can check by adding. Three and seven twelfths plus two and three
fourths should give six and one third.

Three fourths is nine twelfths. So the sum is five and sixteen twelfths.
That is six and four twelfths, or six and one third. It checks!

To subtract mixed numbers, use a common denominator. If there are too
few parts, regroup a whole. Next, you will try it yourself.

```figure
(still (text 160 45 "3 7/12 + 2 3/4 = ?" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (math 160 95 "5 16/12 = 6 4/12" 20)
    (math 160 140 "= 6 1/3" 22)))
(if (>= (said) 2) (text 160 195 "too few parts? regroup a whole" 'centre 'body 'bold))
```
