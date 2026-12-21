# Yards, feet and inches

```lesson
(objective "Know that 1 foot = 12 inches and 1 yard = 3 feet, and convert yards and feet to smaller units in a table.")
(standards "4.MD.A.1")
(minutes 20)
(keywords "yard (unit of length)")
```

You can write a length in feet as inches by multiplying.

1 foot = 12 inches. A 4 foot snake is 4 × 12 = 48 inches long.

```figure
(ruler 16 60 12 24)
(text 160 40 "1 foot = 12 inches" 'centre 'body 'bold)
(caption "A 1 foot ruler, marked in inches")
```

```check
(number
  (ask "How many inches are in 2 feet?")
  (answer 24) (unit "in") (from "2 * 12")
  (wrong-if 14 "That adds 2 + 12. Each foot is 12 inches, so multiply: 2 × 12.")
  (wrong-if 20 "That uses 10 inches in a foot. A foot is 12 inches.")
  (hint "1 foot = 12 inches.")
  (hint "2 × 12 = ?"))
```

```sources
(source "NIST Handbook 44 (2024), Appendix C, General Tables of Units of Measurement: 1 foot = 12 inches, 1 yard = 3 feet")
```

---

## A yard

A **yard** is a unit of length equal to 3 feet. A yard is about the length of a long step for a grown-up.

1 yard = 3 feet. The abbreviation is yd.

```figure
(frame 40 80 240 30 'ink 2)
(line 120 80 120 110 'ink 1)
(line 200 80 200 110 'ink 1)
(label 80 100 "1 ft")
(label 160 100 "1 ft")
(label 240 100 "1 ft")
(text 160 60 "1 yard" 'centre 'body 'bold)
```

```check
(number
  (ask "How many feet are in 5 yards?")
  (answer 15) (unit "ft") (from "5 * 3")
  (wrong-if 8 "That adds 5 + 3. Each yard is 3 feet: 5 × 3.")
  (wrong-if 60 "That multiplies by 12. 12 is for feet to inches. A yard is 3 feet.")
  (hint "1 yd = 3 ft.")
  (hint "5 × 3 = ?"))
```

---

## A table

```figure
(m4p4-table 70 30 180 '(("ft" "in") ("1" "12") ("2" "24") ("3" "36") ("4" "?")))
(caption "Each row: the same length")
```

Each row is one length in feet and in inches. The inches go up by 12 each row.

```check
(number
  (ask "What number goes in place of the ? in the table?")
  (answer 48) (unit "in") (from "4 * 12")
  (wrong-if 40 "That counts on by 4. Each row adds 12 inches: 36 + 12.")
  (wrong-if 37 "Each row adds 12 inches, not 1.")
  (hint "36 + 12 = ?"))
```

---

## Yards to inches

1 yard = 3 feet, and each foot is 12 inches. So 1 yard = 3 × 12 = 36 inches.

```check
(number
  (ask "How many inches are in 1 yard?")
  (answer 36) (unit "in") (from "3 * 12")
  (wrong-if 15 "That adds 3 + 12. A yard is 3 feet of 12 inches each: 3 × 12.")
  (wrong-if 12 "12 inches is 1 foot. A yard is 3 feet.")
  (hint "3 feet, each 12 inches."))
```

---

## A worked example

```example
(example
  (problem "A rug is 3 yards long. How long is it in feet?")
  (step "1 yard = 3 feet.")
  (step "3 yards = 3 × 3 feet.")
  (step (number (ask "3 × 3 = ?") (answer 9) (from "3 * 3")
          (wrong-if 6 "3 + 3 = 6, but 3 yards is 3 groups of 3 feet.")))
  (answer "The rug is 9 feet long."))
```

---

## Practice

```check
(number
  (ask "A board is 6 feet long. How long is it in inches?")
  (answer 72) (unit "in") (from "6 * 12")
  (wrong-if 18 "That adds 6 + 12. Multiply: 6 × 12.")
  (wrong-if 60 "That uses 10 inches in a foot. A foot is 12 inches.")
  (hint "6 × 12 = ?"))
```

