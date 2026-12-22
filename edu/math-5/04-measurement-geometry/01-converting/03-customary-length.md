# Inches, feet, yards and miles

```lesson
(objective "Convert among inches, feet, yards and miles both ways, such as 30 inches = 2 1/2 feet and 1 mile = 5,280 feet.")
(standards "5.MD.A.1")
(minutes 25)
```

You can change US lengths to a bigger or smaller unit by multiplying or dividing.

Inches, feet, yards and miles are US units of length. They are not powers of ten apart.

```figure
(m5p4-table 40 30 120 '(("1 of these" "is") ("foot" "12 inches") ("yard" "3 feet") ("yard" "36 inches") ("mile" "5,280 feet") ("mile" "1,760 yards")))
(caption "US units of length")
```

A **mile** is exactly 5,280 feet. It is for long distances, like a 20-minute walk.

```check
(number
  (ask "How many feet are in 3 miles?")
  (answer 15840) (unit "ft") (from "3 * 5280")
  (wrong-if 5283 "That adds 3. Each mile is 5,280 feet, so multiply: 3 × 5,280.")
  (wrong-if 1760 "1,760 is the yards in 1 mile. Feet are smaller: 5,280 of them a mile.")
  (hint "1 mile = 5,280 feet.")
  (hint "3 × 5,280 = ?"))
```

```sources
(source "NIST Handbook 44, Appendix C: General Tables of Units of Measurement, units of length (US customary)")
```

---

## Big unit to small unit

To get the smaller unit, multiply by how many fit in the bigger one.

4 yards = $4 * 3$ feet = 12 feet. 4 yards = $4 * 36$ inches = 144 inches.

```check
(number
  (ask "A rug is 7 feet long. How many inches is that?")
  (answer 84) (unit "in") (from "7 * 12")
  (wrong-if 19 "That adds 7 + 12. Each foot is 12 inches, so multiply.")
  (wrong-if 70 "That uses 10 inches a foot. A foot is 12 inches.")
  (hint "7 × 12 = ?"))
```

---

## Small unit to big unit

To get the bigger unit, divide. A fraction is a division, so the answer can be a fraction.

30 inches = $30/12$ feet = $2 6/12$ feet = $2 1/2$ feet.

```figure
(number-line 30 290 110 0 36 6 6)
(nl-mark 30 'warm)
(nl-jump 0 12 'cool "1 ft")
(nl-jump 12 24 'cool "1 ft")
(nl-jump 24 30 'warm "1/2 ft")
(caption "30 inches: 2 feet and 6 inches more")
```

```check
(number
  (ask "A ribbon is 42 inches long. How many feet is that? (A mixed number is fine.)")
  (answer 3.5) (unit "ft") (from "42 / 12")
  (wrong-if 3.6 "42 ÷ 12 is 3 with 6 left. The 6 are 6 inches, which is 6/12 = 1/2 foot, not 0.6.")
  (wrong-if 504 "That multiplies. Feet are bigger, so divide by 12.")
  (hint "Feet are bigger: divide by 12.")
  (hint "42 ÷ 12 = 3, and 6 inches more. 6 inches is what part of a foot?"))
```

---

## A worked example

```example
(example
  (problem "A path is 2,640 feet long. What part of a mile is it?")
  (step "Miles are bigger, so divide: 2,640 ÷ 5,280.")
  (step "Write it as a fraction: 2,640/5,280. 2,640 is half of 5,280.")
  (step (number (ask "So the path is how many miles?") (answer 0.5) (from "2640 / 5280")
          (wrong-if 2 "5,280 ÷ 2,640 = 2 divides the wrong way. The path is shorter than a mile.")))
  (answer "2,640 feet = 1/2 mile."))
```

---

## Practice

```check
(number
  (ask "How many yards are in 2 miles?")
  (answer 3520) (unit "yd") (from "2 * 1760")
  (wrong-if 10560 "That is feet: 2 × 5,280. A mile is 1,760 yards.")
  (hint "1 mile = 1,760 yards."))
```

```check
(choice
  (ask "A board is 9 feet long. How many yards is that?")
  (right "3 yards" (true "9 / 3 = 3"))
  (wrong "27 yards" (false "9 / 3 = 27") "That multiplies. Yards are bigger than feet, so divide by 3.")
  (wrong "3/4 yard" "That divides by 12, the inches in a foot. A yard is 3 feet.")
  (hint "1 yard = 3 feet."))
```

