# Subtracting with models

```lesson
(objective "Subtract decimals to hundredths with hundredths squares and a number line, such as 1.2 - 0.35 = 0.85.")
(standards "5.NBT.B.7")
(minutes 20)
```

You can subtract decimals by taking away hundredths on a square, or by
jumping back on a number line.

Start with 0.76 - 0.42. Shade 76 hundredths. Take away 4 tenths and 2
hundredths. 3 tenths and 4 hundredths are left.

$$ 0.76 - 0.42 = 0.34 $$

```figure
(m5p2-hund2 60 10 12 34 42 'warm 'bad)
(rect 200 38 14 14 'warm) (frame 200 38 14 14 'ink 1)
(text 222 50 "left: 0.34" 'left 'small)
(rect 200 78 14 14 'bad) (frame 200 78 14 14 'ink 1)
(text 222 90 "taken: 0.42" 'left 'small)
(caption "0.76 shaded, 0.42 taken away")
```

```check
(text
  (ask "What is 0.89 - 0.35?")
  (accept "0.54") (accept ".54")
  (true "0.89 - 0.35 = 0.54")
  (wrong-if "1.24" "That adds. Take away: 8 - 3 = 5 tenths, 9 - 5 = 4 hundredths.")
  (hint "Tenths: 8 - 3. Hundredths: 9 - 5."))
```

---

## Not enough hundredths

0.52 - 0.17: you cannot take 7 hundredths from 2. Break 1 tenth into
10 hundredths. Now there are 4 tenths and 12 hundredths.

12 - 7 = 5 hundredths, and 4 - 1 = 3 tenths.

$$ 0.52 - 0.17 = 0.35 $$

```check
(text
  (ask "What is 0.61 - 0.28?")
  (accept "0.33") (accept ".33")
  (true "0.61 - 0.28 = 0.33")
  (wrong-if "0.47" "That takes 1 from 8, the smaller from the bigger. You take 8 hundredths from 1, so break a tenth: 11 - 8 = 3.")
  (wrong-if "0.43" "After you break a tenth, only 5 tenths are left: 5 - 2 = 3 tenths.")
  (hint "Break 1 tenth: 5 tenths and 11 hundredths.")
  (hint "11 - 8 = 3 hundredths. 5 - 2 = 3 tenths."))
```

---

## Taking from a whole

1.2 - 0.35: 1.2 is 1 whole and 2 tenths. Take the 0.35 from the whole
square. 65 hundredths are left there, and 20 hundredths in the 2
tenths. 65 + 20 = 85 hundredths.

$$ 1.2 - 0.35 = 0.85 $$

```figure
(m5p2-hund2 20 30 12 65 35 'warm 'bad)
(m5p2-hund 170 30 12 20 'warm)
(label 80 170 "1 whole: 0.35 taken" 'small)
(label 230 170 "0.2" 'small)
(caption "Left: 0.65 + 0.2 = 0.85")
```

```check
(text
  (ask "What is 1.1 - 0.25?")
  (accept "0.85") (accept ".85")
  (true "1.1 - 0.25 = 0.85")
  (wrong-if "1.15" "That takes the smaller digit from the bigger one in each place. But 0.25 is taken from 1.1, so the answer is less than 1.")
  (wrong-if "0.75" "That is 1 - 0.25. The 0.1 is still there too: 0.75 + 0.1 = 0.85.")
  (hint "1 - 0.25 = 0.75. Then add the 0.1."))
```

---

## On a number line

Jump back from 1.2. First jump back 0.2 to land on 1. Then jump back
the rest, 0.15. You land on 0.85.

```figure
(m5p2-line 30 290 110 0.8 1.2 40 10)
(nl-jump 1.2 1 'warm "-0.2")
(nl-jump 1 0.85 'cool "-0.15")
(nl-mark 0.85 'ink)
(text (nl-x 0.85) 145 "0.85" 'centre 'body 'bold)
(caption "1.2 - 0.35: back 0.2, then back 0.15")
```

