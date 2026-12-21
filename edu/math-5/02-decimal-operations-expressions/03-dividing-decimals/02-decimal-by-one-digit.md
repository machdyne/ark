# Dividing by a one-digit number

```lesson
(objective "Divide a decimal to hundredths by a one-digit whole number place by place, such as 7.35 ÷ 5 = 1.47.")
(standards "5.NBT.B.7")
(minutes 25)
```

You can divide a decimal by a one-digit number place by place, as with
whole numbers.

Start at the greatest place. Share what you can, and regroup what is
left into the next place. For $7.35 ÷ 5$:

- Ones: 7 ÷ 5 = 1, with 2 ones left.
- 2 ones = 20 tenths. With 3 tenths: 23 tenths. 23 ÷ 5 = 4, with 3
  tenths left.
- 3 tenths = 30 hundredths. With 5 hundredths: 35 hundredths.
  35 ÷ 5 = 7.

The quotient is 1 one, 4 tenths and 7 hundredths.

$$ 7.35 ÷ 5 = 1.47 $$

```figure
(define k (slider 'k 1 3 3 "Places done" 1))
(define rows '(("ones" "7 ÷ 5 = 1, 2 left" "1") ("tenths" "23 ÷ 5 = 4, 3 left" "1.4") ("hundredths" "35 ÷ 5 = 7" "1.47")))
(text 20 30 "7.35 ÷ 5" 'left 'big 'bold)
(for-range 0 k (lambda (i)
  (let ((r (list-ref rows i)))
    (text 20 (+ 75 (* 40 i)) (car r) 'left 'small)
    (text 105 (+ 75 (* 40 i)) (cadr r) 'left 'small))))
(text 20 215 (string-append "Quotient so far: " (caddr (list-ref rows (- k 1)))) 'left 'body 'bold)
```

```check
(text
  (ask "What is 8.4 ÷ 4?")
  (accept "2.1") (accept "2.10")
  (true "8.4 ÷ 4 = 2.1")
  (wrong-if "21" "The 2 is 2 ones and the 1 is 1 tenth. Write the decimal point between them: 2.1.")
  (wrong-if "2.4" "Divide the tenths too: 4 tenths ÷ 4 = 1 tenth.")
  (hint "Ones: 8 ÷ 4. Tenths: 4 ÷ 4."))
```

---

## The decimal point in the quotient

Ones in the quotient come from ones, and tenths from tenths. So the
decimal point in the quotient goes right after the ones you found.

When the first place is too small to share, the quotient has 0 ones:
$2.16 ÷ 3$. 2 ones ÷ 3 is 0, so regroup: 21 tenths ÷ 3 = 7, and 6
hundredths ÷ 3 = 2.

$$ 2.16 ÷ 3 = 0.72 $$

```check
(text
  (ask "What is 3.36 ÷ 4?")
  (accept "0.84") (accept ".84")
  (true "3.36 ÷ 4 = 0.84")
  (wrong-if "8.4" "3 ones ÷ 4 is 0 ones. The 8 is 8 tenths: 0.84.")
  (wrong-if "84" "84 counts hundredths. 0 ones, 8 tenths, 4 hundredths: 0.84.")
  (hint "3 ones ÷ 4 = 0 ones. Regroup: 33 tenths.")
  (hint "33 ÷ 4 = 8, 1 left. 16 hundredths ÷ 4 = 4."))
```

---

## A 0 in the quotient

$6.24 ÷ 6$: 6 ÷ 6 = 1. 2 tenths ÷ 6 = 0 tenths, 2 left. Write the 0!
Then 24 hundredths ÷ 6 = 4.

$$ 6.24 ÷ 6 = 1.04 $$

```check
(text
  (ask "What is 8.32 ÷ 8?")
  (accept "1.04") (accept "1.040")
  (true "8.32 ÷ 8 = 1.04")
  (wrong-if "1.4" "3 tenths ÷ 8 = 0 tenths. Write the 0 in the tenths place: 1.04.")
  (hint "3 tenths ÷ 8 = 0, with 3 tenths left."))
```

