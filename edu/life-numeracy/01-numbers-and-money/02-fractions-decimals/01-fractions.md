# Fractions

```lesson
(objective "Write a fraction for part of a whole and say what its two numbers stand for.")
(minutes 20)
(keywords "fraction" "numerator" "denominator")
```

A fraction says how much of a whole you have, using two numbers.

A **fraction** names part of a whole that is cut into equal parts. A
pizza cut into 8 equal slices, with 3 slices left, has $3/8$ left:
"three eighths".

```figure
(define s (slider 's 0 8 3 "Parts shaded" 1))
(frac-bar 0 8 s 'warm (string-append (fmt s 0) "/8"))
(caption "A whole cut into 8 equal parts.")
```

```check
(fraction
  (ask "A bar of 5 equal pieces. You eat 2. What fraction of the bar did you eat?")
  (answer 2 5)
  (wrong-if (3 5) "3/5 is the part that is left. You ate 2 of the 5 pieces: 2/5.")
  (wrong-if (2 3) "The bottom number counts all the pieces in the whole bar, 5, not the pieces left over.")
  (hint "How many pieces in the whole bar? How many did you eat?"))
```

---

## The top and the bottom

The bottom number is the **denominator**: how many equal parts the
whole is cut into. The top number is the **numerator**: how many of
those parts you have.

$$ 3/8 $$

In $3/8$, the numerator is 3 and the denominator is 8.

```check
(choice
  (ask "In the fraction" (math "5/12") ", what does the 12 tell you?")
  (right "The whole is cut into 12 equal parts")
  (wrong "You have 12 parts" "The number of parts you have is the top number, 5. The bottom number, 12, says how many equal parts make the whole.")
  (wrong "There are 12 parts left over" "The 12 counts every part of the whole, not what is left. 12 - 5 = 7 parts are left.")
  (hint "The bottom number is the denominator."))
```

---

## Bigger denominator, smaller parts

Cut the same whole into more parts and each part is smaller. One
quarter ($1/4$) of a pizza is more than one eighth ($1/8$), though 8 is
more than 4.

```figure
(frac-bar 0 4 1 'warm "1/4")
(frac-bar 1 8 1 'cool "1/8")
(caption "The same whole: a quarter and an eighth.")
```

```check
(choice
  (ask "Which is more:" (math "1/3") "of a bill or" (math "1/5") "of the same bill?")
  (right "1/3" (true "1/3 > 1/5"))
  (wrong "1/5" (false "1/5 > 1/3") "5 is more than 3, but cutting into 5 parts makes each part smaller. A third is a bigger share than a fifth.")
  (wrong "They are the same" (false "1/3 = 1/5") "Both are 1 part, but the parts are different sizes: thirds are bigger than fifths.")
  (hint "Split one bill among 3 people, or among 5. Who gets more each?"))
```

---

## A whole, and more than a whole

When the top and bottom are the same, you have the whole: $4/4 = 1$.
When the top is bigger, you have more than one whole: $5/4$ is one
whole and a quarter, written $1 1/4$.

```check
(choice
  (ask "A recipe uses" (math "6/6") "of a bag of flour. How much is that?")
  (right "The whole bag" (true "6/6 = 1"))
  (wrong "6 bags" "6/6 is 6 parts out of 6 equal parts: all of one bag, not 6 bags.")
  (wrong "None of the bag" "6 parts are used, out of 6. That is all of it, not none.")
  (hint "What do you have when you take every part?"))
```

---

## Practice

```check
(fraction
  (ask "A week has 7 days. You work 4 of them. What fraction of the week do you work?")
  (answer 4 7)
  (wrong-if (3 7) "3/7 is the days you do not work. You work 4 of the 7 days.")
  (wrong-if (7 4) "The whole goes on the bottom: 7 days. The part you work goes on top: 4/7.")
  (hint "The whole week is the denominator."))
```

```check
(choice
  (ask "A tank holds 10 equal measures. It has 7 in it. What fraction is empty?")
  (right "3/10" (true "10 - 7 = 3"))
  (wrong "7/10" "7/10 is the part that is full. The empty part is 10 - 7 = 3 measures: 3/10.")
  (wrong "3/7" "The whole tank is 10 measures, so the denominator is 10, not 7.")
  (hint "How many measures are empty, out of how many?"))
```

```check
(fraction
  (ask "Two friends split a bill equally. What fraction does each pay?")
  (answer 1 2)
  (wrong-if (2 1) "The whole bill is split into 2 equal parts, so the bottom number is 2. Each pays 1 part: 1/2.")
  (hint "Into how many equal parts is the bill cut?"))
```

