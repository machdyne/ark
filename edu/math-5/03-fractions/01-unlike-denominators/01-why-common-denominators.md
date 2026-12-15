# Why common denominators

```lesson
(objective "Explain with fraction bars why 1/2 + 1/3 is not 2/5, and why the parts must be the same size before you add them.")
(standards "5.NF.A.1")
(minutes 20)
(keywords "unlike denominators")
```

To add fractions, you count parts. The parts must be the same size.

What is $1/2 + 1/3$? Some people add the tops and the bottoms and get
$2/5$. Look at the bars. All three bars are the same whole.

```figure
(frac-bar 0 2 1 'cool "1/2")
(frac-bar 1 3 1 'cool "1/3")
(frac-bar 2 5 2 'warm "2/5")
(caption "2/5 is less than 1/2 alone.")
```

```check
(choice
  (ask "Can" (math "1/2 + 1/3") "be" (math "2/5") "?")
  (right "No: 2/5 is less than 1/2, and the sum must be more than 1/2" (true "2/5 < 1/2"))
  (wrong "Yes: 1 + 1 = 2 and 2 + 3 = 5"
    "Adding the denominators changes the size of the parts. Fifths are smaller than halves and thirds. Look: 2/5 is less than the 1/2 you started with.")
  (wrong "Yes, the bars show it"
    "Compare the bars. The 2/5 bar has less shaded than the 1/2 bar. Adding 1/3 to 1/2 must give more than 1/2.")
  (hint "Is 2/5 more or less than 1/2?")
  (hint "Adding 1/3 makes 1/2 bigger, not smaller."))
```

---

## Unlike denominators

$1/2$ and $1/3$ have different denominators. Fractions with different
denominators have **unlike denominators**. Their parts are different
sizes: a half is bigger than a third.

You cannot count halves and thirds together, just as you cannot add 1
foot and 1 inch and say "2".

$3/4$ and $1/4$ have like denominators. $3/4$ and $1/8$ have unlike
denominators.

```check
(choice
  (ask "Which pair has unlike denominators?")
  (right "2/5 and 2/3")
  (wrong "3/8 and 5/8"
    "The denominators are both 8. These are like denominators, even though the numerators differ.")
  (wrong "1/6 and 5/6"
    "Both are sixths: 6 and 6. These are like denominators.")
  (hint "Look only at the bottom numbers."))
```

---

## Make the parts the same size

Cut each half into 3 parts, and each third into 2 parts. Now both
bars are cut into sixths.

$$ 1/2 = 3/6 $$

$$ 1/3 = 2/6 $$

These are equivalent fractions: the shaded amount does not change.

```figure
(define cut (toggle 'cut "Cut into sixths" #f))
(frac-bar 0 (if cut 6 2) (if cut 3 1) 'cool (if cut "3/6" "1/2"))
(frac-bar 1 (if cut 6 3) (if cut 2 1) 'warm (if cut "2/6" "1/3"))
(caption (if cut "Now the parts are the same size." "Tick the box to cut the bars."))
```

```check
(fraction
  (ask "Write" (math "1/3") "in sixths.")
  (answer 2 6) (true "1/3 = 2/6")
  (wrong-if (1 6) "1/6 is smaller than 1/3. Each third is cut into 2 sixths, so 1 third is 2 sixths.")
  (wrong-if (3 6) "3/6 is a half. Thirds are cut into 2 parts each: 1/3 = 2/6.")
  (hint "Each third is cut into 2 sixths.")
  (hint "1 x 2 = 2 and 3 x 2 = 6."))
```

---

## Now add

The parts are all sixths. Count them: 3 sixths and 2 sixths.

$$ 1/2 + 1/3 = 3/6 + 2/6 = 5/6 $$

```figure
(frac-bar 0 6 3 'cool "3/6")
(frac-bar 1 6 2 'warm "2/6")
(m5p3-sum 80 132 216 30 6 3 2)
(math 40 153 "5/6" 22)
(caption "5/6 is more than 1/2: that makes sense.")
```

