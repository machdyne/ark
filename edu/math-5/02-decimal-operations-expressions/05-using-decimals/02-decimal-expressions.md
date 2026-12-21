# Expressions with decimals

```lesson
(objective "Write and evaluate expressions with parentheses that use decimals, such as 2 x (3.5 + 1.25) = 9.5.")
(standards "5.OA.A.1" "5.OA.A.2" "5.NBT.B.7")
(minutes 25)
```

You can write and evaluate expressions with decimals, just as with
whole numbers.

The order of operations is the same. Work inside the parentheses first,
then multiply and divide, then add and subtract.

$$ 2 * (3.5 + 1.25) = 2 * 4.75 $$

$$ 2 * 4.75 = 9.5 $$

```figure
(m5p2-tape 20 80 280 40 2 "3.5 + 1.25" "2 × (3.5 + 1.25) = 9.5")
(caption "2 copies of 4.75")
```

```check
(text
  (ask "Evaluate 3 × (1.2 + 0.4).")
  (accept "4.8") (accept "4.80")
  (true "3 * (1.2 + 0.4) = 4.8")
  (wrong-if "4" "4 is 3 × 1.2 + 0.4: that leaves out the parentheses. Add first: 1.6, then 3 × 1.6.")
  (wrong-if "0.48" "3 × 1.6 is 3 × 16 tenths = 48 tenths = 4.8, not 48 hundredths.")
  (hint "1.2 + 0.4 = 1.6."))
```

---

## Writing a decimal expression

"Add 2.5 and 1.5, then divide by 4" is $(2.5 + 1.5) ÷ 4$. Its value is
4 ÷ 4 = 1.

```check
(choice
  (ask "Which expression records \"subtract 0.6 from 5, then multiply by 3\"?")
  (right "3 × (5 - 0.6)" (true "3 * (5 - 0.6) = 13.2"))
  (wrong "3 × 5 - 0.6" (true "3 * 5 - 0.6 = 14.4")
    "Without parentheses you multiply first. The words subtract first: (5 - 0.6).")
  (wrong "3 × (0.6 - 5)"
    "\"Subtract 0.6 from 5\" starts with 5: 5 - 0.6.")
  (hint "What is done first? Put it in parentheses."))
```

---

## Money expressions

Jo buys 3 sandwiches at 4.25 dollars and a juice at 1.50 dollars:

$$ (3 * 4.25) + 1.50 = 12.75 + 1.50 = 14.25 $$

She pays with a 20 dollar bill. Her change is
$20 - ((3 * 4.25) + 1.50) = 5.75$ dollars. With brackets it is written
`20 - [(3 x 4.25) + 1.50]`.

```check
(text
  (ask "Evaluate 10 - [(2 x 3.40) + 0.75]. That is the change, in dollars, from 10 dollars after 2 items at 3.40 and 1 at 0.75.")
  (accept "2.45") (accept "$2.45") (accept "2.450")
  (true "10 - ((2 * 3.40) + 0.75) = 2.45")
  (wrong-if "7.55" "7.55 is the cost. The change is 10 - 7.55.")
  (wrong-if "3.95" "That adds the 0.75 back. Inside the brackets, 6.80 + 0.75 = 7.55 is the cost. Then 10 - 7.55.")
  (hint "2 × 3.40 = 6.80. 6.80 + 0.75 = 7.55.")
  (hint "10 - 7.55 = ?"))
```

---

## Worked example

```example
(example
  (problem "Evaluate (4.6 - 1.6) × 0.5.")
  (step "Parentheses first: 4.6 - 1.6 = 3.")
  (step "Then 3 × 0.5 = 1.5.")
  (answer "(4.6 - 1.6) × 0.5 = 1.5"))
```

```example
(example
  (problem "Evaluate [2.4 + (0.3 x 2)] ÷ 3.")
  (step "Parentheses: 0.3 × 2 = 0.6.")
  (step "Brackets: 2.4 + 0.6 = 3.")
  (step (text (ask "Then 3 ÷ 3 = ?")
    (accept "1") (accept "1.0")
    (true "(2.4 + (0.3 * 2)) ÷ 3 = 1")
    (wrong-if "3" "3 is the value in the brackets. Divide it by 3.")))
  (answer "The value is 1."))
```

---

## Practice

```check
(text
  (ask "Evaluate 5 × (0.8 + 0.12).")
  (accept "4.6") (accept "4.60")
  (true "5 * (0.8 + 0.12) = 4.6")
  (wrong-if "4.12" "That is 5 × 0.8 + 0.12. Add first: 0.8 + 0.12 = 0.92, then 5 × 0.92.")
  (wrong-if "1" "0.8 + 0.12 is 0.92, not 0.20. Line up the decimal points: 0.80 + 0.12.")
  (hint "0.80 + 0.12 = 0.92."))
```

