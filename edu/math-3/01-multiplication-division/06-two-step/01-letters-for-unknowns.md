# Letters for unknown numbers

```lesson
(objective "Write an equation for a word problem with a letter standing for the unknown number.")
(standards "3.OA.D.8")
(minutes 20)
```

You can use a letter in place of a number you do not know yet.

So far you wrote ? for an unknown number. You can also write a letter.
Any letter will do. Often people pick one that reminds them of the
story, like $b$ for books.

These say the same thing:

$$ 4 × n = 28 $$

4 × ? = 28. Here $n$ stands for the number that makes the equation
true. $n$ is 7, because 4 × 7 = 28.

```check
(number
  (ask "6 × n = 42. What number is n?")
  (answer 7) (from "42 / 6") (true "6 * 7 = 42")
  (wrong-if 36 "36 is 42 - 6. n is the number that, times 6, makes 42.")
  (wrong-if 48 "48 is 42 + 6. Think: 6 times what is 42?")
  (hint "6 × ? = 42"))
```

---

## A letter in a story

Lily has some marbles. She gets 15 more. Now she has 40. How many did
she have at first?

Let $m$ be the marbles she had at first. Then

$$ m + 15 = 40 $$

```check
(number
  (ask "m + 15 = 40. What is m?")
  (answer 25) (from "40 - 15") (true "25 + 15 = 40")
  (wrong-if 55 "55 is 40 + 15. m plus 15 makes 40, so m is less than 40: 40 - 15.")
  (hint "What number plus 15 makes 40?"))
```

---

## Write the equation

To write an equation for a story:

1. Choose a letter for the number you do not know.
2. Write what the story does with the numbers.
3. Put the total on the other side of the = sign.

```check
(choice
  (ask "There are 5 vans. Each van holds the same number of children, c. There are 35 children in all. Which equation fits?")
  (right "5 × c = 35")
  (wrong "5 + c = 35"
    "Each van holds c children, and there are 5 vans: that is 5 groups of c. Equal groups mean ×, not +.")
  (wrong "35 × 5 = c"
    "35 is the total. It belongs alone on one side: 5 groups of c make 35.")
  (hint "5 equal groups of c."))
```

---

## Worked example

```example
(example
  (problem "Ben had 52 cards. He gave some away. Now he has 30. Write an equation and find how many he gave away.")
  (step "Let g be the cards he gave away.")
  (step "He started with 52, took away g, and has 30: 52 - g = 30.")
  (step "52 minus what is 30? 52 - 22 = 30, so g = 22.")
  (answer "52 - g = 30, and g = 22."))
```

```example
(example
  (problem "Some pencils are shared by 4 children. Each gets 6. Write an equation and find the total.")
  (step "Let p be the total number of pencils.")
  (step "p shared by 4 gives 6 each: p ÷ 4 = 6.")
  (step (number (ask "What is p?") (answer 24) (from "4 * 6") (true "24 / 4 = 6")
    (wrong-if 10 "10 is 4 + 6. The total is shared into 4 groups of 6: 4 × 6.")))
  (answer "p ÷ 4 = 6, and p = 24."))
```

---

## Practice

```check
(number
  (ask "k - 18 = 50. What is k?")
  (answer 68) (from "50 + 18") (true "68 - 18 = 50")
  (wrong-if 32 "32 is 50 - 18. But k minus 18 is 50, so k is more than 50: 50 + 18.")
  (hint "What number take away 18 leaves 50?"))
```

```check
(choice
  (ask "A ribbon is cut into 3 equal pieces. Each piece is 9 inches. The ribbon is r inches long. Which equation fits?")
  (right "r ÷ 3 = 9")
  (wrong "r × 3 = 9"
    "The ribbon is cut up, not multiplied. r shared into 3 pieces gives 9 each: r ÷ 3 = 9.")
  (wrong "r + 3 = 9"
    "Cutting into 3 equal pieces is sharing, not adding 3. r ÷ 3 = 9.")
  (hint "The ribbon is shared into 3 equal pieces."))
```

---

```check
(number
  (ask "8 × w = 72. What is w?")
  (answer 9) (from "72 / 8") (true "8 * 9 = 72")
  (wrong-if 64 "64 is 72 - 8. w is the number that, times 8, makes 72.")
  (hint "8 × ? = 72"))
```

So: a letter can stand for an unknown number, and you find it the same way you found ?.

# Lecture

## A letter for a number

You have seen a question mark stand for a number you do not know.

You can use a letter instead. Any letter will do. People often pick one that fits the story, like b for books.

So "4 times what is 28?" can be written as 4 times n equals 28. Both say the same thing.

```figure
(text 160 80 "4 × ? = 28" 'centre 'big)
(if (>= (said) 1) (text 160 140 "4 × n = 28" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 190 "the same thing" 'centre 'body))
```

---

## Find n

The letter n stands for the number that makes this true.

Think: 4 times what is 28? Count by 4s until you reach 28. 4, 8, 12, 16, 20, 24, 28.

That is 7 fours. So n is 7.

Check it. 4 times 7 is 28. It works.

```figure
(still (text 160 44 "4 × n = 28" 'centre 'body 'bold))
(define j (if (>= (said) 2) 7 (if (>= (said) 1) (clamp (floor (/ (seconds) 0.9)) 0 7) 0)))
(if (>= (said) 1)
  (begin
    (number-line 40 280 120 0 28 4 28)
    (for-range 0 j (lambda (i) (nl-jump (* 4 i) (* 4 (+ i 1)) 'warm)))
    (text 160 166
      (let loop ((i 1) (s ""))
        (if (> i j) s (loop (+ i 1) (string-append s (if (= i 1) "" ", ") (fmt (* 4 i) 0)))))
      'centre 'small)))
(if (>= (said) 2) (text 160 192 "7 fours: n = 7" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 215 "4 × 7 = 28" 'centre 'small))
```

