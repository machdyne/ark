# Comparing on a number line

```lesson
(objective "Read and write an inequality as a statement about positions on a number line, such as -3 > -7 because -3 is to the right of -7.")
(standards "6.NS.C.7a")
(minutes 20)
(keywords "inequality")
```

On a number line that goes from left to right, the number farther to the right is the greater one. That is true for negative numbers too.

-3 is to the right of -7, so -3 is greater than -7. You write -3 > -7.

An **inequality** is a statement that one number is greater than (>) or less than (<) another. The sign opens toward the greater number.

```figure
(number-line 20 300 140 -8 8 1 2)
(nl-mark -7 'warm "-7")
(nl-mark -3 'cool "-3")
(arrow 180 90 290 90 'ink 1.5)
(text 235 80 "greater to the right" 'centre 'small)
(caption "-3 is right of -7, so -3 > -7")
```

```check
(choice
  (ask "Which inequality is true?")
  (right "-3 > -7" (true "-3 > (-7)"))
  (wrong "-7 > -3" (false "-7 > (-3)")
    "-7 is to the left of -3 on the number line, so it is less. 7 is more than 3, but -7 is farther below 0.")
  (hint "Which of the two is farther to the right?"))
```

---

## Two ways to say it

-3 > -7 says "-3 is greater than -7": -3 is to the right of -7.

-7 < -3 says "-7 is less than -3": -7 is to the left of -3.

Both inequalities describe the same two points.

```check
(choice
  (ask "Which says the same as -2 > -5?")
  (right "-5 < -2" (true "-5 < (-2)"))
  (wrong "-5 > -2" (false "-5 > (-2)")
    "That says -5 is to the right of -2, but it is to the left. Turn the statement around and the sign turns too: -5 < -2.")
  (wrong "-2 < -5" (false "-2 < (-5)")
    "That says -2 is to the left of -5, but it is to the right.")
  (hint "-2 is to the right of -5. Say it starting with -5."))
```

---

## Negative and positive

Every negative number is to the left of 0, and every positive number is to the right. So every negative number is less than every positive number.

-100 < 2, even though 100 is more than 2.

```check
(choice
  (ask "Which is greater: -100 or 2?")
  (right "2" (true "2 > (-100)"))
  (wrong "-100" (false "-100 > 2")
    "100 is more than 2, but -100 is 100 steps to the left of 0. 2 is to the right of 0, so it is greater.")
  (hint "Which side of 0 is each on?"))
```

---

## A common mistake

Some people say -9 > -2 because 9 > 2. But -9 is 9 steps left of 0, and -2 is only 2 steps left. -9 is farther left, so it is less: -9 < -2.

```check
(text
  (ask "Write > or < to make it true: -9 ? -2")
  (accept "<")
  (true "-9 < (-2)")
  (wrong-if ">" "-9 is farther left than -2, so -9 is less: -9 < -2.")
  (hint "Which is farther to the left?"))
```

---

## Worked example

```example
(example
  (problem "Compare -4 and -6 with > or <.")
  (step "Place them: -4 is 4 steps left of 0, -6 is 6 steps left.")
  (step "-4 is to the right of -6.")
  (step "The number to the right is greater.")
  (answer "-4 > -6, or -6 < -4"))
```

```check
(text
  (ask "Now you: write > or < to make it true: -1 ? -8")
  (accept ">")
  (true "-1 > (-8)")
  (wrong-if "<" "-1 is only 1 step left of 0, to the right of -8. So -1 is greater: -1 > -8.")
  (hint "Which is closer to 0 on the left?"))
```

---

## Practice

```check
(text
  (ask "Write > or < to make it true: 0 ? -5")
  (accept ">")
  (true "0 > (-5)")
  (wrong-if "<" "-5 is left of 0, so 0 is greater: 0 > -5.")
  (hint "Negative numbers are left of 0."))
```

```check
(choice
  (ask "What does -6 < 1 say about the number line?")
  (right "-6 is to the left of 1")
  (wrong "-6 is to the right of 1" "< tells you the first number is less, so it is to the left.")
  (wrong "-6 is farther from 0 than 1" "That is true here, but it is not what < says. < says -6 is to the left of 1.")
  (hint "Less is to the left."))
```

---

```check
(choice
  (ask "Which inequality is true?")
  (right "-10 < -1" (true "-10 < (-1)"))
  (wrong "-10 > -1" (false "-10 > (-1)")
    "-10 is 10 steps left of 0, to the left of -1. So it is less.")
  (wrong "-1 < -10" (false "-1 < (-10)")
    "-1 is to the right of -10, so -1 is greater, not less.")
  (hint "Which one is farther left?"))
```

```check
(text
  (ask "Write > or < to make it true: -12 ? 3")
  (accept "<")
  (true "-12 < 3")
  (wrong-if ">" "12 is more than 3, but -12 is left of 0 and 3 is right of it. -12 < 3.")
  (hint "Which side of 0 is each on?"))
```

An inequality tells you which of two numbers is farther right on a number line: the greater number is always to the right.

# Lecture

## Which town is colder?

On a winter morning, one town is at negative 3 degrees. Another town is
at negative 7 degrees.

Which town is colder? Negative 7 is colder. It is farther below zero.

So negative 7 is less than negative 3. But 7 is more than 3. How can
that be? A number line shows why.

