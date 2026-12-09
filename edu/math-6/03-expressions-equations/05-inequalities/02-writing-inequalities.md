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
