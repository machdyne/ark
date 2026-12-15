# Sharing wholes

```lesson
(objective "Share a wholes equally among b people with a model, and show each share is a/b, such as 3 pancakes shared by 4 people: 3/4 each.")
(standards "5.NF.B.3")
(minutes 20)
```

When people share wholes equally, each share can be a fraction.

4 friends share 3 pancakes equally. How much does each friend get?

There are not enough pancakes for 1 each. So cut each pancake into 4
equal parts, one for each friend.

```figure
(m5p3-share 40 30 240 34 3 4)
(text 160 180 "Friend 1 gets 1 part of each pancake:" 'centre 'small)
(text 160 200 "3 parts, each 1/4. That is 3/4." 'centre 'body 'bold)
```

Each friend gets 1 fourth from each of the 3 pancakes: $3/4$ of a
pancake.

```check
(fraction
  (ask "3 friends share 2 pancakes equally. How much does each friend get?")
  (answer 2 3) (equivalent) (true "2 ÷ 3 = 2/3")
  (wrong-if (3 2) "3/2 is more than 1 pancake each. But there are fewer pancakes than friends, so each gets less than 1.")
  (wrong-if (1 3) "Each friend gets 1 third from EACH of the 2 pancakes: 2 thirds.")
  (hint "Cut each pancake into 3 equal parts.")
  (hint "How many parts does each friend get?"))
```

---

## Why it works

Each whole is cut into as many parts as there are people. Each person
gets 1 part from every whole.

So with $a$ wholes and $b$ people, each person gets $a$ parts, each
$1/b$. That is $a/b$.

5 wholes shared by 8 people: each gets $5/8$.

```check
(choice
  (ask "5 people share 4 sandwiches equally. Which way of sharing is right?")
  (right "Cut each sandwich into 5 parts. Each person gets 4 parts: 4/5")
  (wrong "Cut each sandwich into 4 parts. Each person gets 5 parts: 5/4"
    "4 sandwiches in fourths make only 16 parts, not enough for 5 parts each. Cut each sandwich into 5 parts, one per person: each gets 4 parts, so 4/5.")
  (wrong "Cut each sandwich into 5 parts. Each person gets 1 part: 1/5"
    "Each person gets 1 part from EACH sandwich. There are 4 sandwiches, so 4 parts: 4/5.")
  (hint "How many people? Cut each sandwich into that many parts."))
```

---

## More than 1 each

The same works when there are more wholes than people.

2 people share 3 pies. Cut each pie into 2 halves. Each person gets 1
half from each pie: $3/2$, which is $1 1/2$ pies.

```figure
(m5p3-share 70 30 180 34 3 2)
(text 160 180 "Person 1: 3 halves = 1 1/2 pies" 'centre 'body 'bold)
```

```check
(fraction
  (ask "4 children share 5 melons equally. How much does each child get?")
  (answer 5 4) (equivalent) (true "5 ÷ 4 = 5/4")
  (wrong-if (4 5) "There are more melons than children, so each child gets more than 1. Each gets 5 fourths.")
  (hint "Cut each melon into 4 parts.")
  (hint "Each child gets 1 part from each of the 5 melons."))
```

---

## Worked example

```example
(example
  (problem "6 friends share 5 pizzas equally. How much does each friend get?")
  (step "Cut each pizza into 6 equal parts.")
  (step "Each friend gets 1 part of each of the 5 pizzas.")
  (step "5 parts, each 1/6: 5/6 of a pizza.")
  (answer "Each friend gets 5/6 of a pizza."))
```

```example
(example
  (problem "3 people share 7 yards of rope equally. How much does each get?")
  (step "Cut each yard into 3 equal parts. Each person gets 1 part of each yard.")
  (step (fraction (ask "So each person gets how many yards?") (answer 7 3) (equivalent) (true "7 ÷ 3 = 7/3")
    (wrong-if (3 7) "There is more rope than people, so each gets more than 1 yard: 7 thirds.")))
  (answer "Each person gets 7/3 = 2 1/3 yards."))
```

---

## Practice

