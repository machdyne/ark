# Equivalent ratios

```lesson
(objective "Make equivalent ratios by multiplying or dividing both quantities by the same number, and explain with a picture why 2 : 3 and 6 : 9 describe the same mixture.")
(standards "6.RP.A.1" "6.RP.A.3")
(minutes 25)
(keywords "equivalent ratios")
```

You can make a bigger or smaller batch of a mixture that tastes or
looks the same.

A purple paint is 2 cups of red for every 3 cups of blue. Make the same
batch 3 times: 6 cups of red and 9 cups of blue. Each batch is the same
mixture, so the big batch is the same color.

```figure
(m6p1-groups 40 70 3 2 3)
(label 160 145 "3 batches: 6 red, 9 blue" 'small)
(caption "Circles: cups of red. Squares: cups of blue")
```

**Equivalent ratios** describe the same mixture. You get one from the
other by multiplying (or dividing) both quantities by the same number.
2 : 3 and 6 : 9 are equivalent ratios: both numbers are multiplied by 3.

```check
(number
  (ask "2 : 3 and 8 : ? are equivalent ratios. What is the missing number?")
  (answer 12) (from "3 * 4")
  (true "2 * 4 = 8")
  (wrong-if 9 "9 adds 6 to 3, because 2 + 6 = 8. But 8 is 2 times 4, so multiply 3 by 4 too.")
  (wrong-if 3 "The red went from 2 to 8, 4 times as much. The blue must be 4 times as much too.")
  (hint "8 = 2 × ?"))
```

---

## Adding does not work

What if you add 2 cups to each color? 2 : 3 becomes 4 : 5.

That is not the same mixture. In 2 : 3, there is 1 more cup of blue
than red, out of 5 cups. In 4 : 5 there is still only 1 more cup of
blue, out of 9 cups. The new paint has relatively more red.

```check
(choice
  (ask "Which ratio is equivalent to 3 : 5?")
  (right "9 : 15" (true "3 * 3 = 9") (true "5 * 3 = 15"))
  (wrong "5 : 7" (true "3 + 2 = 5") "5 : 7 adds 2 to each number. Equivalent ratios multiply both numbers by the same number.")
  (wrong "6 : 8" (true "3 + 3 = 6") "6 : 8 adds 3 to each number. To double 3 to 6, double 5 to 10.")
  (wrong "3 : 10" "Only the second number was doubled. Multiply both numbers by the same number.")
  (hint "Multiply both 3 and 5 by the same number."))
```

---

## Dividing

You can also divide both quantities by the same number. 12 : 18 is 6
batches of 2 : 3:

$$ 12 ÷ 6 = 2 $$

$$ 18 ÷ 6 = 3 $$

So 12 : 18 and 2 : 3 are equivalent ratios.

```check
(number
  (ask "15 : 20 and 3 : ? are equivalent ratios. What is the missing number?")
  (answer 4) (from "20 ÷ 5")
  (true "15 ÷ 5 = 3")
  (wrong-if 8 "8 takes 12 from 20, as 15 - 12 = 3. But 3 is 15 divided by 5, so divide 20 by 5 too.")
  (hint "15 ÷ ? = 3"))
```

---

## Worked example

```example
(example
  (problem "Lemonade is 3 cups of lemon juice for every 5 cups of water. How much juice goes with 15 cups of water?")
  (step "Water went from 5 to 15 cups: 15 ÷ 5 = 3, so 3 times as much.")
  (step "Multiply the juice by the same number: 3 × 3 = 9.")
  (step "3 : 5 and 9 : 15 are equivalent ratios.")
  (answer "9 cups of lemon juice"))
```

Now one to finish: the same lemonade with 12 cups of lemon juice.

```check
(number
  (ask "How many cups of water go with 12 cups of lemon juice?")
  (answer 20) (from "5 * 4") (unit "cups")
  (true "3 * 4 = 12")
  (wrong-if 14 "14 adds 9 to 5, because 3 + 9 = 12. But 12 is 4 times 3, so the water is 4 times 5.")
  (hint "12 = 3 × ?"))
```

---

## Practice

```check
(choice
  (ask "Which ratio is NOT equivalent to 4 : 6?")
  (right "6 : 8" (true "4 + 2 = 6"))
  (wrong "2 : 3" (true "4 ÷ 2 = 2") (true "6 ÷ 2 = 3") "2 : 3 divides both by 2, so it is equivalent.")
  (wrong "8 : 12" (true "4 * 2 = 8") (true "6 * 2 = 12") "8 : 12 multiplies both by 2, so it is equivalent.")
  (wrong "20 : 30" (true "4 * 5 = 20") (true "6 * 5 = 30") "20 : 30 multiplies both by 5, so it is equivalent.")
  (hint "Look for a ratio made by adding."))
```

```check
(number
  (ask "A trail mix has 5 scoops of nuts for every 2 scoops of raisins. How many scoops of nuts go with 10 scoops of raisins?")
  (answer 25) (from "5 * 5") (unit "scoops")
  (true "2 * 5 = 10")
  (wrong-if 13 "13 adds 8 to 5, as 2 + 8 = 10. But 10 is 5 times 2, so the nuts are 5 times 5.")
  (wrong-if 4 "The raisins went up 5 times, so the nuts go up too.")
  (hint "10 = 2 × ?"))
```

---

```check
(number
  (ask "24 : 32 and ? : 4 are equivalent ratios. What is the missing number?")
  (answer 3) (from "24 ÷ 8")
  (true "32 ÷ 8 = 4")
  (wrong-if 6 "6 divides 24 by 4. But 32 was divided by 8 to get 4, so divide 24 by 8 too.")
  (hint "32 ÷ ? = 4"))
```

So: multiply or divide both quantities of a ratio by the same number to get equivalent ratios, which describe the same mixture; adding the same number does not.
