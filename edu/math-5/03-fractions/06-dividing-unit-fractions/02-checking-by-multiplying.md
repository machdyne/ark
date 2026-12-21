# Checking by multiplying

```lesson
(objective "Check a quotient such as (1/3) ÷ 4 = 1/12 by multiplying: (1/12) x 4 = 1/3.")
(standards "5.NF.B.7a")
(minutes 20)
```

Multiplying and dividing are inverse operations. So you can check a
quotient by multiplying.

$(1/3) ÷ 4 = 1/12$ says: 4 shares of $1/12$ make $1/3$. Check it:

$$ (1/12) * 4 = 4/12 = 1/3 $$

It works, so $1/12$ is right.

```figure
(frac-bar 0 3 1 'cool "1/3")
(frac-bar 1 12 4 'warm "4/12")
(caption "4 shares of 1/12 fill the 1/3 exactly.")
```

```check
(choice
  (ask "Which multiplication checks" (math "(1/2) ÷ 5 = 1/10") "?")
  (right "(1/10) x 5 = 1/2" (true "(1/10) * 5 = 1/2"))
  (wrong "(1/2) x 5 = 5/2"
    "Multiply the quotient by the divisor, not the dividend. The quotient is 1/10.")
  (wrong "(1/10) x 2 = 1/5"
    "Multiply by the divisor, 5: the number of shares.")
  (hint "Quotient times divisor should give the dividend."))
```

---

## Catching a mistake

Lin writes $(1/4) ÷ 2 = 2/4$. Check: $(2/4) * 2 = 4/4 = 1$. But she
started with $1/4$, not 1. So $2/4$ is wrong.

The right quotient is $1/8$: $(1/8) * 2 = 2/8 = 1/4$.

```check
(choice
  (ask "Sam says" (math "(1/3) ÷ 2 = 1/5") ". Check by multiplying. Is he right?")
  (right "No: (1/5) x 2 = 2/5, not 1/3" (false "(1/5) * 2 = 1/3"))
  (wrong "Yes: 3 + 2 = 5"
    "Adding the numbers is not dividing. Check: (1/5) x 2 = 2/5, which is not 1/3. The quotient is 1/6.")
  (wrong "Yes, since 1/5 is less than 1/3"
    "Being smaller is not enough. 2 shares of the quotient must make exactly 1/3. 1/6 does: 2/6 = 1/3.")
  (hint "Work out (1/5) x 2."))
```

---

## Worked example

```example
(example
  (problem "Find (1/5) ÷ 3 and check it.")
  (step "Cut every fifth into 3: 15 parts. (1/5) ÷ 3 = 1/15.")
  (step "Check: (1/15) x 3 = 3/15.")
  (step "3/15 = 1/5. It checks.")
  (answer "(1/5) ÷ 3 = 1/15."))
```

```example
(example
  (problem "Find (1/6) ÷ 4 and check it.")
  (step "Cut every sixth into 4: 24 parts. (1/6) ÷ 4 = 1/24.")
  (step (fraction (ask "Check: (1/24) x 4 = ?") (answer 4 24) (equivalent) (true "(1/24) * 4 = 1/6")
    (wrong-if (1 96) "Multiply the numerator by 4: 4/24.")))
  (answer "(1/6) ÷ 4 = 1/24, since (1/24) x 4 = 4/24 = 1/6."))
```

---

## Practice

```check
(fraction
  (ask "Find" (math "(1/2) ÷ 4") ". Then check it in your head.")
  (answer 1 8) (equivalent) (true "(1/2) ÷ 4 = 1/8")
  (wrong-if (2 1) "Check: 2 x 4 = 8, not 1/2. Sharing 1/2 by 4 gives a small part: 1/8.")
  (hint "Cut each half into 4."))
```

