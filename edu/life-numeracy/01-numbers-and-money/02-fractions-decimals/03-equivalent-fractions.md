# Equivalent fractions

```lesson
(objective "Simplify a fraction and tell when two fractions are equal.")
(minutes 20)
(keywords "equivalent fractions" "simplest form")
```

Different fractions can name the same amount, and the simplest one is
usually the easiest to understand.

Half a pizza is the same amount as 2 quarters, or 4 eighths. Fractions
that name the same amount are **equivalent fractions**.

$$ 1/2 = 2/4 = 4/8 $$

```figure
(frac-bar 0 2 1 'warm "1/2")
(frac-bar 1 4 2 'cool "2/4")
(frac-bar 2 8 4 'good "4/8")
(caption "The shaded parts are the same length.")
```

```check
(choice
  (ask "Which fraction is equivalent to" (math "1/3") "?")
  (right "2/6" (true "2/6 = 1/3"))
  (wrong "1/6" (false "1/6 = 1/3") "Sixths are half the size of thirds, so you need 2 of them to make one third.")
  (wrong "3/1" "3/1 is 3 wholes. Swapping top and bottom does not give the same amount.")
  (hint "Cut each third into 2 equal parts. How many sixths in one third?"))
```

---

## Multiply or divide top and bottom by the same number

You get an equivalent fraction when you multiply, or divide, the top
and the bottom by the same number. Cutting each part into 3 makes 3
times as many parts, and 3 times as many shaded.

$$ 2/5 = (2 * 3)/(5 * 3) = 6/15 $$

```check
(fraction
  (ask "Fill in the top:" (math "3/4") "is the same as how many twelfths? Type the fraction.")
  (answer 9 12) (true "9/12 = 3/4")
  (wrong-if (3 12) "Each quarter is 3 twelfths, so 3 quarters are 3 * 3 = 9 twelfths. Multiply the top as well as the bottom.")
  (hint "4 times what is 12? Multiply the top by the same number."))
```

---

## Simplest form

A fraction is in its **simplest form** when no whole number bigger than
1 divides both its top and its bottom. To simplify, divide both by a
number that goes into each, and repeat until you cannot.

```example
(example
  (problem "Simplify 18/24.")
  (step "Both are even: divide by 2. 18/24 = 9/12.")
  (step "3 goes into 9 and 12: divide by 3. 9/12 = 3/4.")
  (step "Nothing bigger than 1 goes into both 3 and 4.")
  (answer "3/4"))
```

```example
(example
  (problem "Simplify 20/25.")
  (step "5 goes into 20 and into 25.")
  (step (fraction (ask "Divide both by 5. What do you get?") (answer 4 5) (simplest)
    (wrong-if (5 4) "Keep the top on top: 20 ÷ 5 = 4, and 25 ÷ 5 = 5.")))
  (answer "4/5"))
```

---

## Practice

```check
(fraction
  (ask "Simplify" (math "6/8") ". Type the simplest form.")
  (answer 3 4) (simplest)
  (wrong-if (6 8) "6 and 8 are both even, so you can still divide both by 2.")
  (wrong-if (4 3) "Keep the top on top: 6 ÷ 2 = 3, and 8 ÷ 2 = 4.")
  (hint "Both numbers are even."))
```

```check
(choice
  (ask "15 of 20 workers say yes. Which fraction in simplest form is that?")
  (right "3/4" (true "15/20 = 3/4"))
  (wrong "15/20" "15/20 is right, but not in simplest form: 5 goes into both 15 and 20.")
  (wrong "1/5" (false "15/20 = 1/5") "Dividing 20 by 5 gives 4, and 15 by 5 gives 3, so the fraction is 3/4, not 1/5.")
  (hint "Divide top and bottom by 5."))
```

