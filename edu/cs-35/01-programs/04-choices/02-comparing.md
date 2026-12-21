# Comparing

```lesson
(objective "Compare numbers with =, <, >, <>, <= and >= in a condition.")
(standards "1B-AP-10")
(minutes 20)
```

In this lesson you compare numbers in a condition.

A condition can ask more than "is it equal?". BASIC has 6 ways to
compare:

| Sign | Means | True for A = 5 |
|---|---|---|
| = | is equal to | A = 5 |
| < | is less than | A < 9 |
| > | is greater than | A > 2 |
| <> | is not equal to | A <> 4 |
| <= | is less than or equal to | A <= 5 |
| >= | is greater than or equal to | A >= 5 |

In math, "not equal" is an = sign with a line through it. A keyboard
has no such sign. So BASIC writes <>: less than or greater than.

```check
(choice
  (ask "A holds 6. Which condition is true?")
  (right "A > 4")
  (wrong "A < 4"
    "< means less than. 6 is not less than 4, so A < 4 is false.")
  (wrong "A = 4"
    "A holds 6, not 4, so A = 4 is false.")
  (hint "6 is greater than 4."))
```

```sources
(source "Machdyne BASIC 1 reference (sw/ext/basic/docs/basic1.md), section 4")
```

---

## The open side

The open side of < and > faces the bigger number. A < 9 says A is
smaller than 9.

```basic
10 INPUT "SCORE"; S
20 IF S < 10 THEN PRINT "TRY AGAIN"
30 IF S >= 10 THEN PRINT "YOU WIN"
```

```check
(choice
  (ask "You type 10. What does this program show?")
  (right "YOU WIN")
  (wrong "TRY AGAIN"
    "10 is not less than 10, so S < 10 is false. But 10 >= 10 is true, because >= counts equal too.")
  (wrong "Both lines"
    "S cannot be less than 10 and at least 10 at the same time. Only one condition is true.")
  (hint ">= means greater than or equal to."))
```

---

## Equal counts or not

< and > are false when the numbers are equal. <= and >= are true when
they are equal.

| A is 5 | A < 5 | A <= 5 |
|---|---|---|
| is it true? | false | true |

```check
(choice
  (ask "B holds 3. Is B <= 3 true or false?")
  (right "True")
  (wrong "False"
    "<= means less than or equal to. B is equal to 3, so B <= 3 is true.")
  (hint "Is B equal to 3?"))
```

---

## Not equal

```basic
10 INPUT "HOW MANY PETS"; P
20 IF P <> 0 THEN PRINT "SAY HI TO THEM"
```

`P <> 0` is true for every number but 0.

```check
(choice
  (ask "You type 2. Is P <> 0 true or false?")
  (right "True: 2 is not equal to 0")
  (wrong "False: 2 is not 0"
    "<> asks \"is it not equal?\". 2 is not equal to 0, so the answer is yes: true.")
  (hint "<> means not equal."))
```

---

## Worked example

```example
(example
  (problem "A ride needs you to be at least 48 inches tall. Write a line that prints YOU CAN RIDE.")
  (step "Keep the height in H.")
  (step "At least 48 means 48 or more: H >= 48.")
  (step "IF H >= 48 THEN PRINT \"YOU CAN RIDE\"")
  (answer "IF H >= 48 THEN PRINT \"YOU CAN RIDE\""))
```

```example
(example
  (problem "Print COLD when T is less than 10.")
  (step "Less than 10 is T < 10.")
  (step (choice (ask "Which line is it?")
    (right "IF T < 10 THEN PRINT \"COLD\"")
    (wrong "IF T > 10 THEN PRINT \"COLD\"" "> means greater than. Less than is <.")
    (wrong "IF T <= 10 THEN PRINT \"COLD\"" "<= is true for 10 too. 10 is not less than 10.")))
  (answer "IF T < 10 THEN PRINT \"COLD\""))
```

---

## Practice

```check
(choice
  (ask "X holds 7. Which condition is false?")
  (right "X <> 7")
  (wrong "X >= 7"
    ">= is true when X is equal to 7, and it is.")
  (wrong "X > 1"
    "7 is greater than 1, so this one is true.")
  (wrong "X < 8"
    "7 is less than 8, so this one is true.")
  (hint "One of them says X is not 7."))
```

```check
(number
  (ask "Which whole number N makes both N > 4 and N < 6 true?")
  (answer 5)
  (wrong-if 4 "N > 4 is false for 4: 4 is not greater than 4.")
  (wrong-if 6 "N < 6 is false for 6: 6 is not less than 6.")
  (hint "It is bigger than 4 and smaller than 6."))
```

---