```check
(text
  (ask "Jump back from 2.3: first 0.3 to 2, then 0.14 more. What is 2.3 - 0.44?")
  (accept "1.86") (accept "1.860")
  (true "2.3 - 0.44 = 1.86")
  (wrong-if "2.14" "The second jump goes back from 2, so you land below 2: 2 - 0.14 = 1.86.")
  (hint "2.3 - 0.3 = 2.")
  (hint "2 - 0.14 = ?"))
```

---

## Worked example

```example
(example
  (problem "Find 0.9 - 0.46 with a square.")
  (step "0.9 is 90 hundredths: 9 full columns.")
  (step "Take away 46 hundredths: 4 columns and 6 squares.")
  (step "Left: 4 columns and 4 squares.")
  (answer "0.9 - 0.46 = 0.44"))
```

```example
(example
  (problem "Find 1.5 - 0.72 on a number line.")
  (step "Jump back 0.5 to 1.")
  (step "0.72 - 0.5 = 0.22 is left to jump.")
  (step (text (ask "1 - 0.22 = ?")
    (accept "0.78") (accept ".78")
    (true "1.5 - 0.72 = 0.78")
    (wrong-if "0.88" "1 - 0.22: 100 hundredths take away 22 is 78 hundredths.")))
  (answer "1.5 - 0.72 = 0.78"))
```

---

## Practice

```check
(text
  (ask "What is 0.74 - 0.5?")
  (accept "0.24") (accept ".24")
  (true "0.74 - 0.5 = 0.24")
  (wrong-if "0.69" "0.5 is 5 tenths, not 5 hundredths. Take 5 from the 7 tenths.")
  (hint "0.5 = 0.50."))
```

```check
(text
  (ask "What is 1 - 0.37?")
  (accept "0.63") (accept ".63")
  (true "1 - 0.37 = 0.63")
  (wrong-if "0.73" "Take 37 from 100 hundredths: 100 - 37 = 63, not 73.")
  (wrong-if "1.37" "That adds. Taking away from 1 leaves less than 1.")
  (hint "1 whole = 100 hundredths."))
```

---

```check
(text
  (ask "What is 0.83 - 0.47?")
  (accept "0.36") (accept ".36")
  (true "0.83 - 0.47 = 0.36")
  (wrong-if "0.44" "That takes 3 from 7. You must take 7 hundredths from 3: break a tenth, 13 - 7 = 6.")
  (hint "Break 1 tenth: 7 tenths and 13 hundredths."))
```

```check
(choice
  (ask "Which is the same as 1.4 - 0.6?")
  (right "0.8" (true "1.4 - 0.6 = 0.8"))
  (wrong "1.34" (false "1.4 - 0.6 = 1.34")
    "0.6 is 6 tenths, not 6 hundredths. 14 tenths take away 6 tenths are 8 tenths.")
  (wrong "1.2" (false "1.4 - 0.6 = 1.2")
    "That takes 4 from 6 in the tenths. You take 6 tenths from 14 tenths: 8 tenths.")
  (hint "1.4 is 14 tenths."))
```

So: to subtract decimals, take away place by place, breaking a tenth or a whole when there are not enough, or jump back on a number line.

# Lecture

## Ribbon left over

Maya has 1.2 meters of ribbon. Maya cuts off 0.35 meters to wrap a gift.
How much ribbon is left?

That is 1.2 minus 0.35.

You have added decimals with squares and on paper. Now you will take
away, with squares and with a number line.

```figure
(still
  (rect 40 70 240 14 'warm)
  (frame 40 70 240 14 'ink 1.5)
  (text 160 60 "1.2 m of ribbon" 'centre 'small)
  (line 210 64 210 90 'ink 2)
  (text 245 105 "0.35 m" 'centre 'small))
(if (>= (said) 1) (text 160 150 "1.2 - 0.35 = ?" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 195 "squares and a number line" 'centre 'small))
```

---

## Take away on a square

