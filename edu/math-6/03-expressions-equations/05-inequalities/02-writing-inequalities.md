# Writing inequalities

```lesson
(objective "Write an inequality x > c or x < c for a condition, such as \"riders must be taller than 48 inches\" as h > 48.")
(standards "6.EE.B.8")
(minutes 20)
```

You can write a condition from real life as an inequality with a
variable.

A ride says: riders must be taller than 48 inches. Let h be a rider's
height in inches. The condition is

$$ h > 48 $$

Read it "h is greater than 48".

```check
(choice
  (ask "A sign says: children under 12 years old ride free. Let a be a child's age in years. Which inequality fits?")
  (right "a < 12")
  (wrong "a > 12" "a > 12 is ages over 12. \"Under 12\" is less than 12.")
  (wrong "a = 12" "That is one age. The condition is about every age under 12.")
  (hint "Under is less than."))
```

---

## Words for > and <

| Words | Sign |
|---|---|
| more than, greater than, over, taller than | > |
| less than, fewer than, under, shorter than | < |

The variable can be on either side: $h > 48$ and $48 < h$ say the
same thing. Each sign opens toward the greater number.

```check
(text
  (ask "A bag can hold less than 20 pounds. Let w be the weight in pounds. Write the inequality.")
  (accept "w<20") (accept "w < 20") (accept "20>w") (accept "20 > w")
  (wrong-if "w>20" "w > 20 is more than 20 pounds. \"Less than 20\" uses <.")
  (wrong-if "w > 20" "w > 20 is more than 20 pounds. \"Less than 20\" uses <.")
  (hint "Less than: <."))
```

---

## Name the variable first

Say what the variable stands for, with its unit, before you write the
inequality: "let t be the temperature in °F".

```figure
(m6p3-ineq 30 290 130 40 56 4 48 1)
(label 160 70 "h > 48" 'big 'bold)
(caption "Every height to the right of 48 meets the rule")
```

```check
(choice
  (ask "A game is for more than 2 players. Let p be the number of players. Which inequality fits?")
  (right "p > 2")
  (wrong "p < 2" "p < 2 is fewer than 2 players. \"More than\" uses >.")
  (wrong "2 > p" "2 > p says 2 is greater than p, so fewer than 2 players. Turn it round: p > 2.")
  (hint "More than: >."))
```

---

## Worked example

```example
(example
  (problem "A phone plan gives over 500 minutes of calls. Write an inequality.")
  (step "Let m be the number of minutes.")
  (step "Over 500 is greater than 500.")
  (answer "$m > 500$"))
```

Now you write one: a mail service takes boxes shorter than 36 inches.
Let b be a box's length in inches.

```check
(text
  (ask "Write the inequality for the box length b.")
  (accept "b<36") (accept "b < 36") (accept "36>b") (accept "36 > b")
  (wrong-if "b>36" "Shorter is less: b < 36.")
  (wrong-if "b > 36" "Shorter is less: b < 36.")
  (hint "Shorter than: <."))
```

---

## Practice

```check
(choice
  (ask "A team scored fewer than 15 points. Let s be the score. Which inequality fits?")
  (right "s < 15")
  (wrong "s > 15" "Fewer is less: s < 15.")
  (wrong "15 < s" "15 < s says s is greater than 15. Fewer than 15 is s < 15.")
  (hint "Fewer than: <."))
```

```check
(text
  (ask "A plant needs more than 6 hours of sun each day. Let t be the hours of sun. Write the inequality.")
  (accept "t>6") (accept "t > 6") (accept "6<t") (accept "6 < t")
  (wrong-if "t<6" "t < 6 is fewer than 6 hours. More than uses >.")
  (wrong-if "t < 6" "t < 6 is fewer than 6 hours. More than uses >.")
  (hint "More than: >."))
```

---

```check
(choice
  (ask "Which says the same as" (math "x < 9") "?")
  (right "9 > x")
  (wrong "9 < x" "9 < x says x is greater than 9. x < 9 says x is less than 9, so 9 is greater: 9 > x.")
  (wrong "x > 9" "x > 9 is the other way: greater than 9.")
  (hint "Swap the sides and turn the sign so it still opens toward the greater number."))
```

So: write "more than", "over" and "greater than" with >, and "less than", "fewer than" and "under" with <, after saying what the variable stands for.

# Lecture

## A sign at the ride

Last time, you tested values to see if an inequality was true. Now you
write the inequality yourself, from words.

A sign at a ride says: riders must be taller than 48 inches.

Let h be a rider's height in inches. Taller than 48 is greater
than 48. So the condition is: h is greater than 48.

```figure
(still (text 160 40 "from words to an inequality" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (frame 60 58 200 56 'ink 2)
    (text 160 82 "riders must be taller" 'centre 'small)
    (text 160 100 "than 48 inches" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (math 160 150 "h > 48" 28)
    (text 160 195 "h is greater than 48" 'centre 'body)))
```

---

## Name the variable first

Before you write the sign, say what the letter stands for. Give its
unit, too.

"Let h be a rider's height in inches" is good. "Let h be the rider" is
not, because a variable stands for a number.

