# Sharing decimals

```lesson
(objective "Divide a decimal by a whole number by sharing hundredths squares equally, such as 2.4 ÷ 3 = 0.8.")
(standards "5.NBT.B.7")
(minutes 20)
```

You can divide a decimal by a whole number by sharing tenths and
hundredths equally.

$0.6 ÷ 3$ means: share 6 tenths among 3 equal groups. Each group gets 2
tenths.

$$ 0.6 ÷ 3 = 0.2 $$

```figure
(m5p2-hund 10 40 9 20 'warm)
(m5p2-hund 115 40 9 20 'warm)
(m5p2-hund 220 40 9 20 'warm)
(label 55 150 "0.2" 'body 'bold)
(label 160 150 "0.2" 'body 'bold)
(label 265 150 "0.2" 'body 'bold)
(label 160 25 "0.6 shared by 3" 'body)
(caption "6 tenths in 3 equal groups: 2 tenths each")
```

```check
(text
  (ask "Share 0.8 among 4. What is 0.8 ÷ 4?")
  (accept "0.2") (accept ".2") (accept "0.20")
  (true "0.8 ÷ 4 = 0.2")
  (wrong-if "2" "8 tenths in 4 groups are 2 tenths each, not 2 wholes. 2 tenths = 0.2.")
  (wrong-if "3.2" "That multiplies. Share 8 tenths into 4 groups: 2 tenths each.")
  (hint "8 tenths ÷ 4 = ? tenths"))
```

---

## Break wholes into tenths

$2.4 ÷ 3$: you cannot give each of 3 groups a whole from 2 wholes. So
break the 2 wholes into 20 tenths. With the 4 tenths, there are 24
tenths.

24 tenths ÷ 3 = 8 tenths each.

$$ 2.4 ÷ 3 = 0.8 $$

```figure
(m5p2-hund 10 40 9 80 'warm)
(m5p2-hund 115 40 9 80 'warm)
(m5p2-hund 220 40 9 80 'warm)
(label 55 150 "0.8" 'body 'bold)
(label 160 150 "0.8" 'body 'bold)
(label 265 150 "0.8" 'body 'bold)
(label 160 25 "2.4 = 24 tenths, shared by 3" 'body)
(caption "24 tenths in 3 equal groups: 8 tenths each")
```

```check
(text
  (ask "What is 1.5 ÷ 5?")
  (accept "0.3") (accept ".3") (accept "0.30")
  (true "1.5 ÷ 5 = 0.3")
  (wrong-if "3" "1.5 is 15 tenths. 15 tenths ÷ 5 = 3 tenths, not 3 wholes.")
  (wrong-if "1.1" "The 1 whole cannot go to each of 5 groups. Break it into 10 tenths: 15 tenths ÷ 5 = 3 tenths.")
  (hint "1.5 = 15 tenths."))
```

---

## Sharing hundredths

$0.36 ÷ 4$: 36 hundredths in 4 equal groups. 36 ÷ 4 = 9, so each group
gets 9 hundredths.

$$ 0.36 ÷ 4 = 0.09 $$

```check
(text
  (ask "What is 0.24 ÷ 6?")
  (accept "0.04") (accept ".04")
  (true "0.24 ÷ 6 = 0.04")
  (wrong-if "0.4" "24 hundredths ÷ 6 = 4 hundredths. 0.4 is 4 tenths, 10 times too much.")
  (wrong-if "4" "4 counts hundredths: 0.04.")
  (hint "24 hundredths ÷ 6 = ? hundredths"))
```

---

## Worked example

```example
(example
  (problem "Share 3.6 liters of juice among 4 jugs equally.")
  (step "3 wholes cannot go to 4 jugs, so 3.6 = 36 tenths.")
  (step "36 tenths ÷ 4 = 9 tenths.")
  (answer "3.6 ÷ 4 = 0.9 liter in each jug"))
```

```example
(example
  (problem "Find 0.45 ÷ 5.")
  (step "0.45 = 45 hundredths.")
  (step (text (ask "45 hundredths ÷ 5 = ? as a decimal")
    (accept "0.09") (accept ".09")
    (true "0.45 ÷ 5 = 0.09")
    (wrong-if "0.9" "45 ÷ 5 = 9 hundredths, so 0.09.")))
  (answer "0.45 ÷ 5 = 0.09"))
```

---

## Practice

```check
(text
  (ask "What is 4.2 ÷ 6?")
  (accept "0.7") (accept ".7") (accept "0.70")
  (true "4.2 ÷ 6 = 0.7")
  (wrong-if "7" "42 tenths ÷ 6 = 7 tenths: 0.7.")
  (hint "4.2 = 42 tenths."))
```

