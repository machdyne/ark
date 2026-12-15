# Ratios

```lesson
(objective "Read and write a ratio and simplify it.")
(minutes 20)
(keywords "ratio")
```

Mixing paint, diluting a cleaner or staffing a shift: a ratio says how
much of one thing there is for each amount of another.

A **ratio** compares two amounts by how many parts of each. It is
written with a colon: 2 : 3, said "2 to 3". A drink of 1 part juice to
4 parts water has juice and water in the ratio 1 : 4.

Order matters: juice to water is 1 : 4, but water to juice is 4 : 1.

```figure
(define a (slider 'a 1 5 2 "First" 1))
(define b (slider 'b 1 5 3 "Second" 1))
(nu1-strip 20 80 280 50 a b 'warm 'cool)
(text 160 170 (string-append (fmt a 0) " : " (fmt b 0)) 'centre 'big 'bold)
(caption "The first amount left, the second right.")
```

```check
(choice
  (ask "A cleaner is mixed with 1 cap of soap to 10 caps of water. What is the ratio of water to soap?")
  (right "10 : 1")
  (wrong "1 : 10" "1 : 10 is soap to water. The question asks for water first, so the ratio is 10 : 1.")
  (wrong "1 : 11" "11 is the total number of caps. The ratio compares water (10) to soap (1).")
  (hint "Write the amount of water first."))
```

---

## A ratio is not a fraction of the whole

In 1 : 4, there are 1 + 4 = 5 parts in all. So the juice is $1/5$ of
the drink, not $1/4$.

```check
(fraction
  (ask "Paint is mixed 2 parts blue to 3 parts white. What fraction of the paint is blue?")
  (answer 2 5)
  (wrong-if (2 3) "2/3 compares blue with white. Out of the whole mix, there are 2 + 3 = 5 parts, so blue is 2/5.")
  (wrong-if (3 5) "3/5 is the white part. Blue is 2 of the 5 parts.")
  (hint "How many parts are there in all?"))
```

---

## Simplifying a ratio

Like a fraction, a ratio can be simplified: divide both numbers by the
same number. 6 : 9 is 2 : 3 (divide both by 3). It is the same mix,
just smaller.

```example
(example
  (problem "A shop has 12 staff on days and 8 on nights. Write the ratio of day staff to night staff in its simplest form.")
  (step "Day to night: 12 : 8.")
  (step "4 goes into 12 and 8. Divide both by 4.")
  (answer "3 : 2"))
```

```example
(example
  (problem "A class has 15 women and 10 men. Write the ratio of women to men in its simplest form.")
  (step "Women to men: 15 : 10.")
  (step (choice (ask "Divide both by 5. What is the ratio?") (right "3 : 2" (true "15/5 = 3") (true "10/5 = 2"))
    (wrong "2 : 3" "Keep the order of the question: women first. 15 ÷ 5 = 3 women to 10 ÷ 5 = 2 men.")
    (wrong "5 : 1" "5 is the number you divide by. 15 ÷ 5 = 3 and 10 ÷ 5 = 2: 3 : 2.")))
  (answer "3 : 2"))
```

---

## Practice

```check
(choice
  (ask "Simplify 20 : 30.")
  (right "2 : 3")
  (wrong "20 : 30" "That is right but not simplest: 10 goes into both.")
  (wrong "3 : 2" "Keep the order: 20 first. 20 ÷ 10 = 2, 30 ÷ 10 = 3.")
  (hint "10 goes into both."))
```

```check
(choice
  (ask "A recipe uses 3 eggs for every 1 bag of flour. Which mix is in the same ratio?")
  (right "6 eggs, 2 bags of flour" (true "6/2 = 3/1"))
  (wrong "4 eggs, 2 bags of flour" (false "4/2 = 3/1") "Adding 1 to each does not keep the ratio. For 2 bags you need 2 times 3 = 6 eggs.")
  (wrong "3 eggs, 3 bags of flour" "That is 1 egg for each bag. The ratio was 3 eggs for each bag.")
  (hint "Multiply both numbers by the same amount."))
```