---

## Worked example

```example
(example
  (problem "Find 9.45 ÷ 7.")
  (step "Ones: 9 ÷ 7 = 1, 2 left.")
  (step "Tenths: 24 ÷ 7 = 3, 3 left.")
  (step "Hundredths: 35 ÷ 7 = 5.")
  (answer "9.45 ÷ 7 = 1.35"))
```

```example
(example
  (problem "Find 5.46 ÷ 2.")
  (step "Ones: 5 ÷ 2 = 2, 1 left.")
  (step "Tenths: 14 ÷ 2 = 7. Hundredths: 6 ÷ 2 = 3.")
  (step (text (ask "So 5.46 ÷ 2 = ?")
    (accept "2.73") (accept "2.730")
    (true "5.46 ÷ 2 = 2.73")
    (wrong-if "2.23" "The 1 one left over becomes 10 tenths: 14 tenths ÷ 2 = 7.")))
  (answer "5.46 ÷ 2 = 2.73"))
```

---

## Practice

```check
(text
  (ask "What is 4.65 ÷ 3?")
  (accept "1.55") (accept "1.550")
  (true "4.65 ÷ 3 = 1.55")
  (wrong-if "1.21" "That drops what is left over. 1 one is left after 4 ÷ 3. Regroup it: 16 tenths ÷ 3 = 5, 1 left.")
  (hint "Ones: 4 ÷ 3 = 1, 1 left. Tenths: 16 ÷ 3."))
```

```check
(text
  (ask "What is 2.88 ÷ 9?")
  (accept "0.32") (accept ".32")
  (true "2.88 ÷ 9 = 0.32")
  (wrong-if "3.2" "2 ones ÷ 9 = 0 ones. The 3 is 3 tenths: 0.32.")
  (hint "Regroup: 28 tenths ÷ 9 = 3, 1 left."))
```

---

```check
(text
  (ask "A 7.20 dollar pizza is shared equally by 6 friends. How much does each pay, in dollars?")
  (accept "1.20") (accept "1.2") (accept "$1.20") (accept "$1.2")
  (true "7.20 ÷ 6 = 1.20")
  (wrong-if "1.02" "7 ÷ 6 = 1, 1 left. 12 tenths ÷ 6 = 2 tenths. So 1.20.")
  (hint "Ones: 7 ÷ 6 = 1, 1 left. Tenths: 12 ÷ 6."))
```

```check
(choice
  (ask "Jen says 4.08 ÷ 4 = 1.2. What went wrong?")
  (right "She left out the 0 tenths: 4.08 ÷ 4 = 1.02" (true "4.08 ÷ 4 = 1.02"))
  (wrong "Nothing: 1.2 is right" (false "4.08 ÷ 4 = 1.2")
    "Check: 1.2 × 4 = 4.8, not 4.08. The tenths place of the quotient needs a 0.")
  (wrong "She should get 12"
    "4 ÷ 4 = 1 one, so the quotient is about 1, not 12.")
  (hint "0 tenths ÷ 4 = ? tenths"))
```

So: divide place by place from the left, regroup what is left into the next place, and put the decimal point after the ones.

# Lecture

## Lemonade money

Five friends sell lemonade. They earn 7.35 dollars, and they share it
equally.

How much does each friend get? That is 7.35 divided by 5.

Sharing squares works, but it is slow. Today you will divide on paper,
place by place, as with whole numbers.

```figure
(still (text 160 50 "7.35 dollars" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (for-range 0 5 (lambda (i) (circle (+ 80 (* 40 i)) 100 12 'grey)))
    (text 160 150 "7.35 ÷ 5 = ?" 'centre 'big 'bold)))
(if (>= (said) 2) (text 160 195 "place by place" 'centre 'body))
```

---

## Start at the greatest place

Write 7.35, and divide by 5. Start with the greatest place, the ones.

Share 7 ones among 5, and each gets 1 one. That uses 5 ones, so 2 ones
are left.

Why start at the left? Leftovers can be broken into smaller parts. You
pass them on to the right.