A fraction is parts you have over the number of equal parts in the
whole: numerator over denominator.

# Lecture

## Part of a whole

Not every amount comes in wholes. Half a tank of fuel, three quarters
of an hour, your share of a bill. Fractions are how we write these.

Here is a pizza, cut into 8 equal slices. Three slices are left.

We write that as 3 over 8, and say it as three eighths. A fraction
names part of a whole, using two numbers.

```figure
(frac-circle 130 116 70 8 (if (>= (said) 1) 3 0) 'warm)
(if (>= (said) 1) (text 130 210 "8 equal slices, 3 left" 'centre 'small))
(if (>= (said) 2)
  (begin
    (math 250 112 "3/8" 30)
    (text 250 160 "three eighths" 'centre 'small)))
```

---

## Equal parts

Before anything else, the parts must be equal. That is what makes a
fraction work.

Cut a cake into four pieces of different sizes, and one piece is not a
quarter. Somebody has done better than somebody else.

Cut it into four equal pieces, and each one is exactly a quarter. Now
the fraction means something.

```figure
(still (text 160 40 "the parts must be equal" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (rect 52 60 30 34 'warm)
    (frame 52 60 216 34 'ink 1.5)
    (line 82 60 82 94 'ink 1)
    (line 172 60 172 94 'ink 1)
    (line 212 60 212 94 'ink 1)
    (text 160 114 "4 pieces, but not quarters" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (frac-bar-at 52 140 216 34 4 1 'warm)
    (text 160 194 "4 equal pieces: quarters" 'centre 'small 'bold)))
```

---

## The bottom number

The number on the bottom is called the denominator. It says how many
equal parts the whole is cut into.

In three eighths, the denominator is 8. Count the parts of this bar:
there are eight.

The denominator also gives the parts their name. Cut into 4, they are
quarters. Into 8, eighths. Into 3, thirds.

```figure
(still
  (frac-bar-at 76 90 210 34 8 0 'warm)
  (math 42 112 "3/8" 24))
(text 160 180 "denominator: the parts in the whole" 'centre 'small 'bold)
(if (>= (said) 1)
  (for-range 0 8
    (lambda (i) (text (+ 89 (* 26.25 i)) 142 (+ i 1) 'centre 'tiny))))
(if (>= (said) 2)
  (begin
    (text 80 210 "4: quarters" 'centre 'tiny)
    (text 160 210 "8: eighths" 'centre 'tiny)
    (text 240 210 "3: thirds" 'centre 'tiny)))
```

---

## The top number

The number on top is called the numerator. It says how many of those
parts you have.

Shade three of the eight parts. The numerator is 3: three eighths.

An easy way to remember it: the denominator, down below, names the
parts. The numerator, up top, counts them.

```figure
(still (math 42 112 "3/8" 24))
(frac-bar-at 76 90 210 34 8 (if (>= (said) 1) 3 0) 'warm)
(text 160 160 "numerator: how many you have" 'centre 'small 'bold)
(if (>= (said) 2) (text 160 200 "the bottom names, the top counts" 'centre 'small))
```

---

## Eaten, or left?

Here is the slip people make most often. A bar of chocolate has 5 equal
pieces, and you eat 2.

You ate 2 of the 5 pieces: two fifths. The 3 pieces left are three
fifths.

The wrong answer is two thirds, putting the leftover pieces on the
bottom. But the bottom must count every part of the whole, eaten or
not.

```figure
(still
  (frac-bar-at 70 60 200 40 5 2 'warm)
  (text 110 124 "eaten" 'centre 'small)
  (text 210 124 "left" 'centre 'small))
(if (>= (said) 1)
  (begin
    (math 110 160 "2/5" 22)
    (math 210 160 "3/5" 22)))
(if (>= (said) 2) (text 160 208 "not 2/3: the bottom counts all 5" 'centre 'small 'bold))
```

---

## More parts, smaller parts

Now a surprise for many people. Which is more: a quarter of a pizza or
an eighth?

Eight is more than four. But cutting the same whole into 8 parts makes
each part smaller. So a quarter is twice as big as an eighth.

The bigger the bottom number, the smaller each part.

