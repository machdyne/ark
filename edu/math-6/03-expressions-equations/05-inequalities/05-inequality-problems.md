# Inequalities in real situations

```lesson
(objective "Write and graph an inequality for a real-world condition, and decide whether given values meet it, such as temperatures below -5 °F.")
(standards "6.EE.B.8" "6.EE.B.5")
(minutes 25)
```

You can write an inequality for a real condition, graph it, and test
values against it.

A weather report warns about temperatures below -5 °F. Below is less
than. Let t be the temperature in °F:

$$ t < -5 $$

The graph has an open circle at -5 and an arrow to the left.

```figure
(m6p3-ineq 30 290 140 -10 5 5 -5 -1)
(label 160 80 "t < -5" 'big 'bold)
(caption "Temperatures below -5 °F")
```

```check
(choice
  (several)
  (ask "Which temperatures meet the warning t < -5? Choose all that do.")
  (right "-8 °F" (true "-8 < -5"))
  (right "-5.5 °F" (true "-5.5 < -5"))
  (wrong "-3 °F" (false "-3 < -5") "-3 is to the right of -5 on the number line, so it is warmer, not below -5.")
  (wrong "-5 °F" (false "-5 < -5") "-5 is equal to -5, not below it.")
  (hint "Below -5 is to the left of -5."))
```

---

## Over and fewer than

A store ships free on orders over 25 dollars. Let c be the cost of an
order in dollars: $c > 25$.

```check
(text
  (ask "A bus fits fewer than 40 people. Let p be the number of people. Write the inequality.")
  (accept "p<40") (accept "p < 40") (accept "40>p") (accept "40 > p")
  (wrong-if "p>40" "Fewer than 40 is less than 40: p < 40.")
  (wrong-if "p > 40" "Fewer than 40 is less than 40: p < 40.")
  (hint "Fewer than: <."))
```

---

## Counts or any number?

Some quantities can be any number, such as a temperature. Others are
counts, such as people: then only whole numbers make sense.

For the bus, $p < 40$ allows 0, 1, 2, ... up to 39 people. 39.5
people makes no sense.

```check
(number
  (ask "For p < 40 people on a bus, what is the greatest number of people that meets the rule?")
  (answer 39)
  (true "39 < 40")
  (wrong-if 40 "40 is not less than 40. The rule says fewer than 40.")
  (hint "People are counted in whole numbers."))
```

---

## Worked example

```example
(example
  (problem "A diver must stay at an elevation less than -50 feet, with sea level at 0. Let e be the diver's elevation in feet. Write and test the rule.")
  (step "-50 feet is 50 feet below sea level. Less than -50 is lower than that.")
  (step "The inequality is $e < -50$.")
  (step "Test -60: $-60 < -50$ is true. Test -40: $-40 < -50$ is false.")
  (answer "$e < -50$; -60 feet meets the rule, and -40 feet does not."))
```

Now you finish one: a fish tank must stay over 72 °F. Let w be the
water temperature in °F.

```check
(choice
  (ask "Which describes the graph of the rule for the fish tank?")
  (right "w > 72: open circle at 72, arrow to the right")
  (wrong "w < 72: open circle at 72, arrow to the left" "Over 72 is greater than 72, so the arrow goes right.")
  (wrong "w > 72: open circle at 72, arrow to the left" "The sign is right, but greater numbers are to the right. The arrow goes right.")
  (hint "Over is greater than."))
```

---

## Practice

```check
(choice
  (several)
  (ask "A ride is for people taller than 48 inches. Which heights meet the rule h > 48? Choose all that do.")
  (right "50 inches" (true "50 > 48"))
  (right "48.5 inches" (true "48.5 > 48"))
  (wrong "48 inches" (false "48 > 48") "48 is not taller than 48. The rule says taller than.")
  (wrong "45 inches" (false "45 > 48") "45 is less than 48.")
  (hint "Taller than 48 is greater than 48."))
```

```check
(choice
  (ask "A weather alert is for temperatures below 0 °F. Which inequality and graph fit? Let f be the temperature in °F.")
  (right "f < 0: open circle at 0, arrow to the left")
  (wrong "f > 0: open circle at 0, arrow to the right" "Below 0 is less than 0. The arrow goes left, to the negative numbers.")
  (wrong "f < 0: open circle at 0, arrow to the right" "The sign is right, but numbers less than 0 are to the left.")
  (hint "Below is less than."))
```

---

```check
(choice
  (ask "A city's record low is below -20 °F. Which temperature could the record be?")
  (right "-23 °F" (true "-23 < -20"))
  (wrong "-18 °F" (false "-18 < -20") "-18 is to the right of -20, so it is warmer than -20.")
  (wrong "-20 °F" (false "-20 < -20") "Below -20 leaves out -20 itself.")
  (hint "Below -20: to the left of -20."))
```

So: name the variable, write the condition with > or <, graph it with an open circle and an arrow, and test values by substituting.