```check
(choice
  (ask "Are" (math "4/10") "and" (math "2/5") "the same amount?")
  (right "Yes" (true "4/10 = 2/5"))
  (wrong "No: 10 is more than 5" (false "4/10 > 2/5") "Cutting into 10 parts makes each part half the size of a fifth, and there are twice as many of them. 4/10 divided by 2 top and bottom is 2/5.")
  (hint "Divide the top and bottom of 4/10 by 2."))
```

Multiply or divide the top and the bottom by the same number and the
fraction keeps its value; divide as far as you can for its simplest
form.

# Lecture

## One amount, many names

Half a pizza. Two quarters of a pizza. Four eighths of a pizza. On the
plate, these are exactly the same amount of food.

So different fractions can name the same amount. Fractions like these
are called equivalent fractions.

The bars show it. In each one the shaded part is the same length. Only
the number of cuts is different.

```figure
(still
  (frac-bar 0 2 1 'warm "1/2")
  (frac-bar 1 4 2 'cool "2/4")
  (frac-bar 2 8 4 'good "4/8"))
(if (>= (said) 2) (text 160 210 "the shaded parts: the same length" 'centre 'small 'bold))
```

---

## Why they are equal

Start with a half. Now cut each part in two. The whole now has 4 parts
instead of 2, so they are quarters.

The shaded half was 1 part. Cut in two, it is now 2 parts. So one half
became two quarters, and nothing moved.

Cut every part in two again. Now there are 8 parts, and 4 of them are
shaded. Twice as many parts, and twice as many shaded, every time.

```figure
(still (frac-bar 0 2 1 'warm "1/2"))
(if (>= (said) 1) (frac-bar 1 4 2 'cool "2/4"))
(if (>= (said) 2) (frac-bar 2 8 4 'good "4/8"))
(if (>= (said) 2) (text 160 210 "twice the parts, twice the shaded" 'centre 'small 'bold))
```

---

## The rule

That gives the rule. Multiply the top and the bottom by the same
number, and you get an equivalent fraction.

Take two fifths. Cut each fifth into 3. The whole now has 5 times 3,
or 15 parts. The shaded part has 2 times 3, or 6 parts.

So two fifths is the same as six fifteenths. Top times 3, bottom
times 3.

```figure
(still
  (frac-bar-at 40 60 200 36 5 2 'warm)
  (text 256 84 "2/5" 'left 'body))
(if (>= (said) 1)
  (begin
    (frac-bar-at 40 130 200 36 15 6 'cool)
    (text 256 154 "6/15" 'left 'body)))
(if (>= (said) 2) (text 160 204 "top x 3, bottom x 3" 'centre 'body 'bold))
```

---

## Filling in the top

Say you need three quarters in twelfths. How many twelfths is it?

First find what the bottom was multiplied by. 4 times 3 is 12. So
multiply the top by 3 as well: 3 times 3 is 9. Three quarters is nine
twelfths.

The usual slip is to change only the bottom, and write three twelfths.
But each quarter holds 3 twelfths, so three quarters hold 9 of them.
Whatever you do to the bottom, do to the top.

```figure
(still
  (frac-bar-at 40 60 200 36 4 3 'warm)
  (text 256 84 "3/4" 'left 'body))
(if (>= (said) 1)
  (begin
    (frac-bar-at 40 130 200 36 12 9 'cool)
    (text 256 154 "9/12" 'left 'body)
    (text 160 196 "4 x 3 = 12, so 3 x 3 = 9" 'centre 'small)))
(if (>= (said) 2) (text 160 214 "do the same to top and bottom" 'centre 'small 'bold))
```

---

## Adding does not work

Here is a trap. Multiplying top and bottom by the same number keeps
the value. Adding the same number to both does not.

Take one half and add 1 to the top and the bottom. You get two thirds.
But two thirds is more than a half, as the bars show.

So only multiply or divide. Never add or take away.

