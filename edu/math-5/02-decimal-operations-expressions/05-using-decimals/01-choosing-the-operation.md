# Choosing the operation

```lesson
(objective "Decide whether a decimal word problem needs adding, subtracting, multiplying or dividing, and solve it.")
(standards "5.NBT.B.7")
(minutes 25)
```

You can choose the operation for a decimal problem by asking what the
problem does with its amounts.

- **Add** to join amounts: 1.5 liters and 0.75 liter more.
- **Subtract** to take away or compare: how much more, how much is left.
- **Multiply** for equal groups or a price for each unit: 4 bags of
  2.5 kilograms.
- **Divide** to share equally or find how many fit: 6 liters into
  0.5 liter cups.

The decimals do not change the choice. Think of the same problem with
whole numbers, and choose as you would there.

```check
(choice
  (ask "A pen costs 1.35 dollars. What do 4 pens cost? Which operation?")
  (right "Multiply: 4 × 1.35" (true "4 * 1.35 = 5.40"))
  (wrong "Add: 4 + 1.35"
    "Adding counts the price once and adds 4 dollars. Each of 4 pens costs 1.35: equal groups, so multiply.")
  (wrong "Divide: 1.35 ÷ 4"
    "That shares the price of 1 pen among 4. You want the cost of 4 pens: multiply.")
  (hint "Think of 4 pens at 2 dollars each. What would you do?"))
```

---

## Compare or join?

"How much longer?" and "how much more?" compare two amounts: subtract.
"How much in all?" joins amounts: add.

A green rope is 3.4 meters long. A blue rope is 2.75 meters long. How
much longer is the green rope?

$$ 3.4 - 2.75 = 0.65 $$

```check
(text
  (ask "Tom jumps 2.8 meters. Ana jumps 3.15 meters. How much farther does Ana jump, in meters?")
  (accept "0.35") (accept ".35") (accept "0.350")
  (true "3.15 - 2.8 = 0.35")
  (wrong-if "5.95" "That adds the jumps. \"How much farther\" compares them: subtract.")
  (wrong-if "1.75" "That takes the smaller digit from the bigger in each place. Regroup 1 one as 10 tenths: 11 - 8 = 3 tenths.")
  (hint "3.15 - 2.80 = ?"))
```

---

## Share or count groups?

Both are dividing. 6 liters shared into 3 jugs: $6 ÷ 3 = 2$ liters a
jug. 6 liters poured into 0.5 liter cups: $6 ÷ 0.5 = 12$ cups.

```check
(number
  (ask "A 4.5 meter board is cut into pieces 0.9 meter long. How many pieces?")
  (answer 5) (from "45 ÷ 9") (true "4.5 ÷ 0.9 = 5")
  (wrong-if 4.05 "That multiplies. Count how many 0.9s fit in 4.5: divide.")
  (wrong-if 0.5 "Multiply both by 10: 45 ÷ 9 = 5, not 0.5.")
  (hint "How many 0.9s fit in 4.5? Multiply both by 10."))
```

---

## Worked example

```example
(example
  (problem "Fuel costs 1.60 dollars a liter. Dan buys 20 liters. Then he buys a 1.75 dollar drink. What does he spend?")
  (step "A price for each liter: 20 × 1.60 = 32.00 dollars for fuel.")
  (step "Join: 32.00 + 1.75 = 33.75 dollars.")
  (answer "33.75 dollars"))
```

```example
(example
  (problem "A 2.4 kilogram bag of nuts is shared equally by 8 people. How much does each get?")
  (step "Sharing equally: divide.")
  (step (text (ask "2.4 ÷ 8 = ?")
    (accept "0.3") (accept ".3") (accept "0.30")
    (true "2.4 ÷ 8 = 0.3")
    (wrong-if "19.2" "That multiplies. Sharing means dividing: 24 tenths ÷ 8 = 3 tenths.")))
  (answer "0.3 kilogram each"))
```

---

## Practice

```check
(choice
  (ask "Sue walks 1.2 kilometers to school and 1.2 kilometers back, each day for 5 days. Which finds her total distance?")
  (right "5 × (1.2 + 1.2)" (true "5 * (1.2 + 1.2) = 12"))
  (wrong "5 + 1.2 + 1.2"
    "She walks the same distance on each of 5 days: equal groups, so multiply.")
  (wrong "(1.2 + 1.2) ÷ 5"
    "Dividing shares 1 day's walk into 5 parts. She walks it 5 times: multiply.")
  (hint "1 day: 1.2 + 1.2. How many days?"))
```