```figure
(define (therm x v lab)
  (frame (- x 8) 40 16 150 'ink 1.5)
  (rect (- x 6) (+ 115 (* -7 v)) 12 (- 188 (+ 115 (* -7 v))) 'bad)
  (line (- x 14) 115 (+ x 14) 115 'ink 1)
  (text x 210 lab 'centre 'small 'bold))
(therm 110 -3 "-3")
(therm 210 -7 "-7")
(text 160 118 "0" 'centre 'tiny)
(if (>= (said) 1) (text 210 230 "colder" 'centre 'small))
(if (>= (said) 2) (text 160 26 "-7 is less than -3" 'centre 'small 'bold))
```

---

## Right means greater

On a number line, numbers grow as you go right. 5 is to the right of 2,
and 5 is greater.

This is true on the left of 0 too. Watch the point move right. Negative
7, negative 6, negative 5: each one is greater than the one before.

So negative 3 is greater than negative 7. It is to the right.

```figure
(number-line 20 300 140 -8 8 1 2)
(define v (- (modulo (floor (seconds)) 17) 8))
(if (>= (said) 1)
  (begin
    (nl-mark v 'warm "")
    (text (nl-x v) 110 (fmt v 0) 'centre 'body 'bold)))
(if (= (said) 0)
  (begin (nl-mark 2 'cool "2") (nl-mark 5 'warm "5")))
(if (>= (said) 2)
  (begin
    (nl-mark -7 'grey "-7")
    (nl-mark -3 'cool "-3")
    (text 160 205 "-3 is to the right: -3 > -7" 'centre 'small 'bold)))
(arrow 180 70 290 70 'ink 1.5)
(text 235 60 "greater" 'centre 'small)
```

---

## The signs

An inequality says one number is greater or less than another.

The sign that looks like an open mouth facing left means "is greater
than". The one facing right means "is less than".

The open side always faces the greater number. So negative 3 is greater
than negative 7.

```figure
(math 160 60 "-3 > -7" 30)
(if (>= (said) 1)
  (begin
    (text 80 120 ">  is greater than" 'left 'body)
    (text 80 150 "<  is less than" 'left 'body)))
(if (>= (said) 2) (text 160 205 "the open side faces the greater" 'centre 'small 'bold))
```

---

## Two ways to say it

You can say the same thing two ways. Negative 3 is greater than
negative 7. It is to the right.

Or start with negative 7. Negative 7 is less than negative 3. It is to
the left.

Both describe the same two points. When you swap the numbers, the sign
turns around too.

```figure
(number-line 20 300 150 -8 8 1 2)
(nl-mark -7 'grey "-7")
(nl-mark -3 'cool "-3")
(math 160 50 "-3 > -7" 24)
(if (>= (said) 1) (math 160 90 "-7 < -3" 24))
(if (>= (said) 2) (text 160 215 "swap the numbers, turn the sign" 'centre 'small 'bold))
```

---

## Below zero and above

Every negative number is left of 0. Every positive number is right of
0.

So every negative number is less than every positive number. Negative
100 is less than 2, even though 100 is more than 2.

Think of it this way: 100 degrees below zero is much colder than 2
degrees above.

```figure
(number-line 20 300 140 -100 20 10 20)
(nl-mark -100 'warm "-100")
(nl-mark 2 'cool "2")
(if (>= (said) 1) (math 160 70 "-100 < 2" 26))
(if (>= (said) 2) (text 160 205 "far below 0 is less" 'centre 'small 'bold))
```

---

## The big trap

Here is a common mistake. Some people say negative 9 is greater than
negative 2, because 9 is more than 2.

But negative 9 is 9 steps left of 0. Negative 2 is only 2 steps left.
Negative 9 is farther left, so it is less.

Think about money. Owing 9 dollars is worse than owing 2 dollars. So
negative 9 is less than negative 2.

```figure
(number-line 20 300 140 -10 2 1 2)
(text 160 60 "-9 > -2 ?" 'centre 'big)
(if (>= (said) 1)
  (begin
    (nl-mark -9 'warm "-9")
    (nl-mark -2 'cool "-2")
    (line 120 52 200 52 'bad 2)))
(if (>= (said) 2) (math 160 210 "-9 < -2" 26))
```

---

## An example, slowly

Compare negative 4 and negative 6.

Place them. Negative 4 is 4 steps left of 0. Negative 6 is 6 steps
left.

So negative 4 is to the right of negative 6.

The number to the right is greater. So negative 4 is greater than
negative 6. Or, the other way: negative 6 is less than negative 4.

```figure
(number-line 20 300 140 -8 2 1 2)
(text 160 50 "-4  ?  -6" 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (nl-jump 0 -4 'cool "4 steps")
    (nl-mark -4 'cool "-4")
    (nl-mark -6 'warm "-6")))
(if (>= (said) 3)
  (begin
    (math 110 210 "-4 > -6" 22)
    (math 230 210 "-6 < -4" 22)))
```

---

## In short

On a number line, the number to the right is greater. That holds for
negative numbers too.

The open side of the sign faces the greater number.

And be careful with negatives: the bigger the number after the dash, the
farther left it is, and the less it is.

```figure
(number-line 20 300 140 -8 8 1 2)
(arrow 40 100 290 100 'ink 1.5)
(text 165 90 "greater to the right" 'centre 'small 'bold)
(if (>= (said) 1) (math 160 50 "-3 > -7" 24))
(if (>= (said) 2) (text 160 205 "-9 is less than -2" 'centre 'small 'bold))
```
