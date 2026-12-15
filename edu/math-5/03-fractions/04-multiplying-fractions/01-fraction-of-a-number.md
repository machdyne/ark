# A fraction of a number

```lesson
(objective "Find a fraction of a whole number with a tape diagram: (2/3) x 6 means 2 of the 3 equal parts of 6, which is 4.")
(standards "5.NF.B.4a")
(minutes 20)
```

You can find a fraction of a number. "$2/3$ of 6" means: cut 6 into 3
equal parts, and take 2 of them.

We write it as a product:

$$ (2/3) * 6 $$

In a tape diagram, the tape is 6. Cut into 3 equal parts, each part is
$6 ÷ 3 = 2$. Two parts are $2 + 2 = 4$.

```figure
(m5p3-tape 40 90 240 40 3 2 'cool "6" "2")
(text 120 180 "2 parts: 4" 'centre 'body 'bold)
(math 160 215 "(2/3) * 6 = 4" 20)
```

```check
(number
  (ask "Find" (math "(1/3) * 12") ", which is" (math "1/3") "of 12.")
  (answer 4) (from "(1/3) * 12")
  (wrong-if 36 "1/3 of 12 is 1 of 3 equal parts of 12. That is less than 12, not 3 times 12.")
  (wrong-if 9 "That takes 3 away from 12. Cut 12 into 3 equal parts instead: 12 ÷ 3.")
  (hint "Cut 12 into 3 equal parts.")
  (hint "12 ÷ 3 = ?"))
```

---

## More than one part

To find $3/4$ of 20:

1. The denominator says how many equal parts: $20 ÷ 4 = 5$ in each.
2. The numerator says how many parts to take: 3 parts, $3 * 5 = 15$.

$$ (3/4) * 20 = 15 $$

```figure
(define a (slider 'a 0 4 3 "Parts taken" 1))
(m5p3-tape 40 90 240 40 4 a 'cool "20" "5")
(math 160 200 (string-append "(" (m5p3-s a 4) ") * 20 = " (fmt (* 5 a) 0)) 20)
```

```check
(number
  (ask "Move the slider to 2. What is" (math "(2/4) * 20") "?")
  (answer 10) (from "(2/4) * 20")
  (wrong-if 5 "That is 1 part. 2/4 means 2 of the 4 parts: 5 + 5.")
  (hint "Each part is 5."))
```

---

## Using the tape

Some problems give the fraction in words. "Mo spends $2/5$ of 30
dollars." The tape is 30, cut into 5 parts of 6. Two parts are 12. Mo
spends 12 dollars.

```check
(number
  (ask "A class has 28 students." (math "3/7") "of them walk to school. How many walk?")
  (answer 12) (from "(3/7) * 28")
  (wrong-if 4 "4 is 1 part, 1/7 of 28. 3/7 is 3 parts: 3 x 4.")
  (wrong-if 21 "21 is 3/4 of 28. The parts are sevenths: 28 ÷ 7 = 4 in each.")
  (hint "28 ÷ 7 = 4 in each part.")
  (hint "3 parts of 4."))
```

---

## Worked example

```example
(example
  (problem "Find (5/6) x 18.")
  (step "Cut 18 into 6 equal parts: 18 ÷ 6 = 3.")
  (step "Take 5 parts: 5 x 3 = 15.")
  (answer "(5/6) x 18 = 15."))
```

```example
(example
  (problem "Find (2/9) x 27.")
  (step "Cut 27 into 9 equal parts: 27 ÷ 9 = 3.")
  (step (number (ask "Take 2 parts. What is (2/9) x 27?") (answer 6) (from "(2/9) * 27")
    (wrong-if 3 "That is 1 part. 2/9 means 2 parts: 3 + 3.")))
  (answer "(2/9) x 27 = 6."))
```

---

## Practice

```check
(number
  (ask "Find" (math "(3/5) * 25") ".")
  (answer 15) (from "(3/5) * 25")
  (wrong-if 5 "5 is 1 of the 5 parts. Take 3 parts: 3 x 5.")
  (hint "25 ÷ 5 = 5."))
```

