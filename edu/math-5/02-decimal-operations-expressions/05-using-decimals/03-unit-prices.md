# The price of one, the price of many

```lesson
(objective "Find the price of several items from the price of one, and the price of one from the price of several, such as 4 pens for 3.60 dollars.")
(standards "5.NBT.B.7")
(minutes 20)
```

You can find the price of one item from the price of several, and the
other way round.

4 pens cost 3.60 dollars. Each pen costs the same. To find the price
of 1 pen, share the cost into 4 equal parts:

$$ 3.60 ÷ 4 = 0.90 $$

1 pen costs 0.90 dollar, or 90 cents.

```figure
(m5p2-tape 20 80 280 40 4 "0.90" "3.60 dollars")
(caption "4 pens: 4 equal parts of 3.60")
```

```check
(text
  (ask "5 notebooks cost 7.50 dollars. What does 1 notebook cost, in dollars?")
  (accept "1.50") (accept "1.5") (accept "$1.50") (accept "$1.5")
  (true "7.50 ÷ 5 = 1.5")
  (wrong-if "37.50" "That multiplies. The price of 1 is a share of the total: 7.50 ÷ 5.")
  (wrong-if "1.05" "7 ÷ 5 = 1, 2 left. 25 tenths ÷ 5 = 5 tenths. So 1.50.")
  (hint "Share 7.50 into 5 equal parts."))
```

---

## From one to many

When you know the price of 1, multiply to find the price of several.
1 pen costs 0.90 dollar, so 7 pens cost:

$$ 7 * 0.90 = 6.30 $$

```check
(text
  (ask "1 apple costs 0.45 dollar. What do 6 apples cost, in dollars?")
  (accept "2.70") (accept "2.7") (accept "$2.70") (accept "$2.7")
  (true "6 * 0.45 = 2.70")
  (wrong-if "0.075" "That divides. 6 apples cost 6 times as much as 1: multiply.")
  (wrong-if "24.30" "6 × 0.4 = 2.4, not 24. 6 × 0.45 = 270 hundredths = 2.70.")
  (hint "6 × 45 cents = 270 cents."))
```

---

## Both steps

From several to one, then to another number. 3 juices cost 4.20
dollars. What do 5 juices cost?

- 1 juice: 4.20 ÷ 3 = 1.40 dollars.
- 5 juices: 5 × 1.40 = 7.00 dollars.

```check
(text
  (ask "4 muffins cost 6.00 dollars. What do 3 muffins cost, in dollars?")
  (accept "4.50") (accept "4.5") (accept "$4.50") (accept "$4.5")
  (true "3 * (6.00 ÷ 4) = 4.5")
  (wrong-if "1.50" "1.50 dollars is 1 muffin. 3 muffins cost 3 × 1.50.")
  (wrong-if "5" "Taking 1 dollar off is not right: 1 muffin costs 1.50. 6.00 - 1.50 = 4.50.")
  (hint "1 muffin: 6.00 ÷ 4 = 1.50."))
```

---

## Worked example

```example
(example
  (problem "6 bus rides cost 13.50 dollars. What does 1 ride cost?")
  (step "Share into 6: 13.50 ÷ 6.")
  (step "13 ÷ 6 = 2, 1 left. 15 tenths ÷ 6 = 2, 3 left. 30 hundredths ÷ 6 = 5.")
  (step "Check: 2.25 × 6 = 13.50.")
  (answer "2.25 dollars a ride"))
```

```example
(example
  (problem "Which is the better buy: 2 bars for 1.80 dollars, or 5 bars for 4.00 dollars?")
  (step "2 bars: 1.80 ÷ 2 = 0.90 dollar a bar.")
  (step (text (ask "5 bars: 4.00 ÷ 5 = ? dollars a bar")
    (accept "0.80") (accept "0.8") (accept ".80") (accept ".8") (accept "$0.80") (accept "$0.8")
    (true "4.00 ÷ 5 = 0.80")
    (wrong-if "8" "40 tenths ÷ 5 = 8 tenths, not 8 dollars: 0.80.")))
  (answer "5 for 4.00 dollars: 0.80 a bar is less than 0.90."))
```

---

## Practice

