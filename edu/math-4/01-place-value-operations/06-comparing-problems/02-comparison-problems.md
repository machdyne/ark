# Comparison problems

```lesson
(objective "Solve comparison word problems by multiplying or dividing with a tape diagram, and tell them apart from problems that compare by adding or subtracting.")
(standards "4.OA.A.2")
(minutes 25)
```

You can solve stories that compare 2 amounts by "times as many".

A blue rope is 6 feet long. A red rope is 4 times as long. How long is
the red rope?

Draw a tape for each rope. The red tape is 4 copies of the blue one.
The bigger amount is unknown, so multiply: r = 4 × 6.

```figure
(text 60 72 "blue" 'right 'body 'bold)
(m4p1-tape 70 52 50 30 1 "6" "")
(text 60 152 "red" 'right 'body 'bold)
(m4p1-tape 70 132 200 30 4 "6" "r")
(caption "r = 4 × 6")
```

```check
(number
  (ask "How long is the red rope?")
  (answer 24) (unit "feet") (from "4 * 6")
  (wrong-if 10 "That adds 6 + 4. \"4 times as long\" means 4 copies of 6: multiply.")
  (wrong-if 2 "Dividing makes it shorter. The red rope is longer: 4 × 6.")
  (hint "The red tape is 4 copies of 6 feet."))
```

---

## The smaller amount unknown

A tree is 32 feet tall. It is 4 times as tall as a bush. How tall is
the bush?

Now the bigger amount is known. The tree's tape is 4 equal parts, and
one part is the bush. Divide: b = 32 ÷ 4 = 8.

```figure
(text 60 72 "bush" 'right 'body 'bold)
(m4p1-tape 70 52 50 30 1 "b" "")
(text 60 152 "tree" 'right 'body 'bold)
(m4p1-tape 70 132 200 30 4 "b" "32")
(caption "4 × b = 32, so b = 32 ÷ 4")
```

```check
(number
  (ask "A house is 45 feet tall. It is 5 times as tall as a fence. How tall is the fence?")
  (answer 9) (unit "feet") (from "45 / 5") (true "5 * 9 = 45")
  (wrong-if 225 "The fence is the smaller amount, so the answer must be less than 45. Divide: 45 ÷ 5.")
  (wrong-if 40 "That subtracts 45 - 5. The house is 5 fences tall: 45 ÷ 5.")
  (hint "The house's tape has 5 equal parts. One part is the fence.")
  (hint "45 ÷ 5 = ?"))
```

---

## How many times?

Sam has 45 cards. Lia has 9 cards. How many times as many cards does
Sam have?

Ask: 45 = ? × 9. Divide: 45 ÷ 9 = 5. Sam has 5 times as many.

```check
(number
  (ask "A school has 56 computers and 8 printers. How many times as many computers as printers are there?")
  (answer 7) (from "56 / 8") (true "56 = 7 * 8")
  (wrong-if 48 "48 is how many more: 56 - 8. The question asks how many times as many: 56 = ? × 8.")
  (wrong-if 448 "56 is the bigger amount already. Find how many 8s make 56: 56 ÷ 8.")
  (hint "56 = ? × 8"))
```

---

## Times as many or more than?

Some stories compare by adding. "How many more?" or "how many fewer?"
asks for a difference: subtract.

- Sam has 45 cards and Lia has 9. Sam has 45 - 9 = 36 more cards.
- Sam has 45 ÷ 9 = 5 times as many cards.

```check
(choice
  (ask "Jen reads 24 pages. Max reads 3 times as many. Which equation finds m, Max's pages?")
  (right "m = 3 × 24" (true "3 * 24 = 72"))
  (wrong "m = 24 + 3"
    "That is 3 more pages, not 3 times as many. Times as many means 3 copies of 24.")
  (wrong "m = 24 ÷ 3"
    "Max reads more than Jen, so his amount is bigger. Multiply: 3 × 24.")
  (hint "\"Times as many\": multiply or divide. \"More\": add or subtract."))
```

