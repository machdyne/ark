# A fraction is a division

```lesson
(objective "Write a division as a fraction and a fraction as a division, a/b = a ÷ b, such as 3 ÷ 4 = 3/4 and 12/3 = 12 ÷ 3 = 4.")
(standards "5.NF.B.3")
(minutes 20)
```

Sharing 3 pancakes among 4 people is the division $3 ÷ 4$. Each person
gets $3/4$. So

$$ 3 ÷ 4 = 3/4 $$

Every fraction is a division: the numerator divided by the denominator.

$$ a/b = a ÷ b $$

```figure
(number-line 30 290 120 0 1 0.25 1)
(nl-mark 0.75 'warm)
(math (nl-x 0.75) 90 "3 ÷ 4 = 3/4" 18)
(caption "3 ÷ 4 lands at 3/4 on the number line.")
```

```check
(fraction
  (ask "Write" (math "5 ÷ 6") "as a fraction.")
  (answer 5 6) (true "5 ÷ 6 = 5/6")
  (wrong-if (6 5) "The number being divided goes on top: 5 ÷ 6 = 5/6. 6/5 would be 6 ÷ 5.")
  (hint "The first number is the numerator."))
```

---

## A fraction as a division

Read the fraction bar as "divided by".

- $2/9 = 2 ÷ 9$
- $12/3 = 12 ÷ 3 = 4$
- $20/5 = 20 ÷ 5 = 4$

When the denominator divides the numerator with no remainder, the
fraction is a whole number.

```check
(number
  (ask "What whole number is" (math "18/6") "?")
  (answer 3) (from "18 ÷ 6")
  (wrong-if 12 "18/6 means 18 ÷ 6, not 18 - 6.")
  (wrong-if 108 "18/6 means 18 divided by 6, not 18 times 6.")
  (hint "18/6 = 18 ÷ 6."))
```

---

## The order matters

$3 ÷ 4$ and $4 ÷ 3$ are not the same.

- $3 ÷ 4 = 3/4$: less than 1.
- $4 ÷ 3 = 4/3$: more than 1.

The dividend, the number being divided, is the numerator. The divisor
is the denominator.

```check
(choice
  (ask "Which is equal to" (math "7 ÷ 2") "?")
  (right "7/2" (true "7 ÷ 2 = 7/2"))
  (wrong "2/7"
    "2/7 is 2 ÷ 7. The dividend, 7, goes on top: 7/2.")
  (wrong "7 - 2"
    "The fraction bar means divide, not subtract.")
  (hint "The dividend goes on top."))
```

---

## Worked example

```example
(example
  (problem "Write 9 ÷ 4 as a fraction, and 30/6 as a division.")
  (step "9 ÷ 4: the dividend 9 is the numerator. 9 ÷ 4 = 9/4.")
  (step "30/6: the numerator divided by the denominator. 30/6 = 30 ÷ 6.")
  (step "30 ÷ 6 = 5.")
  (answer "9 ÷ 4 = 9/4, and 30/6 = 30 ÷ 6 = 5."))
```

```example
(example
  (problem "Write 2 ÷ 5 as a fraction.")
  (step "The dividend 2 is the numerator, the divisor 5 the denominator.")
  (step (fraction (ask "2 ÷ 5 = ?") (answer 2 5) (true "2 ÷ 5 = 2/5")
    (wrong-if (5 2) "5/2 is 5 ÷ 2. Put the dividend, 2, on top.")))
  (answer "2 ÷ 5 = 2/5."))
```

---

## Practice

```check
(fraction
  (ask "Write" (math "11 ÷ 12") "as a fraction.")
  (answer 11 12) (true "11 ÷ 12 = 11/12")
  (wrong-if (12 11) "That is 12 ÷ 11. The dividend, 11, goes on top.")
  (hint "Numerator first."))
```

```check
(number
  (ask "What whole number is" (math "56/8") "?")
  (answer 7) (from "56 ÷ 8")
  (wrong-if 48 "The fraction bar means divide. 56 ÷ 8 = 7.")
  (hint "8 x ? = 56"))
```

---

```check
(choice
  (ask "Which is NOT equal to the others?")
  (right "6/24" (false "6/24 = 4"))
  (wrong "24/6"
    "24/6 = 24 ÷ 6 = 4. It is equal to the others.")
  (wrong "24 ÷ 6"
    "24 ÷ 6 = 4, the same as 24/6.")
  (wrong "4"
    "24 ÷ 6 = 4, so 4 is equal to 24/6.")
  (hint "Work out each one. Which is less than 1?"))
```

