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