---

## A letter in a story

Lily has some marbles. She gets 15 more. Now she has 40.

How many did she have at first? We do not know. Call that number m, for marbles.

The story says: m plus 15 equals 40.

What plus 15 makes 40? Take 15 away from 40. That leaves 25. So m is 25.

```figure
(still
  (frame 40 100 240 30 'ink 1.5)
  (line 190 100 190 130 'ink 1.5)
  (text 235 120 "15" 'centre 'body)
  (line 40 84 280 84 'ink 1)
  (line 40 79 40 89 'ink 1)
  (line 280 79 280 89 'ink 1)
  (text 160 74 "40" 'centre 'body 'bold))
(text 115 120 (if (>= (said) 3) "25" (if (>= (said) 1) "m" "?")) 'centre 'body 'bold)
(if (>= (said) 2) (text 160 172 "m + 15 = 40" 'centre 'big))
(if (>= (said) 3) (text 160 206 "m = 40 - 15 = 25" 'centre 'body 'bold))
```

---

## Write the equation

Here is how to write an equation for a story. There are three steps.

First, pick a letter for the number you do not know.

Next, write what the story does with the numbers. Does it add, take away, make equal groups, or share?

Last, put the total on the other side of the equals sign.

```figure
(still (text 160 40 "three steps" 'centre 'body 'bold))
(if (>= (said) 1) (text 40 76 "1  pick a letter" 'left 'body))
(if (>= (said) 2)
  (begin
    (text 40 112 "2  write what it does" 'left 'body)
    (text 64 134 "+    -    ×    ÷" 'left 'small)))
(if (>= (said) 3) (text 40 170 "3  put the total after =" 'left 'body))
```

---

## Children in vans

There are 5 vans. Each van holds the same number of children. There are 35 children in all.

We do not know how many are in each van. Call it c.

5 vans with c in each is 5 equal groups of c. That is 5 times c.

The total is 35. So the equation is 5 times c equals 35.

5 times what is 35? Count by 5s: 5, 10, 15, 20, 25, 30, 35. That is 7 fives. So c is 7.

```figure
(still
  (text 160 40 "35 children" 'centre 'small)
  (line 26 52 294 52 'ink 1)
  (line 26 47 26 57 'ink 1)
  (line 294 47 294 57 'ink 1)
  (for-range 0 5
    (lambda (i)
      (let ((x (+ 26 (* 56 i))))
        (frame x 60 32 26 'ink 1.5)
        (frame (+ x 32) 68 12 18 'ink 1.5)
        (circle (+ x 9) 88 4 'ink)
        (circle (+ x 35) 88 4 'ink)))))
(for-range 0 5
  (lambda (i)
    (text (+ 48 (* 56 i)) 114 (if (>= (said) 4) "7" (if (>= (said) 1) "c" "?")) 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 150 (if (>= (said) 3) "5 × c = 35" "5 × c") 'centre 'big))
(if (>= (said) 4)
  (begin
    (text 160 180 "5, 10, 15, 20, 25, 30, 35" 'centre 'small)
    (text 160 210 "c = 7" 'centre 'big 'bold)))
```

---

## Times, not plus

Be careful here. Some people write 5 plus c equals 35.

But each van holds c children. So the vans hold c, and c, and c, and c, and c.

That is 5 equal groups. Equal groups mean times, not plus. So 5 times c equals 35 is right.

```figure
(text 160 60 "5 + c = 35" 'centre 'big)
(if (>= (said) 1)
  (begin
    (line 104 54 216 54 'bad 2)
    (text 160 120 "c + c + c + c + c = 35" 'centre 'body)))
(if (>= (said) 2) (text 160 180 "5 × c = 35" 'centre 'big 'bold))
```

---

## Take away with a letter

Letters work for take away too. Ben had 52 cards. He gave some away. Now he has 30.

Let g be the cards he gave away. Then 52 minus g equals 30.

52 minus what is 30? 52 minus 22 is 30. So g is 22.

Check it. 22 plus 30 is 52. It works.

```figure
(still
  (frame 40 90 240 30 'ink 1.5)
  (line 178 90 178 120 'ink 1.5)
  (text 109 110 "30 left" 'centre 'small)
  (line 40 72 280 72 'ink 1)
  (line 40 67 40 77 'ink 1)
  (line 280 67 280 77 'ink 1)
  (text 160 62 "52" 'centre 'body 'bold))
(text 229 110 (if (>= (said) 2) "22" (if (>= (said) 1) "g" "?")) 'centre 'body 'bold)
(if (>= (said) 1) (text 160 160 "52 - g = 30" 'centre 'big))
(if (>= (said) 2) (text 160 188 "g = 22" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 212 "check: 22 + 30 = 52" 'centre 'small))
```

---

## In short

A letter can stand for a number you do not know.

Write what the story does. Put the total on the other side.

Then find the letter, just as you found the question mark.

```figure
(text 160 70 "4 × n = 28" 'centre 'big)
(if (>= (said) 1) (text 160 120 "m + 15 = 40" 'centre 'big))
(if (>= (said) 2) (text 160 180 "n = 7      m = 25" 'centre 'body 'bold))
```