```check
(fraction
  (ask "A 5-meter board is cut into 8 equal pieces. How long is each piece, in meters? Write a fraction.")
  (answer 5 8) (equivalent) (true "5 ÷ 8 = 5/8")
  (wrong-if (8 5) "Each piece is shorter than 1 meter, since there are more pieces than meters. 5 ÷ 8 = 5/8.")
  (hint "The length is 5 ÷ 8."))
```

A fraction $a/b$ is the same as $a ÷ b$: the numerator divided by the
denominator.

# Lecture

## Sharing is dividing

Last time, four friends shared three pancakes. Each friend got three
fourths of a pancake.

Sharing equally is dividing. Three pancakes shared by four friends is
three divided by four.

So three divided by four is three fourths. The answer to the division
is the fraction.

```figure
(still (m5p3-share 40 24 240 26 3 4))
(if (= (said) 1) (math 160 180 "3 ÷ 4" 24))
(if (>= (said) 2) (math 160 180 "3 ÷ 4 = 3/4" 24))
```

---

## Four equal parts of three

Here is another way to see it. This number line runs from zero to
three.

Divide the three into four equal parts. Each jump is the same size.

The first jump ends at three fourths. So each part is three fourths
long.

Four jumps of three fourths reach three. Nothing is left over, so the
parts are right.

```figure
(still (m5p3-line 40 280 140 3 4 'whole))
(define n (if (>= (said) 3) 4 (if (>= (said) 1) (+ 1 (modulo (floor (seconds)) 4)) 0)))
(for-range 0 n
  (lambda (i) (arc (+ 70 (* 60 i)) 140 30 0 180 'warm 1.5)))
(text 160 40 "3 cut into 4 equal parts" 'centre 'body)
(if (>= (said) 2)
  (begin
    (dot 100 140 'warm)
    (math 70 94 "3/4" 16)))
(if (>= (said) 3) (text 160 205 "4 jumps of 3/4 make 3" 'centre 'body 'bold))
```

---

## Read the bar as "divided by"

This works for every fraction. The fraction bar means divided by.

The numerator is divided by the denominator. Two ninths is two divided
by nine.

It works the other way too. Any division can be written as a fraction.
Five divided by six is five sixths.

```figure
(still (math 160 80 "a/b = a ÷ b" 30))
(if (>= (said) 1) (math 160 145 "2/9 = 2 ÷ 9" 22))
(if (>= (said) 2) (math 160 205 "5 ÷ 6 = 5/6" 22))
```

---

## Some fractions are whole numbers

Now try twelve thirds. As a division, it is twelve divided by three.

On this number line, each hop is one third. Every three hops make one
whole.

Twelve hops land on four. So twelve thirds is four.

That matches the division. Twelve divided by three is four.

```figure
(still (m5p3-line 30 290 130 4 3 'whole))
(define n (if (>= (said) 2) 12 (if (>= (said) 1) 3 0)))
(for-range 0 n
  (lambda (i) (arc (+ 30 (* (/ 260 12) (+ i 0.5))) 130 (/ 130 12) 0 180 'warm 1.5)))
(math 160 70 (if (>= (said) 3) "12/3 = 12 ÷ 3 = 4" "12/3 = 12 ÷ 3") 22)
(if (= (said) 1) (text 160 195 "3 hops = 1 whole" 'centre 'body))
(if (>= (said) 2)
  (begin
    (dot 290 130 'warm)
    (text 160 195 "12 hops = 4 wholes" 'centre 'body 'bold)))
```

---

## Check by multiplying

You can check a division by multiplying. They are inverse operations.

Twelve shared by three people is four each. And four times three is
twelve, so it checks.

Twenty fifths is twenty divided by five. That is four, since four times
five is twenty.

When the denominator divides the numerator with no remainder, the
fraction is a whole number.

