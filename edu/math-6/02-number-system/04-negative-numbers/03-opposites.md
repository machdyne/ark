# Opposites

```lesson
(objective "Find the opposite of a number as the number the same distance from 0 on the other side, and explain why -(-3) = 3 and the opposite of 0 is 0.")
(standards "6.NS.C.6a")
(minutes 20)
(keywords "opposite (of a number)")
```

Every number has a partner the same distance from 0 on the other side of 0.

The **opposite** of a number is the number the same distance from 0 on the other side of 0. The opposite of 4 is -4: both are 4 steps from 0, one to the right and one to the left.

```figure
(define n (slider 'n 0 7 4 "Steps from 0" 1))
(number-line 20 300 150 -8 8 1 2)
(if (> n 0) (begin (nl-jump 0 n 'cool) (nl-jump 0 (- n) 'warm)))
(nl-mark n 'cool (fmt n 0))
(nl-mark (- n) 'warm (fmt (- n) 0))
(caption "a number and its opposite: the same distance from 0")
```

```check
(text
  (ask "What is the opposite of 7?")
  (accept "-7") (accept "- 7")
  (wrong-if "7" "7 is the number itself. Its opposite is 7 steps from 0 on the other side: -7.")
  (wrong-if "0" "0 is the middle. The opposite of 7 is as far from 0 as 7, on the left.")
  (hint "7 steps from 0, on the left."))
```

---

## The opposite of a negative number

It works both ways. -2 is 2 steps left of 0, so its opposite is 2 steps right of 0: 2.

So the integers are the whole numbers and their opposites.

```check
(text
  (ask "What is the opposite of -9?")
  (accept "9") (accept "+9")
  (wrong-if "-9" "That is -9 itself. Its opposite is 9 steps from 0 on the right side.")
  (hint "-9 is 9 steps left of 0."))
```

---

## The opposite of 0

0 is 0 steps from 0. The number 0 steps from 0 on the other side is 0 again. So 0 is its own opposite, and it is the only such number.

```check
(choice
  (ask "What is the opposite of 0?")
  (right "0")
  (wrong "There is none" "0 has an opposite: the number 0 steps away on the other side, which is 0 itself.")
  (wrong "-0, a number less than 0" "-0 is the same number as 0. 0 is neither positive nor negative.")
  (hint "How far is 0 from 0?"))
```

---

## A sign that says "opposite"

A "-" in front of a number can be read as "the opposite of". -3 is the opposite of 3.

So $-(-3)$ is the opposite of -3. That is 3:

$$ -(-3) = 3 $$

Taking the opposite twice brings you back where you started: the opposite of the opposite of a number is the number itself.

```check
(text
  (ask "What is -(-8)?")
  (accept "8") (accept "+8")
  (true "-(-8) = 8")
  (wrong-if "-8" "-(-8) is the opposite of -8. -8 is left of 0, so its opposite is right of 0: 8.")
  (hint "Read it: the opposite of -8."))
```

---

## Worked example

```example
(example
  (problem "Find the opposite of the opposite of 5.")
  (step "The opposite of 5 is -5: 5 steps left of 0.")
  (step "The opposite of -5 is 5: 5 steps right of 0.")
  (step "Written with signs: -(-5) = 5.")
  (answer "5, the number you started with"))
```

```check
(text
  (ask "Now you: what is the opposite of the opposite of -6?")
  (accept "-6") (accept "- 6")
  (true "-(-(-6)) = (-6)")
  (wrong-if "6" "6 is the opposite of -6. Take the opposite once more: back to -6.")
  (hint "The opposite of the opposite of a number is the number itself."))
```

---

## Practice

```check
(choice
  (ask "Two numbers are opposites. One is 12 steps to the right of 0. Where is the other?")
  (right "12 steps to the left of 0")
  (wrong "12 steps to the right of 0" "That is the same number. Its opposite is on the other side of 0.")
  (wrong "24 steps to the left of 0" "Opposites are the same distance from 0, not twice as far.")
  (hint "Same distance, other side."))
```

```check
(text
  (ask "What is the opposite of -1?")
  (accept "1") (accept "+1")
  (wrong-if "-1" "That is -1 itself. Its opposite is 1 step right of 0.")
  (hint "-1 is 1 step left of 0."))
```

---