```check
(choice
  (ask "Jen reads 24 pages. Max reads 3 more pages than Jen. Which equation finds m?")
  (right "m = 24 + 3" (true "24 + 3 = 27"))
  (wrong "m = 3 × 24"
    "\"3 more\" adds 3 pages. \"3 times as many\" would multiply.")
  (wrong "m = 24 - 3"
    "Max reads more, so add: 24 + 3.")
  (hint "\"More than\" compares by adding."))
```

---

## Worked example

```example
(example
  (problem "A cat is 9 years old. Its owner is 4 times as old. How old is the owner?")
  (step "The owner's age is the bigger amount, and it is unknown.")
  (step "Its tape is 4 copies of 9: a = 4 × 9.")
  (step "4 × 9 = 36.")
  (answer "The owner is 36 years old."))
```

```example
(example
  (problem "A bike costs 120 dollars. That is 3 times as much as a helmet. How much is the helmet?")
  (step "The bike is the bigger amount, and it is known.")
  (step "The bike's tape is 3 equal parts. One part is the helmet: h = 120 ÷ 3.")
  (step (number (ask "What is h?") (answer 40) (unit "dollars") (from "120 / 3") (true "3 * 40 = 120")
    (wrong-if 360 "The helmet costs less than the bike, so divide: 120 ÷ 3.")))
  (answer "The helmet costs 40 dollars."))
```

---

## Practice

```check
(number
  (ask "A van holds 8 people. A bus holds 7 times as many. How many people does the bus hold?")
  (answer 56) (unit "people") (from "7 * 8")
  (wrong-if 15 "That adds 8 + 7. 7 times as many means 7 × 8.")
  (hint "The bus is 7 vans' worth of people."))
```

```check
(number
  (ask "Kim has 63 marbles. That is 9 times as many as Tom has. How many marbles does Tom have?")
  (answer 7) (unit "marbles") (from "63 / 9") (true "9 * 7 = 63")
  (wrong-if 567 "Tom has fewer: Kim's 63 is 9 times Tom's. Divide: 63 ÷ 9.")
  (wrong-if 54 "That subtracts 63 - 9. Kim has 9 times as many, not 9 more.")
  (hint "9 × ? = 63"))
```

---

```check
(number
  (ask "A whale is 60 feet long. A dolphin is 10 feet long. How many more feet long is the whale?")
  (answer 50) (unit "feet") (from "60 - 10")
  (wrong-if 6 "6 is how many times as long. \"How many more\" asks for the difference: 60 - 10.")
  (hint "\"How many more\" means subtract."))
```

```check
(number
  (ask "A whale is 60 feet long. A dolphin is 10 feet long. How many times as long as the dolphin is the whale?")
  (answer 6) (from "60 / 10") (true "60 = 6 * 10")
  (wrong-if 50 "50 is how many feet more. \"How many times\" asks 60 = ? × 10.")
  (hint "60 = ? × 10"))
```

So: for "times as many", multiply or divide; for "more", add or subtract.

# Lecture

## Three numbers in every story

Last time, you read 5 times 7 as a comparison. Now you will solve stories that compare.

Every story like this has 3 numbers. There is a small amount, a big amount, and how many times.

One of the 3 is missing. A tape diagram shows you which one, and what to do.

```figure
(still
  (text 60 72 "small" 'right 'small 'bold)
  (m4p1-tape 70 52 50 30 1 "" "")
  (text 60 152 "big" 'right 'small 'bold)
  (m4p1-tape 70 132 200 30 4 "" ""))
(if (>= (said) 1) (text 160 200 "small, big, how many times" 'centre 'body))
(if (>= (said) 2) (text 170 118 "?" 'centre 'big 'bold))
```

---

## The big amount is missing

A blue rope is 6 feet long. A red rope is 4 times as long. How long is the red rope?

