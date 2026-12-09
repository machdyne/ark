# Comparing ratios

```lesson
(objective "Compare two ratios with tables by finding equivalent ratios with the same value for one quantity, such as which juice mix is stronger.")
(standards "6.RP.A.3a")
(minutes 25)
```

You can compare two ratios by making one of their quantities the same.

Juice A is 2 cups of juice mix for every 3 cups of water. Juice B is 3
cups of mix for every 5 cups of water. Which tastes stronger?

Make a ratio table for each, until both have the same amount of water.
At 15 cups of water, A has 10 cups of mix and B has 9. A has more mix
in the same water, so A is stronger.

```figure
(m6p1-table 30 30 70 40 '(("A: mix" "2" "4" "6" "8" "10") ("water" "3" "6" "9" "12" "15")))
(m6p1-table 30 130 70 40 '(("B: mix" "3" "6" "9") ("water" "5" "10" "15")))
(frame 260 30 40 52 'ink 3)
(frame 180 130 40 52 'ink 3)
(caption "At 15 cups of water: 10 cups of mix or 9")
```

```check
(choice
  (ask "Why compare the two juices at the same amount of water?")
  (right "With the water the same, the juice with more mix is stronger.")
  (wrong "Because 15 is the biggest number." "15 is not special for its size. It is a number both tables reach, so you can compare the mix fairly.")
  (wrong "Because the water must always be 15 cups." "Any amount both tables reach would do, such as 30 cups. What matters is that it is the same for both.")
  (hint "What is fair about comparing at the same water?"))
```

---

## Same first quantity

You can also make the other quantity the same. At 6 cups of mix, A has
9 cups of water and B has 10. B has more water for the same mix, so B
is weaker. Both ways agree: A is stronger.

```check
(choice
  (ask "Paint P is 1 cup of red for every 4 cups of white. Paint Q is 2 cups of red for every 6 cups of white. Which is redder?")
  (right "Q: at 2 cups of red, P has 8 cups of white and Q has 6." (true "1 * 2 = 2") (true "4 * 2 = 8"))
  (wrong "P, because 1 : 4 has smaller numbers." "Small numbers do not decide it. Make the red the same: P at 2 cups of red has 8 cups of white, more white than Q.")
  (wrong "They are the same, because both have more white than red." "Both do, but not by the same amount for each cup of red. At 2 cups of red, P has 8 cups of white and Q has 6.")
  (hint "Double P's ratio: 2 cups of red to ? cups of white."))
```

---

## Worked example

```example
(example
  (problem "Team A won 3 of every 4 games it played. Team B won 5 of every 7. Which won more often?")
  (step "Make the games the same: the least common multiple of 4 and 7 is 28.")
  (step "A: 3 : 4 times 7 is 21 wins in 28 games.")
  (step "B: 5 : 7 times 4 is 20 wins in 28 games.")
  (answer "Team A: 21 wins in 28 games is more than 20."))
```

Now one to finish. Store X sells 4 pens for every 3 dollars. Store Y
sells 6 pens for every 5 dollars.

```check
(number
  (ask "Make the dollars the same, 15 dollars. How many pens does Store X give for 15 dollars?")
  (answer 20) (from "4 * 5")
  (true "3 * 5 = 15")
  (wrong-if 16 "16 adds 12 pens, as 3 + 12 = 15. But 15 is 3 × 5, so the pens are 4 × 5.")
  (hint "15 = 3 × 5"))
```

```check
(choice
  (ask "Store Y gives 18 pens for 15 dollars. Which store gives more pens for the money?")
  (right "Store X: 20 pens for 15 dollars" (true "20 > 18"))
  (wrong "Store Y" "For the same 15 dollars, X gives 20 pens and Y gives 18. More pens for the same money is the better deal.")
  (hint "Compare the pens for the same 15 dollars."))
```

---

## Practice

```check
(choice
  (ask "Mix M is 3 scoops of cocoa for every 2 cups of milk. Mix N is 5 scoops for every 4 cups. Which is more chocolatey?")
  (right "M: at 4 cups of milk it has 6 scoops, and N has 5." (true "3 * 2 = 6"))
  (wrong "N, because 5 scoops is more than 3." "N also uses more milk. Compare at the same milk: M has 6 scoops for 4 cups, N only 5.")
  (wrong "They are the same, because both have 1 more scoop than cups." "Differences do not compare ratios. At 4 cups of milk, M has 6 scoops and N has 5.")
  (hint "Double M: 6 scoops for 4 cups."))
```

```check
(number
  (ask "Car A goes 60 miles on 2 gallons. Car B goes 100 miles on 4 gallons. How many miles does Car A go on 4 gallons?")
  (answer 120) (from "60 * 2") (unit "miles")
  (wrong-if 62 "62 adds 2 miles for 2 more gallons. 4 gallons is 2 times 2 gallons, so double 60.")
  (hint "4 gallons is 2 × 2 gallons."))
```

So: to compare two ratios, use tables to find equivalent ratios with the same amount of one quantity, then compare the other.