```check
(fraction
  (ask "8 students share 3 granola bars equally. How much does each get?")
  (answer 3 8) (equivalent) (true "3 ÷ 8 = 3/8")
  (wrong-if (8 3) "8/3 is more than 2 bars each, but there are only 3 bars for 8 students.")
  (wrong-if (1 8) "Each student gets 1 eighth from EACH of the 3 bars.")
  (hint "Cut each bar into 8 parts."))
```

```check
(fraction
  (ask "5 friends share 2 liters of juice equally. How many liters does each get?")
  (answer 2 5) (equivalent) (true "2 ÷ 5 = 2/5")
  (wrong-if (5 2) "That is 2 1/2 liters each, more than all the juice. Each gets less than 1 liter.")
  (hint "Cut each liter into 5 parts."))
```

---

```check
(fraction
  (ask "3 children share 10 crackers equally. How many crackers does each get?")
  (answer 10 3) (equivalent) (true "10 ÷ 3 = 10/3")
  (wrong-if (3 10) "There are more crackers than children. Each child gets more than 3 crackers.")
  (wrong-if (3 1) "3 each uses only 9 crackers. The 10th is shared too: 1/3 more each.")
  (hint "Each child gets 1 third of each of the 10 crackers."))
```

```check
(choice
  (ask "7 people share 4 cakes equally. Which is true?")
  (right "Each gets 4/7, less than 1 cake" (true "4/7 < 1"))
  (wrong "Each gets 7/4, more than 1 cake"
    "There are fewer cakes than people, so no one can get a whole cake. Each gets 4/7.")
  (wrong "They cannot share, since 4 is less than 7"
    "Cut each cake into 7 parts. Then each person gets 4 parts.")
  (hint "Are there more cakes or more people?"))
```

When $a$ wholes are shared equally by $b$ people, each person gets
$a/b$.

# Lecture

## Three pancakes, four friends

Four friends have three pancakes. They want to share them fairly. How
much does each friend get?

There are not enough pancakes for one each. So no friend gets a whole
pancake.

But each friend can still get a fair part. Let us find out how big.

```figure
(define (pal x y)
  (circle x y 6 'ink)
  (line x (+ y 6) x (+ y 26) 'ink 2)
  (line (- x 9) (+ y 14) (+ x 9) (+ y 14) 'ink 2)
  (line x (+ y 26) (- x 7) (+ y 40) 'ink 2)
  (line x (+ y 26) (+ x 7) (+ y 40) 'ink 2))
(still
  (for-range 0 3
    (lambda (i)
      (circle (+ 80 (* 80 i)) 70 30 'warm)
      (ring (+ 80 (* 80 i)) 70 30 'ink 1.5)))
  (for-range 0 4 (lambda (i) (pal (+ 64 (* 64 i)) 130))))
(if (>= (said) 1) (text 160 200 "not enough for 1 each" 'centre 'body))
(if (>= (said) 2) (text 160 224 "each gets less than 1" 'centre 'small 'bold))
```

---

## Cut each one

So cut each pancake into four equal parts. That is one part for each
friend.

The numbers show who gets which part. Every pancake has a part 1, a
part 2, a part 3 and a part 4.

```figure
(still (m5p3-share 40 30 240 34 3 4))
(if (>= (said) 1) (text 160 190 "1, 2, 3, 4 on every pancake" 'centre 'body))
```

---

## One part from each

Friend 1 gets the part marked 1 from each pancake. That is three parts.

Each part is one fourth of a pancake. So friend 1 gets three fourths of
a pancake.

Every friend gets the same. Watch the box move from friend to friend.

```figure
(still (m5p3-share 40 30 240 34 3 4))
(define k (if (>= (said) 2) (modulo (floor (seconds)) 4) 0))
(frame (+ 40 (* 60 k)) 24 60 128 'ink 3)
(text 160 180 (string-append "friend " (fmt (+ k 1) 0) ": 3 parts") 'centre 'body)
(if (>= (said) 1) (text 160 206 "3 parts, each 1/4: that is 3/4" 'centre 'body 'bold))
```

---

## Does it add up?

Always check a share. Four friends each get three fourths.

Three fourths, four times, is twelve fourths.