```figure
(still
  (frac-bar-at 76 56 210 34 4 1 'warm)
  (math 42 78 "1/4" 22)
  (frac-bar-at 76 116 210 34 8 1 'cool)
  (math 42 138 "1/8" 22))
(if (>= (said) 1) (text 160 182 "a quarter is 2 eighths" 'centre 'small))
(if (>= (said) 2) (text 160 206 "bigger bottom, smaller parts" 'centre 'small 'bold))
```

---

## Sharing a bill

The same is true of money. Say a bill of 60 is split equally.

Split among 3 people, each pays a third: 20 each. Split among 5
people, each pays a fifth: only 12 each.

So a third is a bigger share than a fifth, even though 5 is bigger
than 3. More people sharing means a smaller share for each.

```figure
(still
  (frame 76 46 210 28 'ink 1.5)
  (text 181 65 "the bill: 60" 'centre 'small))
(if (>= (said) 1)
  (begin
    (frac-bar-at 76 100 210 28 3 0 'warm)
    (math 42 120 "1/3" 20)
    (for-range 0 3 (lambda (i) (text (+ 111 (* 70 i)) 119 "20" 'centre 'small)))
    (frac-bar-at 76 152 210 28 5 0 'warm)
    (math 42 172 "1/5" 20)
    (for-range 0 5 (lambda (i) (text (+ 97 (* 42 i)) 171 "12" 'centre 'small)))))
(if (>= (said) 2) (text 160 212 "a third is more than a fifth" 'centre 'small 'bold))
```

---

## All of it, and more

When the top and bottom are the same, you have the whole thing. Four
quarters make one whole.

A recipe that uses six sixths of a bag of flour uses the whole bag. Not
six bags: one.

When the top is bigger than the bottom, you have more than a whole.
Five quarters is one whole and one quarter more.

```figure
(still
  (frac-bar-at 76 46 210 30 4 4 'warm)
  (math 42 66 "4/4" 22)
  (text 160 98 "4/4 = 1 whole" 'centre 'small))
(if (>= (said) 1) (text 160 120 "6/6 of a bag = the whole bag" 'centre 'small))
(if (>= (said) 2)
  (begin
    (frac-bar-at 76 144 100 30 4 4 'warm)
    (frac-bar-at 186 144 100 30 4 1 'warm)
    (math 42 164 "5/4" 22)
    (text 160 202 "5/4 = 1 and 1/4" 'centre 'small 'bold)))
```

---

## Quarter hours

More than a whole turns up all the time with clocks. An hour is four
quarters, each of fifteen minutes.

Five quarters of an hour is one whole hour and one quarter more. That
is an hour and fifteen minutes.

We can write it as 1 and a quarter. Say it aloud the same way: one and
a quarter hours.

```figure
(still
  (frac-circle 100 104 50 4 4 'warm)
  (text 100 176 "1 hour" 'centre 'small))
(if (>= (said) 1)
  (begin
    (frac-circle 220 104 50 4 1 'warm)
    (text 220 176 "15 minutes" 'centre 'small)
    (text 160 204 "5 quarters = 75 minutes" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 40 "1 and 1/4 hours" 'centre 'body 'bold))
```

---

## The tank, slowly

One more, slowly. A tank holds 10 equal measures. It has 7 in it. What
fraction is empty?

The whole is the tank: 10 measures. That goes on the bottom.

The empty part is 10 take away 7: 3 measures. That goes on top.

So the tank is three tenths empty, and seven tenths full. The two
together make ten tenths: the whole tank.

```figure
(still
  (rect 130 88 60 112 'cool)
  (for-range 1 10 (lambda (i) (line 130 (+ 40 (* 16 i)) 190 (+ 40 (* 16 i)) 'ink 1)))
  (frame 130 40 60 160 'ink 2)
  (text 250 150 "full: 7" 'centre 'small))
(if (>= (said) 1) (text 70 72 "whole: 10" 'centre 'small))
(if (>= (said) 2) (text 250 68 "empty: 3" 'centre 'small 'bold))
(if (>= (said) 3)
  (begin
    (math 70 140 "3/10" 24)
    (text 70 184 "empty" 'centre 'small)))
```

---

## In short

A fraction names part of a whole that is cut into equal parts.

The bottom number, the denominator, says how many equal parts make the
whole. The top number, the numerator, says how many you have.

Next, the practice: you will write fractions for days, tanks and bills.

```figure
(still (math 160 80 "3/8" 36))
(if (>= (said) 1)
  (begin
    (text 160 150 "top: the parts you have" 'centre 'small)
    (text 160 172 "bottom: the equal parts in all" 'centre 'small 'bold)))
```