```check
(fraction
  (ask "Find" (math "1/2 + 1/4") ". Hint: a half is 2 fourths.")
  (answer 3 4) (equivalent) (true "1/2 + 1/4 = 3/4")
  (wrong-if (2 6) "Adding the denominators makes sixths, which are the wrong size. Write 1/2 as 2/4 first.")
  (wrong-if (2 4) "1/2 is 2 fourths, not 1. So 2/4 + 1/4 = 3/4.")
  (hint "Write 1/2 in fourths.")
  (hint "2/4 + 1/4 = ?"))
```

---

## Worked example

```example
(example
  (problem "Find 1/3 + 1/6.")
  (step "The denominators are unlike: thirds and sixths.")
  (step "Cut each third into 2 parts: 1/3 = 2/6.")
  (step "Add the sixths: 2/6 + 1/6 = 3/6.")
  (answer "1/3 + 1/6 = 3/6, which is also 1/2."))
```

```example
(example
  (problem "Find 1/4 + 1/8.")
  (step "Cut each fourth into 2 parts: 1/4 = 2/8.")
  (step (fraction (ask "2/8 + 1/8 = ?") (answer 3 8) (equivalent) (true "2/8 + 1/8 = 3/8")
    (wrong-if (3 16) "The parts are eighths. Keep the denominator 8 and add the numerators.")))
  (answer "1/4 + 1/8 = 3/8."))
```

---

## Practice

```check
(choice
  (ask "Leo says" (math "1/3 + 1/4 = 2/7") ". What is wrong?")
  (right "Thirds and fourths are different sizes: he must make the parts the same first")
  (wrong "Nothing: he added the tops and the bottoms"
    "Adding the bottoms gives sevenths, a new size. And 2/7 is less than 1/3, so it cannot be the sum.")
  (wrong "He should multiply the tops"
    "Adding fractions does not multiply the numerators. First write both with parts of the same size.")
  (hint "Is 2/7 bigger than 1/3?"))
```

```check
(fraction
  (ask "Find" (math "1/2 + 1/6") ".")
  (answer 4 6) (equivalent) (true "1/2 + 1/6 = 4/6")
  (wrong-if (2 8) "Do not add the denominators. Write 1/2 as 3/6, then add the sixths.")
  (wrong-if (2 6) "1/2 is 3 sixths, not 1. So 3/6 + 1/6 = 4/6.")
  (hint "1/2 = 3/6.")
  (hint "3/6 + 1/6 = ?"))
```

---

```check
(fraction
  (ask "Find" (math "1/5 + 1/10") ".")
  (answer 3 10) (equivalent) (true "1/5 + 1/10 = 3/10")
  (wrong-if (2 15) "Fifteenths come from adding the denominators. Write 1/5 as 2/10 first.")
  (wrong-if (2 10) "1/5 is 2 tenths. So 2/10 + 1/10 = 3/10.")
  (hint "Cut each fifth into 2 tenths."))
```

```check
(choice
  (ask "Which sum can you find by just adding the numerators?")
  (right "3/8 + 2/8" (true "3/8 + 2/8 = 5/8"))
  (wrong "3/8 + 1/4"
    "Eighths and fourths are unlike denominators. Write 1/4 as 2/8 first.")
  (wrong "1/2 + 1/5"
    "Halves and fifths are different sizes. You must make the parts the same size first.")
  (hint "Find the pair whose parts are already the same size."))
```

So: with unlike denominators, first cut the parts to the same size,
then add.

# Lecture

## Two pieces of pizza

You have half a pizza. Then a friend gives you a third of a pizza. How
much pizza do you have now?

It is more than half. That much is sure. But how much more?

To find out, you need one big idea. You can only add parts that are the
same size.