```check
(fraction
  (ask "Check" (math "(1/7) ÷ 3 = 1/21") ": what is" (math "(1/21) * 3") "?")
  (answer 3 21) (equivalent) (true "(1/21) * 3 = 1/7")
  (wrong-if (1 63) "Multiply only the numerator by 3: 3/21.")
  (hint "3 x 1 = 3."))
```

---

```check
(choice
  (ask "Which quotient is right?")
  (right "(1/4) ÷ 3 = 1/12" (true "(1/12) * 3 = 1/4"))
  (wrong "(1/4) ÷ 3 = 3/4"
    "Check: (3/4) x 3 = 9/4, not 1/4.")
  (wrong "(1/4) ÷ 3 = 1/7"
    "Check: (1/7) x 3 = 3/7, not 1/4.")
  (hint "Multiply each answer by 3. Which gives 1/4?"))
```

```check
(fraction
  (ask "Find" (math "(1/10) ÷ 2") ".")
  (answer 1 20) (equivalent) (true "(1/10) ÷ 2 = 1/20")
  (wrong-if (1 5) "Check: (1/5) x 2 = 2/5, not 1/10.")
  (hint "Check your answer: times 2 should give 1/10."))
```

Check a quotient by multiplying it by the divisor: you should get the
number you divided.

# Lecture

## Undoing a division

You know that multiplying undoes dividing. They are inverse operations.

Twelve divided by three is four. To check, multiply: four times three
is twelve. You are back where you started.

The same works with fractions. Today you check fraction quotients this
way.

```figure
(still (math 160 70 "12 ÷ 3 = 4" 24))
(if (>= (said) 1)
  (begin
    (math 160 125 "4 * 3 = 12" 24)
    (text 160 158 "back to 12" 'centre 'body 'bold)))
(if (>= (said) 2) (math 160 210 "(1/3) ÷ 4 = 1/12" 20))
```

---

## Put the shares back

Say four friends share one third of a pan of cornbread. Each gets one
twelfth of the pan.

Now turn it around. Put the four shares back together.

Four twelfths fill the third exactly. Nothing is missing, and nothing
is extra.

```figure
(still (frac-bar 0 3 1 'cool "1/3"))
(define k (if (>= (said) 2) 4 (if (= (said) 1) (+ 1 (modulo (floor (seconds)) 4)) 1)))
(frac-bar 1 12 k 'warm (string-append (fmt k 0) "/12"))
(if (>= (said) 2) (text 160 200 "4 shares of 1/12 make 1/3" 'centre 'body 'bold))
```

---

## Multiply to check

The check is a multiplication: $(1/12) * 4$.

```say
(say "The check is a multiplication: one twelfth times four.")
```

Multiply the numerator by four. That gives four twelfths.

Four twelfths in simplest form is one third. Divide the top and the
bottom by four.

One third is what we started with. So one twelfth is right.

```figure
(still (math 160 60 "(1/12) * 4" 24))
(if (>= (said) 1) (math 160 112 "(1/12) * 4 = 4/12" 24))
(if (>= (said) 2)
  (begin
    (math 160 162 "4/12 = 1/3" 24)
    (text 160 190 "4/12: divide both by 4" 'centre 'small)))
(if (>= (said) 3) (text 160 212 "it checks" 'centre 'body 'bold))
```

---

## Which numbers to multiply

Which numbers do you multiply? The quotient, times the divisor.

The quotient is the answer, one twelfth. The divisor is the number of
shares, four.

The product should be the dividend, the number you divided. Here that
is one third.

Do not multiply the dividend by the divisor. One third times four is
four thirds, and that checks nothing.

```figure
(still
  (text 55 88 "1/3" 'centre 'big 'bold)
  (circle 92 72 2.5 'ink)
  (line 84 79 100 79 'ink 2)
  (circle 92 86 2.5 'ink)
  (text 125 88 "4" 'centre 'big 'bold)
  (text 165 88 "=" 'centre 'big 'bold)
  (text 215 88 "1/12" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 125 112 "divisor" 'centre 'small)
    (text 215 112 "quotient" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 55 112 "dividend" 'centre 'small)
    (math 160 165 "(1/12) * 4 = 1/3" 22)))
(if (= (said) 2) (text 160 200 "quotient x divisor = dividend" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 200 "not 1/3 x 4: that is 4/3" 'centre 'small 'bold))
```