Draw a tape for the blue rope. The red tape is 4 copies of it.

The big amount is missing. Call it r. So r equals 4 times 6.

4 times 6 is 24. The red rope is 24 feet long.

```figure
(define n (if (>= (said) 2) 4 (if (= (said) 1) (min 4 (+ 1 (floor (seconds)))) 0)))
(still
  (text 60 72 "blue" 'right 'body 'bold)
  (m4p1-tape 70 52 50 30 1 "6" "")
  (text 60 152 "red" 'right 'body 'bold))
(if (> n 0)
  (m4p1-tape 70 132 (* 50 n) 30 n "6" (cond ((>= (said) 3) "24") ((>= (said) 2) "r") (else ""))))
(if (>= (said) 2) (text 160 192 "r = 4 × 6" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 212 "r = 24 feet" 'centre 'body 'bold))
```

---

## The small amount is missing

Now a tree is 32 feet tall. It is 4 times as tall as a bush. How tall is the bush?

This time the big amount is known. The tree's tape is 32 feet, cut into 4 equal parts.

One part is the bush. Call it b. So 4 times b is 32.

To find b, divide. 32 divided by 4 is 8. The bush is 8 feet tall.

```figure
(still
  (text 60 72 "bush" 'right 'body 'bold)
  (text 60 152 "tree" 'right 'body 'bold))
(m4p1-tape 70 132 200 30 4 (if (>= (said) 2) (if (>= (said) 3) "8" "b") "") "32")
(if (>= (said) 2) (m4p1-tape 70 52 50 30 1 (if (>= (said) 3) "8" "b") ""))
(if (>= (said) 2) (text 160 192 "4 × b = 32" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 212 "b = 32 ÷ 4 = 8" 'centre 'body 'bold))
```

---

## How many times?

Sometimes both amounts are known. Sam has 45 cards. Lia has 9.

How many times as many cards does Sam have? Ask: how many 9s make 45?

Lay copies of Lia's tape along Sam's. Watch: 5 copies fit exactly.

45 divided by 9 is 5. Sam has 5 times as many cards as Lia.

```figure
(define n (if (>= (said) 3) 5 (if (= (said) 2) (min 5 (+ 1 (floor (seconds)))) 0)))
(still
  (text 60 72 "Lia" 'right 'body 'bold)
  (m4p1-tape 70 52 40 30 1 "9" "")
  (text 60 152 "Sam" 'right 'body 'bold))
(if (= n 0) (m4p1-tape 70 132 200 30 1 "45" "") (frame 70 132 200 30 'ink 1.5))
(if (> n 0) (m4p1-tape 70 132 (* 40 n) 30 n "9" (if (= n 5) "45" "")))
(if (>= (said) 1) (text 160 192 "45 = ? × 9" 'centre 'body))
(if (>= (said) 3) (text 160 212 "45 ÷ 9 = 5 times as many" 'centre 'body 'bold))
```

---

## More, or times as many?

Careful: some stories compare by adding. Listen for the words.

How many more cards does Sam have? That asks for the difference. 45 take away 9 is 36.

How many times as many? That asks for copies. 45 divided by 9 is 5.

"More" or "fewer": add or subtract. "Times as many": multiply or divide.

```figure
(still
  (text 60 72 "Lia" 'right 'body 'bold)
  (m4p1-tape 70 52 40 30 1 "9" "")
  (text 60 152 "Sam" 'right 'body 'bold))
(if (<= (said) 1) (frame 70 132 200 30 'ink 1.5))
(if (= (said) 1)
  (begin
    (line 110 132 110 162 'ink 1.5)
    (text 90 152 "9" 'centre 'small)
    (text 190 152 "36 more" 'centre 'small 'bold)))
(if (>= (said) 2) (m4p1-tape 70 132 200 30 5 "9" "5 times as many"))
(if (>= (said) 3)
  (begin
    (text 160 192 "more: add or subtract" 'centre 'small)
    (text 160 212 "times as many: multiply or divide" 'centre 'small 'bold)))
```