```figure
(still
  (m5p2-digits "7.35" 200 110 'big)
  (text 232 110 "÷ 5" 'left 'big 'bold)
  (line 130 84 210 84 'ink 1.5)
  (text 120 70 "each:" 'right 'small))
(if (>= (said) 1)
  (begin
    (m5p2-digits "1" 140 70 'big)
    (text 160 165 "7 ÷ 5 = 1, 2 left" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (arrow 140 128 176 128 'ink 1.5)
    (text 160 200 "pass leftovers to the right" 'centre 'small)))
```

---

## Regroup into tenths

The 2 ones left over cannot be shared as ones. So break them into
tenths.

Then 2 ones are 20 tenths. Add the 3 tenths already there. That makes
23 tenths.

Share 23 tenths among 5, and each gets 4 tenths. That uses 20 tenths,
so 3 tenths are left.

```figure
(still
  (m5p2-digits "7.35" 200 110 'big)
  (text 232 110 "÷ 5" 'left 'big 'bold)
  (line 130 84 210 84 'ink 1.5)
  (text 120 70 "each:" 'right 'small))
(define q (if (>= (said) 2) "1.4" "1"))
(m5p2-digits q (+ 140 (* 20 (- (string-length q) 1))) 70 'big)
(text 160 150 "2 ones = 20 tenths" 'centre 'body)
(if (>= (said) 1) (text 160 175 "20 + 3 = 23 tenths" 'centre 'body))
(if (>= (said) 2) (text 160 200 "23 ÷ 5 = 4, 3 left" 'centre 'body 'bold))
```

---

## Then the hundredths

The 3 tenths left become 30 hundredths. With the 5 hundredths, that is
35 hundredths.

Share 35 hundredths among 5, and each gets 7 hundredths. Nothing is
left.

So each friend gets 1 one, 4 tenths and 7 hundredths. That is 1.47
dollars.

```figure
(still
  (m5p2-digits "7.35" 200 110 'big)
  (text 232 110 "÷ 5" 'left 'big 'bold)
  (line 130 84 210 84 'ink 1.5)
  (text 120 70 "each:" 'right 'small))
(define q (if (>= (said) 1) "1.47" "1.4"))
(m5p2-digits q (+ 140 (* 20 (- (string-length q) 1))) 70 'big)
(text 160 150 "30 + 5 = 35 hundredths" 'centre 'body)
(if (>= (said) 1) (text 160 175 "35 ÷ 5 = 7, none left" 'centre 'body))
(if (>= (said) 2) (text 160 205 "1.47 dollars each" 'centre 'big 'bold))
```

---

## Where the decimal point goes

Look at where each digit of the quotient came from.

The 1 came from sharing ones. The 4 came from tenths, and the 7 from
hundredths.

So the decimal point goes right after the ones. It sits just above the
decimal point in 7.35.

Check by multiplying: 1.47 times 5 is 7.35. It works.

```figure
(still
  (m5p2-digits "7.35" 200 110 'big)
  (m5p2-digits "1.47" 200 70 'big)
  (text 232 110 "÷ 5" 'left 'big 'bold)
  (line 130 84 210 84 'ink 1.5))
(if (= (said) 1)
  (begin
    (frame 130 48 20 70 'ink 2)
    (frame 170 48 20 70 'ink 2)
    (frame 190 48 20 70 'ink 2)))
(if (>= (said) 2) (frame 150 48 20 70 'ink 2))
(if (>= (said) 2) (text 160 150 "decimal point over decimal point" 'centre 'small))
(if (>= (said) 3) (text 160 185 "check: 1.47 × 5 = 7.35" 'centre 'body 'bold))
```

---

## When the ones run out

Sometimes the first place is too small to share. Try 2.16 divided by 3.

Share 2 ones among 3, and each gets 0 ones. Write a 0 in the ones of
the quotient. All 2 ones are left.

Break them into 20 tenths. With the 1 tenth, that is 21 tenths. And 21
divided by 3 is 7.