Start with a simpler one: 0.76 minus 0.42. Shade 76 hundredths: 7
columns and 6 more squares.

Now take away 0.42. That is 42 hundredths, so cross out 42 of the
shaded squares.

What is left? 34 shaded squares, which is 0.34.

You can also go place by place. Tenths: 7 take away 4 is 3. Hundredths:
6 take away 2 is 4.

```figure
(if (>= (said) 1)
  (m5p2-hund2 30 30 13 34 42 'warm 'bad)
  (m5p2-hund 30 30 13 76 'warm))
(text 230 50 "0.76" 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (rect 185 75 14 14 'bad)
    (frame 185 75 14 14 'ink 1)
    (text 205 87 "taken: 0.42" 'left 'small)))
(if (>= (said) 2)
  (begin
    (rect 185 105 14 14 'warm)
    (frame 185 105 14 14 'ink 1)
    (text 205 117 "left: 0.34" 'left 'small)))
(if (>= (said) 3)
  (begin
    (text 160 185 "tenths: 7 - 4 = 3" 'centre 'small)
    (text 160 207 "hundredths: 6 - 2 = 4" 'centre 'small)))
```

---

## Not enough hundredths

Now try 0.52 minus 0.17. You must take away 7 hundredths, but only 2
are there.

So break 1 tenth into 10 hundredths. One full column becomes 10 small
squares.

Now there are 4 tenths and 12 hundredths. That is still 0.52, the same
amount as before.

Take away: 12 minus 7 is 5 hundredths, and 4 minus 1 is 3 tenths. So
the answer is 0.35.

```figure
(define p (min 3 (said)))
(if (>= p 3)
  (m5p2-hund2 30 30 13 35 17 'warm 'bad)
  (m5p2-hund 30 30 13 52 'warm))
(if (and (>= p 1) (< p 3)) (frame 82 30 13 130 'ink 3))
(text 230 60 "0.52 - 0.17" 'centre 'body 'bold)
(text 230 85 "only 2 hundredths" 'centre 'small)
(if (>= p 1)
  (begin
    (text 230 110 "1 tenth =" 'centre 'small)
    (text 230 126 "10 hundredths" 'centre 'small)))
(if (>= p 2)
  (begin
    (text 230 150 "4 tenths and" 'centre 'small)
    (text 230 166 "12 hundredths" 'centre 'small)))
(if (>= p 3) (text 160 205 "0.52 - 0.17 = 0.35" 'centre 'big 'bold))
```

---

## Taking from a whole

Back to the ribbon: 1.2 minus 0.35. Show 1.2 as one whole square and 2
more tenths.

Take the 0.35 from the whole square. That leaves 65 hundredths there.

The 2 tenths are still there too. That is 20 hundredths.

Together, 65 and 20 make 85 hundredths. So 1.2 minus 0.35 is 0.85.

```figure
(if (>= (said) 1)
  (m5p2-hund2 20 30 12 65 35 'warm 'bad)
  (m5p2-hund 20 30 12 100 'warm))
(m5p2-hund 170 30 12 20 'warm)
(text 80 172 (if (>= (said) 1) "0.65 left" "1") 'centre 'body 'bold)
(text 230 172 (if (>= (said) 2) "0.2 = 20 hundredths" "0.2") 'centre 'small 'bold)
(if (>= (said) 3)
  (begin
    (text 160 192 "65 + 20 = 85 hundredths" 'centre 'small)
    (text 160 212 "1.2 - 0.35 = 0.85" 'centre 'body 'bold)))
```

---

## Jump back

A number line shows the same take-away. Start at 1.2.

First jump back 0.2. That lands on 1, a whole number. Whole numbers are
easy to jump from.

You still have 0.15 to jump, because 0.35 is 0.2 and 0.15.

Jump back 0.15 more. You land on 0.85, the same answer as the squares.