```check
(text
  (ask "Evaluate (7.5 + 2.5) ÷ 4.")
  (accept "2.5") (accept "2.50")
  (true "(7.5 + 2.5) ÷ 4 = 2.5")
  (wrong-if "8.125" "That divides only 2.5 by 4. Add first: 10, then 10 ÷ 4.")
  (hint "7.5 + 2.5 = 10. 10 ÷ 4 = 2, 2 left: write a 0."))
```

---

```check
(choice
  (ask "Each of 4 friends pays 2.75 dollars for a ticket and 1.25 dollars for a snack. Which expression gives what they pay in all?")
  (right "4 × (2.75 + 1.25)" (true "4 * (2.75 + 1.25) = 16"))
  (wrong "4 × 2.75 + 1.25" (true "4 * 2.75 + 1.25 = 12.25")
    "This counts the snack only once. Each friend buys a snack too: 4 × (2.75 + 1.25).")
  (wrong "(4 + 2.75) × 1.25"
    "This adds the number of friends to a price. Find 1 friend's cost first: 2.75 + 1.25.")
  (hint "What does 1 friend pay?"))
```

```check
(text
  (ask "Evaluate 4 × (2.75 + 1.25), in dollars.")
  (accept "16") (accept "16.00") (accept "$16") (accept "$16.00") (accept "16.0")
  (true "4 * (2.75 + 1.25) = 16")
  (wrong-if "12.25" "That is 4 × 2.75 + 1.25. Add first: 2.75 + 1.25 = 4.00, then 4 × 4.")
  (hint "2.75 + 1.25 = 4."))
```

So: decimal expressions follow the same order: parentheses (and brackets) first, then × and ÷, then + and -.

# Lecture

## There and back

You hike 3.5 kilometers to a lake. Then you hike 1.25 kilometers more,
to a hill.

Then you walk the same way back. How far do you walk in all?

One way is 3.5 plus 1.25. There and back is 2 times that. So the
expression is $2 * (3.5 + 1.25)$.

```say
(say "One way is 3.5 plus 1.25. There and back is 2 times that. So the expression is 2 times, 3.5 plus 1.25, in parentheses.")
```

```figure
(still
  (line 40 90 280 90 'ink 2)
  (dot 40 90 'ink)
  (dot 217 90 'ink)
  (dot 280 90 'ink)
  (text 40 110 "start" 'centre 'small)
  (text 217 110 "lake" 'centre 'small)
  (text 280 110 "hill" 'centre 'small)
  (text 128 80 "3.5 km" 'centre 'small)
  (text 248 80 "1.25 km" 'centre 'small))
(if (>= (said) 1)
  (begin
    (arrow 280 135 40 135 'ink 1.5)
    (text 160 155 "the same way back" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "2 × (3.5 + 1.25)" 'centre 'big 'bold))
```

---

## The same rules

Decimals follow the same order of operations as whole numbers.
Parentheses come first.

Inside: 3.5 plus 1.25. Line up the decimal points: 3.50 plus 1.25
is 4.75.

Then multiply: 2 times 4.75 is 9.5. You walk 9.5 kilometers in all.

```figure
(still (text 160 40 "2 × (3.5 + 1.25)" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 80 "= 2 × 4.75" 'centre 'big))
(if (>= (said) 2)
  (begin
    (text 160 120 "= 9.5" 'centre 'big 'bold)
    (m5p2-tape 30 170 260 30 2 "4.75" "9.5 km")))
```

---

## Leave them out?

What if you leave out the parentheses? You get 2 times 3.5, plus 1.25.

Now you multiply first. 2 times 3.5 is 7. Then add 1.25 to get 8.25.

That is a different trip. It goes to the lake and back, plus only one
walk to the hill. The parentheses carry the meaning.

```figure
(still (text 160 40 "2 × 3.5 + 1.25" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 80 "= 7 + 1.25 = 8.25" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 135 "2 × (3.5 + 1.25) = 9.5" 'centre 'body)
    (text 160 160 "2 × 3.5 + 1.25 = 8.25" 'centre 'body)
    (text 160 200 "different trips" 'centre 'body 'bold)))
```

---

## From words to an expression

You can also turn words into an expression. Try this: add 2.5 and 1.5,
then divide by 4.

Which step comes first? The adding. So put it in parentheses:
$(2.5 + 1.5) ÷ 4$.

```say
(say "Which step comes first? The adding. So put it in parentheses: 2.5 plus 1.5, in parentheses, divided by 4.")
```

Its value is 4 divided by 4, which is 1.

```figure
(still
  (text 160 40 "add 2.5 and 1.5," 'centre 'body)
  (text 160 62 "then divide by 4" 'centre 'body))
(if (>= (said) 1) (text 160 115 "(2.5 + 1.5) ÷ 4" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 160 "= 4 ÷ 4 = 1" 'centre 'big))
```

---

## The order of the words

Now try this: subtract 0.6 from 5, then multiply by 3.

To subtract 0.6 from 5, you start with 5. So it is 5 minus 0.6,
not 0.6 minus 5.