```check
(text
  (ask "8 stickers cost 2.40 dollars. What does 1 sticker cost, in dollars?")
  (accept "0.30") (accept "0.3") (accept ".30") (accept ".3") (accept "$0.30") (accept "$0.3")
  (true "2.40 ÷ 8 = 0.3")
  (wrong-if "3" "8 stickers at 3 dollars would cost 24 dollars. 24 tenths ÷ 8 = 3 tenths: 0.30.")
  (hint "2.40 = 24 tenths."))
```

```check
(text
  (ask "1 kilogram of rice costs 1.85 dollars. What do 4 kilograms cost, in dollars?")
  (accept "7.40") (accept "7.4") (accept "$7.40") (accept "$7.4")
  (true "4 * 1.85 = 7.40")
  (wrong-if "4.3240" "Add the partial products as numbers: 4 + 3.20 + 0.20 = 7.40.")
  (wrong-if "5.85" "That adds 4. 4 kilograms cost 4 times 1.85.")
  (hint "4 × 1 = 4. 4 × 0.85 = 3.40."))
```

---

```check
(choice
  (ask "Which is the better buy?")
  (right "3 pencils for 1.20 dollars" (true "1.20 ÷ 3 < 2.00 ÷ 4"))
  (wrong "4 pencils for 2.00 dollars" (true "2.00 ÷ 4 = 0.50")
    "A pencil costs 0.50 dollar here and 0.40 dollar in the pack of 3. Compare the price of 1.")
  (wrong "They are the same" (false "1.20 ÷ 3 = 2.00 ÷ 4")
    "1 pencil costs 0.40 in one pack and 0.50 in the other.")
  (hint "Find the price of 1 pencil in each pack."))
```

```check
(text
  (ask "2 tickets cost 9.50 dollars. What do 6 tickets cost, in dollars?")
  (accept "28.50") (accept "28.5") (accept "$28.50") (accept "$28.5")
  (true "6 * (9.50 ÷ 2) = 28.5")
  (wrong-if "4.75" "4.75 dollars is 1 ticket. 6 tickets cost 6 × 4.75.")
  (hint "6 tickets are 3 times 2 tickets.")
  (hint "3 × 9.50 = ?"))
```

So: divide the total to find the price of 1, and multiply the price of 1 to find the price of several.

# Lecture

## A pack of pens

A pack of 4 pens costs 3.60 dollars. Each pen costs the same.

What does one pen cost? And what would 7 pens cost?

The key is the price of one. Once you know it, you can find the price
of any number of pens.

```figure
(still
  (frame 60 40 200 90 'ink 2)
  (for-range 0 4 (lambda (i)
    (rect (+ 95 (* 40 i)) 55 8 55 'grey)
    (frame (+ 95 (* 40 i)) 55 8 55 'ink 1)
    (poly (list (+ 95 (* 40 i)) 110 (+ 103 (* 40 i)) 110 (+ 99 (* 40 i)) 120) 'ink)))
  (text 160 150 "4 pens: 3.60 dollars" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 185 "1 pen? 7 pens?" 'centre 'body))
(if (>= (said) 2) (text 160 210 "find the price of one" 'centre 'small 'bold))
```

---

## Share the cost

To find the price of one pen, share 3.60 dollars into 4 equal parts.
That is 3.60 divided by 4.

Go place by place. 3 ones are too few to give 4 parts 1 one each. So
make them 30 tenths. With the 6 tenths, that makes 36 tenths.

And 36 tenths divided by 4 is 9 tenths. So one pen costs 0.90 dollar,
which is 90 cents.

```figure
(m5p2-tape 20 80 280 40 4 (if (>= (said) 2) "0.90" "?") "3.60 dollars")
(text 160 150 "3.60 ÷ 4" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 175 "3 ones = 30 tenths, + 6 = 36 tenths" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 195 "36 tenths ÷ 4 = 9 tenths" 'centre 'small)
    (text 160 215 "1 pen: 0.90 dollar" 'centre 'body 'bold)))
```

---

## From one to many

Now go the other way. One pen costs 0.90 dollar. What do 7 pens cost?

Seven pens are 7 equal groups of 0.90. So multiply: 7 times 0.90.

And 7 times 9 tenths is 63 tenths. That is 6.3, so 7 pens cost 6.30
dollars.

The same idea checks the pack: 4 times 0.90 is 3.60.