```try
(try (app "basic")
  (task "In BASIC, type NEW. Type the SCORE program above. Run it 3 times, and type 9, 10 and 11. Come back.")
  (check (number
    (ask "For how many of the 3 numbers did it show YOU WIN?")
    (answer 2)
    (explain "10 and 11 are greater than or equal to 10. 9 is not.")
    (wrong-if 1 ">= counts equal too, so 10 wins as well as 11.")
    (hint "Which of 9, 10 and 11 are >= 10?"))))
```

So: =, <, >, <>, <= and >= compare numbers, and each comparison is true or false.

# Lecture

## Six questions

In the last lesson, a condition asked: is N equal to 7? But a condition can ask more than that.

BASIC has six ways to compare two numbers. Here they all are.

Each one asks a question. The answer is always true or false.

```figure
(if (= (said) 0) (text 160 110 "N = 7 ?" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 60 40 "=" 'centre 'body 'bold)
    (text 100 40 "is equal to" 'small)
    (text 60 64 "<" 'centre 'body 'bold)
    (text 100 64 "is less than" 'small)
    (text 60 88 ">" 'centre 'body 'bold)
    (text 100 88 "is greater than" 'small)
    (text 60 112 "<>" 'centre 'body 'bold)
    (text 100 112 "is not equal to" 'small)
    (text 60 136 "<=" 'centre 'body 'bold)
    (text 100 136 "less than or equal to" 'small)
    (text 60 160 ">=" 'centre 'body 'bold)
    (text 100 160 "greater than or equal to" 'small)))
(if (>= (said) 2) (text 160 205 "each one: true or false" 'centre 'body 'bold))
```

---

## Less than, greater than

Say A holds 5. A less than 9 asks: is A smaller than 9? Yes. 5 is less than 9, so it is true.

A greater than 2 asks: is A bigger than 2? Yes, so that is true too.

On a number line, smaller numbers are to the left. Bigger numbers are to the right.

```figure
(still
  (line 30 110 290 110 'ink 1.5)
  (for-range 0 11
    (lambda (i)
      (line (+ 30 (* 26 i)) 105 (+ 30 (* 26 i)) 115 'ink 1)
      (text (+ 30 (* 26 i)) 132 (cs1-n i) 'centre 'small)))
  (circle 160 110 6 'warm)
  (text 160 94 "A" 'centre 'body 'bold))
(ring 264 110 9 'ink 1.5)
(text 160 170 "A < 9 : true" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (ring 82 110 9 'ink 1.5)
    (text 160 196 "A > 2 : true" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 40 60 "smaller" 'small)
    (text 280 60 "bigger" 'right 'small)))
```

---

## The open side

How do you tell less than from greater than? Look at the open side of the sign.

The open side always faces the bigger number. In A less than 9, it opens toward the 9. And 9 is the bigger number.

The pointed side faces the smaller one. Mixing up the two signs is a very common mistake. So check the open side each time.

```figure
(still
  (text 100 100 "A" 'centre 'big 'bold)
  (path '(180 72 140 90 180 108) 'ink 3)
  (text 220 100 "9" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 200 44 "open side" 'centre 'small)
    (arrow 200 50 184 70 'ink 1.5)
    (text 220 140 "bigger" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 100 140 "smaller" 'centre 'body)
    (text 160 200 "check the open side" 'centre 'body 'bold)))
```

---

## Not equal

In math, not equal is an equals sign with a line through it. But a keyboard has no such sign.

So BASIC writes a less-than sign and then a greater-than sign: less than or greater than. That means not equal.

Look at this line: IF P is not equal to 0, THEN PRINT SAY HI TO THEM. Here P is how many pets you have.

P not equal to 0 is true for every number except 0. Type 2, and it is true. Type 0, and it is false.

```figure
(still
  (line 60 62 100 62 'ink 2.5)
  (line 60 76 100 76 'ink 2.5)
  (line 90 52 70 86 'ink 2.5)
  (text 80 110 "in math" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 210 78 "<>" 'centre 'big 'bold)
    (text 210 110 "in BASIC" 'centre 'small)))
(if (>= (said) 2) (text 160 150 "IF P <> 0 THEN PRINT \"SAY HI TO THEM\"" 'centre 'small))
(if (>= (said) 3)
  (begin
    (text 85 190 "P is 2: true" 'centre 'small 'bold)
    (text 235 190 "P is 0: false" 'centre 'small 'bold)))
```

---

## Does equal count?

Here is the trickiest part. Say A is 5. Is A less than 5?

No! 5 is not less than 5. They are equal. So A less than 5 is false.

But A less than or equal to 5 is true. The equals sign in it means that equal counts too.

The same goes for greater than. A greater than 5 is false. But A greater than or equal to 5 is true.