---

## A common mistake

Here is a slip people make. They see the word "times" and always multiply.

Mia has 42 shells. That is 6 times as many as Leo has. How many does Leo have?

Some people work out 42 times 6, which is 252. But Leo has fewer shells than Mia!

Draw the tapes. Mia's 42 is 6 equal parts, and one part is Leo's. 42 divided by 6 is 7.

```figure
(still
  (text 60 72 "Leo" 'right 'body 'bold)
  (text 60 152 "Mia" 'right 'body 'bold))
(if (>= (said) 3)
  (m4p1-tape 70 132 210 30 6 "7" "42")
  (if (>= (said) 1) (m4p1-tape 70 132 210 30 1 "42" "")))
(if (>= (said) 1) (m4p1-tape 70 52 35 30 1 (if (>= (said) 3) "7" "?") ""))
(if (>= (said) 2) (text 160 195 "42 × 6 = 252?" 'centre 'body))
(if (>= (said) 3)
  (begin
    (line 95 190 225 190 'ink 2)
    (text 160 214 "Leo: 42 ÷ 6 = 7" 'centre 'body 'bold)))
```

---

## An example, slowly

A bike costs 120 dollars. That is 3 times as much as a helmet. How much is the helmet?

Which amount is bigger? The bike. And it is known.

So the bike's tape is 3 equal parts. One part is the helmet. Call it h.

So h is 120 divided by 3. 12 tens divided by 3 is 4 tens, so h is 40.

Check: 3 times 40 is 120. The helmet costs 40 dollars.

```figure
(still
  (text 72 72 "helmet" 'right 'small 'bold)
  (text 72 152 "bike" 'right 'small 'bold))
(if (>= (said) 2)
  (begin
    (m4p1-tape 80 132 210 30 3 (if (>= (said) 3) "40" "h") "120")
    (m4p1-tape 80 52 70 30 1 (if (>= (said) 3) "40" "h") ""))
  (m4p1-tape 80 132 210 30 1 "120" ""))
(if (>= (said) 1) (text 160 192 "bigger: the bike, known" 'centre 'small))
(if (>= (said) 3) (text 160 212 "h = 120 ÷ 3 = 40" 'centre 'body 'bold))
(if (>= (said) 4) (text 235 72 "3 × 40 = 120" 'centre 'small))
```

---

## Bigger or smaller?

Before you work it out, ask one question. Should the answer be bigger or smaller than the number you know?

A cat is 9 years old. Its owner is 4 times as old. The owner is older, so multiply: 4 times 9 is 36.

A ribbon is 40 inches long. It is 5 times as long as a string. The string is shorter, so divide: 40 divided by 5 is 8.

If your answer goes the wrong way, you picked the wrong operation.

```figure
(still (text 160 40 "bigger or smaller?" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 80 "owner: older, so multiply" 'centre 'body)
    (text 160 102 "4 × 9 = 36 years" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 140 "string: shorter, so divide" 'centre 'body)
    (text 160 162 "40 ÷ 5 = 8 inches" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 205 "check the direction" 'centre 'body 'bold))
```

---

## In short

Draw a tape for each amount. The bigger tape is copies of the smaller one.

If the big amount is missing, multiply. If the small amount or how many times is missing, divide.

And "more" means add or subtract. Next, you will practice.

```figure
(still
  (text 60 62 "small" 'right 'small 'bold)
  (m4p1-tape 70 42 50 30 1 "" "")
  (text 60 122 "big" 'right 'small 'bold)
  (m4p1-tape 70 102 200 30 4 "" ""))
(if (>= (said) 1)
  (begin
    (text 160 165 "big missing: multiply" 'centre 'small 'bold)
    (text 160 185 "small or times missing: divide" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 210 "more: add or subtract" 'centre 'small))
```