```figure
(m5p2-tape 20 80 280 40 7 "0.90" (if (>= (said) 2) "6.30 dollars" ""))
(text 160 150 "1 pen: 0.90 dollar" 'centre 'body)
(if (>= (said) 1) (text 160 175 "7 × 0.90" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 197 "7 × 9 tenths = 63 tenths = 6.30" 'centre 'small))
(if (>= (said) 3) (text 160 215 "check: 4 × 0.90 = 3.60" 'centre 'small 'bold))
```

---

## Which way?

How do you know whether to divide or multiply? Ask which way you are
going.

From many to one, the price gets smaller. So divide the total by the
number of items.

From one to many, the price gets bigger. So multiply the price of one by
the number of items.

```figure
(still
  (text 160 40 "which way are you going?" 'centre 'small)
  (for-range 0 3 (lambda (i)
    (frame (+ 20 (* 105 i)) 60 70 60 'ink 1.5)
    (text (+ 55 (* 105 i)) 85 (list-ref '("4 pens" "1 pen" "7 pens") i) 'centre 'small)
    (text (+ 55 (* 105 i)) 108 (list-ref '("3.60" "0.90" "6.30") i) 'centre 'body 'bold))))
(if (>= (said) 1)
  (begin
    (arrow 92 90 123 90 'ink 1.5)
    (text 107 145 "÷ 4" 'centre 'body 'bold)
    (text 160 185 "many to one: divide" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (arrow 197 90 228 90 'ink 1.5)
    (text 212 145 "× 7" 'centre 'body 'bold)
    (text 160 207 "one to many: multiply" 'centre 'small)))
```

---

## Both steps

Some problems need both steps. 3 juices cost 4.20 dollars. What do 5
juices cost?

First, many to one. 4.20 divided by 3 is 1.40, so one juice costs 1.40
dollars.

Then one to many. 5 times 1.40 is 7.00, so 5 juices cost 7 dollars.

```figure
(still
  (for-range 0 3 (lambda (i)
    (frame (+ 20 (* 105 i)) 60 70 60 'ink 1.5)
    (text (+ 55 (* 105 i)) 85 (list-ref '("3 juices" "1 juice" "5 juices") i) 'centre 'small)))
  (text 55 108 "4.20" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 108 "1.40" 'centre 'body 'bold)
    (arrow 92 90 123 90 'ink 1.5)
    (text 107 145 "÷ 3" 'centre 'body 'bold)
    (text 160 180 "4.20 ÷ 3 = 1.40" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 265 108 "7.00" 'centre 'body 'bold)
    (arrow 197 90 228 90 'ink 1.5)
    (text 212 145 "× 5" 'centre 'body 'bold)
    (text 160 205 "5 × 1.40 = 7.00" 'centre 'small 'bold)))
```

---

## The better buy

The price of one helps you compare. A shop sells 2 bars for 1.80
dollars, or 5 bars for 4.00 dollars.

Find the price of one bar in each. For 2 bars, 1.80 divided by 2
is 0.90 each. For 5 bars, 4.00 divided by 5 is 0.80 each.

One bar costs less in the pack of 5. So that pack is the better buy, if
you want 5 bars.

```figure
(still
  (frame 40 50 100 60 'ink 1.5)
  (frame 180 50 100 60 'ink 1.5)
  (text 90 75 "2 bars" 'centre 'small)
  (text 90 98 "1.80" 'centre 'body 'bold)
  (text 230 75 "5 bars" 'centre 'small)
  (text 230 98 "4.00" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 90 140 "1.80 ÷ 2 = 0.90" 'centre 'small)
    (text 230 140 "4.00 ÷ 5 = 0.80" 'centre 'small)
    (text 90 162 "0.90 each" 'centre 'small 'bold)
    (text 230 162 "0.80 each" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (frame 175 45 110 130 'ink 3)
    (text 160 205 "less for each bar: the better buy" 'centre 'small 'bold)))
```

---

## A common slip

Here is a slip to watch for. 4 muffins cost 6.00 dollars. What do 3
muffins cost?

Some people think: one muffin fewer, so one dollar less. They say 5
dollars.

But one muffin does not cost 1 dollar. Find it first: 6.00 divided by 4
is 1.50.

Then 3 muffins cost 3 times 1.50, which is 4.50 dollars. That is 1.50
less than 6.00, not 1 dollar less.

