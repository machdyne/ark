# Quotients as mixed numbers

```lesson
(objective "Write a quotient greater than 1 as a mixed number, such as 17 ÷ 5 = 17/5 = 3 2/5, and link it to 17 ÷ 5 = 3 R 2.")
(standards "5.NF.B.3")
(minutes 25)
```

A quotient can be a mixed number. $17 ÷ 5 = 17/5$, and $17/5$ is more
than 1. Write it as a mixed number.

5 fifths make 1 whole. 17 fifths are 3 groups of 5 fifths, and 2
fifths more:

$$ 17/5 = 3 2/5 $$

```figure
(m5p3-line 30 290 120 4 5 'whole)
(nl-mark (/ 17 5) 'warm)
(math (nl-x (/ 17 5)) 90 "17/5 = 3 2/5" 18)
(caption "17 fifths: 3 wholes and 2 fifths")
```

```check
(fraction
  (ask "Write" (math "13 ÷ 4") "as a mixed number.")
  (answer 13 4) (equivalent) (true "13 ÷ 4 = 3 1/4")
  (wrong-if (4 13) "4/13 is 4 ÷ 13. The dividend, 13, goes on top: 13/4.")
  (hint "13 ÷ 4 = 13/4.")
  (hint "How many groups of 4 in 13? What is left?"))
```

---

## The remainder becomes a fraction

You know $17 ÷ 5 = 3 R 2$: 3 each, and 2 left over.

When the 2 left-over wholes can be cut, share them too. 2 wholes
shared by 5 is $2/5$ each.

$$ 17 ÷ 5 = 3 2/5 $$

The remainder is the numerator. The divisor is the denominator.

```check
(fraction
  (ask "You know" (math "23 ÷ 6") "is 3 R 5. Write the quotient as a mixed number.")
  (answer 23 6) (equivalent) (true "23 ÷ 6 = 3 5/6")
  (wrong-if (74 23) "That is 3 5/23. The remainder is shared by the divisor, 6, so it is 5/6, not 5/23.")
  (hint "The remainder 5 shared by 6 people.")
  (hint "3 and 5/6."))
```

---

## Sharing in a picture

7 brownies, 3 people. Each person gets 2 whole brownies, with 1 left.
Cut that 1 into 3 parts: each gets $1/3$ more.

$$ 7 ÷ 3 = 2 1/3 $$

```figure
(for-range 0 7 (lambda (i)
  (frac-bar-at (+ 14 (* i 43)) 50 38 38 (if (= i 6) 3 1) (if (or (= i 0) (= i 3) (= i 6)) 1 0) 'cool)))
(for-range 0 7 (lambda (i)
  (text (+ 33 (* i 43)) 110 (if (= i 6) "cut" (fmt (+ 1 (modulo i 3)) 0)) 'centre 'small)))
(text 160 150 "Person 1: 2 whole brownies and 1/3" 'centre 'small 'bold)
(text 160 172 "(Person 1's shares are shaded.)" 'centre 'small)
```

```check
(number
  (ask "4 friends share 9 apples equally. How many apples does each get? Type it like 2 1/4.")
  (answer 2.25) (from "9 ÷ 4")
  (wrong-if 2 "That leaves 1 apple. Cut it into 4: each gets 1/4 more.")
  (wrong-if 2.1 "The remainder 1 is shared by 4, so it is 1/4, not 1 tenth.")
  (hint "9 ÷ 4 = 2 R 1.")
  (hint "The 1 left over is shared by 4."))
```

---

## Worked example

```example
(example
  (problem "Write 29 ÷ 8 as a mixed number.")
  (step "29 ÷ 8 = 3 R 5, since 3 x 8 = 24 and 29 - 24 = 5.")
  (step "The 5 left over shared by 8 is 5/8.")
  (step "So 29 ÷ 8 = 29/8 = 3 5/8.")
  (answer "29 ÷ 8 = 3 5/8."))
```

```example
(example
  (problem "Write 40 ÷ 7 as a mixed number.")
  (step "40 ÷ 7 = 5 R 5, since 5 x 7 = 35.")
  (step (fraction (ask "So 40 ÷ 7 = ? Type it like 2 1/4.") (answer 40 7) (equivalent) (true "40 ÷ 7 = 5 5/7")
    (wrong-if (10 7) "The 5 wholes stay wholes. Only the remainder 5 becomes 5/7: 5 5/7.")))
  (answer "40 ÷ 7 = 5 5/7."))
```

---

## Practice

```check
(fraction
  (ask "Write" (math "11 ÷ 3") "as a mixed number.")
  (answer 11 3) (equivalent) (true "11 ÷ 3 = 3 2/3")
  (wrong-if (5 3) "11 ÷ 3 is 3 R 2. The whole part is 3, then 2/3.")
  (hint "3 x 3 = 9. What is left?"))
```

