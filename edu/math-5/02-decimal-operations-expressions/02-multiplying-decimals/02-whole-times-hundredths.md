# A whole number times hundredths

```lesson
(objective "Multiply a whole number by a decimal to hundredths with place value and an area model, such as 4 x 2.35 = 9.4.")
(standards "5.NBT.B.7")
(minutes 25)
```

You can multiply a whole number by hundredths by multiplying each place.

$3 * 0.05$ is 3 groups of 5 hundredths: 15 hundredths. 15 hundredths
are 1 tenth and 5 hundredths: 0.15.

$$ 3 * 0.05 = 0.15 $$

```figure
(m5p2-span 20 30 12 0 5 'warm)
(m5p2-span 20 30 12 5 10 'cool)
(m5p2-span 20 30 12 10 15 'warm)
(m5p2-cells 20 30 12)
(text 160 70 "3 groups of 0.05" 'left 'body)
(text 160 110 "= 15 hundredths" 'left 'body)
(text 160 150 "= 0.15" 'left 'big 'bold)
```

```check
(text
  (ask "What is 4 × 0.06?")
  (accept "0.24") (accept ".24")
  (true "4 * 0.06 = 0.24")
  (wrong-if "2.4" "4 × 6 hundredths = 24 hundredths. That is 0.24, not 24 tenths.")
  (wrong-if "24" "24 counts hundredths. 24 hundredths are less than 1: 0.24.")
  (hint "4 groups of 6 hundredths = 24 hundredths."))
```

---

## An area model

To find $4 * 2.35$, break 2.35 into 2 + 0.3 + 0.05. Multiply each part
by 4. These are partial products.

- 4 × 2 = 8
- 4 × 0.3 = 12 tenths = 1.2
- 4 × 0.05 = 20 hundredths = 0.2

Add them: 8 + 1.2 + 0.2 = 9.4.

```figure
(m5p2-area 50 50 240 70 '(2 0.3 0.05) '(4) #t)
(text 160 170 "8 + 1.2 + 0.2 = 9.4" 'centre 'body 'bold)
```

```check
(text
  (ask "Use partial products. What is 3 × 1.25?")
  (accept "3.75") (accept "3.750")
  (true "3 * 1.25 = 3 + 0.6 + 0.15")
  (true "3 * 1.25 = 3.75")
  (wrong-if "3.615" "3 × 0.2 = 0.6 and 3 × 0.05 = 0.15. Add them as decimals: 3 + 0.6 + 0.15 = 3.75.")
  (wrong-if "3.25" "Multiply every part by 3, not only the 1: 3 × 0.25 = 0.75 too.")
  (hint "3 × 1 = 3, 3 × 0.2 = 0.6, 3 × 0.05 = 0.15."))
```

---

## Line up the partial products

You can write the partial products in a column, decimal points lined
up, and add. For 6 × 4.27:

- 6 × 4 = 24
- 6 × 0.2 = 1.2
- 6 × 0.07 = 0.42

24 + 1.2 + 0.42 = 25.62.

```figure
(m5p2-column 200 40 '("24.00" "1.20" "0.42") "+" "25.62" '())
(caption "6 × 4.27 = 25.62")
```

```check
(text
  (ask "What is 5 × 3.18?")
  (accept "15.9") (accept "15.90")
  (true "5 * 3.18 = 15.9")
  (wrong-if "15.540" "5 × 0.1 = 0.5 and 5 × 0.08 = 0.40. Add with the decimal points lined up: 15 + 0.5 + 0.4 = 15.9.")
  (wrong-if "15.54" "5 × 8 hundredths = 40 hundredths = 0.4, not 0.04. So 15 + 0.5 + 0.4 = 15.9.")
  (hint "5 × 3 = 15, 5 × 0.1 = 0.5, 5 × 0.08 = 0.4."))
```

---

## Worked example

```example
(example
  (problem "Find 4 × 2.35 by place.")
  (step "4 × 5 hundredths = 20 hundredths = 2 tenths.")
  (step "4 × 3 tenths = 12 tenths. With the 2 tenths: 14 tenths = 1 whole 4 tenths.")
  (step "4 × 2 = 8 wholes. With the 1 whole: 9.")
  (answer "4 × 2.35 = 9.40 = 9.4"))
```

```example
(example
  (problem "Find 7 × 0.45.")
  (step "7 × 0.4 = 28 tenths = 2.8.")
  (step "7 × 0.05 = 35 hundredths = 0.35.")
  (step (text (ask "2.8 + 0.35 = ?")
    (accept "3.15") (accept "3.150")
    (true "7 * 0.45 = 3.15")
    (wrong-if "2.835" "Line up the decimal points: 2.80 + 0.35 = 3.15.")))
  (answer "7 × 0.45 = 3.15"))
```

---

## Practice