```check
(text
  (ask "A bottle holds 1.5 liters. Max drinks 0.35 liter. How much is left, in liters?")
  (accept "1.15") (accept "1.150")
  (true "1.5 - 0.35 = 1.15")
  (wrong-if "1.85" "That adds. \"How much is left\" means take away: subtract.")
  (wrong-if "1.2" "0.35 is 35 hundredths. 1.50 - 0.35 = 1.15.")
  (hint "1.50 - 0.35 = ?"))
```

---

```check
(text
  (ask "Grapes cost 2.50 dollars a pound. Kim buys 1.4 pounds. What does she pay, in dollars?")
  (accept "3.50") (accept "3.5") (accept "$3.50") (accept "$3.5")
  (true "1.4 * 2.50 = 3.5")
  (wrong-if "3.90" "That adds. A price for each pound times the pounds: multiply.")
  (wrong-if "35" "14 × 250 = 3,500, with 3 places: 3.500. That is 3.50 dollars.")
  (hint "1.4 × 2.50. Estimate: about 1 × 2.5 or 1.5 × 2.5."))
```

```check
(choice
  (ask "A runner runs 12.6 kilometers in 3 equal parts. Which operation finds 1 part?")
  (right "Divide: 12.6 ÷ 3 = 4.2" (true "12.6 ÷ 3 = 4.2"))
  (wrong "Multiply: 12.6 × 3"
    "That would be 3 runs of 12.6. The 12.6 is split into 3 equal parts: divide.")
  (wrong "Subtract: 12.6 - 3"
    "Subtracting takes away 3 kilometers. You want 1 of 3 equal parts: divide.")
  (hint "Equal parts of a total: which operation?"))
```

So: choose the operation by what the problem does (join, take away or compare, equal groups, or share), just as with whole numbers.

# Lecture

## What is the story doing?

You can now add, subtract, multiply and divide decimals. But in a word
problem, which one do you use?

The numbers alone cannot tell you. The story can. Ask what the story
does with its amounts.

Does it join them, take away, compare, make equal groups, or share?
Each action has its own operation.

```figure
(still (text 160 40 "what does the story do?" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 50 90 "join" 'left 'small)
    (text 220 90 "add" 'left 'body 'bold)
    (text 50 120 "take away, compare" 'left 'small)
    (text 220 120 "subtract" 'left 'body 'bold)
    (text 50 150 "equal groups" 'left 'small)
    (text 220 150 "multiply" 'left 'body 'bold)
    (text 50 180 "share, how many fit" 'left 'small)
    (text 220 180 "divide" 'left 'body 'bold)))
```

---

## Try whole numbers

Here is a handy trick. A pen costs 1.35 dollars. What do 4 pens cost?

The decimal makes it look hard. So pretend each pen costs 2 dollars
instead.

Then you would know at once: 4 pens at 2 dollars each is 4 times 2.
Equal groups, so multiply.

The decimal does not change that choice. So the cost is 4 times 1.35,
which is 5.40 dollars.

```figure
(still
  (for-range 0 4 (lambda (i)
    (rect (+ 50 (* 60 i)) 50 8 60 'grey)
    (frame (+ 50 (* 60 i)) 50 8 60 'ink 1)
    (poly (list (+ 50 (* 60 i)) 110 (+ 58 (* 60 i)) 110 (+ 54 (* 60 i)) 122) 'ink))))
(text 160 150 (if (>= (said) 1) "$2 each?" "$1.35 each") 'centre 'body)
(if (>= (said) 2) (text 160 180 "4 × 2: multiply" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 215 "4 × 1.35 = 5.40" 'centre 'big 'bold))
```

---

## Join or take away

A jug has 1.5 liters of water. You pour in 0.75 liter more. Pouring in
joins two amounts, so add. Now there are 2.25 liters.

Then you pour out 0.75 liter. Pouring out takes away, so subtract. You
are back to 1.5 liters.

Adding and taking away are opposites. One undoes the other.

```figure
(still (frame 120 40 80 140 'ink 2))
(define lvl (if (= (said) 0) (min 2.25 (+ 1.5 (* 0.25 (seconds)))) (max 1.5 (- 2.25 (* 0.04 (seconds))))))
(rect 122 (- 178 (* 60 (if (>= (said) 2) 1.5 lvl))) 76 (* 60 (if (>= (said) 2) 1.5 lvl)) 'cool)
(text 160 205 (string-append (fmt (if (>= (said) 2) 1.5 lvl) 2) " L") 'centre 'body 'bold)
(if (= (said) 0) (text 250 90 "+ 0.75" 'centre 'body))
(if (= (said) 1) (text 250 90 "- 0.75" 'centre 'body))
(if (>= (said) 2) (text 160 228 "add and subtract undo each other" 'centre 'small))
```

---

## Compare

Some stories compare two amounts. A green rope is 3.4 meters long. A
blue rope is 2.75 meters long.