```check
(text
  (ask "What is 0.56 ÷ 8?")
  (accept "0.07") (accept ".07")
  (true "0.56 ÷ 8 = 0.07")
  (wrong-if "0.7" "56 hundredths ÷ 8 = 7 hundredths: 0.07.")
  (hint "56 hundredths ÷ 8 = ? hundredths"))
```

---

```check
(text
  (ask "3 friends share 2.7 kilograms of rice equally. How many kilograms does each get?")
  (accept "0.9") (accept ".9") (accept "0.90")
  (unit "kilograms")
  (true "2.7 ÷ 3 = 0.9")
  (wrong-if "8.1" "That multiplies. Share: 27 tenths ÷ 3 = 9 tenths.")
  (wrong-if "9" "Each friend gets 9 tenths of a kilogram: 0.9.")
  (hint "2.7 = 27 tenths."))
```

```check
(choice
  (ask "Which is the same as 0.8 ÷ 2?")
  (right "8 tenths ÷ 2 = 4 tenths" (true "0.8 ÷ 2 = 0.4"))
  (wrong "8 ÷ 2 = 4" (false "0.8 ÷ 2 = 4")
    "The 8 is 8 tenths. Sharing 8 tenths gives tenths: 0.4, not 4.")
  (wrong "8 hundredths ÷ 2 = 4 hundredths" (false "0.8 ÷ 2 = 0.04")
    "The 8 in 0.8 is in the tenths place, so it is 8 tenths.")
  (hint "What is the 8 in 0.8 worth?"))
```

So: to divide a decimal by a whole number, think of it as tenths or hundredths and share them equally.

# Lecture

## Fair shares

Dividing by a whole number is sharing fairly. Six cookies shared by 3
friends gives each friend 2 cookies.

But what if the amount is a decimal, like zero point six of a pan of
brownies?

The trick is to share in small parts: tenths and hundredths.

```figure
(still
  (for-range 0 6 (lambda (i) (circle (+ 60 (* 40 i)) 50 12 'grey)))
  (text 160 85 "6 ÷ 3 = 2 each" 'centre 'body))
(if (>= (said) 1)
  (begin
    (frame 80 110 160 70 'ink 1.5)
    (rect 80 110 96 70 'warm)
    (frame 80 110 96 70 'ink 1.5)
    (text 160 205 "0.6 ÷ 3 = ?" 'centre 'big 'bold)))
(if (>= (said) 2) (text 160 230 "share tenths and hundredths" 'centre 'small))
```

---

## Deal out the tenths

Start with zero point six shared by 3. Think of zero point six as 6
tenths.

Deal the tenths out one at a time to 3 groups, like dealing cards.

Each group gets 2 tenths. So each share is zero point two.

So $0.6 ÷ 3 = 0.2$.

```say
(say "So zero point six divided by three equals zero point two.")
```

```figure
(still
  (text 160 18 "0.6 shared by 3" 'centre 'body 'bold)
  (for-range 0 3 (lambda (g) (frame (+ 20 (* 100 g)) 110 80 80 'ink 1.5))))
(define p (modulo (seconds) 8))
(define (f i) (cond ((>= (said) 2) 1) ((= (said) 1) (clamp (- p (* i 0.8)) 0 1)) (else 0)))
(for-range 0 6 (lambda (i)
  (let* ((k (f i)) (g (modulo i 3)) (s (floor (/ i 3)))
         (x (lerp (+ 118 (* 14 i)) (+ 40 (* 100 g) (* 22 s)) k))
         (y (lerp 30 120 k)))
    (rect x y 10 60 'warm)
    (frame x y 10 60 'ink 1))))
(if (>= (said) 2) (for-range 0 3 (lambda (g) (text (+ 60 (* 100 g)) 210 "0.2" 'centre 'body 'bold))))
(if (>= (said) 3) (text 160 232 "0.6 ÷ 3 = 0.2" 'centre 'body 'bold))
```

---

## Tenths stay tenths

Think about 6 apples shared by 3. Each friend gets 2 apples.

Six tenths shared by 3 works the same way. Each gets 2 tenths.

What you share is what you get. Share tenths, and each share is in
tenths too.

```figure
(still (text 160 50 "6 apples ÷ 3 = 2 apples" 'centre 'body))
(if (>= (said) 1) (text 160 100 "6 tenths ÷ 3 = 2 tenths" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 160 "share tenths, get tenths" 'centre 'big 'bold))
```

---

## Break the wholes

Now try two point four divided by 3. That is 2 wholes and 4 tenths.

There are only 2 wholes. So 3 groups cannot each get a whole one.