```check
(text
  (ask "What is 2 × 0.48?")
  (accept "0.96") (accept ".96")
  (true "2 * 0.48 = 0.96")
  (wrong-if "0.816" "2 × 8 hundredths = 16 hundredths: 1 tenth and 6 hundredths. Regroup: 0.96.")
  (hint "2 × 48 hundredths = 96 hundredths."))
```

```check
(text
  (ask "What is 8 × 1.05?")
  (accept "8.4") (accept "8.40")
  (true "8 * 1.05 = 8.4")
  (wrong-if "8.04" "8 × 5 hundredths = 40 hundredths, which is 4 tenths. So 8 + 0.4 = 8.4.")
  (wrong-if "8.05" "That multiplies only the 1. Multiply both parts: 8 × 1 = 8 and 8 × 0.05 = 0.4.")
  (hint "8 × 1 = 8. 8 × 0.05 = 0.40."))
```

---

```check
(text
  (ask "A notebook costs 2.15 dollars. What do 6 notebooks cost, in dollars?")
  (accept "12.90") (accept "12.9") (accept "$12.90") (accept "$12.9")
  (true "6 * 2.15 = 12.9")
  (wrong-if "12.630" "6 × 0.1 = 0.6 and 6 × 0.05 = 0.30. Add them as decimals: 12 + 0.6 + 0.3 = 12.9.")
  (wrong-if "8.15" "That adds 6 once. 6 notebooks cost 6 × 2.15.")
  (hint "6 × 2 = 12, 6 × 0.1 = 0.6, 6 × 0.05 = 0.3."))
```

```check
(choice
  (ask "Which partial products give 3 × 4.62?")
  (right "12 + 1.8 + 0.06" (true "3 * 4.62 = 12 + 1.8 + 0.06"))
  (wrong "12 + 18 + 6" (false "3 * 4.62 = 12 + 18 + 6")
    "3 × 0.6 is 18 tenths, which is 1.8, not 18. Keep each place's value.")
  (wrong "12 + 0.18 + 0.6" (false "3 * 4.62 = 12 + 0.18 + 0.6")
    "3 × 0.6 = 1.8 (18 tenths) and 3 × 0.02 = 0.06 (6 hundredths). The places are swapped here.")
  (hint "3 × 4, 3 × 0.6 and 3 × 0.02."))
```

So: multiply a whole number by each place of a decimal, keep each partial product's place, and add.

# Lecture

## Four notebooks

A notebook costs 2.35 dollars. What do 4 notebooks cost?

That is 4 times 2.35.

In the last lesson, you multiplied whole numbers by tenths. Now the
decimal goes to hundredths. The same ideas still work.

```figure
(still (text 160 60 "1 notebook: 2.35 dollars" 'centre 'body))
(if (>= (said) 1) (text 160 110 "4 × 2.35 = ?" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 170 "tenths before, hundredths now" 'centre 'small))
```

---

## Groups of hundredths

Start small, with 3 times 0.05. That means 3 groups of 5 hundredths.

Shade them on a hundredths square: 5, then 5 more, then 5 more.

That makes 15 hundredths, because 3 times 5 is 15.

And 10 hundredths fill one column, which is a tenth. So 15 hundredths
is 1 tenth and 5 hundredths: 0.15.

```figure
(define g (if (= (said) 1) (min 3 (+ 1 (floor (/ (seconds) 1.5)))) (if (>= (said) 2) 3 0)))
(if (>= g 1) (m5p2-span 20 30 12 0 5 'warm))
(if (>= g 2) (m5p2-span 20 30 12 5 10 'cool))
(if (>= g 3) (m5p2-span 20 30 12 10 15 'warm))
(m5p2-cells 20 30 12)
(text 165 60 "3 groups of 0.05" 'left 'small)
(if (>= (said) 2) (text 165 90 "= 15 hundredths" 'left 'small))
(if (>= (said) 3)
  (begin
    (frame 20 30 12 120 'ink 3)
    (text 165 120 "= 1 tenth" 'left 'small)
    (text 165 140 "+ 5 hundredths" 'left 'small)
    (text 165 180 "= 0.15" 'left 'big 'bold)))
```

---

## Split by place

Now back to 4 times 2.35. Split 2.35 by place: 2 ones, 3 tenths and 5
hundredths.

That is 2 plus 0.3 plus 0.05. Multiply each part by 4.

First, 4 times 2 is 8. Next, 4 times 0.3 is 12 tenths, or 1.2.

Last, 4 times 0.05 is 20 hundredths. That is 2 tenths, or 0.2.

```figure
(still (text 160 40 "2.35 = 2 + 0.3 + 0.05" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 70 "multiply each part by 4" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 110 "4 × 2 = 8" 'centre 'small)
    (text 160 135 "4 × 0.3 = 12 tenths = 1.2" 'centre 'small)))
(if (>= (said) 3) (text 160 160 "4 × 0.05 = 20 hundredths = 0.2" 'centre 'small))
```

---

## An area model

An area model shows the same thing. Here is a rectangle, 4 by 2.35.

Cut the long side into 2, 0.3 and 0.05. Now there are three smaller
rectangles.