Twelve fourths is three wholes. That is just the three pancakes. Nothing
is lost, and nothing is extra.

```figure
(still
  (for-range 0 4
    (lambda (i)
      (frac-bar-at 70 (+ 24 (* 34 i)) 120 24 4 3 'cool)
      (text 60 (+ 41 (* 34 i)) (string-append "friend " (fmt (+ i 1) 0)) 'right 'small))))
(if (>= (said) 1) (text 250 80 "12 fourths" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 250 110 "= 3 wholes" 'centre 'body 'bold)
    (text 160 190 "4 shares of 3/4 make 3 pancakes" 'centre 'small)))
```

---

## A share is a division

This works for any fair share. Cut each whole into as many parts as
there are people. Each person gets one part from every whole.

The top number is how many wholes you share. The bottom number is how
many people share them.

So a fraction is a division. Three fourths is three divided by four.
Five pizzas shared by eight people is five eighths each.

```figure
(still (math 160 80 "3/4" 40))
(if (>= (said) 1)
  (begin
    (arrow 120 50 145 64 'ink 1.5)
    (text 115 46 "wholes" 'right 'small)
    (arrow 120 112 145 98 'ink 1.5)
    (text 115 120 "people" 'right 'small)))
(if (>= (said) 2)
  (begin
    (text 160 168 "3 divided by 4 = 3/4" 'centre 'body)
    (text 160 200 "5 divided by 8 = 5/8" 'centre 'body)))
```

---

## Do not flip it

A common slip is to flip the fraction. Three pancakes for four friends
is not four thirds.

Four thirds is more than a whole pancake each. But there are fewer
pancakes than friends. No one can get a whole one.

Here is a quick check. Fewer wholes than people means less than one
each.

```figure
(still
  (math 90 70 "3/4" 32)
  (math 230 70 "4/3" 32)
  (text 90 118 "right" 'centre 'small 'bold)
  (line 205 45 255 95 'bad 2)
  (line 205 95 255 45 'bad 2))
(if (>= (said) 1) (text 230 118 "more than 1" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 170 "fewer wholes than people:" 'centre 'body)
    (text 160 192 "less than 1 each" 'centre 'body 'bold)))
```

---

## More than one each

The same way works when there are more wholes than people. Two people
share three pies.

Cut each pie into two halves. Each person gets one half from each pie.
That is three halves.

Three halves is one and a half pies. There are more pies than people, so
each gets more than one.

```figure
(still (m5p3-share 70 30 180 34 3 2))
(if (>= (said) 1) (text 160 180 "person 1: 3 halves = 3/2" 'centre 'body))
(if (>= (said) 2) (text 160 206 "3/2 = 1 1/2 pies" 'centre 'body 'bold))
```

---

## One more, slowly

Six friends share five pizzas. How much does each get?

There are fewer pizzas than friends. So each gets less than one pizza.

Cut each pizza into six slices, one for each friend.

Each friend takes one slice from each of the five pizzas. That is five
slices, and each is one sixth.

So each friend gets five sixths of a pizza.

```figure
(define cut (>= (said) 2))
(for-range 0 5
  (lambda (i)
    (frac-circle (+ 40 (* 60 i)) 56 24 (if cut 6 1) (if (>= (said) 3) 1 0) 'warm)))
(if (= (said) 1) (text 160 130 "less than 1 each" 'centre 'body))
(if (>= (said) 3) (text 160 112 "friend 1: 1 slice from each" 'centre 'small))
(if (>= (said) 4)
  (begin
    (frac-circle 160 168 32 6 5 'warm)
    (math 250 175 "5/6" 26)))
```

---

## In short

When wholes are shared fairly, each share can be a fraction.

Cut each whole into as many parts as there are people. Each person gets
one part from every whole.

The wholes go on top, and the people go on the bottom. Next, you will
share some yourself.

```figure
(still (m5p3-share 40 20 240 30 3 4))
(text 160 140 "share 3 wholes among 4" 'centre 'body)
(if (>= (said) 1) (text 160 166 "1 part from every whole" 'centre 'body))
(if (>= (said) 2) (text 160 200 "3 divided by 4 = 3/4" 'centre 'body 'bold))
```