```check
(fraction
  (ask "A team has 4 managers and 16 others. What fraction of the team are managers?")
  (answer 1 5) (equivalent)
  (wrong-if (1 4) "1/4 compares managers with others (4 : 16). The whole team is 20 people, and 4 of 20 is 1/5.")
  (hint "How many people in the whole team?"))
```

A ratio compares parts in order, a : b; divide both by the same number
to simplify it, and add the parts to find the whole.

# Lecture

## One thing for each of another

Mixing paint, diluting a cleaner, staffing a shift. Each time, what
matters is how much of one thing there is for each amount of another.

A ratio says exactly that. It compares two amounts by how many parts
of each there are.

We write it with a colon between the two numbers. We say it with the
word to: this one is 2 to 3, two parts of the first for every three of
the second.

```figure
(still (nu1-strip 40 60 240 50 2 3 'warm 'cool))
(if (>= (said) 1)
  (begin
    (text 88 132 "first" 'centre 'small)
    (text 208 132 "second" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 172 "2 : 3" 'centre 'big 'bold)
    (text 160 198 "said: 2 to 3" 'centre 'small)))
```

---

## Juice and water

A drink made with 1 part juice to 4 parts water has juice and water in
the ratio 1 to 4.

A part can be any size you like: a cup, a glass, a jug. What matters
is that every part is the same size.

With a cup, that is 1 cup of juice and 4 cups of water. With a jug, it
is 1 jug and 4 jugs. The drink tastes the same either way.

```figure
(still
  (nu1-strip 40 54 240 44 1 4 'warm 'cool)
  (text 64 116 "juice" 'centre 'small)
  (text 184 116 "water" 'centre 'small)
  (text 160 150 "1 : 4" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 180 "a part: any size, all equal" 'centre 'small))
(if (>= (said) 2) (text 160 206 "1 cup to 4 cups, or 1 jug to 4 jugs" 'centre 'small))
```

---

## Order matters

The order of a ratio matters. Juice to water is 1 to 4. Water to juice
is 4 to 1.

Both describe the same drink. But the first number must belong to the
first thing named.

A bottle of cleaner says 1 cap of soap to 10 caps of water. If you are
asked for water to soap, the answer is 10 to 1. The amount named first
goes first.

```figure
(still
  (text 60 60 "juice : water" 'left 'body)
  (text 260 60 "1 : 4" 'right 'body 'bold)
  (text 60 88 "water : juice" 'left 'body)
  (text 260 88 "4 : 1" 'right 'body 'bold))
(if (>= (said) 1) (text 160 118 "first named, first written" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 60 156 "soap : water" 'left 'body)
    (text 260 156 "1 : 10" 'right 'body)
    (text 60 184 "water : soap" 'left 'body)
    (text 260 184 "10 : 1" 'right 'body 'bold)))
```

---

## Count the parts in all

Here is a trap. In a drink of 1 to 4, how much of the drink is juice?

Add the parts: 1 and 4 make 5 parts in all. The juice is 1 of those 5:
one fifth of the drink.

It is not one quarter. The 4 counts only the water, not the whole
drink. A ratio compares a part with a part. A fraction compares a part
with the whole.

```figure
(still
  (nu1-strip 40 54 240 44 1 4 'warm 'cool)
  (text 64 116 "juice" 'centre 'small)
  (text 184 116 "water" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 146 "1 + 4 = 5 parts in all" 'centre 'small)
    (math 110 186 "1/5" 24)))
(if (>= (said) 2) (text 220 192 "not 1/4" 'centre 'body 'bold))
```

---

## Paint, slowly

Paint is mixed 2 parts blue to 3 parts white. What fraction of the
paint is blue?

First, add the parts: 2 and 3 make 5.

Blue is 2 of those 5 parts. So the paint is two fifths blue, and three
fifths white.

The slip is to say two thirds. That compares blue with white, not blue
with the whole tin.

