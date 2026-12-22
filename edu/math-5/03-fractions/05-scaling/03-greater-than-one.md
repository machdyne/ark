# Scaling by more than 1

```lesson
(objective "Explain why multiplying a number greater than 0 by a fraction greater than 1 gives a product greater than the number.")
(standards "5.NF.B.5b")
(minutes 20)
```

Take a number greater than 0, and multiply it by a fraction greater
than 1. The product is always greater than the number. Here is why.

A fraction greater than 1 is 1 and a bit more: $5/4 = 1 + 1/4$. So

$$ 6 * (5/4) = 6 * 1 + 6 * (1/4) $$

$$ 6 * 1 + 6 * (1/4) = 6 + 6/4 $$

That is 6, and some more. So it is greater than 6.

```figure
(define k (slider 'k 4 8 5 "Fourths" 1))
(m5p3-scale 190 12 0.5 1 6 (/ k 4) "6"
  (string-append "6 x (" (m5p3-s k 4) ") = " (m5p3-s (* 6 k) 4)))
```

```check
(choice
  (ask "Why is" (math "4 * (7/5)") "greater than 4?")
  (right "7/5 = 1 + 2/5, so it is 4 and 4 x (2/5) more" (true "4 * (7/5) = 4 + 4 * (2/5)"))
  (wrong "Because multiplying always makes a number bigger"
    "That is not true: 4 x (1/2) = 2 is smaller than 4. It is bigger here because 7/5 is more than 1.")
  (wrong "Because 7 is greater than 4"
    "The numerator alone does not decide it. What matters is that 7/5 is more than 1.")
  (hint "Write 7/5 as 1 and a part."))
```

---

## Is the fraction greater than 1?

A fraction is greater than 1 when its numerator is greater than its
denominator: $5/4$, $7/3$, $9/8$. A mixed number such as $1 1/2$ is
greater than 1 too.

```check
(choice
  (ask "Which fraction is greater than 1?" ) 
  (right "8/7" (true "8/7 > 1"))
  (wrong "7/8"
    "7/8 has a numerator less than its denominator. It is less than 1.")
  (wrong "7/7"
    "7/7 is exactly 1, not more.")
  (hint "Compare each numerator with its denominator."))
```

---

## How much greater?

The bigger the fraction, the bigger the product. On the slider: 6
times $5/4$ is $7 1/2$, and 6 times $8/4$ is 12.

With a fraction just over 1, like $9/8$, the product is just over the
number.

```check
(choice
  (ask "Without multiplying: which is greater," (math "10 * (9/8)") "or" (math "10 * (3/2)") "?")
  (right "10 x (3/2)" (true "10 * (3/2) > 10 * (9/8)"))
  (wrong "10 x (9/8)"
    "9/8 is just over 1, but 3/2 is 1 1/2. Scaling by 3/2 stretches 10 more.")
  (wrong "They are equal"
    "9/8 and 3/2 are not equal, so the products are not equal.")
  (hint "Which is bigger, 9/8 or 3/2?"))
```

---

## Worked example

```example
(example
  (problem "Explain why 8 x (4/3) > 8.")
  (step "4/3 = 1 + 1/3.")
  (step "8 x (4/3) = 8 x 1 + 8 x (1/3) = 8 + 8/3.")
  (step "8 + 8/3 is 8 and some more.")
  (answer "So 8 x (4/3) > 8."))
```

```example
(example
  (problem "Explain why 3 x 2 1/2 > 3.")
  (step "2 1/2 is greater than 1.")
  (step (choice (ask "3 x 2 1/2 = 3 x 2 + 3 x (1/2). Is that more than 3?")
    (right "Yes: 3 x 2 is already 6" (true "3 * 2 > 3"))
    (wrong "No: 1/2 makes it smaller" "The 1/2 adds 3 x (1/2) more. The product is 7 1/2.")))
  (answer "3 x 2 1/2 = 7 1/2 > 3."))
```

---

## Practice

```check
(choice
  (ask "Without multiplying: compare" (math "12 * (11/10)") "with 12.")
  (right "Greater than 12" (true "12 * (11/10) > 12"))
  (wrong "Less than 12"
    "11/10 is more than 1: 1 + 1/10. So the product is 12 and a bit more.")
  (wrong "Equal to 12"
    "11/10 is not 1. It is 1 1/10.")
  (hint "Is 11/10 more than 1?"))
```

```check
(number
  (ask "Use" (math "5/3 = 1 + 2/3") ". What is" (math "9 * (5/3)") "?")
  (answer 15) (from "9 + 9 * (2/3)")
  (wrong-if 6 "That is 9 x (2/3). Add 9 x 1 too: 9 + 6.")
  (hint "9 x 1 + 9 x (2/3)."))
```

---

```check
(choice
  (ask "A recipe for 4 people is made" (math "1 1/2") "times as big. Is the new amount of flour more or less?")
  (right "More: 1 1/2 is greater than 1" (true "1 1/2 > 1"))
  (wrong "Less: there is a fraction"
    "A fraction greater than 1 stretches. 1 1/2 times as much is more.")
  (wrong "The same"
    "Only scaling by 1 keeps the amount the same.")
  (hint "Is 1 1/2 more than 1?"))
```

