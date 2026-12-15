# Comparing tenths

```lesson
(objective "Compare two decimals in tenths with a model and a number line, and record with >, = or <.")
(standards "4.NF.C.7")
(minutes 20)
```

You can compare two decimals in tenths.

0.6 is 6 tenths and 0.4 is 4 tenths. Both are tenths of the same
whole, so the parts are the same size. 6 tenths are more than 4
tenths:

$$ 0.6 > 0.4 $$

```figure
(m4p3-tenths 80 30 216 30 6 'warm)
(m4p3-tenths 80 86 216 30 4 'cool)
(text 40 51 "0.6" 'centre 'body 'bold)
(text 40 107 "0.4" 'centre 'body 'bold)
(number-line 30 290 170 0 1 0.1 0.1)
(nl-mark 0.4 'cool)
(nl-mark 0.6 'warm)
```

```check
(choice
  (ask "Which is true?")
  (right "0.3 < 0.8" (true "0.3 < 0.8"))
  (wrong "0.3 > 0.8" (false "0.3 > 0.8")
    "3 tenths are fewer than 8 tenths. The open side of < faces the greater number.")
  (wrong "0.3 = 0.8" (false "0.3 = 0.8")
    "Equal would mean the same number of tenths. 3 and 8 are not the same.")
  (hint "Compare the tenths digits."))
```

---

## On a number line

On a number line, the greater number is farther to the right. 0.9 is
to the right of 0.5, so $0.9 > 0.5$. Move the sliders.

```figure
(define a (slider 'a 0 10 7 "First" 1))
(define b (slider 'b 0 10 3 "Second" 1))
(number-line 30 290 110 0 1 0.1 0.1)
(nl-mark (/ a 10) 'warm "A")
(nl-mark (/ b 10) 'cool "B")
(text 160 180 (string-append (fmt (/ a 10) 1) (cond ((> a b) " > ") ((< a b) " < ") (else " = ")) (fmt (/ b 10) 1)) 'centre 'big 'bold)
```

```check
(choice
  (ask "Which sign goes between 0.2 and 0.5 to make it true?")
  (right "<" (true "0.2 < 0.5"))
  (wrong ">" (false "0.2 > 0.5")
    "0.2 is 2 tenths and 0.5 is 5 tenths. 0.2 is the smaller one, to the left on the line.")
  (wrong "=" (false "0.2 = 0.5")
    "2 tenths and 5 tenths are not the same amount.")
  (hint "Which is farther to the right on the line?"))
```

---

## With wholes

Compare the ones first. $1.2 > 0.9$, because 1 whole is more than 9
tenths. If the ones are the same, compare the tenths: $2.7 > 2.4$.

```check
(choice
  (ask "Which is greater: 1.1 or 0.9?")
  (right "1.1" (true "1.1 > 0.9"))
  (wrong "0.9" (false "0.9 > 1.1")
    "9 is more than 1, but 0.9 has 0 ones and 1.1 has 1 one. Compare the ones first.")
  (wrong "They are equal" (false "1.1 = 0.9")
    "1.1 is more than 1 whole; 0.9 is less than 1 whole.")
  (hint "Look at the ones place first."))
```

---

## Worked example

```example
(example
  (problem "Compare 0.7 and 0.70.")
  (step "0.7 is 7 tenths.")
  (step "0.70 is 7 tenths and 0 hundredths.")
  (answer "0.7 = 0.70."))
```

```example
(example
  (problem "Compare 3.5 and 3.8.")
  (step "The ones are the same: 3.")
  (step (choice (ask "Compare the tenths. So ...")
    (right "3.5 < 3.8" (true "3.5 < 3.8"))
    (wrong "3.5 > 3.8" "5 tenths are fewer than 8 tenths.")))
  (answer "3.5 < 3.8."))
```

---

## Practice

```check
(choice
  (ask "Which is true?")
  (right "0.9 > 0.1" (true "0.9 > 0.1"))
  (wrong "0.9 < 0.1" (false "0.9 < 0.1")
    "9 tenths are more than 1 tenth. The open side of the sign faces the greater number.")
  (wrong "0.9 = 0.1" (false "0.9 = 0.1")
    "9 tenths and 1 tenth are not the same.")
  (hint "Compare the tenths."))
```

```check
(choice
  (ask "Which is greater: 2.3 or 3.2?")
  (right "3.2" (true "3.2 > 2.3"))
  (wrong "2.3" (false "2.3 > 3.2")
    "2.3 has 2 ones and 3.2 has 3 ones. Compare the ones first.")
  (wrong "They are equal" (false "2.3 = 3.2")
    "The same digits in different places make different numbers.")
  (hint "Compare the ones first."))
```

So: to compare tenths of the same whole, compare the ones, then the
tenths; the greater number is farther right on the number line.

# Lecture

## Two strips

Here are two strips. They are the same size, and each is cut into 10
equal parts.

The top one has 6 parts shaded. That is 0.6, or 6 tenths.

The bottom one has 4 parts shaded. That is 0.4, or 4 tenths.

The parts are the same size. So you just count them. 6 tenths is more
than 4 tenths.

```figure
(still
  (m4p3-tenths 80 40 216 30 0 'warm)
  (m4p3-tenths 80 100 216 30 0 'cool))
(if (>= (said) 1)
  (begin
    (m4p3-tenths 80 40 216 30 6 'warm)
    (text 40 61 "0.6" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (m4p3-tenths 80 100 216 30 4 'cool)
    (text 40 121 "0.4" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 190 "0.6 > 0.4" 'centre 'big 'bold))
```

---

## The signs

To write it down, you use a sign. The sign has an open side and a
point.

The open side always faces the greater number. So you write 0.6 is
greater than 0.4 like this.