Their areas are the partial products: 8, 1.2 and 0.2.

Add them, and you get 9.4. This works because of the distributive
property.

```figure
(if (= (said) 0)
  (begin
    (frame 50 50 240 70 'ink 1.5)
    (text 170 44 "2.35" 'centre 'body 'bold)
    (text 44 90 "4" 'right 'body 'bold))
  (m5p2-area 50 50 240 70 '(2 0.3 0.05) '(4) (>= (said) 2)))
(if (>= (said) 3) (text 160 165 "8 + 1.2 + 0.2 = 9.4" 'centre 'body 'bold))
```

---

## Line up and add

To add the partial products, line up their decimal points.

Write 8 as 8.00, 1.2 as 1.20, and 0.2 as 0.20. Then add from the
right.

The sum is 9.40, which is the same as 9.4. So 4 notebooks cost 9.40
dollars.

```figure
(m5p2-column 200 60 (if (>= (said) 1) '("8.00" "1.20" "0.20") '("8   " "1.2 " "0.2 ")) "+" (if (>= (said) 2) "9.40" "") '())
(if (>= (said) 2) (text 160 190 "4 notebooks: 9.40 dollars" 'centre 'body 'bold))
```

---

## Place by place

You can also work place by place, from the right. It is just like the
standard algorithm.

Hundredths: 4 times 5 hundredths is 20 hundredths. That is 2 tenths and
0 hundredths.

Tenths: 4 times 3 tenths is 12 tenths. Add the 2 tenths to get 14
tenths. That is 1 whole and 4 tenths.

Ones: 4 times 2 is 8. Add the 1 whole to get 9. So the product
is 9.40, or 9.4.

```figure
(define s (min 3 (said)))
(m5p2-column 200 70 '("2.35" "4") "×"
  (list-ref '("" "0" ".40" "9.40") s)
  (list-ref '(() ("2" "") ("1" "" "2" "") ("1" "" "2" "")) s))
(if (>= s 1)
  (text 160 175 (list-ref '("" "4 × 5 = 20 hundredths" "4 × 3 + 2 = 14 tenths" "4 × 2 + 1 = 9") s) 'centre 'body 'bold))
(if (>= s 3) (text 160 205 "4 × 2.35 = 9.4" 'centre 'big 'bold))
```

---

## A common slip

Here is a common slip. Try 5 times 3.18.

First, 5 times 3 is 15. And 5 times 0.1 is 0.5. So far, so good.

Next comes 5 times 0.08. Some people write 0.04. But 5 times 8
hundredths is 40 hundredths.

And 40 hundredths is 0.4. So the product is 15 plus 0.5 plus 0.4, which
is 15.9.

```figure
(still (text 160 40 "5 × 3.18" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 75 "5 × 3 = 15" 'centre 'body)
    (text 160 98 "5 × 0.1 = 0.5" 'centre 'body)))
(if (= (said) 2) (text 160 125 "5 × 0.08 = 0.04 ?" 'centre 'body))
(if (>= (said) 2) (text 160 148 "5 × 8 hundredths = 40 hundredths" 'centre 'small))
(if (>= (said) 3)
  (begin
    (text 160 125 "5 × 0.08 = 0.4" 'centre 'body 'bold)
    (text 160 195 "15 + 0.5 + 0.4 = 15.9" 'centre 'big 'bold)))
```

---

## An example, slowly

Let us find 6 times 4.27, one part at a time.

First, 6 times 4 is 24.

Then 6 times 0.2 is 12 tenths, or 1.2.

And 6 times 0.07 is 42 hundredths, or 0.42.

Line up the decimal points and add. That gives 24 plus 1.2 plus 0.42,
which is 25.62.

```figure
(define s (min 4 (said)))
(m5p2-column 200 50
  (list (if (>= s 1) "24.00" "") (if (>= s 2) "1.20" "") (if (>= s 3) "0.42" ""))
  "+" (if (>= s 4) "25.62" "") '())
(if (>= s 1) (text 222 50 "6 × 4" 'left 'small))
(if (>= s 2) (text 222 76 "6 × 0.2" 'left 'small))
(if (>= s 3) (text 222 102 "6 × 0.07" 'left 'small))
(if (>= s 4) (text 160 185 "6 × 4.27 = 25.62" 'centre 'big 'bold))
```

---

## Does it make sense?

Does 9.4 make sense for 4 times 2.35? The 2.35 is between 2 and 3.

So the product is between 4 times 2 and 4 times 3. That is between 8
and 12. And 9.4 fits.

To multiply a whole number by hundredths, multiply each place. Keep
each place's value, then add. Next, you will try it yourself.

```figure
(still (text 160 40 "4 × 2.35 = 9.4" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (m5p2-line 50 270 130 8 12 4 1)
    (nl-mark 9.4 'warm)
    (text (nl-x 9.4) 112 "9.4" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 200 "multiply each place, then add" 'centre 'body))
```