So break each whole into 10 tenths. That makes 20 tenths. With the 4
more, there are 24 tenths.

Now share. 24 tenths divided by 3 is 8 tenths each. So
$2.4 ÷ 3 = 0.8$.

```say
(say "Now share. Twenty-four tenths divided by three is eight tenths each. So two point four divided by three equals zero point eight.")
```

```figure
(still
  (label 160 25 "2.4" 'body 'bold)
  (m5p2-hund 10 40 9 100 'warm)
  (m5p2-hund 110 40 9 100 'warm)
  (m5p2-hund 210 40 9 40 'warm))
(if (>= (said) 1) (text 160 155 "2 wholes, but 3 groups" 'centre 'body))
(if (>= (said) 2) (text 160 180 "20 tenths + 4 tenths = 24 tenths" 'centre 'small))
(if (>= (said) 3)
  (begin
    (text 160 205 "24 tenths ÷ 3 = 8 tenths" 'centre 'body)
    (text 160 228 "2.4 ÷ 3 = 0.8" 'centre 'body 'bold)))
```

---

## Sharing hundredths

What about hundredths? Try zero point three six divided by 4.

That is 36 hundredths, shared into 4 equal groups.

Since 36 divided by 4 is 9, each group gets 9 hundredths.

Nine hundredths is zero point zero nine. Share hundredths, and you get
hundredths.

```figure
(still
  (m5p2-span 100 20 12 0 9 'warm)
  (m5p2-span 100 20 12 9 18 'cool)
  (m5p2-span 100 20 12 18 27 'warm)
  (m5p2-span 100 20 12 27 36 'cool)
  (m5p2-cells 100 20 12))
(text 160 165 "0.36 = 36 hundredths" 'centre 'body)
(if (>= (said) 1) (text 160 188 "4 equal groups" 'centre 'body))
(if (>= (said) 2) (text 160 211 "9 hundredths in each" 'centre 'body))
(if (>= (said) 3) (text 160 234 "0.36 ÷ 4 = 0.09" 'centre 'body 'bold))
```

---

## A common slip

Here is a slip to watch for. Try zero point two four divided by 6.

Since 24 divided by 6 is 4, some people write zero point four. Others
write just 4.

But you shared 24 hundredths. So the answer is 4 hundredths: zero
point zero four.

Check by multiplying. 6 times zero point zero four is zero point two
four. It checks!

```figure
(still (text 160 40 "0.24 ÷ 6" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 110 85 "0.4?" 'centre 'big)
    (text 210 85 "4?" 'centre 'big)))
(if (>= (said) 2)
  (begin
    (line 85 79 135 79 'ink 2)
    (line 195 79 225 79 'ink 2)
    (text 160 125 "24 hundredths ÷ 6 = 4 hundredths" 'centre 'small)
    (text 160 160 "0.24 ÷ 6 = 0.04" 'centre 'big 'bold)))
(if (>= (said) 3) (text 160 205 "check: 6 × 0.04 = 0.24" 'centre 'body))
```

---

## An example, slowly

Four friends share three point six liters of juice. Each gets the same.
How much is that?

There are 3 wholes but 4 friends, so the wholes cannot go round. Think
of three point six as 36 tenths.

Then 36 tenths divided by 4 is 9 tenths.

Each friend gets zero point nine of a liter. Check: 4 times zero point
nine is three point six.

```figure
(still
  (for-range 0 4 (lambda (i)
    (frame (+ 40 (* 65 i)) 40 45 70 'ink 1.5)
    (rect (+ 42 (* 65 i)) 47 41 61 'grey))))
(text 160 135 "3.6 L shared by 4" 'centre 'body)
(if (>= (said) 1) (text 160 160 "3.6 = 36 tenths" 'centre 'body))
(if (>= (said) 2) (text 160 185 "36 tenths ÷ 4 = 9 tenths" 'centre 'body))
(if (>= (said) 3) (text 160 215 "0.9 L each" 'centre 'big 'bold))
```

---

## In short

To divide a decimal by a whole number, think of it as tenths or
hundredths.

If the wholes cannot be shared, break them into tenths.

Share the parts equally. Tenths give tenths, and hundredths give
hundredths. Check by multiplying.

```figure
(still (text 160 40 "2.4 ÷ 3" 'centre 'big 'bold))
(text 160 85 "= 24 tenths ÷ 3" 'centre 'body)
(if (>= (said) 1) (text 160 115 "wholes broken into tenths" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 160 "= 8 tenths = 0.8" 'centre 'big 'bold)
    (text 160 195 "check: 3 × 0.8 = 2.4" 'centre 'body)))
```