```figure
(still
  (for-range 0 3
    (lambda (i)
      (text 96 (+ 45 (* 26 i)) (string-append "person " (fmt (+ i 1) 0)) 'right 'small)
      (for-range 0 4
        (lambda (j) (circle (+ 120 (* 30 j)) (+ 40 (* 26 i)) 9 'warm))))))
(if (>= (said) 1) (text 160 125 "3 shares of 4: 4 x 3 = 12" 'centre 'body))
(if (>= (said) 2)
  (begin
    (math 160 170 "20/5 = 20 ÷ 5 = 4" 20)
    (text 160 190 "4 x 5 = 20" 'centre 'small)))
(if (>= (said) 3) (text 160 212 "no remainder: a whole number" 'centre 'small 'bold))
```

---

## The order matters

Be careful with the order. Three divided by four is not four divided by
three.

Three divided by four is three fourths. That is less than one.

Four divided by three is four thirds. That is more than one: one and
one third.

The dividend, the number being divided, goes on top. The divisor goes
on the bottom.

```figure
(still
  (number-line 30 290 140 0 2 1 1)
  (math 127 60 "3 ÷ 4" 16)
  (math 203 60 "4 ÷ 3" 16))
(if (>= (said) 1)
  (begin
    (dot 127.5 140 'warm)
    (math 127 115 "3/4" 18)))
(if (>= (said) 2)
  (begin
    (dot 203.3 140 'ink)
    (math 203 115 "4/3" 18)))
(if (>= (said) 3) (text 160 205 "the dividend goes on top" 'centre 'body 'bold))
```

---

## Less than, equal to, more than one

This gives a quick way to see the size. Compare the dividend with the
divisor.

Three divided by five: the dividend is smaller. The answer is less than
one, three fifths.

Five divided by five: they are equal. Five fifths is exactly one.

Eight divided by five: the dividend is bigger. Eight fifths is more
than one.

```figure
(still (text 160 36 "compare the dividend and the divisor" 'centre 'small))
(if (>= (said) 1)
  (begin
    (math 100 90 "3 ÷ 5 = 3/5" 18)
    (text 240 86 "less than 1" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (math 100 145 "5 ÷ 5 = 5/5 = 1" 18)
    (text 240 141 "exactly 1" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (math 100 200 "8 ÷ 5 = 8/5" 18)
    (text 240 196 "more than 1" 'centre 'small 'bold)))
```

---

## One example, slowly

Three liters of water are poured equally into five bottles. How much
goes in each bottle?

This is a division: three divided by five.

The dividend, three, is smaller than five. So each bottle gets less
than one liter.

Picture each liter cut into five equal parts. The numbers show which
bottle gets which part.

Each bottle gets one part from each liter. That is three fifths of a
liter.

```figure
(if (< (said) 3) (text 160 70 "3 liters, 5 bottles" 'centre 'big))
(if (>= (said) 3) (m5p3-share 40 24 240 30 3 5))
(if (>= (said) 1) (math 160 175 (if (>= (said) 4) "3 ÷ 5 = 3/5" "3 ÷ 5") 22))
(if (>= (said) 2) (text 160 208 "less than 1 liter each" 'centre 'small))
```

---

## On a calculator

Type three divided by four on a calculator. It shows zero point seven
five.

That is seventy-five hundredths. And seventy-five hundredths is the same
as three fourths.

Look at the division sign, too: a dot, a line, and a dot. It looks like
a tiny fraction.

```figure
(still
  (math 160 40 "3 ÷ 4" 20)
  (frame 80 52 160 44 'ink 2)
  (text 228 84 "0.75" 'right 'big))
(if (>= (said) 1) (math 160 150 "0.75 = 75/100 = 3/4" 20))
(if (>= (said) 2)
  (begin
    (circle 110 180 4 'ink)
    (line 92 192 128 192 'ink 3)
    (circle 110 204 4 'ink)
    (text 160 197 "looks like" 'centre 'small)
    (math 220 205 "a/b" 22)))
```

---

## In short

A fraction is a division. The numerator is divided by the denominator.

So three divided by four is three fourths. And twelve thirds is twelve
divided by three, which is four.

Keep the order: the dividend goes on top. Next, you will write some
yourself.

```figure
(still (math 160 70 "a/b = a ÷ b" 30))
(if (>= (said) 1)
  (begin
    (math 160 130 "3 ÷ 4 = 3/4" 20)
    (math 160 178 "12/3 = 12 ÷ 3 = 4" 20)))
(if (>= (said) 2) (text 160 210 "the dividend goes on top" 'centre 'small 'bold))
```