Then 6 hundredths divided by 3 is 2. So 2.16 divided by 3 is 0.72.

```figure
(still
  (m5p2-digits "2.16" 200 110 'big)
  (text 232 110 "÷ 3" 'left 'big 'bold)
  (line 130 84 210 84 'ink 1.5))
(define s (min 3 (said)))
(define q (list-ref '("" "0" "0.7" "0.72") s))
(if (>= s 1) (m5p2-digits q (+ 140 (* 20 (- (string-length q) 1))) 70 'big))
(if (>= s 1) (text 160 165 (list-ref '("" "2 ÷ 3 = 0, 2 left" "21 ÷ 3 = 7" "6 ÷ 3 = 2") s) 'centre 'body))
(if (>= s 3) (text 160 205 "2.16 ÷ 3 = 0.72" 'centre 'big 'bold))
```

---

## A common slip

Here is a common slip. Try 6.24 divided by 6.

Ones: 6 divided by 6 is 1.

Tenths: 2 tenths divided by 6 is 0 tenths, with 2 left. Some people
skip this place. Write the 0!

Then 24 hundredths divided by 6 is 4. So the answer is 1.04, not 1.4.

Check: 1.4 times 6 is 8.4, far from 6.24. But 1.04 times 6 is 6.24.

```figure
(still
  (m5p2-digits "6.24" 200 110 'big)
  (text 232 110 "÷ 6" 'left 'big 'bold)
  (line 130 84 210 84 'ink 1.5))
(define s (min 4 (said)))
(define q (list-ref '("" "1" "1.0" "1.04" "1.04") s))
(if (>= s 1) (m5p2-digits q (+ 140 (* 20 (- (string-length q) 1))) 70 'big))
(if (= s 2) (frame 170 48 20 30 'ink 2))
(if (and (>= s 1) (< s 4))
  (text 160 165 (list-ref '("" "6 ÷ 6 = 1" "2 ÷ 6 = 0, 2 left" "24 ÷ 6 = 4") s) 'centre 'body 'bold))
(if (>= s 4)
  (begin
    (text 160 160 "1.4 × 6 = 8.4: no" 'centre 'body)
    (text 160 185 "1.04 × 6 = 6.24: yes" 'centre 'body 'bold)))
```

---

## An example, slowly

Let us find 9.45 divided by 7.

Ones: 9 divided by 7 is 1, with 2 left.

Tenths: 2 ones are 20 tenths. With 4 more, that makes 24 tenths. And
24 divided by 7 is 3, with 3 left.

Hundredths: 3 tenths are 30 hundredths. With 5 more, that makes 35
hundredths. And 35 divided by 7 is 5.

So 9.45 divided by 7 is 1.35. Check: 1.35 times 7 is 9.45.

```figure
(still
  (m5p2-digits "9.45" 200 110 'big)
  (text 232 110 "÷ 7" 'left 'big 'bold)
  (line 130 84 210 84 'ink 1.5))
(define s (min 4 (said)))
(define q (list-ref '("" "1" "1.3" "1.35" "1.35") s))
(if (>= s 1) (m5p2-digits q (+ 140 (* 20 (- (string-length q) 1))) 70 'big))
(if (>= s 1)
  (text 160 165 (list-ref '("" "9 ÷ 7 = 1, 2 left" "24 ÷ 7 = 3, 3 left" "35 ÷ 7 = 5" "check: 1.35 × 7 = 9.45") s) 'centre 'body 'bold))
```

---

## Does it make sense?

Back to the lemonade money. Does 1.47 dollars each make sense?

The 7.35 dollars is between 5 and 10 dollars. So each share is between
1 and 2 dollars. And 1.47 fits.

Go place by place from the left, and regroup what is left. Put the
decimal point after the ones. Next, you will try it yourself.

```figure
(still (text 160 40 "7.35 ÷ 5 = 1.47" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (m5p2-line 50 270 130 0 3 6 2)
    (nl-mark 1.47 'warm)
    (text (nl-x 1.47) 112 "1.47" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 200 "place by place, from the left" 'centre 'body))
```
