# Equal jumps and groups

```lesson
(objective "Show a whole number times a unit fraction as equal jumps on a number line and as equal groups of bars.")
(standards "4.NF.B.4a" "4.NF.B.4b")
(minutes 20)
```

You can show a whole number times a fraction with jumps or with equal
groups.

$3 * (1/4)$ means 3 jumps of $1/4$. Start at 0 and jump 3 times. You
land on $3/4$.

```figure
(m4p3-line 30 290 110 1 4 'frac)
(m4p3-jumps 0 3 4 'warm)
(nl-mark (/ 3 4) 'warm)
(caption "3 × 1/4 = 3/4")
```

```check
(fraction
  (ask "You make 5 jumps of" (math "1/6") "from 0. Where do you land?")
  (answer 5 6) (equivalent) (true "5 * 1/6 = 5/6")
  (wrong-if (5 30) "Each jump is 1/6, so each one moves 1 sixth. 5 jumps reach 5 sixths.")
  (wrong-if (6 5) "That swaps the numbers. 5 jumps of 1/6 is 5 sixths.")
  (hint "Count sixths: 1/6, 2/6, ..."))
```

---

## Equal groups

$3 * (1/4)$ is also 3 equal groups, each $1/4$ of a bar. Put the pieces
together: $3/4$.

```figure
(m4p3-groups 20 40 86 30 3 1 4 14 'warm)
(math 160 120 "1/4 + 1/4 + 1/4 = 3/4" 20)
(frac-bar-at 70 160 180 30 4 3 'warm)
(caption "3 groups of 1/4 make 3/4.")
```

```check
(choice
  (ask "Which model shows" (math "4 * (1/5)") "?")
  (right "4 bars, each with 1 fifth shaded" (true "4 * 1/5 = 4/5"))
  (wrong "1 bar with 4 parts, 1 part shaded"
    "That shows 1/4. You need 4 groups of 1 fifth.")
  (wrong "5 bars, each with 1 fourth shaded"
    "That is 5 groups of 1/4. The groups are fifths, and there are 4.")
  (hint "4 groups. What is in each group?"))
```

---

## Groups of a fraction

The groups can hold more than 1 part. Move the sliders: the groups
each hold $a/5$.

```figure
(define n (slider 'n 1 4 2 "Groups" 1))
(define a (slider 'a 1 4 2 "Fifths each" 1))
(m4p3-groups 10 40 68 26 n a 5 8 'warm)
(math 160 140 (string-append (fmt n 0) " * (" (m4p3-s a 5) ") = " (m4p3-s (* n a) 5)) 22)
```

```check
(fraction
  (ask "3 groups, each" (math "2/5") ". How much in all?")
  (answer 6 5) (equivalent) (true "3 * 2/5 = 6/5")
  (wrong-if (6 15) "Each part is still a fifth. 3 groups of 2 fifths is 6 fifths.")
  (wrong-if (5 5) "You added 3 + 2. There are 3 groups of 2 fifths: 2 + 2 + 2.")
  (hint "2/5 + 2/5 + 2/5"))
```

---

## Worked example

```example
(example
  (problem "Show 4 × 1/3 on a number line.")
  (step "Cut each whole into thirds.")
  (step "Start at 0. Make 4 jumps of 1/3.")
  (answer "You land on 4/3, which is 1 1/3."))
```

```example
(example
  (problem "Find 2 × 3/8 with equal groups.")
  (step "2 bars, each with 3 eighths shaded.")
  (step (fraction (ask "How many eighths in all?")
    (answer 6 8) (equivalent) (true "2 * 3/8 = 6/8")
    (wrong-if (6 16) "The parts are eighths. Count them: 6 eighths.")))
  (answer "2 × 3/8 = 6/8."))
```

---

## Practice

```check
(fraction
  (ask "Find" (math "6 * (1/8)") ".")
  (answer 6 8) (equivalent) (true "6 * 1/8 = 6/8")
  (wrong-if (6 48) "Only the number of parts grows. Each part is still 1/8.")
  (hint "6 jumps of 1/8."))
```