```figure
(still
  (frac-circle 90 100 55 2 1 'cool)
  (frac-circle 230 100 55 3 1 'warm)
  (text 160 106 "+" 'centre 'big 'bold)
  (math 90 182 "1/2" 22)
  (math 230 182 "1/3" 22))
(if (>= (said) 1) (text 160 214 "more than 1/2. How much more?" 'centre 'small))
(if (>= (said) 2) (text 160 232 "add only same-size parts" 'centre 'small 'bold))
```

---

## A tempting mistake

Some people add the tops and add the bottoms. One plus one is two. Two
plus three is five. So they say two fifths.

That looks neat. But look at the bars. Each bar is the same whole. The
top bar is one half, and the bottom bar is two fifths.

Two fifths is less than one half! You added a piece and got less. That
cannot be right.

```figure
(if (< (said) 1)
  (begin
    (math 160 100 "1/2 + 1/3 = 2/5" 26)
    (text 160 150 "top + top, bottom + bottom" 'centre 'small)))
(if (>= (said) 1)
  (begin
    (frac-bar 0 2 1 'cool "1/2")
    (frac-bar 1 3 1 'cool "1/3")
    (frac-bar 2 5 2 'warm "2/5")))
(if (>= (said) 2)
  (begin
    (line 188 12 188 170 'bad 2)
    (text 160 200 "2/5 is less than 1/2" 'centre 'body 'bold)))
```

---

## What the numbers say

A fraction counts parts. The bottom number tells how big each part is.
The top number tells how many parts you have.

Halves are big parts. Thirds are smaller. Fifths are smaller still.

When you add the bottoms, you make a new size of part. The parts you
had are gone. That is the mistake.

```figure
(still
  (frac-bar 0 4 3 'cool "3/4")
  (text 188 66 "4 equal parts, 3 of them" 'centre 'small))
(if (>= (said) 1)
  (begin
    (frac-bar 1 2 0 'cool)
    (text 40 97 "halves" 'centre 'small)
    (frac-bar 2 3 0 'cool)
    (text 40 153 "thirds" 'centre 'small)
    (frac-bar 3 5 0 'cool)
    (text 40 209 "fifths" 'centre 'small)))
(if (>= (said) 2) (text 160 234 "a new size of part" 'centre 'small 'bold))
```

---

## Like and unlike

Three fourths and one fourth have the same bottom number. They have
like denominators. Their parts are the same size, so you can count them
together.

One half and one third have different bottom numbers. They have unlike
denominators. Their parts are not the same size.

It is like adding one foot and one inch. You cannot just say "two".
Two what?

```figure
(if (>= (said) 1)
  (begin
    (frac-bar 0 2 1 'cool "1/2")
    (frac-bar 1 3 1 'warm "1/3")
    (text 160 128 "unlike: different sizes" 'centre 'small 'bold))
  (begin
    (frac-bar 0 4 3 'cool "3/4")
    (frac-bar 1 4 1 'warm "1/4")
    (text 160 128 "like: the same size" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (rect 40 148 200 14 'grey)
    (frame 40 148 200 14 'ink 1)
    (text 250 159 "1 foot" 'small)
    (rect 40 172 17 14 'grey)
    (frame 40 172 17 14 'ink 1)
    (text 66 183 "1 inch" 'small)
    (text 160 218 "1 + 1 = 2 what?" 'centre 'body 'bold)))
```

---

## Make the parts the same

So how do you add a half and a third? First you make the parts the
same size.

Cut each half into three parts. Now the top bar has six parts, and three
are shaded. One half is three sixths.

Cut each third into two parts. Now that bar has six parts too. One
third is two sixths.

The shaded amount did not change. Only the cuts did.