```check
(number
  (ask "A garden is 8 yards long. How long is it in feet?")
  (answer 24) (unit "ft") (from "8 * 3")
  (wrong-if 11 "That adds 8 + 3. Each yard is 3 feet: 8 × 3.")
  (wrong-if 96 "That uses 12, for feet to inches. A yard is 3 feet.")
  (hint "8 × 3 = ?"))
```

---

```check
(choice
  (ask "Which is longest?")
  (right "1 yard" (true "36 > 24") (true "36 > 30"))
  (wrong "2 feet" (false "24 > 36") "2 feet is 24 inches. A yard is 36 inches, so 1 yard is longer.")
  (wrong "30 inches" (false "30 > 36") "30 inches is less than 36 inches. A yard is 36 inches.")
  (hint "Write each one in inches."))
```

To write yards in feet, multiply by 3; to write feet in inches, multiply by 12.

# Lecture

## Inches and feet

Last time you used meters and centimeters. Now meet three other units:
inches, feet and yards.

An inch is short. A foot is longer: a school ruler is often 1 foot
long.

Watch the inches count up along the ruler. 12 of them make 1 foot.

```figure
(still (ruler 40 90 12 20))
(define k (if (>= (said) 2) (min 12 (floor (modulo (seconds) 15))) 0))
(if (> k 0) (rect 40 66 (* 20 k) 16 'warm))
(if (>= (said) 2) (text 160 45 (string-append (fmt k 0) (if (= k 1) " inch" " inches")) 'centre 'big 'bold))
(if (>= (said) 1) (text 160 190 "12 inches = 1 foot" 'centre 'body 'bold))
```

---

## Feet to inches

Here is a snake that is 4 feet long. How many inches long is it?

Each foot is 12 inches. So you have 12, and 12, and 12, and 12.

That is 4 times 12, which is 48. The snake is 48 inches long.

To change feet to inches, multiply by 12.

```figure
(still
  (rect 40 70 60 20 'warm) (rect 100 70 60 20 'cool)
  (rect 160 70 60 20 'warm) (rect 220 70 60 20 'cool)
  (frame 40 70 240 20 'ink 1.5)
  (circle 284 80 6 'ink)
  (text 160 50 "4 feet" 'centre 'body 'bold))
(if (>= (said) 1)
  (for-range 0 4
    (lambda (i) (text (+ 70 (* 60 i)) 112 "12 in" 'centre 'small))))
(if (>= (said) 2) (text 160 160 "4 x 12 = 48 inches" 'centre 'big 'bold))
(if (>= (said) 3) (text 160 205 "feet to inches: x 12" 'centre 'body))
```

---

## A yard

There is a bigger unit too: the yard. 1 yard is 3 feet.

A yard is about the length of a long step for a grown-up.

So a yard is like 3 foot rulers laid end to end.

And 3 feet of 12 inches each is 3 times 12. So 1 yard is 36 inches.

```figure
(still
  (frame 40 80 240 30 'ink 2)
  (line 120 80 120 110 'ink 1)
  (line 200 80 200 110 'ink 1)
  (text 160 60 "1 yard" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 80 100 "1 ft" 'centre 'small)
    (text 160 100 "1 ft" 'centre 'small)
    (text 240 100 "1 ft" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (text 160 150 "3 x 12 = 36" 'centre 'body)
    (text 160 195 "1 yd = 3 ft = 36 in" 'centre 'big 'bold)))
```

---

## A table

A table keeps equal lengths side by side. Here are yards and feet.

1 yard is 3 feet. 2 yards are 6 feet. 3 yards are 9 feet.

Each row goes up by 3 feet. So 4 yards are 12 feet.

You can also multiply: 4 times 3 is 12.

```figure
(m4p4-table 70 30 180
  (list (list "yd" "ft")
        (list "1" (if (>= (said) 1) "3" ""))
        (list "2" (if (>= (said) 1) "6" ""))
        (list "3" (if (>= (said) 1) "9" ""))
        (list "4" (if (>= (said) 2) "12" "?"))))
(if (>= (said) 2) (text 256 140 "+3" 'small))
(if (>= (said) 3) (text 160 200 "4 x 3 = 12" 'centre 'big 'bold))
```

---

## Which number?

Keep two numbers straight. Feet to inches uses 12. Yards to feet
uses 3.