```check
(fraction
  (ask "Find" (math "4 * (2/3)") ". Write it as a fraction.")
  (answer 8 3) (equivalent) (true "4 * 2/3 = 8/3")
  (wrong-if (8 12) "The parts are thirds. 4 groups of 2 thirds is 8 thirds.")
  (wrong-if (6 3) "You added 4 + 2. Make 4 groups of 2/3: 2 + 2 + 2 + 2.")
  (hint "2/3 + 2/3 + 2/3 + 2/3"))
```

So: a whole number times a fraction is equal jumps on a number line,
or equal groups of the fraction.

# Lecture

## Jumps you know

You already know equal jumps. Start at 0 and jump 4 at a time.

After 3 jumps, you land on 12. So 3 times 4 is 12.

Multiplying is making equal jumps. The first number says how many
jumps. The second says how long each jump is.

Today, each jump is a fraction.

```figure
(still (number-line 30 290 120 0 12 1 4))
(set! %nl (list 30 290 120 0 12))
(define k (if (>= (said) 1) 3 (min 3 (floor (modulo (seconds) 5)))))
(for-range 0 k (lambda (i) (nl-jump (* 4 i) (* 4 (+ i 1)) 'warm "+4")))
(if (>= (said) 1)
  (begin
    (nl-mark 12 'warm)
    (math 160 180 "3 * 4 = 12" 24)))
(if (>= (said) 2) (text 160 212 "how many jumps, how long each" 'centre 'small 'bold))
```

---

## Jumps of 1 fourth

Now cut the line from 0 to 1 into 4 equal parts. Each part is 1
fourth.

Make 3 jumps of 1 fourth from 0. One, two, three.

You land on 3 fourths. So $3 * (1/4) = 3/4$.

```say
(say "You land on 3 fourths. So 3 times 1 fourth equals 3 fourths.")
```

The jumps count the fourths for you. 3 jumps, 3 fourths.

```figure
(still (m4p3-line 30 290 110 1 4 'frac))
(set! %nl (list 30 290 110 0 1))
(define k (if (>= (said) 2) 3 (if (>= (said) 1) (min 3 (floor (modulo (seconds) 5))) 0)))
(m4p3-jumps 0 k 4 'warm)
(if (>= (said) 2)
  (begin
    (nl-mark (/ 3 4) 'warm)
    (math 160 200 "3 * (1/4) = 3/4" 24)))
```

---

## Equal groups

There is a second picture for the same thing. Take 3 bars, all the
same size.

In each bar, shade 1 fourth. That makes 3 equal groups of 1 fourth.

Now put the shaded pieces together in one bar. They fill 3 fourths of
it.

Jumps or groups, you get the same answer: 3 fourths.

```figure
(still (m4p3-groups 20 40 86 30 3 0 4 14 'warm))
(if (>= (said) 1) (m4p3-groups 20 40 86 30 3 1 4 14 'warm))
(if (>= (said) 1) (math 160 112 "1/4 + 1/4 + 1/4" 20))
(if (>= (said) 2) (frac-bar-at 70 140 180 30 4 3 'warm))
(if (>= (said) 3) (math 160 210 "3 * (1/4) = 3/4" 22))
```

---

## Past one whole

Jumps can go past 1. Try 4 times 1 third.

Cut each whole into thirds. Then make 4 jumps of 1 third from 0.

The third jump lands right on 1. The fourth jump goes 1 third past it.

So 4 times 1 third is 4 thirds. That is 1 and 1 third.

```figure
(still (m4p3-line 30 290 110 2 3 'whole))
(set! %nl (list 30 290 110 0 2))
(define k (if (>= (said) 2) 4 (if (>= (said) 1) (min 4 (floor (modulo (seconds) 6))) 0)))
(m4p3-jumps 0 k 3 'warm)
(if (>= (said) 2) (nl-mark 1 'cool))
(if (>= (said) 3)
  (begin
    (nl-mark (/ 4 3) 'warm)
    (math 160 190 "4 * (1/3) = 4/3 = 1 1/3" 22)))
```

---

## Groups with more in them

A group can hold more than one part. Look at 3 times 2 fifths.

That is 3 bars, each with 2 fifths shaded.

Count the shaded fifths: 2, 4, 6. That is 6 fifths.

So $3 * (2/5) = 6/5$. That is more than 1 whole.