```check
(number
  (ask "Find" (math "(7/8) * 16") ".")
  (answer 14) (from "(7/8) * 16")
  (wrong-if 2 "2 is 1 part. 7 parts: 7 x 2.")
  (hint "16 ÷ 8 = 2."))
```

---

```check
(number
  (ask "A garden has 24 plants." (math "5/6") "of them are flowers. How many plants are flowers?")
  (answer 20) (from "(5/6) * 24")
  (wrong-if 4 "4 is 1/6 of 24. 5/6 is 5 parts of 4.")
  (hint "24 ÷ 6 = 4."))
```

```check
(choice
  (ask "Which is the same as" (math "1/4") "of 32?")
  (right "32 ÷ 4" (true "(1/4) * 32 = 32 ÷ 4"))
  (wrong "32 x 4"
    "A fourth of 32 is 1 of 4 equal parts. That is less than 32, so it cannot be 32 x 4.")
  (wrong "32 - 4"
    "Taking a fourth is not taking away 4. Cut 32 into 4 equal parts: 32 ÷ 4.")
  (hint "1/4 of 32 is 1 of 4 equal parts."))
```

To find $a/b$ of a number, cut it into $b$ equal parts and take $a$ of
them.

# Lecture

## Six cookies

You have six cookies. You eat two thirds of them. How many cookies is
that?

Two thirds means: cut into three equal parts. Six cookies make three
groups of two.

Then take two of the parts. Two groups of two is four cookies.

```figure
(still
  (for-range 0 6
    (lambda (i)
      (circle (+ 50 (* 44 i)) 90 15 'warm)
      (ring (+ 50 (* 44 i)) 90 15 'ink 1.5))))
(if (>= (said) 1)
  (for-range 0 3
    (lambda (g) (frame (+ 28 (* 88 g)) 66 88 48 'ink 2))))
(if (>= (said) 2)
  (begin
    (text 72 134 "eaten" 'centre 'small 'bold)
    (text 160 134 "eaten" 'centre 'small 'bold)
    (text 248 134 "left" 'centre 'small)
    (text 160 190 "2 of 3 groups: 4 cookies" 'centre 'body 'bold)))
```

---

## Cut, then take

A fraction tells you two things to do.

The bottom number says how many equal parts to cut. For two thirds, cut
into three parts.

The top number says how many of those parts to take. For two thirds,
take two.

```figure
(still (math 160 100 "2/3" 44))
(if (>= (said) 2)
  (begin
    (arrow 205 68 180 80 'ink 1.5)
    (text 210 66 "take 2 parts" 'small)))
(if (>= (said) 1)
  (begin
    (arrow 205 132 180 120 'ink 1.5)
    (text 210 140 "cut into 3" 'small)))
```

---

## A tape

Drawing cookies takes a long time. A tape is faster.

The whole tape is six. Cut it into three equal parts. Each part is six
divided by three, which is two.

Shade two of the parts. Two plus two is four.

```figure
(define b (if (>= (said) 1) 3 1))
(define a (if (>= (said) 2) 2 0))
(m5p3-tape 40 90 240 40 b a 'cool "6" (if (>= (said) 1) "2" ""))
(if (>= (said) 2) (text 160 190 "2 parts: 2 + 2 = 4" 'centre 'body 'bold))
```

---

## "Of" means times

We write it as a product: $(2/3) * 6 = 4$.

```say
(say "We write it as a product: two thirds times six equals four.")
```

You know that three times six means three sixes. In the same way, two
thirds times six means two thirds of a six.

So when you see "of" with a fraction, you can think "times".

```figure
(still (math 160 60 "(2/3) * 6 = 4" 26))
(if (>= (said) 1)
  (begin
    (text 160 120 "3 x 6: three sixes" 'centre 'body)
    (text 160 146 "2/3 x 6: two thirds of a six" 'centre 'body)))
(if (>= (said) 2) (text 160 196 "of = times" 'centre 'big 'bold))
```