A garden is 8 yards long. Some people multiply by 12 and get 96. But 12
is for feet to inches.

Others add 8 and 3 to get 11. But 8 yards is 8 groups of 3 feet.

So multiply by 3. 8 times 3 is 24. The garden is 24 feet long.

```figure
(still (text 160 36 "8 yd = ? ft" 'centre 'big 'bold))
(text 160 70 "ft to in: x 12" 'centre 'small)
(text 160 90 "yd to ft: x 3" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 130 "8 x 12 = 96" 'centre 'body)
    (line 100 126 220 126 'bad 2)))
(if (>= (said) 2)
  (begin
    (text 160 162 "8 + 3 = 11" 'centre 'body)
    (line 100 158 220 158 'bad 2)))
(if (>= (said) 3) (text 160 205 "8 x 3 = 24 ft" 'centre 'big 'bold))
```

---

## An example, slowly

Let's change 2 yards to inches, slowly.

First, yards to feet. 2 yards is 2 times 3, which is 6 feet.

Then feet to inches. 6 feet is 6 times 12, which is 72 inches.

So 2 yards is 72 inches. Check it: 1 yard is 36 inches, and 36 plus 36
is 72.

```figure
(still (text 160 40 "2 yd = ? in" 'centre 'big 'bold))
(if (>= (said) 1) (text 50 85 "2 x 3 = 6 ft" 'body))
(if (>= (said) 2) (text 50 115 "6 x 12 = 72 in" 'body))
(if (>= (said) 3)
  (begin
    (text 160 165 "2 yd = 72 in" 'centre 'big 'bold)
    (text 160 200 "check: 36 + 36 = 72" 'centre 'small)))
```

---

## Which is longest?

Which is longest: 1 yard, 2 feet or 30 inches?

They use different units. So write them all in inches.

1 yard is 36 inches. 2 feet are 24 inches. And 30 inches stays 30.

36 is the most. So 1 yard is the longest.

```figure
(define (lab y a b) (text 110 y (if (>= (said) 2) b a) 'right 'small))
(rect 120 60 162 22 'warm)
(rect 120 100 108 22 'cool)
(rect 120 140 135 22 'grey)
(lab 76 "1 yd" "1 yd = 36 in")
(lab 116 "2 ft" "2 ft = 24 in")
(lab 156 "30 in" "30 in")
(if (>= (said) 1) (text 160 36 "all in inches" 'centre 'small))
(if (>= (said) 3) (text 160 205 "1 yard is the longest" 'centre 'body 'bold))
```

---

## A kite string

Alma flies a kite on a string 10 yards long.

In feet, that is 10 times 3, or 30 feet.

In inches, it is 30 times 12. That is 360 inches!

The length is the same. Only the unit changes. A smaller unit needs a
bigger number.

```figure
(define kx (+ 250 (* 6 (sin (seconds)))))
(still (circle 40 190 6 'ink) (line 40 196 40 215 'ink 2))
(line 44 186 kx 70 'grey 1)
(poly (list kx 46 (+ kx 16) 70 kx 94 (- kx 16) 70) 'warm)
(text 110 45 "10 yd" 'centre 'big 'bold)
(if (>= (said) 1) (text 110 80 "= 30 ft" 'centre 'big 'bold))
(if (>= (said) 2) (text 110 115 "= 360 in" 'centre 'big 'bold))
(if (>= (said) 3) (text 180 205 "same length, new unit" 'centre 'small))
```

---

## In short

1 foot is 12 inches. 1 yard is 3 feet, or 36 inches.

To change to a smaller unit, multiply.

Use 12 for feet to inches. Use 3 for yards to feet.

```figure
(still
  (text 160 50 "1 ft = 12 in" 'centre 'big 'bold)
  (text 160 85 "1 yd = 3 ft = 36 in" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 140 "smaller unit: multiply" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 180 "ft to in: x 12" 'centre 'body)
    (text 160 205 "yd to ft: x 3" 'centre 'body)))
```

```sources
(source "NIST Handbook 44 (2024), Appendix C, General Tables of Units of Measurement: 1 foot = 12 inches, 1 yard = 3 feet")
```