The unit matters. A height of 48 inches and a height of 48 centimeters
are very different.

```figure
(still (text 160 50 "let h be ..." 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 100 "h: height in inches" 'centre 'body)
    (text 160 130 "h: the rider" 'centre 'body)
    (line 100 126 220 126 'bad 2)))
(if (>= (said) 2) (text 160 190 "48 in is not 48 cm" 'centre 'body))
```

---

## Words for greater than

Many words point to the greater-than sign: more than, greater than,
over and taller than.

A plant needs more than 6 hours of sun. Let t be the hours of sun each
day. Then t is greater than 6.

A phone plan gives over 500 minutes of calls. Let m be the number of
minutes. Then m is greater than 500.

```figure
(still
  (text 160 55 ">" 'centre 'big 'bold)
  (text 160 90 "more than, greater than" 'centre 'body)
  (text 160 112 "over, taller than" 'centre 'body))
(if (>= (said) 1) (math 160 150 "t > 6"))
(if (>= (said) 2) (math 160 190 "m > 500"))
```

---

## Words for less than

Other words point to the less-than sign: less than, fewer than, under
and shorter than.

Children under 12 years old ride free. Let a be a child's age in
years. Then a is less than 12.

A mail service takes boxes shorter than 36 inches. Let b be a box's
length in inches. Then b is less than 36.

```figure
(still
  (text 160 55 "<" 'centre 'big 'bold)
  (text 160 90 "less than, fewer than" 'centre 'body)
  (text 160 112 "under, shorter than" 'centre 'body))
(if (>= (said) 1) (math 160 150 "a < 12"))
(if (>= (said) 2) (math 160 190 "b < 36"))
```

---

## Which way it opens

The sign always opens toward the greater number. Its point faces the
smaller one.

So h greater than 48 and 48 less than h say the same thing. Both open
toward h.

Here is a trap. A game is for more than 2 players. Writing 2
greater than p is wrong: it says 2 is bigger than p. You want p
greater than 2.

```figure
(still (math 160 50 "h > 48" 28))
(if (>= (said) 1)
  (begin
    (math 160 95 "48 < h" 28)
    (text 160 128 "the same" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 165 "more than 2 players" 'centre 'body)
    (text 160 195 "p > 2,  not 2 > p" 'centre 'body 'bold)))
```

---

## Equal does not count

What about a rider who is exactly 48 inches tall? That rider is not
taller than 48, so 48 does not meet the rule.

On a number line, draw an open circle at 48. Open shows that 48 itself
is left out.

Every height to the right works: 49 inches, 50 inches, and even 48 and
a half inches.

So the inequality covers many heights, not just one.

```figure
(if (>= (said) 1)
  (begin
    (m6p3-ineq 30 290 130 40 56 4 48 1)
    (text 160 70 "h > 48" 'centre 'big 'bold))
  (begin
    (number-line 30 290 130 40 56 1 4)
    (nl-mark 48 'ink "")
    (text 160 70 "48 > 48 ?  no" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (nl-mark 48.5 'cool "")
    (nl-mark 49 'cool "")
    (nl-mark 50 'cool "")
    (text 160 185 "48.5, 49, 50 ... all work" 'centre 'body)))
(if (>= (said) 3) (text 160 210 "many heights, not one" 'centre 'small 'bold))
```

---

## An example, slowly

Write this one slowly: a bag can hold less than 20 pounds.

First, name the variable. Let w be the weight in the bag, in pounds.

Next, find the clue words. "Less than" uses the less-than sign.

So w is less than 20. You could also write 20 is greater than w. Both
say the same thing.

```figure
(still (text 160 45 "less than 20 pounds" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 85 "w: weight in pounds" 'centre 'body))
(if (>= (said) 2) (text 160 120 "less than:  <" 'centre 'body))
(if (>= (said) 3)
  (begin
    (math 160 160 "w < 20" 28)
    (text 160 200 "or 20 > w" 'centre 'body)))
```

---

## Turning it round

Sometimes you need to read an inequality the other way. x is less than
9 says that x is smaller than 9.

So 9 is greater than x. When you swap the sides, turn the sign too, so
it still opens toward the greater number.

If you swap the sides but keep the sign, you get 9 less than x. That
says the opposite.

```figure
(still (math 160 50 "x < 9" 28))
(if (>= (said) 1) (math 160 105 "9 > x" 28))
(if (>= (said) 2)
  (begin
    (text 160 160 "9 < x" 'centre 'body)
    (line 130 156 190 156 'bad 2)
    (text 160 200 "the opposite" 'centre 'small)))
```

---

## In short

To write an inequality, first say what the variable stands for, with
its unit.

More than, greater than, over and taller than use the greater-than
sign. Less than, fewer than, under and shorter than use the less-than
sign.

The sign opens toward the greater number. And a value that is equal
does not count.

```figure
(still (text 160 50 "name the variable, with its unit" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 160 95 "more, greater, over, taller:  >" 'centre 'small)
    (text 160 120 "less, fewer, under, shorter:  <" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 170 "it opens toward the greater" 'centre 'body)
    (text 160 200 "equal does not count" 'centre 'small 'bold)))
```