```check
(fraction
  (ask "Write" (math "50 ÷ 9") "as a mixed number.")
  (answer 50 9) (equivalent) (true "50 ÷ 9 = 5 5/9")
  (wrong-if (59 9) "That is 6 5/9. 6 x 9 = 54 is more than 50, so the whole part is 5.")
  (hint "5 x 9 = 45."))
```

---

```check
(choice
  (ask "Which is equal to" (math "26 ÷ 4") "?")
  (right "6 2/4, which is 6 1/2" (true "26 ÷ 4 = 6 1/2"))
  (wrong "6 R 2, which is 6 2/10"
    "The remainder 2 is shared by 4, the divisor. That is 2/4, not 2/10.")
  (wrong "4/26"
    "4/26 is 4 ÷ 26. The dividend, 26, goes on top.")
  (hint "26 ÷ 4 = 6 R 2."))
```

```check
(number
  (ask "Between which two whole numbers is" (math "38/5") "? Type the smaller one.")
  (answer 7) (from "(38 - 3)/5")
  (wrong-if 8 "That is the bigger one. 38/5 = 7 3/5, between 7 and 8.")
  (hint "38 ÷ 5 = 7 R 3."))
```

A quotient with a remainder can be a mixed number: the remainder over
the divisor.

# Lecture

## More than one whole

Last time, you saw that a fraction is a division. Eight divided by five
is eight fifths, and that is more than one.

Now take seventeen divided by five. It is seventeen fifths.

Seventeen is bigger than five, so the answer is more than one. But how
much more? Let us find out.

```figure
(still (math 160 60 "8 ÷ 5 = 8/5" 22))
(if (>= (said) 1) (math 160 125 "17 ÷ 5 = 17/5" 22))
(if (>= (said) 2) (text 160 195 "more than 1, but how much?" 'centre 'body 'bold))
```

---

## Five fifths make one

Here is a number line from zero to four. Each whole is cut into five
equal parts, so each part is one fifth.

Hop one fifth at a time. Five hops make one whole.

Fifteen hops reach three. That is three groups of five fifths.

Two more hops make seventeen. You land two fifths past three.

So seventeen fifths is three and two fifths. That is a mixed number.

```figure
(still (m5p3-line 30 290 140 4 5 'whole))
(define n (cond ((= (said) 0) 0) ((= (said) 1) 5) ((= (said) 2) 15) (else 17)))
(for-range 0 n
  (lambda (i) (arc (+ 36.5 (* 13 i)) 140 6.5 0 180 'warm 1.5)))
(text 160 50
  (cond ((= (said) 0) "each part is 1/5")
        ((= (said) 1) "5 fifths = 1 whole")
        ((= (said) 2) "15 fifths = 3 wholes")
        ((= (said) 3) "17 fifths")
        (else "17/5 = 3 2/5"))
  'centre 'body 'bold)
(if (>= (said) 3)
  (begin
    (dot 251 140 'warm)
    (math 251 110 "3 2/5" 18)))
```

---

## The remainder you know

You already know another way to write this. Seventeen divided by five
is three, remainder two.

Five times three is fifteen. Seventeen take away fifteen leaves two.

Look back at the number line. The three is the three wholes. The
remainder, two, is the two extra fifths.

```figure
(still (math 160 60 "17 ÷ 5 = 3 R 2" 22))
(if (>= (said) 1)
  (begin
    (text 160 110 "5 x 3 = 15" 'centre 'body)
    (text 160 135 "17 - 15 = 2" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (text 160 180 "3: the 3 wholes" 'centre 'body)
    (text 160 205 "2: the 2 extra fifths" 'centre 'body 'bold)))
```

---

## Share what is left

Here is why the two becomes two fifths. Five friends share seventeen
granola bars. Each friend takes three whole bars. That uses fifteen.

Two bars are left over. Do not stop there: share them too.

Cut each of the two bars into five equal parts, one for each friend.

Each friend gets one part from each bar. That is two fifths more.

So each friend gets three and two fifths bars.

```figure
(still
  (for-range 0 5
    (lambda (j)
      (for-range 0 3
        (lambda (r) (frac-bar-at (+ 46 (* 48 j)) (+ 24 (* 14 r)) 36 10 1 1 'cool)))
      (text (+ 64 (* 48 j)) 82 (fmt (+ j 1) 0) 'centre 'body 'bold))))
(if (>= (said) 2)
  (m5p3-share 40 100 240 20 2 5)
  (begin
    (frac-bar-at 40 100 240 20 1 0 'cool)
    (frac-bar-at 40 128 240 20 1 0 'cool)))
(text 160 178
  (cond ((= (said) 0) "3 bars each: that uses 15")
        ((= (said) 1) "2 bars are left over")
        ((= (said) 2) "cut each into 5 parts")
        (else "1 part from each: 2/5 more"))
  'centre 'body)
(if (>= (said) 4) (text 160 205 "each friend: 3 2/5 bars" 'centre 'body 'bold))
```

---

## Where each number goes

Now put the two ways side by side. Seventeen divided by five is three,
remainder two. As a mixed number, it is three and two fifths.

The quotient, three, is the whole number part.