---

```check
(number
  (ask "A shelf is 3 3/4 feet long. How many inches is that?")
  (answer 45) (unit "in") (from "3 * 12 + (3/4) * 12")
  (wrong-if 39 "3 feet is 36 inches, but 3/4 foot is not 3 inches. It is 3/4 of 12 = 9 inches.")
  (hint "3 feet = 36 inches.")
  (hint "3/4 of 12 inches = 9 inches."))
```

To change US lengths, multiply by 12, 3 or 5,280 to go smaller, and divide to go bigger.

# Lecture

## Not tens any more

Last time, grams and kilograms were one thousand apart. To convert, you
just moved the digits.

In the United States, people also use inches, feet, yards and miles.
They are not powers of ten apart.

A foot is twelve inches. A yard is three feet. A mile is five thousand
two hundred eighty feet. So now you really multiply and divide.

```figure
(still (text 160 50 "metric: 10, 100, 1,000" 'centre 'body))
(if (>= (said) 1) (text 160 95 "inches, feet, yards, miles" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 160 135 "12 inches in a foot" 'centre 'body)
    (text 160 160 "3 feet in a yard" 'centre 'body)
    (text 160 185 "5,280 feet in a mile" 'centre 'body)))
```

---

## A foot and a yard

A foot is twelve inches. A school ruler is often one foot long.

Put three rulers end to end. That makes one yard: three feet.

How many inches is a yard? Three times twelve is thirty-six.

```figure
(still
  (text 40 54 "1 foot = 12 inches" 'left 'small)
  (m5p3-thin 40 60 80 18 12 0 'cool))
(if (>= (said) 1)
  (begin
    (text 40 114 "1 yard = 3 feet" 'left 'small)
    (frac-bar-at 40 120 240 18 3 0 'cool)))
(if (>= (said) 2)
  (begin
    (m5p3-thin 40 120 240 18 36 0 'cool)
    (text 160 190 "3 x 12 = 36 inches" 'centre 'body 'bold)))
```

---

## A mile

A mile is for long distances. It is exactly five thousand two hundred
eighty feet.

Walking a mile takes about twenty minutes.

In yards, a mile is one thousand seven hundred sixty. That is five
thousand two hundred eighty divided by three.

```figure
(still (m5p4-table 40 30 120 '(("1 of these" "is") ("foot" "12 inches") ("yard" "3 feet") ("yard" "36 inches") ("mile" "5,280 feet") ("mile" "1,760 yards"))))
(if (>= (said) 1) (text 160 190 "a mile: about a 20-minute walk" 'centre 'small))
(if (>= (said) 2) (text 160 212 "5,280 ÷ 3 = 1,760" 'centre 'body 'bold))
```

---

## To a smaller unit: multiply

To change to a smaller unit, multiply. Smaller units are short, so it
takes more of them.

How many feet are in four yards? Each yard is three feet. Four times
three is twelve feet.

And in inches? Each yard is thirty-six inches. Four times thirty-six is
one hundred forty-four inches.

```figure
(still
  (text 40 64 "4 yards" 'left 'small)
  (frac-bar-at 40 70 240 22 4 0 'cool))
(if (>= (said) 1)
  (begin
    (text 40 124 "4 x 3 = 12 feet" 'left 'small)
    (frac-bar-at 40 130 240 22 12 0 'cool)))
(if (>= (said) 2) (text 160 200 "4 x 36 = 144 inches" 'centre 'body 'bold))
```

---

## To a bigger unit: divide

To change to a bigger unit, divide. How many feet is thirty inches?

Hop along by feet, twelve inches at a time. Two hops reach twenty-four
inches.

Six inches are left. Six inches is six twelfths of a foot, which is one
half.

So thirty inches is two and a half feet. A fraction is a division:
thirty twelfths.

```figure
(number-line 30 290 120 0 36 6 12)
(nl-mark 30 'warm)
(text 160 40 "30 inches = ? feet" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (nl-jump 0 12 'cool "1 ft")
    (nl-jump 12 24 'cool "1 ft")))
(if (>= (said) 2) (nl-jump 24 30 'warm "1/2 ft"))
(if (>= (said) 3) (math 160 200 "30/12 = 2 6/12 = 2 1/2" 20))
```

---

## What is left over

Be careful with what is left over. Take twenty inches. Twenty divided
by twelve is one, remainder eight.