```figure
(still (text 160 40 "A is 5" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 70 90 "A < 5" 'body)
    (text 250 90 "false" 'right 'body)))
(if (>= (said) 2)
  (begin
    (text 70 120 "A <= 5" 'body)
    (text 250 120 "true" 'right 'body 'bold)))
(if (>= (said) 3)
  (begin
    (text 70 160 "A > 5" 'body)
    (text 250 160 "false" 'right 'body)
    (text 70 190 "A >= 5" 'body)
    (text 250 190 "true" 'right 'body 'bold)))
```

---

## A score program

Here is a program that uses two of these. Line ten asks for your score, and keeps it in S.

Line twenty says: IF S is less than 10, THEN PRINT TRY AGAIN.

Line thirty says: IF S is greater than or equal to 10, THEN PRINT YOU WIN.

Type 9, and you see TRY AGAIN. Type 11, and you see YOU WIN.

```figure
(still (text 16 40 "10 INPUT \"SCORE\"; S" 'small))
(if (>= (said) 1) (text 16 62 "20 IF S < 10 THEN PRINT \"TRY AGAIN\"" 'small))
(if (>= (said) 2) (text 16 84 "30 IF S >= 10 THEN PRINT \"YOU WIN\"" 'small))
(if (>= (said) 3)
  (begin
    (text 85 140 "type 9" 'centre 'small)
    (text 85 166 "TRY AGAIN" 'centre 'body 'bold)
    (text 235 140 "type 11" 'centre 'small)
    (text 235 166 "YOU WIN" 'centre 'body 'bold)))
```

---

## Exactly 10

What if you type exactly 10? This is where people slip.

Is 10 less than 10? No. So line twenty prints nothing.

Is 10 greater than or equal to 10? Yes, because equal counts. So you see YOU WIN.

Every number makes just one of these two conditions true. So you always see one line, never both.

```figure
(still (text 160 40 "S is 10" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 60 90 "10 < 10" 'body)
    (text 260 90 "false" 'right 'body)))
(if (>= (said) 2)
  (begin
    (text 60 125 "10 >= 10" 'body)
    (text 260 125 "true" 'right 'body 'bold)
    (text 160 168 "YOU WIN" 'centre 'big 'bold)))
(if (>= (said) 3) (text 160 205 "one or the other, never both" 'centre 'small))
```

---

## An example, slowly

Let's write one together. A ride needs you to be at least 48 inches tall. The program should print YOU CAN RIDE.

First, keep the height in H.

At least 48 means 48 or more. So 48 itself is fine. The condition is H greater than or equal to 48.

The line is: IF H is greater than or equal to 48, THEN PRINT YOU CAN RIDE. With greater than alone, someone exactly 48 inches tall could not ride!

```figure
(still (text 160 40 "at least 48 inches" 'centre 'body 'bold))
(if (= (said) 1) (text 160 105 "the height goes in H" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 105 "H >= 48" 'centre 'big 'bold)
    (line 40 150 280 150 'ink 1.5)
    (for-range 0 9
      (lambda (i)
        (line (+ 40 (* 30 i)) 145 (+ 40 (* 30 i)) 155 'ink 1)
        (text (+ 40 (* 30 i)) 172 (cs1-n (+ 44 i)) 'centre 'small)))
    (line 160 150 280 150 'ink 4)
    (circle 160 150 5 'warm)))
(if (>= (said) 3) (text 160 205 "IF H >= 48 THEN PRINT \"YOU CAN RIDE\"" 'centre 'small 'bold))
```

---

## Words into signs

When you write a condition, listen for the words. Less than means the less-than sign. More than means the greater-than sign.

At least means greater than or equal to. At most means less than or equal to.

And not equal to means the less-than and greater-than signs together.

```figure
(still
  (text 50 50 "less than" 'body)
  (text 250 50 "<" 'centre 'big 'bold)
  (text 50 80 "more than" 'body)
  (text 250 80 ">" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 50 110 "at least" 'body)
    (text 250 110 ">=" 'centre 'big 'bold)
    (text 50 140 "at most" 'body)
    (text 250 140 "<=" 'centre 'big 'bold)))
(if (>= (said) 2)
  (begin
    (text 50 170 "not equal to" 'body)
    (text 250 170 "<>" 'centre 'big 'bold)))
```

---

## In short

BASIC has six ways to compare numbers. Each comparison is true or false.

The open side of the sign faces the bigger number.

Less than and greater than are false when the numbers are equal. Add an equals sign, and equal counts too.

Next, you will try these comparisons yourself.

```figure
(still (text 160 50 "=  <  >  <>  <=  >=" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 100 "the open side faces the bigger number" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 140 "5 < 5 is false" 'centre 'body)
    (text 160 166 "5 <= 5 is true" 'centre 'body 'bold)))
```