The remainder, two, is the numerator. It is the part still to share.

The divisor, five, is the denominator. It tells how many people share
the remainder.

```figure
(still (math 160 50 "17 ÷ 5 = 3 R 2" 20))
(if (>= (said) 1) (text 160 100 "whole number: 3, the quotient" 'centre 'body))
(if (>= (said) 2) (text 160 130 "numerator: 2, the remainder" 'centre 'body))
(if (>= (said) 3) (text 160 160 "denominator: 5, the divisor" 'centre 'body))
(math 160 205 "17 ÷ 5 = 3 2/5" 22)
```

---

## A slip to watch for

A common slip is to put the remainder over the wrong number.
Twenty-three divided by six is three, remainder five.

The remainder, five, is shared by six, the divisor. So it is five
sixths, not five twenty-thirds.

Another slip is to write the remainder as tenths. Twenty-six divided by
four is six, remainder two. That is not six and two tenths.

The two is shared by four, so it is two fourths. That is six and one
half.

```figure
(still (math 160 40 "23 ÷ 6 = 3 R 5" 18))
(if (>= (said) 1)
  (begin
    (math 95 100 "3 5/6" 20)
    (math 225 100 "3 5/23" 20)
    (line 195 78 255 112 'bad 2)
    (line 195 112 255 78 'bad 2)))
(if (>= (said) 2)
  (begin
    (math 160 150 "26 ÷ 4 = 6 R 2" 18)
    (math 240 200 "6 2/10" 20)
    (line 212 178 268 210 'bad 2)
    (line 212 210 268 178 'bad 2)))
(if (>= (said) 3) (math 95 200 "6 2/4 = 6 1/2" 20))
```

---

## One more, slowly

A ribbon is twenty-two feet long. It is cut into three equal pieces.
How long is each piece?

That is twenty-two divided by three. Twenty-two is bigger than three,
so each piece is longer than one foot.

Three times seven is twenty-one. So twenty-two divided by three is
seven, remainder one.

The one foot left over is cut into three equal parts too. Each piece
gets one third of a foot.

So each piece is seven and one third feet long.

```figure
(m5p3-tape 40 60 240 30 3 0 'cool "22 feet" (if (>= (said) 4) "7 1/3 feet" "?"))
(if (>= (said) 1) (math 160 145 (if (>= (said) 2) "22 ÷ 3 = 7 R 1" "22 ÷ 3") 18))
(if (>= (said) 2) (text 160 175 "3 x 7 = 21, and 1 foot is left" 'centre 'small))
(if (>= (said) 3) (text 160 200 "1 foot shared by 3: 1/3 foot each" 'centre 'small 'bold))
```

---

## Check it backward

You can check a mixed number. Turn it back into fifths.

Three wholes are fifteen fifths. Add the two fifths, and you have
seventeen fifths.

In numbers: five times three is fifteen, and fifteen plus two is
seventeen. That is the dividend you started with.

If you get back to the dividend, your answer is right.

```figure
(still
  (frac-bar-at 40 24 240 20 5 5 'cool)
  (frac-bar-at 40 52 240 20 5 5 'cool)
  (frac-bar-at 40 80 240 20 5 5 'cool)
  (frac-bar-at 40 108 240 20 5 2 'cool))
(text 160 155 "3 wholes and 2 fifths" 'centre 'body)
(if (>= (said) 1) (text 160 180 "15 fifths + 2 fifths = 17 fifths" 'centre 'small))
(if (>= (said) 2) (text 160 205 "5 x 3 + 2 = 17" 'centre 'body 'bold))
```

---

## Between two wholes

A mixed number tells you at once where the answer lies. Three and two
fifths is between three and four.

Try thirty-eight divided by five. It is seven, remainder three. So
thirty-eight fifths is seven and three fifths.

That lies between seven and eight, a little past the middle.

```figure
(define big (>= (said) 1))
(define lo (if big 5 0))
(define v (if big 7.6 3.4))
(number-line 40 280 140 lo (+ lo 5) 1 1)
(nl-mark v 'warm)
(math (nl-x v) 112 (if big "7 3/5" "3 2/5") 18)
(if big (math 160 60 "38 ÷ 5 = 7 R 3" 20))
(text 160 200 (cond ((>= (said) 2) "between 7 and 8, past the middle") ((= (said) 1) "38/5 = 7 3/5") (else "between 3 and 4")) 'centre 'body 'bold)
```

---

## In short

A quotient can be more than one. Then you can write it as a mixed
number.

Divide to find the whole number part and the remainder.

The remainder goes over the divisor. Seventeen divided by five is three
and two fifths. Next, you will try some yourself.

```figure
(still (math 160 60 "17 ÷ 5 = 3 R 2" 22))
(if (>= (said) 1) (text 160 115 "whole number part and remainder" 'centre 'body))
(if (>= (said) 2)
  (begin
    (math 160 170 "17 ÷ 5 = 3 2/5" 24)
    (text 160 210 "the remainder over the divisor" 'centre 'body 'bold)))
```