---

## More parts

Now find three fourths of twenty.

The bottom number is four. Cut twenty into four equal parts. Each part
is five.

The top number is three. Take three parts. Three fives are fifteen.

Watch the parts fill in. One fourth is five. Two fourths is ten. Three
fourths is fifteen, and four fourths is all twenty.

```figure
(define b (if (>= (said) 1) 4 1))
(define a
  (if (>= (said) 3)
      (+ 1 (modulo (floor (/ (seconds) 1.2)) 4))
      (if (>= (said) 2) 3 0)))
(m5p3-tape 40 90 240 40 b a 'cool "20" (if (>= (said) 1) "5" ""))
(if (>= (said) 2)
  (math 160 200 (string-append "(" (m5p3-s a 4) ") * 20 = " (fmt (* 5 a) 0)) 22))
```

---

## Less, not more

When the fraction is less than one, you get less than the number you
started with.

So a third of twelve is not thirty-six. That is three times twelve, far
too big.

It is not nine, either. Taking a third is not taking away three. Cut
twelve into three equal parts: four in each.

```figure
(still (m5p3-tape 40 60 240 36 3 1 'cool "12" "4"))
(if (>= (said) 1)
  (begin
    (text 90 160 "36" 'centre 'big)
    (line 74 144 106 166 'bad 2)
    (text 90 184 "too big" 'centre 'tiny)))
(if (>= (said) 2)
  (begin
    (text 160 160 "9" 'centre 'big)
    (line 146 144 174 166 'bad 2)
    (text 160 184 "took away 3" 'centre 'tiny)
    (text 240 160 "4" 'centre 'big 'bold)
    (text 240 184 "1 part of 3" 'centre 'tiny)
    (text 160 222 "1/3 of 12 = 4" 'centre 'body 'bold)))
```

---

## One more, slowly

Mo has thirty dollars. Mo spends two fifths of it. How much is that?

Guess first. Half of thirty is fifteen. Two fifths is a little less than
half.

Cut thirty into five equal parts. Thirty divided by five is six.

Take two parts. Two sixes are twelve.

Mo spends twelve dollars. That is a little less than fifteen, just as we
guessed.

```figure
(define b (if (>= (said) 2) 5 1))
(define a (if (>= (said) 3) 2 0))
(m5p3-tape 40 80 240 40 b a 'cool "30 dollars" (if (>= (said) 2) "6" ""))
(if (>= (said) 1)
  (begin
    (line 160 74 160 126 'bad 2)
    (text 160 154 "half: 15" 'centre 'small)))
(if (>= (said) 3) (text 160 190 "2 parts: 6 + 6 = 12" 'centre 'body))
(if (>= (said) 4) (text 160 216 "Mo spends 12 dollars" 'centre 'body 'bold))
```

---

## On the clock

You use this with time, too. An hour has sixty minutes.

Three fourths of an hour: cut sixty into four parts of fifteen. Take
three. That is forty-five minutes.

That is why a quarter of an hour is fifteen minutes. A quarter is one
fourth.

```figure
(still (clock-face 80 110 58 12 45))
(m5p3-tape 160 100 140 30 4 (if (>= (said) 1) 3 0) 'cool "60 minutes" "15")
(if (>= (said) 1) (text 230 180 "45 minutes" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 222 "a quarter hour: 15 minutes" 'centre 'small))
```

---

## In short

To find a fraction of a number, cut the number into equal parts. The
bottom number says how many parts.

Then take some of the parts. The top number says how many to take.

"Of" means times. And a fraction less than one gives less than the
number. Next, you will try some yourself.

```figure
(still (m5p3-tape 40 70 240 36 4 3 'cool "20" "5"))
(text 160 150 "cut: the bottom number" 'centre 'body)
(if (>= (said) 1) (text 160 176 "take: the top number" 'centre 'body))
(if (>= (said) 2) (math 160 214 "(3/4) * 20 = 15" 22))
```