```figure
(still
  (nu1-strip 40 50 240 44 2 3 'warm 'paper)
  (text 88 112 "blue" 'centre 'small)
  (text 208 112 "white" 'centre 'small))
(if (>= (said) 1) (text 160 138 "2 + 3 = 5 parts" 'centre 'small))
(if (>= (said) 2)
  (begin
    (math 88 174 "2/5" 22)
    (math 208 174 "3/5" 22)))
(if (>= (said) 3) (text 160 212 "not 2/3" 'centre 'body 'bold))
```

---

## A bigger batch

A recipe uses 3 eggs for every 1 bag of flour. To make twice as much,
double both: 6 eggs and 2 bags.

That is the same ratio. There are still 3 eggs for each bag.

A common mistake is to add the same number to both. But 4 eggs and 2
bags is only 2 eggs for each bag. The mix has changed.

```figure
(define (egg x y) (ring x y 8 'ink 1.5))
(define (bag x y) (frame x (- y 13) 20 26 'ink 1.5))
(define (group x y) (begin (egg (+ x 8) y) (egg (+ x 28) y) (egg (+ x 48) y) (bag (+ x 62) y)))
(still
  (group 40 70)
  (text 280 74 "3 : 1" 'right 'body)
  (group 40 130)
  (group 140 130)
  (text 280 134 "6 : 2" 'right 'body))
(if (>= (said) 1) (text 160 104 "still 3 eggs for each bag" 'centre 'small))
(if (>= (said) 2)
  (begin
    (egg 48 188) (egg 68 188) (egg 88 188) (egg 108 188)
    (bag 122 188) (bag 148 188)
    (text 280 192 "4 : 2" 'right 'body)
    (text 160 214 "only 2 eggs for each bag" 'centre 'tiny)))
```

---

## Simplifying

Like a fraction, a ratio can be made simpler. Divide both numbers by
the same number.

Take 6 to 9. Three goes into both, so divide each by 3. That gives 2
to 3.

Look at the two strips. The shares line up exactly. It is the same
mix, just written with smaller numbers.

```figure
(still
  (text 210 46 "6 : 9" 'centre 'body 'bold)
  (nu1-strip 40 54 240 36 6 9 'warm 'paper))
(if (>= (said) 1)
  (begin
    (text 290 118 "divide both by 3" 'right 'small)
    (text 210 144 "2 : 3" 'centre 'body 'bold)
    (nu1-strip 40 152 240 36 2 3 'warm 'paper)))
(if (>= (said) 2)
  (begin
    (line 136 54 136 196 'ink 2)
    (text 160 214 "the same mix" 'centre 'small 'bold)))
```

---

## Staff on shifts

Here is one slowly. A shop has 12 staff on days and 8 on nights. What
is the ratio of day staff to night staff, as simply as possible?

Days first, as the question asks: 12 to 8.

Find a number that goes into both. Four goes into 12 and into 8.
Divide each by 4, and you get 3 to 2.

So for every 3 people on days, there are 2 on nights. A class of 15
women and 10 men works the same way: divide by 5, and it is 3 to 2
again.

```figure
(still (text 160 50 "day : night" 'centre 'small))
(if (>= (said) 1) (text 160 80 "12 : 8" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 108 "divide both by 4" 'centre 'small)
    (text 160 138 "3 : 2" 'centre 'big 'bold)))
(if (>= (said) 3)
  (begin
    (text 160 180 "women : men = 15 : 10" 'centre 'small)
    (text 160 200 "divide by 5: 3 : 2" 'centre 'small)))
```

---

## In short

A ratio compares two amounts, part with part, in the order they are
named.

Add the parts to find the whole. To simplify a ratio, or to scale a
recipe up, do the same to both numbers.

Next, the practice: mixes, recipes and teams.

```figure
(still
  (nu1-strip 40 50 240 40 2 3 'warm 'cool)
  (text 160 120 "2 : 3" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 160 "2 + 3 = 5 parts in all" 'centre 'small)
    (text 160 182 "same to both numbers" 'centre 'small 'bold)))
```
