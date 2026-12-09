# One unknown or any number?

```lesson
(objective "Tell when a variable stands for one unknown number (in an equation such as n + 5 = 12) and when it can be any number in a set (in an expression or a formula such as P = 4s).")
(standards "6.EE.B.6")
(minutes 20)
```

You can tell from how a variable is used whether it stands for one
number you must find, or for any number you choose.

In the equation $n + 5 = 12$, only one value makes it true: $n = 7$.
Here n stands for one unknown number.

```check
(number
  (ask "In" (math "n + 5 = 12") ", n stands for one unknown number. What is it?")
  (answer 7) (from "12 - 5")
  (wrong-if 17 "17 is 12 + 5. Check: 17 + 5 = 22, not 12.")
  (hint "12 - 5."))
```

---

## Any number in a set

In the formula $P = 4s$, s is the side length of a square. It can be
any length: 2 inches, 3.5 inches, or 1/4 inch.

So s is not one unknown here. It can be any number in a set: here, any
number greater than 0.

```figure
(define s (slider 's 1 5 2 "s" 0.5))
(rect 30 (- 140 (* s 20)) (* s 20) (* s 20) 'cool)
(frame 30 (- 140 (* s 20)) (* s 20) (* s 20) 'ink 2)
(label 230 80 (string-append "s = " (fmt s 1)) 'big 'bold)
(label 230 120 (string-append "P = " (fmt (* 4 s) 1)) 'big 'bold)
(caption "P = 4s works for every side length s")
```

```check
(choice
  (ask "In the formula" (math "d = 65t") ", what can t be?")
  (right "any time 0 or greater, such as 1, 2.5 or 1/2 hour")
  (wrong "only one number, which you must solve for" "A formula works for many values. You choose t, then find d.")
  (wrong "only whole numbers" "Time can be a fraction or a decimal too, such as 2.5 hours.")
  (hint "Does the formula work for 1 hour and for 2 hours?"))
```

---

## Expressions

An expression such as $3n + 2$ has no equal sign. It asks no
question, so n can be any number you put in.

An equation such as $3n + 2 = 17$ asks which n makes it true. Here,
only $n = 5$.

```check
(choice
  (ask "In which does x stand for one unknown number?")
  (right "2x = 18")
  (wrong "2x + 1" "2x + 1 is an expression. It has a value for any x you choose.")
  (wrong "A = 2x" "A formula gives A for any x. It does not ask for one value.")
  (hint "Which one asks a question with an equal sign and only one variable?"))
```

---

## Worked example

```example
(example
  (problem "In each, does k stand for one unknown number or any number in a set? (a) $k + 9 = 20$. (b) The cost of k pens is $1.5k$.")
  (step "(a) is an equation with one variable. Only $k = 11$ makes it true: one unknown.")
  (step "(b) is an expression. k can be any number of pens: 0, 1, 2, 3, ...")
  (step "In (b) the set is the counting numbers and 0, since you cannot buy half a pen.")
  (answer "(a) one unknown number; (b) any number in a set."))
```

Now you decide: the formula $A = s^2$ for the area of a square.

```check
(choice
  (ask "In A = s squared, what does s stand for?")
  (right "any side length greater than 0")
  (wrong "one unknown side length" "The formula is true for every square. s can be any side length.")
  (wrong "the number 2" "2 is the exponent. s is the side length, and it can change.")
  (hint "Is the formula about one square or every square?"))
```

---

## Practice

```check
(choice
  (ask "Tickets cost 7 dollars. In 7t, t is the number of tickets. Which set can t be from?")
  (right "0, 1, 2, 3, ... (whole numbers)")
  (wrong "any number, such as 2.5" "You cannot buy 2.5 tickets. A count is a whole number.")
  (wrong "only one number" "7t is an expression. t can be any number of tickets.")
  (hint "Can you buy half a ticket?"))
```

```check
(choice
  (ask "Which statement is true?")
  (right "In y + 3 = 10, y can only be 7." (true "7 + 3 = 10"))
  (wrong "In y + 3 = 10, y can be any number." "Only 7 makes it true. For y = 6, 6 + 3 = 9, not 10.")
  (wrong "In y + 3, y can only be 7." "y + 3 is an expression with no equal sign. y can be any number.")
  (hint "Which one has an equal sign?"))
```

---

```check
(number
  (ask "In 4w = 2, w is one unknown number. What is it? Type a decimal or a fraction.")
  (answer 0.5) (from "2 ÷ 4")
  (wrong-if 2 "4 · 2 = 8, not 2. Divide: 2 ÷ 4.")
  (wrong-if 8 "8 is 4 · 2. Divide both sides by 4.")
  (hint "2 ÷ 4 = 1/2."))
```

So: in an equation, a variable often stands for one unknown number, and in an expression or a formula it can be any number in a set.