Some people write one point eight feet. But the eight is eight inches,
not eight tenths of a foot.

Eight inches is eight twelfths of a foot. That is two thirds. So twenty
inches is one and two thirds feet.

```figure
(still (text 160 40 "20 ÷ 12 = 1 R 8" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 80 "1.8 feet" 'centre 'body)
    (line 115 75 205 75 'bad 2)))
(if (>= (said) 2)
  (begin
    (m5p3-thin 40 100 240 20 12 8 'cool)
    (text 160 140 "8 of 12 inches" 'centre 'small)
    (math 160 175 "8/12 = 2/3" 20)
    (text 160 208 "20 inches = 1 2/3 feet" 'centre 'body 'bold)))
```

---

## Back to inches

Mixed numbers work the other way, too. How many inches is two and a
quarter feet?

Two feet is two times twelve: twenty-four inches.

A quarter of a foot is a quarter of twelve inches. That is three
inches.

Add them up. Twenty-four plus three is twenty-seven inches.

```figure
(still (text 160 40 "2 1/4 feet = ? inches" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (m5p3-thin 40 70 80 20 12 12 'cool)
    (m5p3-thin 120 70 80 20 12 12 'cool)
    (text 120 120 "2 x 12 = 24" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (m5p3-thin 200 70 80 20 12 3 'warm)
    (text 240 120 "1/4 of 12 = 3" 'centre 'small)))
(if (>= (said) 3) (text 160 180 "24 + 3 = 27 inches" 'centre 'body 'bold))
```

---

## A quarter of a mile

Now a long one. A park path is a quarter of a mile. How many feet is
that?

Find a quarter of five thousand two hundred eighty. Divide it by four:
one thousand three hundred twenty feet.

In yards, a quarter of one thousand seven hundred sixty is four hundred
forty yards.

Check: four hundred forty yards times three is one thousand three
hundred twenty feet. It matches.

```figure
(number-line 30 290 90 0 1 0.25 1)
(nl-mark 0.25 'warm)
(text (nl-x 0.25) 62 "1/4 mile" 'centre 'small 'bold)
(text 290 70 "1 mile" 'right 'small)
(if (>= (said) 1) (text 160 140 "5,280 ÷ 4 = 1,320 feet" 'centre 'body))
(if (>= (said) 2) (text 160 168 "1,760 ÷ 4 = 440 yards" 'centre 'body))
(if (>= (said) 3) (text 160 205 "440 x 3 = 1,320 feet" 'centre 'body 'bold))
```

---

## One example, slowly

Tomas wants to stretch a rope across his garden. The garden is five
yards wide. The rope is fourteen feet long. Is it long enough?

The units do not match. Change the yards to feet, the smaller unit.

Multiply: five times three is fifteen feet.

Fourteen feet is less than fifteen. The rope is one foot too short.

```figure
(still
  (text 40 54 "garden: 5 yards" 'left 'small)
  (text 40 110 "rope: 14 feet" 'left 'small)
  (line 40 120 264 120 'warm 4))
(frac-bar-at 40 60 240 22 (if (>= (said) 2) 15 5) 0 'cool)
(if (>= (said) 1) (text 160 165 "change yards to feet" 'centre 'small))
(if (>= (said) 2) (text 280 54 "15 feet" 'right 'small 'bold))
(if (>= (said) 3)
  (begin
    (line 264 108 264 132 'ink 1)
    (line 280 108 280 132 'ink 1)
    (text 160 205 "14 < 15: 1 foot too short" 'centre 'body 'bold)))
```

---

## In short

US lengths are twelve inches in a foot, three feet in a yard, and five
thousand two hundred eighty feet in a mile.

To change to a smaller unit, multiply. To change to a bigger unit,
divide.

A leftover becomes a fraction of the bigger unit. Next, you will try
some yourself.

```figure
(still (m5p4-table 40 20 120 '(("1 of these" "is") ("foot" "12 inches") ("yard" "3 feet") ("mile" "5,280 feet"))))
(if (>= (said) 1)
  (begin
    (text 160 135 "to smaller: multiply" 'centre 'body)
    (text 160 160 "to bigger: divide" 'centre 'body)))
(if (>= (said) 2) (text 160 200 "leftover: a fraction" 'centre 'body 'bold))
```

```sources
(source "NIST Handbook 44, Appendix C: General Tables of Units of Measurement, units of length (US customary)")
```