```figure
(still
  (frac-bar-at 40 60 200 36 2 1 'warm)
  (text 256 84 "1/2" 'left 'body))
(if (>= (said) 1)
  (begin
    (frac-bar-at 40 130 200 36 3 2 'cool)
    (text 256 154 "2/3" 'left 'body)
    (line 140 50 140 176 'ink 1)
    (text 160 200 "1 + 1 over 2 + 1: not the same" 'centre 'small)))
(if (>= (said) 2) (text 160 40 "multiply or divide only" 'centre 'small 'bold))
```

---

## Simplest form

The rule also works backwards. Divide the top and the bottom by the
same number, and the value stays the same.

That makes a fraction simpler. A fraction is in its simplest form when
no whole number bigger than 1 goes into both its top and its bottom.

To simplify, find a number that goes into both, and divide. Then look
again. Stop when nothing bigger than 1 goes into both.

```figure
(still (text 160 60 "divide top and bottom" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 110 "simplest form:" 'centre 'small)
    (text 160 132 "nothing bigger than 1 goes into both" 'centre 'small)))
(if (>= (said) 2) (text 160 182 "divide, look again, repeat" 'centre 'body))
```

---

## Simplifying slowly

Simplify eighteen twenty-fourths. Both 18 and 24 are even, so divide
both by 2. That gives nine twelfths.

Look again. 3 goes into 9 and into 12. Divide both by 3, and you get
three quarters.

Nothing bigger than 1 goes into both 3 and 4, so three quarters is the
simplest form. If you had spotted 6 at the start, one step would have
done it. Either way, the answer is the same.

```figure
(still
  (frac-bar-at 40 50 190 30 24 18 'warm)
  (text 248 72 "18/24" 'left 'body))
(if (>= (said) 0)
  (begin
    (frac-bar-at 40 100 190 30 12 9 'cool)
    (text 248 122 "9/12" 'left 'body)))
(if (>= (said) 1)
  (begin
    (frac-bar-at 40 150 190 30 4 3 'good)
    (text 248 172 "3/4" 'left 'body)))
(if (>= (said) 2) (text 160 208 "18 / 6 = 3, 24 / 6 = 4" 'centre 'small))
```

---

## Keep the top on top

Simplify twenty twenty-fifths. 5 goes into both. 20 divided by 5 is
4, and 25 divided by 5 is 5. So it is four fifths.

Keep each number in its place. The top stays on top. Five quarters
would be more than a whole, and twenty twenty-fifths is less than one.

```figure
(still (text 160 60 "20/25" 'centre 'big))
(if (>= (said) 0)
  (begin
    (text 160 98 "20 / 5 = 4" 'centre 'body)
    (text 160 120 "25 / 5 = 5" 'centre 'body)
    (text 160 156 "4/5" 'centre 'big 'bold)))
(if (>= (said) 1) (text 160 200 "the top stays on top" 'centre 'small))
```

---

## Out in the world

Simplest forms are easier to grasp. If 15 of 20 workers say yes, that
is fifteen twentieths. Divide both by 5, and it is three quarters:
three out of every four.

And two fractions can look different but be the same. Is four tenths
the same as two fifths? Ten is more than five, but tenths are smaller
pieces. Divide four tenths by 2, top and bottom, and you get two
fifths. They are equal.

```figure
(still
  (frac-bar-at 40 60 200 30 20 15 'warm)
  (text 256 82 "15/20" 'left 'small))
(if (>= (said) 0) (text 160 116 "= 3/4: three in every four" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (frac-bar-at 40 140 200 24 10 4 'cool)
    (text 256 158 "4/10" 'left 'small)
    (frac-bar-at 40 172 200 24 5 2 'good)
    (text 256 190 "2/5" 'left 'small)))
```

---

## In short

Many fractions can name the same amount. Multiply or divide the top
and the bottom by the same number, and the value does not change.

Divide as far as you can, and you reach the simplest form. Next, the
practice.

```figure
(still
  (frac-bar 0 2 1 'warm "1/2")
  (frac-bar 1 4 2 'cool "2/4"))
(if (>= (said) 1) (frac-bar 2 8 4 'good "4/8"))
```