How much longer is the green rope? "How much longer" asks for the
difference, so subtract.

Three point four minus two point seven five is zero point six five.
The green rope is 0.65 meters longer.

```figure
(still
  (rect 20 60 238 22 'good)
  (frame 20 60 238 22 'ink 1.5)
  (text 20 52 "green: 3.4 m" 'left 'small)
  (rect 20 110 192.5 22 'cool)
  (frame 20 110 192.5 22 'ink 1.5)
  (text 20 102 "blue: 2.75 m" 'left 'small))
(if (>= (said) 1)
  (begin
    (line 212.5 50 212.5 140 'ink 1)
    (path (list 212.5 150 212.5 156 258 156 258 150) 'ink 1.5)
    (text 235 172 "?" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 210 "3.4 - 2.75 = 0.65" 'centre 'big 'bold))
```

---

## Equal groups

Now 4 bags of rice each weigh 2.5 kilograms. How much do they weigh in
all?

"In all" might make you think of adding. But these are equal groups. 4
groups of 2.5 is 4 times 2.5.

That is 10 kilograms. You could add 2.5 four times, but multiplying is
quicker.

```figure
(still (m5p2-tape 30 80 260 40 4 "2.5 kg" ""))
(if (>= (said) 1) (text 160 160 "4 groups of 2.5" 'centre 'body))
(if (>= (said) 2)
  (begin
    (path (list 30 76 30 66 290 66 290 76) 'ink 1)
    (text 160 58 "10 kg" 'centre 'small 'bold)
    (text 160 195 "4 × 2.5 = 10" 'centre 'big 'bold)))
```

---

## Two kinds of dividing

Dividing answers two kinds of questions.

Share 6 liters equally into 3 jugs. How much is in each jug? 6 divided
by 3 is 2 liters.

Or pour 6 liters into cups that hold half a liter each. How many cups
can you fill? That asks how many halves fit in 6. The answer is 12
cups.

Both are dividing. One finds the size of each share. The other finds
how many fit.

```figure
(still (text 160 26 "6 liters" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (m5p2-tape 20 60 280 30 3 "2 L" "")
    (text 160 110 "6 ÷ 3 = 2 L in each" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (m5p2-tape 20 140 280 30 12 "0.5" "")
    (text 160 190 "6 ÷ 0.5 = 12 cups" 'centre 'small)))
(if (>= (said) 3) (text 160 225 "size of each, or how many fit" 'centre 'body 'bold))
```

---

## A common slip

Here is a slip people make. They see two numbers and just add them.

For the 4 pens, adding gives 4 plus 1.35, which is 5.35 dollars. That
counts the price of only one pen, plus 4 dollars.

So always ask what the story does. Then check: does the answer make
sense? Four pens should cost about 4 times as much as one.

```figure
(still (text 160 40 "4 pens at $1.35" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 85 "4 + 1.35 = 5.35?" 'centre 'big)
    (line 90 79 230 79 'ink 2)
    (text 160 110 "one pen's price, plus $4" 'centre 'small)))
(if (>= (said) 2) (text 160 170 "4 × 1.35 = 5.40" 'centre 'big 'bold))
```

---

## An example, slowly

Fuel costs 1.60 dollars a liter. Dan buys 20 liters. Then he buys a
drink for 1.75 dollars. What does he spend?

There are two steps. First, a price for each liter, and 20 liters.
That is equal groups, so multiply: 20 times 1.60 is 32 dollars.

Then the drink joins the fuel. So add: 32 plus 1.75 is 33.75 dollars.

Does it make sense? About 20 liters at about 1.50 dollars is about 30
dollars. Then a little more for the drink. Yes!

```figure
(still (text 160 30 "20 L at $1.60, then a $1.75 drink" 'centre 'small 'bold))
(if (>= (said) 1) (text 160 80 "20 × 1.60 = 32.00" 'centre 'big))
(if (>= (said) 2) (text 160 130 "32.00 + 1.75 = 33.75" 'centre 'big 'bold))
(if (>= (said) 3) (text 160 185 "about 20 × 1.50 = 30, plus a bit" 'centre 'small))
```

---

## In short

Choose the operation by what the story does with its amounts.

Join: add. Take away or compare: subtract. Equal groups: multiply.
Share or find how many fit: divide.

If the decimals make it hard to see, try whole numbers first. Then
check that the answer makes sense.

```figure
(still (text 160 40 "what does the story do?" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 85 "join: +     take away, compare: -" 'centre 'small)
    (text 160 110 "equal groups: ×     share, fit: ÷" 'centre 'small)))
(if (>= (said) 2) (text 160 165 "try whole numbers first" 'centre 'body 'bold))
```