```check
(choice
  (ask "Which is true for every number greater than 0?")
  (right "Times 3/2, it gets bigger" (true "3/2 > 1"))
  (wrong "Times 2/3, it gets bigger"
    "2/3 is less than 1, so it shrinks the number.")
  (wrong "Times 3/3, it gets bigger"
    "3/3 is 1. Times 1, the number stays the same.")
  (hint "Which fraction is greater than 1?"))
```

For a number greater than 0, multiplying by a fraction greater than 1
gives a product greater than the number: it is the number and a part
more.

# Lecture

## Always bigger?

Last time, you saw that a factor greater than one stretches a number.
Now you will see why it must.

Take six times five fourths. Or a hundred times nine eighths. Is the
product always bigger than the number?

To see why, you will break the fraction into two pieces.

```figure
(still (text 160 50 "more than 1 stretches" 'centre 'body))
(if (>= (said) 1)
  (begin
    (math 160 105 "6 * (5/4)" 24)
    (math 160 155 "100 * (9/8)" 24)))
(if (>= (said) 2) (text 160 205 "break the fraction apart" 'centre 'body 'bold))
```

---

## Is it more than one?

First, how do you know a fraction is greater than one? Compare its
numerator with its denominator.

Five fourths: five is more than four. Four fourths make one whole, and
there is one fourth more.

Seven sevenths is exactly one. Seven eighths is less than one.

A mixed number like one and a half is greater than one, too.

```figure
(still (text 160 30 "compare the top and the bottom" 'centre 'small))
(if (>= (said) 1)
  (begin
    (math 80 70 "5/4" 22)
    (text 125 76 "5 > 4: more than 1" 'left 'body 'bold)))
(if (>= (said) 2)
  (begin
    (math 80 115 "7/7" 22)
    (text 125 121 "exactly 1" 'left 'body)
    (math 80 160 "7/8" 22)
    (text 125 166 "less than 1" 'left 'body)))
(if (>= (said) 3)
  (begin
    (math 80 205 "1 1/2" 22)
    (text 125 211 "more than 1" 'left 'body 'bold)))
```

---

## One and a bit more

Here is five fourths as fraction bars. Four of the fourths fill one
whole bar.

The fifth fourth spills into a second bar. So five fourths is one, plus
one fourth.

Every fraction greater than one splits like this: one, and a bit more.
Nine eighths is one and one eighth.

```figure
(still
  (frac-bar-at 60 50 200 26 4 4 'cool)
  (text 50 68 "1" 'right 'body))
(if (>= (said) 1)
  (begin
    (frac-bar-at 60 90 200 26 4 1 'warm)
    (math 160 160 "5/4 = 1 + 1/4" 22)))
(if (>= (said) 2) (math 160 208 "9/8 = 1 + 1/8" 20))
```

---

## Split the product

Now multiply six by five fourths. Write five fourths as one plus one
fourth.

Six times that is six times one, plus six times one fourth. That is the
distributive property, which you know.

Six times one is six. Six times one fourth is six fourths.

So six times five fourths is six, plus six fourths.

```figure
(still (math 160 50 "6 * (5/4)" 22))
(math 160 95 "6 * (1 + 1/4)" 20)
(if (>= (said) 1) (math 160 140 "6 * 1 + 6 * (1/4)" 20))
(if (>= (said) 2)
  (begin
    (text 90 178 "6 x 1 = 6" 'centre 'small)
    (text 225 178 "6 x (1/4) = 6/4" 'centre 'small)))
(if (>= (said) 3) (math 160 210 "6 * (5/4) = 6 + 6/4" 20))
```

---

## Six, and some more

Picture it with bars. Here is six.

Six times one is the same six. Then six times one fourth adds a piece.

Six fourths is one and a half. So the product is seven and a half.

That is six, and some more. So it must be greater than six.

```figure
(number-line 30 290 190 0 8 1 1)
(rect 30 156 (- (nl-x 6) 30) 16 'cool)
(frame 30 156 (- (nl-x 6) 30) 16 'ink 1)
(text 30 151 "6" 'left 'small)
(if (>= (said) 1)
  (begin
    (rect 30 110 (- (nl-x 6) 30) 16 'cool)
    (rect (nl-x 6) 110 (- (nl-x 7.5) (nl-x 6)) 16 'warm)
    (frame 30 110 (- (nl-x 7.5) 30) 16 'ink 1)
    (line (nl-x 6) 110 (nl-x 6) 126 'ink 1)
    (text 30 105 "6 x (5/4)" 'left 'small)
    (text (nl-x 6.75) 105 "6/4" 'centre 'small)))
(if (>= (said) 2) (text 160 50 "6 + 1 1/2 = 7 1/2" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 75 "more than 6" 'centre 'body))
```

---

## Any number greater than zero

This works for any number greater than zero. A hundred times nine
eighths is a hundred, plus a hundred eighths.

A hundred eighths is twelve and a half. So the product is one hundred
twelve and a half.