```figure
(still
  (text 160 40 "4 muffins: 6.00 dollars" 'centre 'body 'bold)
  (text 160 62 "3 muffins: ?" 'centre 'body))
(if (>= (said) 1) (text 160 100 "1 fewer, so 1 dollar less: 5.00 ?" 'centre 'small))
(if (>= (said) 2)
  (begin
    (line 45 95 275 95 'ink 2)
    (text 160 135 "1 muffin: 6.00 ÷ 4 = 1.50" 'centre 'body)))
(if (>= (said) 3)
  (begin
    (text 160 175 "3 × 1.50 = 4.50" 'centre 'big 'bold)
    (text 160 205 "1.50 less, not 1 dollar less" 'centre 'small)))
```

---

## An example, slowly

6 bus rides cost 13.50 dollars. What does one ride cost?

Many to one, so divide: 13.50 divided by 6.

Ones: 13 divided by 6 is 2, with 1 left.

Tenths: 1 one is 10 tenths, and 5 more make 15 tenths. Then 15 divided
by 6 is 2, with 3 left.

Hundredths: 3 tenths are 30 hundredths. And 30 divided by 6 is 5. So
one ride costs 2.25 dollars.

Check: 2.25 times 6 is 13.50.

```figure
(still
  (text 160 36 "6 rides: 13.50 dollars" 'centre 'small)
  (m5p2-digits "13.50" 200 110 'big)
  (text 232 110 "÷ 6" 'left 'big 'bold)
  (line 110 84 210 84 'ink 1.5))
(define s (min 5 (said)))
(define q (list-ref '("" "" "2" "2.2" "2.25" "2.25") s))
(if (>= s 2) (m5p2-digits q (+ 140 (* 20 (- (string-length q) 1))) 70 'big))
(if (>= s 2)
  (text 160 160 (list-ref '("" "" "13 ÷ 6 = 2, 1 left" "15 ÷ 6 = 2, 3 left" "30 ÷ 6 = 5" "30 ÷ 6 = 5") s) 'centre 'body))
(if (>= s 4) (text 160 190 "1 ride: 2.25 dollars" 'centre 'body 'bold))
(if (>= s 5) (text 160 212 "check: 2.25 × 6 = 13.50" 'centre 'small))
```

---

## A shortcut

Sometimes there is a shortcut. 2 tickets cost 9.50 dollars. What do 6
tickets cost?

6 tickets are 3 groups of 2 tickets. So they cost 3 times 9.50, which
is 28.50 dollars.

The long way gives the same answer. One ticket costs 4.75, and
6 times 4.75 is 28.50.

```figure
(still
  (for-range 0 6 (lambda (i)
    (frame (+ 30 (* 40 i) (* 15 (floor (/ i 2)))) 50 30 45 'ink 1.5))))
(text 160 140 "2 tickets: 9.50 dollars" 'centre 'body)
(if (>= (said) 1)
  (begin
    (for-range 0 3 (lambda (p)
      (let ((x0 (+ 30 (* 95 p))))
        (path (list x0 102 x0 106 (+ x0 70) 106 (+ x0 70) 102) 'ink 1)
        (text (+ x0 35) 122 "9.50" 'centre 'small))))
    (text 160 175 "3 × 9.50 = 28.50" 'centre 'big 'bold)))
(if (>= (said) 2) (text 160 205 "or: 6 × 4.75 = 28.50" 'centre 'small))
```

---

## In short

To find the price of one, divide the total by the number of items.

To find the price of many, multiply the price of one by the number of
items.

Then check that the answer makes sense. Next, you will try it yourself.

```figure
(still
  (for-range 0 3 (lambda (i)
    (frame (+ 20 (* 105 i)) 60 70 60 'ink 1.5)
    (text (+ 55 (* 105 i)) 85 (list-ref '("4 pens" "1 pen" "7 pens") i) 'centre 'small)
    (text (+ 55 (* 105 i)) 108 (list-ref '("3.60" "0.90" "6.30") i) 'centre 'body 'bold))))
(arrow 92 90 123 90 'ink 1.5)
(text 107 145 "÷ 4" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (arrow 197 90 228 90 'ink 1.5)
    (text 212 145 "× 7" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 195 "does it make sense?" 'centre 'body 'bold))
```