```check
(choice
  (ask "Which pair are NOT opposites?")
  (right "-3 and -3")
  (wrong "-3 and 3" "These are opposites: each is 3 steps from 0, on different sides.")
  (wrong "0 and 0" "0 is its own opposite, so 0 and 0 are opposites.")
  (hint "Opposites are on different sides of 0, except for 0."))
```

```check
(text
  (ask "What is -(-(-2))?")
  (accept "-2") (accept "- 2")
  (true "-(-(-2)) = (-2)")
  (wrong-if "2" "Count the opposites: three of them. Two bring you back to 2; the third gives -2.")
  (hint "-(-2) = 2. Then take the opposite of 2."))
```

The opposite of a number is the same distance from 0 on the other side; the opposite of the opposite is the number itself, and 0 is its own opposite.

# Lecture

## Two ways from 0

Mark 4 on a number line. Start at 0 and take 4 steps to the right.

Now go back to 0, and take 4 steps to the left instead. You land on
negative 4.

4 and negative 4 are the same distance from 0, but on different sides.
A pair like that has a name.

```figure
(define r (min 4 (floor (/ (seconds) 0.6))))
(number-line 30 290 120 -6 6 1 2)
(for-range 0 r (lambda (k) (nl-jump k (+ k 1) 'cool)))
(nl-mark r 'cool)
(text (nl-x 2) 88 "4 steps right" 'centre 'small)
(if (>= (said) 1)
  (begin
    (for-range 0 4 (lambda (k) (nl-jump (- k) (- (- k) 1) 'warm)))
    (nl-mark -4 'warm)
    (text (nl-x -2) 88 "4 steps left" 'centre 'small)))
(if (>= (said) 2) (text 160 190 "the same distance, different sides" 'centre 'small 'bold))
```

---

## Opposites

The opposite of a number is the number the same distance from 0, on
the other side of 0.

So the opposite of 4 is negative 4.

It works the other way too. The opposite of negative 4 is 4. Opposites
come in pairs.

```figure
(still
  (text 160 36 "opposite: the same distance from 0," 'centre 'small 'bold)
  (text 160 56 "on the other side" 'centre 'small 'bold))
(number-line 30 290 130 -6 6 1 2)
(nl-mark 4 'cool)
(nl-mark -4 'warm)
(if (>= (said) 1) (text 160 180 "the opposite of 4 is -4" 'centre 'body))
(if (>= (said) 2) (text 160 206 "the opposite of -4 is 4" 'centre 'body))
```

---

## All the pairs

Here is a way to see every pair at once. Fold the number line at 0, so
the left half lands on the right half.

1 meets negative 1. 2 meets negative 2. Every number meets its
opposite.

That works between the ticks too. The opposite of 2.5 is negative 2.5.

```figure
(define n (if (>= (said) 1) (min 5 (+ 1 (floor (/ (seconds) 0.8)))) 0))
(number-line 30 290 150 -6 6 1 2)
(text 160 34 "fold at 0" 'centre 'body 'bold)
(line 160 60 160 160 'grey 1)
(for-range 1 (+ n 1) (lambda (k)
  (arc 160 150 (* k 21.67) 0 180 'cool 1.5)
  (dot (nl-x k) 150 'cool)
  (dot (nl-x (- k)) 150 'cool)))
(if (>= (said) 2)
  (begin
    (arc 160 150 54.2 0 180 'warm 2)
    (nl-mark 2.5 'warm)
    (nl-mark -2.5 'warm)
    (text (nl-x 2.5) 190 "2.5" 'centre 'small 'bold)
    (text (nl-x -2.5) 190 "-2.5" 'centre 'small 'bold)))
```

---

## Up and down

Opposites show up whenever there are two ways to go from a starting
point. In a building, the street is level 0.

3 floors up is 3. 3 floors down is negative 3. Those are opposites.

On a thermometer, 10 degrees above zero and 10 degrees below zero are
opposites too: 10 and negative 10.

```figure
(m6p2-vline 100 30 210 -4 4 1 1 "street")
(if (>= (said) 1)
  (begin
    (m6p2-vmark 3 'cool "3 up")
    (m6p2-vmark -3 'warm "3 down")))
(if (>= (said) 2)
  (begin
    (text 232 90 "10 above zero: 10" 'centre 'small)
    (text 232 150 "10 below zero: -10" 'centre 'small)
    (text 232 120 "opposites" 'centre 'small 'bold)))
```

---

## The opposite of 0

What is the opposite of 0? Well, 0 is 0 steps from 0.