The extra piece is the number times the bit more. When the number is
greater than zero, that piece is greater than zero too.

But zero is different. Zero times five fourths is zero. There is no
extra piece, so nothing grows.

```figure
(still (math 160 55 "100 * (9/8) = 100 + 100/8" 18))
(if (>= (said) 1) (math 160 100 "100 + 100/8 = 112 1/2" 18))
(if (>= (said) 2) (text 160 145 "extra piece: 100 x (1/8)" 'centre 'body))
(if (>= (said) 3)
  (begin
    (math 160 185 "0 * (5/4) = 0" 20)
    (text 160 212 "no extra piece" 'centre 'small 'bold)))
```

---

## How much bigger?

How much bigger is the product? That depends on the bit more.

Watch six times five fourths, six fourths, seven fourths and eight
fourths. The bigger the fraction, the farther six stretches.

Eight fourths is two. So six times eight fourths is twelve: twice as
big.

A fraction just over one stretches just a little. Six times nine
eighths is six and three fourths.

```figure
(define k (cond ((= (said) 0) 5) ((= (said) 1) (+ 5 (modulo (floor (/ (seconds) 1.5)) 4))) (else 8)))
(define vals '("7 1/2" "9" "10 1/2" "12"))
(if (>= (said) 3)
  (m5p3-scale 190 12 1 2 6 (/ 9 8) "6" "6 x (9/8) = 6 3/4")
  (m5p3-scale 190 12 1 2 6 (/ k 4) "6"
    (string-append "6 x (" (m5p3-s k 4) ") = " (list-ref vals (- k 5)))))
(text 160 50 (if (>= (said) 3) "just over 1: a little" "a bigger fraction stretches more") 'centre 'body 'bold)
```

---

## Not every fraction shrinks

A common slip is to think that a fraction always shrinks. It does not.
What matters is whether the fraction is more than one.

Ten times two thirds shrinks ten. But ten times three halves stretches
it to fifteen.

Another slip is to look only at the numerator. Seven eighths has a big
numerator, but it is still less than one.

```figure
(number-line 30 290 190 0 16 1 4)
(rect 30 156 (- (nl-x 10) 30) 16 'cool)
(frame 30 156 (- (nl-x 10) 30) 16 'ink 1)
(text 30 151 "10" 'left 'small)
(if (>= (said) 1)
  (begin
    (rect 30 110 (- (nl-x (/ 20 3)) 30) 16 'cool)
    (frame 30 110 (- (nl-x (/ 20 3)) 30) 16 'ink 1)
    (text 30 105 "10 x (2/3): shrinks" 'left 'small)
    (rect 30 64 (- (nl-x 15) 30) 16 'warm)
    (frame 30 64 (- (nl-x 15) 30) 16 'ink 1)
    (text 30 59 "10 x (3/2) = 15: stretches" 'left 'small)))
(text 160 30 (if (>= (said) 2) "7/8: a big top, but less than 1" "is the fraction more than 1?") 'centre 'small 'bold)
```

---

## One example, slowly

A bean plant is eight inches tall. A month later, it is one and three
fourths times as tall. How tall is it now?

First, look at the factor. One and three fourths is more than one, so
the plant got taller.

Split the factor: one, plus three fourths. Eight times one is eight.

Eight times three fourths is three parts of two, which is six.

So the plant is eight plus six: fourteen inches tall. That is more than
eight, as you expected.

```figure
(number-line 30 290 190 0 16 1 4)
(rect 30 156 (- (nl-x 8) 30) 16 'cool)
(frame 30 156 (- (nl-x 8) 30) 16 'ink 1)
(text 30 151 "8 inches" 'left 'small)
(if (>= (said) 2)
  (begin
    (rect 30 110 (- (nl-x 8) 30) 16 'cool)
    (frame 30 110 (- (nl-x 8) 30) 16 'ink 1)
    (text 30 105 "8 x 1" 'left 'small)))
(if (>= (said) 3)
  (begin
    (rect (nl-x 8) 110 (- (nl-x 14) (nl-x 8)) 16 'warm)
    (frame (nl-x 8) 110 (- (nl-x 14) (nl-x 8)) 16 'ink 1)
    (text (nl-x 11) 105 "8 x (3/4) = 6" 'centre 'small)))
(text 160 50
  (cond ((= (said) 0) "8 inches, then 1 3/4 times as tall")
        ((< (said) 4) "1 3/4 > 1: taller")
        (else "8 + 6 = 14 inches"))
  'centre (if (>= (said) 4) 'body 'small) 'bold)
```

---

## In short

A fraction greater than one is one, and a bit more.

So a number times that fraction is the number, plus a piece. For any
number greater than zero, the piece is more than zero.

That is why the product is greater than the number. Next, you will
explain some yourself.

```figure
(still (math 160 60 "5/4 = 1 + 1/4" 24))
(if (>= (said) 1) (math 160 125 "6 * (5/4) = 6 + 6/4" 22))
(if (>= (said) 2) (text 160 195 "the number, and some more" 'centre 'body 'bold))
```