---

## Catching a mistake

Pia says one half divided by three is one fifth. Pia added two and
three.

Check it. One fifth times three is three fifths.

But three fifths is not one half. It is a bit more. So one fifth is
wrong.

The right answer is one sixth. One sixth times three is three sixths,
and that is one half.

```figure
(still (math 160 55 "(1/2) ÷ 3 = 1/5" 22))
(if (>= (said) 1) (math 160 108 "(1/5) * 3 = 3/5" 20))
(if (>= (said) 2)
  (begin
    (line 96 28 224 62 'bad 2)
    (text 160 140 "3/5 is not 1/2" 'centre 'body)))
(if (>= (said) 3) (math 160 200 "(1/6) * 3 = 3/6 = 1/2" 20))
```

---

## See the check

You can see the check on a number line. Here are sixths, from zero to
one.

Make three hops of one sixth each.

Three hops land on three sixths. That is one half, the number you
divided. It checks.

```figure
(m5p3-line 30 290 130 1 6 'frac)
(if (>= (said) 1) (m5p3-hops 3 6 'warm))
(if (>= (said) 2)
  (begin
    (dot 160 130 'warm)
    (math 160 70 "3/6 = 1/2" 22)
    (text 160 205 "3 hops of 1/6 make 1/2" 'centre 'body 'bold)))
```

---

## One example, slowly

Two friends share one third of a liter of juice. How much of a liter
does each get?

Cut every third into two. That makes six parts in the liter.

So each friend gets one sixth of a liter. One third divided by two is
one sixth.

Now check. One sixth times two is two sixths.

Two sixths is one third, the juice they started with. The answer is
right.

```figure
(still (text 160 30 "1 liter" 'centre 'small))
(frac-bar-at 40 40 240 36 (if (>= (said) 1) 6 3) (if (>= (said) 1) 2 1) 'cool)
(if (>= (said) 2)
  (begin
    (text 60 96 "1" 'centre 'body 'bold)
    (text 100 96 "2" 'centre 'body 'bold)
    (math 160 140 "(1/3) ÷ 2 = 1/6" 20)))
(if (>= (said) 3) (math 160 182 (if (>= (said) 4) "(1/6) * 2 = 2/6 = 1/3" "(1/6) * 2 = 2/6") 20))
(if (>= (said) 4) (text 160 212 "it checks" 'centre 'body 'bold))
```

---

## One in your head

Try one in your head. One fourth divided by five is one twentieth.

Check: one twentieth times five is five twentieths.

Five twentieths is one fourth. Divide the top and the bottom by five.
It checks.

Notice the pattern. A right answer always gives back the fraction you
started with.

```figure
(still (math 160 65 "(1/4) ÷ 5 = 1/20" 22))
(if (>= (said) 1) (math 160 120 "(1/20) * 5 = 5/20" 22))
(if (>= (said) 2) (math 160 172 "5/20 = 1/4" 22))
(if (>= (said) 3) (text 160 208 "back to the start" 'centre 'body 'bold))
```

---

## In short

Multiplying undoes dividing. So you can check any quotient.

Multiply the quotient by the divisor. You should get back the dividend.

If you do not, look again. Next, you will check some yourself.

```figure
(still (math 160 70 "(1/3) ÷ 4 = 1/12" 22))
(if (>= (said) 1)
  (begin
    (math 160 130 "(1/12) * 4 = 1/3" 22)
    (text 160 165 "quotient x divisor = dividend" 'centre 'small)))
(if (>= (said) 2) (text 160 205 "no match? look again" 'centre 'body 'bold))
```