The subtracting comes first, so it goes in parentheses. You get 3 times,
5 minus 0.6.

That is 3 times 4.4, which is 13.2.

```figure
(still
  (text 160 40 "subtract 0.6 from 5," 'centre 'body)
  (text 160 62 "then multiply by 3" 'centre 'body))
(if (>= (said) 1) (text 160 100 "5 - 0.6, not 0.6 - 5" 'centre 'body))
(if (>= (said) 2) (text 160 145 "3 × (5 - 0.6)" 'centre 'big 'bold))
(if (>= (said) 3) (text 160 185 "= 3 × 4.4 = 13.2" 'centre 'big))
```

---

## Lunch money

Expressions help with money too. Ilka buys 3 sandwiches at 4.25 dollars
each. Ilka also buys a juice at 1.50 dollars.

The sandwiches cost 3 times 4.25. Then add the juice. So the cost is
$(3 * 4.25) + 1.50$.

```say
(say "The sandwiches cost 3 times 4.25. Then add the juice. So the cost is 3 times 4.25, in parentheses, plus 1.50.")
```

You would multiply first anyway. Here the parentheses just make the
groups easy to see.

So the cost is 12.75 plus 1.50, which is 14.25 dollars.

```figure
(still
  (for-range 0 3 (lambda (i)
    (frame (+ 30 (* 60 i)) 40 50 40 'ink 1.5)
    (text (+ 55 (* 60 i)) 66 "4.25" 'centre 'small)))
  (frame 230 30 40 50 'ink 1.5)
  (text 250 62 "1.50" 'centre 'small))
(if (>= (said) 1) (text 160 130 "(3 × 4.25) + 1.50" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 158 "× comes first anyway" 'centre 'small))
(if (>= (said) 3) (text 160 195 "12.75 + 1.50 = 14.25" 'centre 'body 'bold))
```

---

## The change, with brackets

Ilka pays with a 20 dollar bill. What is the change?

Take the whole cost away from 20. The cost already has parentheses. So
put it all inside brackets.

Work from the inside out. The parentheses give 12.75. Then the brackets
give 14.25.

Then 20 minus 14.25 is 5.75. Ilka gets 5.75 dollars back.

```figure
(still (text 160 50 "change from 20 dollars" 'centre 'body))
(if (>= (said) 1) (text 160 85 "20 - [(3 × 4.25) + 1.50]" 'centre 'big 'bold))
(if (>= (said) 2)
  (begin
    (text 160 120 "20 - [12.75 + 1.50]" 'centre 'body)
    (text 160 145 "20 - 14.25" 'centre 'body)))
(if (>= (said) 3) (text 160 190 "= 5.75 dollars" 'centre 'big 'bold))
```

---

## A common slip

Here is a common slip. Evaluate 5 times, 0.8 plus 0.12.

Inside the parentheses, some people line up the last digits. Then they
get 0.20. But the 8 is 8 tenths, not 8 hundredths.

Line up the decimal points instead. Then 0.80 plus 0.12 is 0.92.

Next, 5 times 0.92 is 4.6. With decimals, each step needs the same
care as before.

```figure
(still (text 160 40 "5 × (0.8 + 0.12)" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 82 "0.8 + 0.12 = 0.20 ?" 'centre 'body))
(if (>= (said) 2)
  (begin
    (line 80 77 240 77 'ink 2)
    (text 160 118 "0.80 + 0.12 = 0.92" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 170 "5 × 0.92 = 4.6" 'centre 'big 'bold))
```

---

## An example, slowly

Let us evaluate one with brackets. Inside the brackets is 2.4 plus, 0.3
times 2. Then all of that is divided by 3.

Start with the innermost pair, the parentheses. Then 0.3 times 2
is 0.6.

Next, the brackets. Then 2.4 plus 0.6 is 3.

Last, divide: 3 divided by 3 is 1. The value is 1.

```figure
(still (text 160 40 "[2.4 + (0.3 × 2)] ÷ 3" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 85 "[2.4 + 0.6] ÷ 3" 'centre 'big))
(if (>= (said) 2) (text 160 130 "3 ÷ 3" 'centre 'big))
(if (>= (said) 3) (text 160 180 "1" 'centre 'big 'bold))
```

---

## In short

Back to the hike. One way is a bit less than 5 kilometers. So there and
back is a bit less than 10, and 9.5 makes sense.

Decimal expressions follow the same order. Parentheses and brackets
come first, from the inside out.

Then multiply and divide, then add and subtract. Next, you will write
and evaluate some yourself.

```figure
(still (text 160 40 "2 × (3.5 + 1.25) = 9.5" 'centre 'body 'bold))
(text 160 70 "about 2 × 5 = 10" 'centre 'body)
(if (>= (said) 1) (text 160 120 "( ) and [ ] first, inside out" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (text 160 150 "then × and ÷" 'centre 'body)
    (text 160 175 "then + and -" 'centre 'body)))
```