You can turn it around too. Then you read it as 0.4 is less than 0.6.

If two numbers are the same, you use the equals sign.

```figure
(still (text 160 50 "open side faces the greater" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 100 "0.6 > 0.4" 'centre 'big 'bold)
    (text 160 120 "greater than" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 160 "0.4 < 0.6" 'centre 'big 'bold)
    (text 160 180 "less than" 'centre 'small)))
(if (>= (said) 3) (text 160 220 "0.5 = 0.5" 'centre 'body 'bold))
```

---

## The same whole

There is one rule to keep in mind. You can only compare tenths like
this if they are tenths of the same whole.

Here, 4 tenths of a big pizza is more pizza than 6 tenths of a small
one.

So when we compare decimals, we always mean the same whole. Then the
tenths are all the same size.

```figure
(still
  (frac-circle 90 110 70 10 4 'cool)
  (frac-circle 240 125 40 10 6 'warm)
  (text 90 205 "0.4 of a big one" 'centre 'small)
  (text 240 190 "0.6 of a small one" 'centre 'small))
(if (>= (said) 2) (caption "compare tenths of the same whole"))
```

---

## On a number line

A number line shows it too. Here, it goes from 0 to 1 in tenths.

The farther right a number is, the greater it is.

Watch the warm point move. When it is to the right of 0.3, it is
greater. When it is to the left, it is less.

```figure
(define a (modulo (floor (/ (seconds) 1.2)) 11))
(still
  (number-line 30 290 110 0 1 0.1 1)
  (text 108 127 "0.3" 'centre 'small))
(set! %nl (list 30 290 110 0 1))
(if (>= (said) 1) (arrow 120 160 240 160 'ink 1.5))
(if (>= (said) 1) (text 180 178 "greater this way" 'centre 'small))
(nl-mark 0.3 'cool "B")
(if (>= (said) 2)
  (begin
    (nl-mark (/ a 10) 'warm "A")
    (text 160 220
      (string-append (fmt (/ a 10) 1) (cond ((> a 3) " > ") ((< a 3) " < ") (else " = ")) "0.3")
      'centre 'big 'bold)))
```

---

## With wholes

Some decimals have wholes too. Compare the ones first.

Take 1.2 and 0.9. 1.2 has 1 whole. 0.9 has no wholes. So 1.2 is
greater.

If the ones are the same, then compare the tenths. 2.7 and 2.4 both
have 2 ones. 7 tenths is more than 4 tenths. So 2.7 is greater.

```figure
(still (number-line 30 290 110 0 3 0.1 1))
(set! %nl (list 30 290 110 0 3))
(if (>= (said) 1)
  (begin
    (nl-mark 0.9 'cool "0.9")
    (nl-mark 1.2 'warm "1.2")
    (text 160 170 "1.2 > 0.9" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (nl-mark 2.4 'cool)
    (nl-mark 2.7 'warm)
    (text 234 90 "2.4" 'centre 'small)
    (text 268 90 "2.7" 'centre 'small)
    (text 160 200 "2.7 > 2.4" 'centre 'body 'bold)))
```

---

## A mistake to watch for

Which is greater, 1.1 or 0.9? Some people say 0.9, because 9 is more
than 1.

But look at the places. 1.1 has 1 whole and 1 tenth. 0.9 has no wholes,
just 9 tenths.

9 tenths is not even 1 whole. So 1.1 is greater. Always look at the
ones before the tenths.

```figure
(still (text 160 36 "1.1 or 0.9?" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (m4p3-tenths 80 60 216 24 10 'warm)
    (m4p3-tenths 80 90 216 24 1 'warm)
    (text 40 92 "1.1" 'centre 'body 'bold)
    (m4p3-tenths 80 140 216 24 9 'cool)
    (text 40 157 "0.9" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 210 "1.1 > 0.9" 'centre 'big 'bold))
```

---

## An example, slowly

Compare 0.7 and 0.70.

First, 0.7 means 7 tenths.

Next, 0.70 means 7 tenths and 0 hundredths.

A zero at the end adds nothing. 7 tenths is the same as 70 hundredths.
So the two numbers are equal.

```figure
(still (text 160 30 "0.7 and 0.70" 'centre 'body 'bold))
(if (>= (said) 1) (m4p3-tenths 30 45 120 120 7 'warm))
(if (>= (said) 2) (m4p3-hund 170 45 12 70 'cool))
(if (>= (said) 3) (text 160 200 "0.7 = 0.70" 'centre 'big 'bold))
```

---

## The long jump

You compare decimals in sports. Ana jumps 2.4 meters. Ben jumps 2.7
meters.

Both have 2 whole meters. So look at the tenths. 7 tenths is more
than 4 tenths.

Ben jumped farther. On the line, his mark is farther right.

```figure
(still
  (number-line 30 290 110 2 3 0.1 1)
  (text 134 127 "2.4" 'centre 'small)
  (text 212 127 "2.7" 'centre 'small))
(set! %nl (list 30 290 110 2 3))
(nl-mark 2.4 'cool "Ana")
(nl-mark 2.7 'warm "Ben")
(if (>= (said) 1) (text 160 170 "same ones: 2" 'centre 'small))
(if (>= (said) 2) (text 160 205 "2.7 > 2.4" 'centre 'big 'bold))
```

---

## In short

To compare decimals of the same whole, look at the ones first.

If the ones are the same, compare the tenths.

The greater number is farther right on a number line. And the open
side of the sign faces it.

```figure
(still (text 160 50 "1. ones first" 'centre 'body))
(if (>= (said) 1) (text 160 90 "2. then tenths" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 140 "greater: farther right" 'centre 'body)
    (text 160 180 "0.6 > 0.4" 'centre 'big 'bold)))
```