```say
(say "So 3 times 2 fifths equals 6 fifths. That is more than 1 whole.")
```

```figure
(still (m4p3-groups 20 40 80 30 3 0 5 10 'warm))
(if (>= (said) 1) (m4p3-groups 20 40 80 30 3 2 5 10 'warm))
(if (>= (said) 2)
  (begin
    (text 60 92 "2" 'centre 'body 'bold)
    (text 150 92 "4" 'centre 'body 'bold)
    (text 240 92 "6" 'centre 'body 'bold)))
(if (>= (said) 3)
  (begin
    (m4p3-wholes 70 115 180 24 6 5 'warm)
    (math 160 205 "3 * (2/5) = 6/5" 22)))
```

---

## Two slips

Here is a slip. Some people add 3 and 2, and get 5 fifths.

But 5 fifths is only 1 whole. The groups hold 2, plus 2, plus 2
fifths. That is not 3 plus 2.

Others multiply the bottom too, and get 6 fifteenths. But the parts are
still fifths. Making groups does not cut them smaller.

So ask yourself two things. How many groups? And what is in each one?

```figure
(math 40 44 "5/5" 16)
(frac-bar-at 70 25 200 24 5 5 'bad)
(if (>= (said) 1) (text 170 70 "only 1 whole" 'centre 'small))
(if (>= (said) 2)
  (begin
    (math 40 104 "6/15" 16)
    (frac-bar-at 70 85 200 24 15 6 'bad)
    (text 170 130 "the parts got smaller" 'centre 'small)
    (math 40 164 "6/5" 16)
    (frac-bar-at 70 145 98 24 5 5 'good)
    (frac-bar-at 172 145 98 24 5 1 'good)))
(if (>= (said) 3) (text 160 205 "how many groups? what is in each?" 'centre 'small 'bold))
```

---

## An example, slowly

Let's find 2 times 3 eighths, slowly, on a number line.

First, cut the line from 0 to 1 into eighths.

Each jump is 3 eighths long. The first jump lands on 3 eighths.

The second jump goes 3 eighths more. It lands on 6 eighths.

So 2 times 3 eighths is 6 eighths. Check it: 3 plus 3 is 6, and the
parts are still eighths.

```figure
(still (m4p3-line 30 290 110 1 8 'frac))
(set! %nl (list 30 290 110 0 1))
(if (>= (said) 2) (nl-jump 0 (/ 3 8) 'warm "3/8"))
(if (>= (said) 3)
  (begin
    (nl-jump (/ 3 8) (/ 6 8) 'warm "3/8")
    (nl-mark (/ 6 8) 'warm)))
(if (>= (said) 4) (math 160 200 "2 * (3/8) = 6/8" 24))
```

---

## A frog's hops

Equal jumps happen in real life. A frog named Pip hops 1 third of a
meter each time.

Pip makes 7 hops, all the same length. How far does Pip go?

That is 7 times 1 third of a meter. Count the jumps on the line: 7
thirds.

7 thirds is 2 wholes and 1 third more. So Pip goes 2 and 1 third
meters.

```figure
(still
  (m4p3-line 30 290 110 3 3 'whole)
  (text 160 160 "meters" 'centre 'small))
(set! %nl (list 30 290 110 0 3))
(define k (if (>= (said) 3) 7 (if (>= (said) 1) (min 7 (floor (modulo (seconds) 10))) 0)))
(m4p3-jumps 0 k 3 'warm)
(circle (nl-x (/ k 3)) 104 5 'good)
(if (>= (said) 2) (text 160 190 (string-append (fmt k 0) " hops") 'centre 'small))
(if (>= (said) 3) (math 160 212 "7 * (1/3) = 7/3 = 2 1/3" 20))
```

---

## In short

A whole number times a fraction is equal jumps on a number line.

It is also equal groups. Put the groups together and count the parts.

The number of parts grows. The size of each part stays the same.

```figure
(still (math 160 60 "3 * (2/5) = 6/5" 26))
(text 160 100 "equal jumps" 'centre 'body)
(if (>= (said) 1) (text 160 130 "equal groups" 'centre 'body))
(if (>= (said) 2) (text 160 190 "same size parts, more of them" 'centre 'body 'bold))
```
