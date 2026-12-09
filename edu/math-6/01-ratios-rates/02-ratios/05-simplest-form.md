# Ratios in simplest form

```lesson
(objective "Write a ratio of whole numbers in simplest form by dividing both quantities by their greatest common factor, such as 18 : 24 = 3 : 4.")
(standards "6.RP.A.3")
(minutes 20)
```

You can write a ratio with the smallest whole numbers that describe
the same mixture.

A ratio of whole numbers is in simplest form when its two numbers have
no common factor but 1, as for fractions. 3 : 4 is in simplest form;
18 : 24 is not, since 18 and 24 share the factor 6.

To write 18 : 24 in simplest form, divide both numbers by their
greatest common factor, 6:

$$ 18 ÷ 6 = 3 $$

$$ 24 ÷ 6 = 4 $$

So 18 : 24 is 3 : 4 in simplest form. They are equivalent ratios.

```check
(choice
  (ask "Which ratio is in simplest form?")
  (right "5 : 8")
  (wrong "6 : 9" "6 and 9 share the factor 3, so you can divide: 2 : 3.")
  (wrong "4 : 10" "4 and 10 share the factor 2, so you can divide: 2 : 5.")
  (wrong "7 : 14" "7 and 14 share the factor 7, so you can divide: 1 : 2.")
  (hint "Look for two numbers whose only common factor is 1."))
```

---

## Use the greatest common factor

If you divide by a smaller common factor, you may not be done. 36 : 48
÷ 6 gives 6 : 8, and 6 and 8 still share 2. Divide by the greatest
common factor, 12, and you are done in one step: 3 : 4.

```check
(text
  (ask "Write 36 : 48 in simplest form, such as 2:5.")
  (accept "3:4") (accept "3 : 4") (accept "3 to 4")
  (true "36 ÷ 12 = 3") (true "48 ÷ 12 = 4")
  (wrong-if "6:8" "6 and 8 still share the factor 2. Divide by 12, the greatest common factor of 36 and 48.")
  (wrong-if "18:24" "18 and 24 still share the factor 6. Divide by 12.")
  (hint "The greatest common factor of 36 and 48 is 12."))
```

---

## Worked example

```example
(example
  (problem "A class has 20 students who walk and 30 who ride a bus. Write the ratio of walkers to riders in simplest form.")
  (step "Walkers to riders: 20 : 30.")
  (step "The greatest common factor of 20 and 30 is 10.")
  (step "20 ÷ 10 = 2 and 30 ÷ 10 = 3.")
  (answer "2 : 3. For every 2 walkers there are 3 bus riders."))
```

Now one to finish: 12 cups of flour to 16 cups of milk.

```check
(text
  (ask "Write the ratio 12 : 16 in simplest form, such as 2:5.")
  (accept "3:4") (accept "3 : 4") (accept "3 to 4")
  (true "12 ÷ 4 = 3") (true "16 ÷ 4 = 4")
  (wrong-if "6:8" "6 and 8 still share 2. The greatest common factor of 12 and 16 is 4.")
  (wrong-if "4:3" "That swaps the order. Flour was named first: 12 ÷ 4 = 3 comes first.")
  (hint "Divide both numbers by 4."))
```

---

## Practice

```check
(text
  (ask "Write 10 : 25 in simplest form, such as 4:7.")
  (accept "2:5") (accept "2 : 5") (accept "2 to 5")
  (true "10 ÷ 5 = 2") (true "25 ÷ 5 = 5")
  (wrong-if "1:15" "That subtracts 9 from 10 and 10 from 25. Divide both by the same number, 5.")
  (hint "The greatest common factor of 10 and 25 is 5."))
```

```check
(number
  (ask "A team won 42 games and lost 28. The ratio of wins to losses in simplest form is 3 : ?. What is the missing number?")
  (answer 2) (from "28 ÷ 14")
  (true "42 ÷ 14 = 3")
  (wrong-if 4 "28 ÷ 7 = 4, but 42 ÷ 7 = 6, not 3. Divide both by 14.")
  (hint "42 ÷ 14 = 3. Divide 28 by 14 too."))
```

---

```check
(choice
  (ask "Sam writes 45 : 60 in simplest form as 9 : 12. Is he done?")
  (right "No. 9 and 12 share 3, so the simplest form is 3 : 4." (true "45 ÷ 15 = 3") (true "60 ÷ 15 = 4"))
  (wrong "Yes. He divided both numbers by 5." "Dividing by 5 gives an equivalent ratio, but 9 and 12 still share 3. The greatest common factor is 15.")
  (wrong "No. The simplest form is 1 : 4." (true "60 ÷ 15 = 4") "45 ÷ 15 = 3, not 1. The simplest form is 3 : 4.")
  (hint "Do 9 and 12 have a common factor?"))
```

So: divide both numbers of a ratio by their greatest common factor to write it in simplest form.