The number 0 steps from 0, on the other side, is 0 again. So 0 is its
own opposite.

It is the only number like that. Every other number has a partner on
the other side.

```figure
(number-line 30 290 120 -6 6 1 2)
(nl-mark 0 'warm)
(text 160 60 "0 steps from 0" 'centre 'body)
(if (>= (said) 1) (text 160 176 "the opposite of 0 is 0" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 204 "the only number like that" 'centre 'small))
```

---

## Reading the dash

You can read the negative sign in a new way: as "the opposite of".
Negative 3 is the opposite of 3.

Now put a dash in front of negative 3, in brackets. It says: the
opposite of negative 3.

Negative 3 is 3 steps left of 0. Its opposite is 3 steps right of 0.
So the opposite of negative 3 is 3.

```figure
(math 160 56 (cond ((>= (said) 2) "-(-3) = 3") ((>= (said) 1) "-(-3)") (else "-3")) 26)
(text 160 92 (if (>= (said) 1) "the opposite of -3" "the opposite of 3") 'centre 'small)
(number-line 30 290 160 -6 6 1 2)
(nl-mark -3 'warm)
(if (>= (said) 2)
  (begin
    (nl-jump -3 0 'cool)
    (nl-jump 0 3 'cool)
    (nl-mark 3 'cool)))
```

---

## Twice brings you back

Take the opposite twice, and you come back to where you started. The
opposite of 3 is negative 3. The opposite of negative 3 is 3.

Each time, you cross to the other side of 0. Two crossings bring you
home.

So the opposite of the opposite of a number is the number itself.

```figure
(number-line 30 290 120 -6 6 1 2)
(nl-mark 3 'cool)
(arc 160 120 65 0 180 'warm 1.5)
(text 160 50 "1st: to -3" 'centre 'small)
(if (>= (said) 1)
  (begin
    (arc 160 120 65 180 360 'cool 1.5)
    (text 160 200 "2nd: back to 3" 'centre 'small)))
(if (>= (said) 2) (text 160 32 "the opposite of the opposite: itself" 'centre 'small 'bold))
```

---

## Two slips

Watch for two slips. Some people think the opposite of negative 9 is
even farther left, like negative 18. But opposites are the same
distance from 0, never twice as far.

Others think the opposite of negative 9 is 0. But 0 is the middle, not
the other side. The opposite of negative 9 is 9.

```figure
(number-line 30 290 120 -10 10 1 5)
(nl-mark -9 'warm)
(nl-mark 9 'cool)
(text (nl-x -9) 100 "-9" 'centre 'small 'bold)
(text (nl-x 9) 100 "9" 'centre 'small 'bold)
(text 160 172 "-18? not twice as far" 'centre 'small)
(if (>= (said) 1) (text 160 200 "0? 0 is the middle, not the other side" 'centre 'small))
```

---

## One more, slowly

Here is one slowly. What is the opposite of the opposite of the
opposite of 7?

Work one step at a time. The opposite of 7 is negative 7.

The opposite of negative 7 is 7. That is two opposites, so you are
back at 7.

The third opposite takes you across once more, to negative 7.

With signs, three dashes in front of the 7 give negative 7. An even
number of opposites brings you back. An odd number leaves you on the
other side.

```figure
(math 160 44 "-(-(-7))" 22)
(if (>= (said) 1) (text 160 80 "the opposite of 7: -7" 'centre 'body))
(if (>= (said) 2) (text 160 106 "the opposite of -7: 7" 'centre 'body))
(if (>= (said) 3) (text 160 132 "the opposite of 7: -7" 'centre 'body 'bold))
(if (>= (said) 4)
  (begin
    (math 160 172 "-(-(-7)) = -7" 22)
    (text 160 206 "even: back   odd: the other side" 'centre 'small 'bold)))
```

---

## In short

The opposite of a number is the same distance from 0, on the other
side.

The opposite of the opposite of a number is the number itself. So the
opposite of negative 3 is 3.

And 0 is its own opposite.

```figure
(still (text 160 44 "opposites" 'centre 'big 'bold))
(number-line 30 290 120 -6 6 1 2)
(nl-mark 4 'cool)
(nl-mark -4 'warm)
(if (>= (said) 1) (math 160 176 "-(-3) = 3" 22))
(if (>= (said) 2) (text 160 210 "0 is its own opposite" 'centre 'small 'bold))
```