```figure
(m5p2-line 30 290 110 0.8 1.2 40 10)
(nl-mark 1.2 'ink)
(if (>= (said) 1) (nl-jump 1.2 1 'warm "-0.2"))
(if (>= (said) 2) (text 160 190 "0.35 = 0.2 + 0.15" 'centre 'body))
(if (>= (said) 3)
  (begin
    (nl-jump 1 0.85 'cool "-0.15")
    (nl-mark 0.85 'ink)
    (text (nl-x 0.85) 150 "0.85" 'centre 'body 'bold)
    (text 160 212 "1.2 - 0.35 = 0.85" 'centre 'body 'bold)))
```

---

## A common slip

Here is a slip to watch for. Someone finds 0.61 minus 0.28 and
writes 0.47.

In the hundredths, they took 1 from 8. But you must take 8 from 1. The
order matters.

Break a tenth instead. Now there are 5 tenths and 11 hundredths. Then
11 minus 8 is 3, and 5 minus 2 is 3. The answer is 0.33.

Check by adding: 0.33 plus 0.28 is 0.61. It works.

```figure
(text 160 45 "0.61 - 0.28 = 0.47 ?" 'centre 'big)
(if (>= (said) 1) (text 160 75 "hundredths: 1 - 8, not 8 - 1" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 110 "5 tenths and 11 hundredths" 'centre 'body)
    (text 160 135 "11 - 8 = 3,   5 - 2 = 3" 'centre 'body)
    (text 160 170 "0.61 - 0.28 = 0.33" 'centre 'big 'bold)))
(if (>= (said) 3) (text 160 205 "check: 0.33 + 0.28 = 0.61" 'centre 'body))
```

---

## An example, slowly

Let us find 1.5 minus 0.72 on a number line. Start at 1.5.

First jump back 0.5, to land on 1.

How much is left to jump? 0.72 minus 0.5 is 0.22.

Now jump back 0.22 from 1. One whole is 100 hundredths, and 100 minus
22 is 78. You land on 0.78.

```figure
(m5p2-line 30 290 110 0.5 1.5 100 50)
(nl-mark 1.5 'ink)
(if (>= (said) 1) (nl-jump 1.5 1 'warm "-0.5"))
(if (>= (said) 2) (text 160 180 "0.72 - 0.5 = 0.22 left" 'centre 'body))
(if (>= (said) 3)
  (begin
    (nl-jump 1 0.78 'cool "-0.22")
    (nl-mark 0.78 'ink)
    (text (nl-x 0.78) 150 "0.78" 'centre 'body 'bold)
    (text 160 208 "1.5 - 0.72 = 0.78" 'centre 'body 'bold)))
```

---

## Check by adding

So Maya has 0.85 meters of ribbon left.

Check by adding the piece back: 0.85 plus 0.35 is 1.2. That is where
you started.

Adding undoes subtracting. Next, you will subtract some decimals
yourself.

```figure
(still
  (rect 40 70 170 14 'warm)
  (frame 40 70 170 14 'ink 1.5)
  (text 125 60 "0.85 m left" 'centre 'small)
  (rect 220 95 70 14 'grey)
  (frame 220 95 70 14 'ink 1)
  (text 255 125 "0.35 m" 'centre 'small))
(if (>= (said) 1) (text 160 165 "check: 0.85 + 0.35 = 1.2" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 195 "adding undoes subtracting" 'centre 'small))
```

---

## In short

To subtract decimals, take tenths from tenths and hundredths from
hundredths.

If there are not enough, break a tenth into 10 hundredths, or take from
a whole square.

On a number line, jump back to a whole number first. Then jump the
rest.

```figure
(still (m5p2-hund2 30 30 12 34 42 'warm 'bad))
(text 230 60 "tenths from tenths," 'centre 'small)
(text 230 78 "hundredths from" 'centre 'small)
(text 230 94 "hundredths" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 230 125 "not enough? break" 'centre 'small)
    (text 230 141 "a tenth or a whole" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 190 "number line: jump back to a whole," 'centre 'small)
    (text 160 208 "then jump the rest" 'centre 'small)))
```