```figure
(define a (>= (said) 1))
(define b (>= (said) 2))
(frac-bar 0 (if a 6 2) (if a 3 1) 'cool (if a "3/6" "1/2"))
(frac-bar 1 (if b 6 3) (if b 2 1) 'warm (if b "2/6" "1/3"))
(if a (text 160 150 "1/2 = 3/6" 'centre 'body))
(if b (text 160 172 "1/3 = 2/6" 'centre 'body))
(if (>= (said) 3)
  (begin
    (line 188 12 188 58 'bad 2)
    (line 152 68 152 114 'bad 2)
    (text 160 212 "the same amount, new cuts" 'centre 'small 'bold)))
```

---

## Now count

Now every part is a sixth. So you can count them.

Three sixths plus two sixths is five sixths.

Check it. Five sixths is more than one half. It is less than one whole.
That makes sense.

```figure
(still
  (frac-bar 0 6 3 'cool "3/6")
  (frac-bar 1 6 2 'warm "2/6"))
(if (>= (said) 1)
  (begin
    (m5p3-sum 80 132 216 30 6 3 2)
    (math 40 153 "5/6" 22)))
(if (>= (said) 2)
  (begin
    (line 188 126 188 168 'bad 2)
    (text 160 196 "more than 1/2" 'centre 'small)
    (text 160 214 "less than 1 whole" 'centre 'small)))
```

---

## Slowly: a fourth and an eighth

Let us try one more, slowly. What is one fourth plus one eighth?

Fourths and eighths are unlike. A fourth is bigger than an eighth.

Cut each fourth into two parts. Then one fourth is two eighths.

Now add the eighths. Two eighths plus one eighth is three eighths.

Keep the bottom number at eight. Do not add the bottoms to get
sixteenths. The parts are still eighths.

```figure
(define c (>= (said) 2))
(frac-bar 0 (if c 8 4) (if c 2 1) 'cool (if c "2/8" "1/4"))
(frac-bar 1 8 1 'warm "1/8")
(if (= (said) 1) (text 160 150 "a fourth is bigger" 'centre 'body))
(if (>= (said) 3)
  (begin
    (m5p3-sum 80 132 216 30 8 2 1)
    (math 40 153 "3/8" 22)))
(if (>= (said) 4) (text 160 206 "eighths stay eighths: not 3/16" 'centre 'small 'bold))
```

---

## In the kitchen

Cooks add fractions all the time. A recipe might need half a cup of
milk and a fourth of a cup of water.

A half cup is two fourths of a cup. Add one more fourth, and you have
three fourths of a cup in all.

People who build or sew do the same with inches. The parts must be the
same size, or the pieces will not fit.

```figure
(still
  (frame 120 20 80 160 'ink 2)
  (line 108 140 120 140 'ink 1)
  (line 108 100 120 100 'ink 1)
  (line 108 60 120 60 'ink 1)
  (text 104 144 "1/4" 'right 'small)
  (text 104 104 "1/2" 'right 'small)
  (text 104 64 "3/4" 'right 'small)
  (text 104 24 "1 cup" 'right 'small))
(define h (* 80 (min 1 (/ (seconds) 2))))
(rect 122 (- 180 h) 76 (max 0 (- h 2)) 'cool)
(text 208 144 "milk" 'small)
(if (>= (said) 1)
  (begin
    (rect 122 60 76 40 'warm)
    (text 208 84 "water" 'small)
    (text 160 206 "2/4 + 1/4 = 3/4" 'centre 'body 'bold)))
(if (>= (said) 2) (caption "same-size parts fit together"))
```

---

## In short

To add fractions, you count parts. The parts must be the same size.

If the bottom numbers are different, cut the parts first. Make them the
same size.

Then add the tops, and keep the bottom. Next, you will try it
yourself.

```figure
(still
  (m5p3-sum 80 20 216 30 6 3 2)
  (math 40 41 "5/6" 22))
(text 160 96 "count same-size parts" 'centre 'body)
(if (>= (said) 1) (text 160 126 "different bottoms? cut first" 'centre 'body))
(if (>= (said) 2) (text 160 156 "add the tops, keep the bottom" 'centre 'body 'bold))
```
