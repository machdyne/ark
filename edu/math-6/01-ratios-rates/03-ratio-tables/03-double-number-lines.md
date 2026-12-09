# Double number lines

```lesson
(objective "Show equivalent ratios on a double number line and use it to find a missing value, such as the cost of 5 pounds at 3 dollars for 2 pounds.")
(standards "6.RP.A.3")
(minutes 25)
(keywords "double number line")
```

You can show equivalent ratios on two number lines, one above the
other.

Apples cost 3 dollars for 2 pounds. A **double number line** has a
line for each quantity. The two lines start at 0 together, and their
ticks line up. Each pair of numbers on one tick is an equivalent ratio.

```figure
(m6p1-dnl 80 290 80 6 "pounds" "dollars" '("0" "1" "2" "3" "4" "5" "6") '("0" "1.50" "3" "4.50" "6" "7.50" "9"))
(caption "3 dollars for every 2 pounds")
```

The tick for 2 pounds has 3 dollars. The tick for 4 pounds has 6
dollars. Each step along the top line is 1 pound; each step along the
bottom is 1.50 dollars.

```check
(number
  (ask "Read the double number line. How many dollars do 6 pounds cost?")
  (answer 9) (from "3 * 3") (unit "dollars")
  (wrong-if 7 "7 is 6 + 1. Read the number under the tick for 6 pounds.")
  (wrong-if 18 "18 is 3 × 6. But 3 dollars buys 2 pounds, not 1. 6 pounds is 3 times 2 pounds.")
  (hint "Find 6 on the top line and read the number below it."))
```

---

## Finding a missing value

What do 5 pounds cost? 5 is not a multiple of 2, so find 1 pound
first. Halfway from 0 to 2 pounds is 1 pound; halfway from 0 to 3
dollars is 1.50 dollars. Then 5 pounds is 5 × 1.50 = 7.50 dollars.

```check
(text
  (ask "What do 5 pounds of apples cost, in dollars?")
  (accept "7.50") (accept "7.5") (accept "$7.50") (accept "$7.5")
  (true "5 * 1.50 = 7.50")
  (wrong-if "15" "15 is 5 × 3. But 3 dollars is the price of 2 pounds. 1 pound is 1.50.")
  (wrong-if "6" "6 dollars is 4 pounds. Go one more step of 1.50.")
  (hint "1 pound costs 3 ÷ 2 = 1.50 dollars."))
```

---

## Making your own

To draw a double number line:

1. Draw two lines and write each quantity's name at the left.
2. Put 0 on both lines at the same place.
3. Write the ratio you know on one tick: 2 above, 3 below.
4. Add ticks at equal steps; each step adds the same to the top and the
   same to the bottom.

```check
(choice
  (ask "A double number line for 4 cups of flour to 3 eggs has a tick with 8 cups. What is under it?")
  (right "6 eggs" (true "3 * 2 = 6"))
  (wrong "7 eggs" "7 adds 4 to 3, the same as 4 cups to 8. But 8 cups is 2 times 4, so the eggs are 2 times 3.")
  (wrong "12 eggs" "12 eggs is 4 times 3. 8 cups is only 2 times 4 cups.")
  (hint "8 is 4 × 2."))
```

---

## Worked example

```example
(example
  (problem "A runner keeps a steady pace of 4 laps every 10 minutes. How many minutes for 6 laps?")
  (step "Top line: laps 0, 2, 4, 6. Bottom line: minutes 0, 5, 10, 15.")
  (step "2 laps is half of 4 laps, so it takes half of 10 minutes: 5.")
  (step "6 laps is 3 steps of 2 laps: 3 × 5 = 15 minutes.")
  (answer "15 minutes"))
```

```figure
(m6p1-dnl 80 290 80 3 "laps" "minutes" '("0" "2" "4" "6") '("0" "5" "10" "15"))
(caption "4 laps for every 10 minutes")
```

Now one to finish: the same runner for 10 laps.

```check
(number
  (ask "How many minutes for 10 laps?")
  (answer 25) (from "5 * 5") (unit "minutes")
  (wrong-if 16 "16 adds 6 to 10, as 4 + 6 = 10. Each 2 laps take 5 minutes: 5 steps of 5.")
  (wrong-if 100 "100 is 10 × 10. 10 minutes is for 4 laps, not 1.")
  (hint "10 laps is 5 steps of 2 laps."))
```

---

## Practice

```check
(number
  (ask "A recipe uses 2 cups of oats for every 12 cookies. How many cookies does 5 cups of oats make?")
  (answer 30) (from "6 * 5")
  (wrong-if 15 "15 adds 3 to 12, as 2 + 3 = 5. 1 cup makes 12 ÷ 2 = 6 cookies.")
  (wrong-if 60 "60 is 12 × 5. But 12 cookies need 2 cups. 1 cup makes 6.")
  (hint "1 cup of oats makes 12 ÷ 2 cookies."))
```

```check
(text
  (ask "Grapes cost 5 dollars for 2 pounds. What do 3 pounds cost, in dollars?")
  (accept "7.50") (accept "7.5") (accept "$7.50") (accept "$7.5")
  (true "3 * (5 ÷ 2) = 7.50")
  (wrong-if "15" "15 is 5 × 3. 5 dollars buys 2 pounds. 1 pound costs 2.50.")
  (wrong-if "6" "6 adds 1 dollar for 1 more pound. 1 pound costs 5 ÷ 2 = 2.50.")
  (hint "1 pound: 5 ÷ 2 = 2.50 dollars."))
```

So: on a double number line, the two lines share 0, the ticks line up, and each tick shows an equivalent ratio you can read off.
