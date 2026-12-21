# Features of a pattern

```lesson
(objective "Find features of a pattern that its rule does not state, such as terms that alternate odd and even.")
(standards "4.OA.C.5")
(minutes 20)
```

You can find things about a pattern that its rule does not say.

"Start at 1. Add 3." gives 1, 4, 7, 10, 13, 16. Look at the terms:
odd, even, odd, even ... The rule says nothing about odd and even. It
is a feature you find by looking.

```figure
(m4p2-terms 50 '(1 4 7 10 13 16) "+3")
(for-range 0 6
  (lambda (i) (text (+ 35 (* i 50)) 170 (if (even? i) "odd" "even") 'centre 'small 'bold)))
(caption "Start at 1. Add 3.")
```

```check
(choice
  (ask "Start at 1. Add 3. Is the 8th term odd or even?")
  (right "Even" (true "1 + 7 * 3 = 22"))
  (wrong "Odd"
    "The odd terms are the 1st, 3rd, 5th, 7th. The 8th is in an even place, like the 2nd, 4th and 6th. It is 22.")
  (hint "Which places hold the even terms: 2nd, 4th, 6th ...?"))
```

---

## All even, all odd

Some patterns stay odd or stay even:

- Start at 2. Add 4: 2, 6, 10, 14 ... all even.
- Start at 5. Add 2: 5, 7, 9, 11 ... all odd.

```check
(choice
  (ask "Which rule gives only odd terms?")
  (right "Start at 3. Add 2." (true "3 + 2 = 5"))
  (wrong "Start at 3. Add 3."
    "3 is odd, but 3 + 3 = 6 is even. Adding an odd number switches between odd and even.")
  (wrong "Start at 2. Add 2."
    "This starts at 2, which is even. Adding 2 keeps it even: 2, 4, 6 ...")
  (hint "Write the first 3 terms of each."))
```

---

## Last digits

Last digits can make a pattern too. "Start at 4. Add 5." gives 4, 9,
14, 19, 24, 29. The last digits go 4, 9, 4, 9 ...

"Start at 3. Add 10." gives 3, 13, 23, 33. Every last digit is 3.

```check
(number
  (ask "Start at 7. Add 10. What is the last digit of every term?")
  (answer 7)
  (wrong-if 0 "Adding 10 adds 1 ten and 0 ones. So the ones digit stays what it was at the start: 7.")
  (wrong-if 1 "1 is the tens digit of 17. The question asks about the last digit, the ones: 7, 17, 27 ...")
  (hint "Write 7, 17, 27, 37. Look at the ones."))
```

---

## Look for yourself

Choose a rule. Is each term odd or even?

```figure
(define a (slider 'start 0 10 6 "Start at" 1))
(define d (slider 'add 1 10 6 "Add" 1))
(define (terms i) (if (= i 6) '() (cons (+ a (* i d)) (terms (+ i 1)))))
(define l (terms 0))
(m4p2-terms 40 l (string-append "+" (fmt d 0)))
(for-range 0 6
  (lambda (i) (text (+ 35 (* i 50)) 160 (if (even? (list-ref l i)) "even" "odd") 'centre 'small 'bold)))
```

```check
(choice (several)
  (ask "Start at 6. Add 6. Which are true of every term? Choose all.")
  (right "It is even")
  (right "It is a multiple of 6")
  (right "It is a multiple of 3")
  (wrong "It ends in 6"
    "6 and 36 end in 6, but 12, 18 and 24 do not. So this is not true of every term.")
  (wrong "It is odd"
    "6 is even, and adding 6 keeps it even. Every term is even.")
  (hint "Set the sliders to 6 and 6. Look at 6, 12, 18, 24, 30, 36."))
```

---

## Worked example

```example
(example
  (problem "Find 2 features of: start at 5, add 5.")
  (step "Terms: 5, 10, 15, 20, 25, 30.")
  (step "Last digits: 5, 0, 5, 0 ... they take turns.")
  (step "Odd, even, odd, even ... they take turns too.")
  (answer "The terms end in 5 and 0 in turn, and alternate odd and even."))
```

```example
(example
  (problem "Find a feature of: start at 2, add 3.")
  (step "Terms: 2, 5, 8, 11, 14, 17.")
  (step (choice (ask "What do you see about odd and even?")
    (right "Even, odd, even, odd: they alternate")
    (wrong "They are all even"
      "2 and 8 are even, but 5 and 11 are odd. They take turns.")))
  (answer "The terms alternate even and odd, starting with even."))
```

---

## Practice

```check
(choice
  (ask "Start at 4. Add 4. Which is a feature of every term?")
  (right "It is a multiple of 4")
  (wrong "It is odd"
    "4 is even, and adding 4 keeps it even. 4, 8, 12, 16 are all even.")
  (wrong "It ends in 4"
    "4 and 24 end in 4, but 8, 12 and 16 do not.")
  (hint "Write 4, 8, 12, 16, 20."))
```

```check
(choice
  (ask "Start at 9. Add 2. Is the 50th term odd or even?")
  (right "Odd" (true "9 + 49 * 2 = 107"))
  (wrong "Even"
    "9 is odd. Adding 2, an even number, keeps every term odd. So the 50th is odd too.")
  (hint "Is 9 odd or even? What does adding 2 do?"))
```

---

```check
(number
  (ask "Start at 8. Add 5. The last digits take turns between 2 digits. One is 8. What is the other?")
  (answer 3)
  (wrong-if 5 "5 is the amount added. Write the terms: 8, 13, 18, 23. Look at the ones.")
  (wrong-if 13 "13 is the 2nd term. The question asks for its last digit.")
  (hint "8 + 5 = 13. What is its last digit?"))
```

```check
(choice
  (ask "Start at 10. Add 10. Which feature does the rule NOT say, but is true?")
  (right "Every term ends in 0")
  (wrong "Every term is 10 more than the one before"
    "The rule does say that: \"add 10\". A feature is something the rule does not state.")
  (wrong "The 1st term is 10"
    "The rule does say that: \"start at 10\". Look for something you find by looking at the terms.")
  (hint "Write 10, 20, 30, 40. What do they all have?"))
```

So: a pattern can have features its rule does not state. Odd and even
can take turns, and last digits can repeat.

# Lecture

## More than the rule says

Here is a rule: start at 1, add 3. It makes 1, 4, 7, 10, 13, 16.

The rule only talks about where to start and what to add. But look closely at the terms.

Odd, even, odd, even. They take turns! The rule never said that.

Something true of a pattern that its rule does not say is a feature. You find it by looking.

```figure
(define (row y l n op)
  (for-range 0 n
    (lambda (i)
      (let ((cx (+ 35 (* 50 i))))
        (frame (+ 16 (* 50 i)) y 38 32 'ink 1.5)
        (text cx (+ y 21) (fmt (list-ref l i) 0) 'centre 'body 'bold)
        (if (< i (- n 1))
          (begin (arc (+ cx 25) (+ y 34) 25 180 360 'ink 1)
                 (text (+ cx 25) (+ y 73) op 'centre 'small)))))))
(still
  (text 160 28 "Start at 1. Add 3." 'centre 'body 'bold)
  (row 50 '(1 4 7 10 13 16) 6 "+3"))
(if (>= (said) 2)
  (for-range 0 6
    (lambda (i) (text (+ 35 (* 50 i)) 160 (if (even? i) "odd" "even") 'centre 'small 'bold))))
(if (>= (said) 3) (text 160 205 "found by looking: a feature" 'centre 'body 'bold))
```

---

## All even, or all odd

Not every pattern takes turns. Start at 2, add 4: 2, 6, 10, 14. Every term is even.

Start at 5, add 2: 5, 7, 9, 11. Every term is odd.

So look before you decide. Each rule makes its own features.

```figure
(define (row y l)
  (for-range 0 (length l)
    (lambda (i)
      (frame (+ 24 (* 50 i)) y 38 32 'ink 1.5)
      (text (+ 43 (* 50 i)) (+ y 21) (fmt (list-ref l i) 0) 'centre 'body 'bold))))
(still
  (text 24 32 "Start at 2. Add 4." 'left 'small)
  (row 40 '(2 6 10 14))
  (text 290 62 "all even" 'right 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 24 112 "Start at 5. Add 2." 'left 'small)
    (row 120 '(5 7 9 11))
    (text 290 142 "all odd" 'right 'body 'bold)))
(if (>= (said) 2) (text 160 200 "each rule has its own features" 'centre 'body))
```

---

## Last digits

Last digits can make a pattern too. Start at 4, add 5: 4, 9, 14, 19, 24, 29.

Look at the ones digits. They go 4, 9, 4, 9. They repeat.

Now start at 3, add 10: 3, 13, 23, 33. Every term ends in 3.

Adding 10 adds a ten, but no ones. So the ones digit never changes.

```figure
(define (row y l)
  (for-range 0 (length l)
    (lambda (i)
      (frame (+ 20 (* 48 i)) y 36 32 'ink 1.5)
      (text (+ 38 (* 48 i)) (+ y 21) (fmt (list-ref l i) 0) 'centre 'body 'bold))))
(still
  (text 20 30 "Start at 4. Add 5." 'left 'small)
  (row 40 '(4 9 14 19 24 29)))
(if (>= (said) 1)
  (for-range 0 6
    (lambda (i) (text (+ 38 (* 48 i)) 92 (if (even? i) "4" "9") 'centre 'small 'bold))))
(if (>= (said) 2)
  (begin
    (text 20 122 "Start at 3. Add 10." 'left 'small)
    (row 132 '(3 13 23 33))
    (for-range 0 4 (lambda (i) (text (+ 38 (* 48 i)) 184 "3" 'centre 'small 'bold)))))
(if (>= (said) 3) (text 160 210 "+10: the ones digit stays" 'centre 'body 'bold))
```

---

## Hidden multiples

Some patterns hide multiples. Start at 6, add 6: 6, 12, 18, 24, 30, 36.

Every term is a multiple of 6. That makes sense: you are counting by 6s.

Every term is even, too. And every term is a multiple of 3, because 6 is 2 times 3.

```figure
(define (row y l n op)
  (for-range 0 n
    (lambda (i)
      (let ((cx (+ 35 (* 50 i))))
        (frame (+ 16 (* 50 i)) y 38 32 'ink 1.5)
        (text cx (+ y 21) (fmt (list-ref l i) 0) 'centre 'body 'bold)
        (if (< i (- n 1))
          (begin (arc (+ cx 25) (+ y 34) 25 180 360 'ink 1)
                 (text (+ cx 25) (+ y 73) op 'centre 'small)))))))
(still
  (text 160 28 "Start at 6. Add 6." 'centre 'body 'bold)
  (row 50 '(6 12 18 24 30 36) 6 "+6"))
(if (>= (said) 1) (text 160 160 "multiples of 6" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 160 185 "all even" 'centre 'body)
    (text 160 208 "multiples of 3 too" 'centre 'body)))
```

---

## A common mistake

Here is a slip people make. They check one or two terms, and stop.

In 6, 12, 18, 24, 30, 36, the 1st term ends in 6. So does the 6th.

Does every term end in 6? No. The terms 12, 18, 24 and 30 do not.

A feature must be true of every term. So check them all, not just a few.

```figure
(define (row y l)
  (for-range 0 (length l)
    (lambda (i)
      (frame (+ 20 (* 48 i)) y 36 32 'ink 1.5)
      (text (+ 38 (* 48 i)) (+ y 21) (fmt (list-ref l i) 0) 'centre 'body 'bold))))
(still (row 60 '(6 12 18 24 30 36)))
(if (>= (said) 1)
  (begin
    (frame 16 56 44 40 'ink 2.5)
    (frame 256 56 44 40 'ink 2.5)
    (text 38 118 "yes" 'centre 'small 'bold)
    (text 278 118 "yes" 'centre 'small 'bold)))
(if (>= (said) 2)
  (for-range 1 5 (lambda (i) (text (+ 38 (* 48 i)) 118 "no" 'centre 'small 'bold))))
(if (>= (said) 3) (text 160 180 "check every term" 'centre 'big 'bold))
```

---

## Looking far ahead

Features help you look ahead. Start at 1, add 3. Is the 8th term odd or even?

The terms take turns: odd, even, odd, even. The odd terms sit in the 1st, 3rd, 5th and 7th places.

The 8th place is like the 2nd, 4th and 6th. So the 8th term is even.

Check: the 7th term is 19, and 19 plus 3 is 22. It is even!

```figure
(define l '(1 4 7 10 13 16))
(still
  (text 160 25 "Start at 1. Add 3." 'centre 'body 'bold)
  (for-range 0 8
    (lambda (i)
      (frame (+ 16 (* 36 i)) 60 30 30 'ink 1.5)
      (text (+ 31 (* 36 i)) 54 (m4p2-th (+ i 1)) 'centre 'small)))
  (for-range 0 6
    (lambda (i) (text (+ 31 (* 36 i)) 80 (fmt (list-ref l i) 0) 'centre 'body 'bold))))
(text 283 80 (if (>= (said) 3) "22" "?") 'centre 'body 'bold)
(if (>= (said) 3) (text 247 80 "19" 'centre 'body 'bold))
(if (>= (said) 1)
  (for-range 0 7
    (lambda (i) (text (+ 31 (* 36 i)) 112 (if (even? i) "odd" "even") 'centre 'small))))
(if (>= (said) 2) (text 283 112 "even" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 180 "19 + 3 = 22: even" 'centre 'body 'bold))
```

---

## An example, slowly

Let's find 2 features of this rule: start at 5, add 5.

First, write the terms: 5, 10, 15, 20, 25, 30.

Look at the last digits: 5, 0, 5, 0. They take turns.

Now look at odd and even: odd, even, odd, even. They take turns too.

So the terms end in 5 and 0 in turn, and they alternate odd and even.

```figure
(define (row y l n op)
  (for-range 0 n
    (lambda (i)
      (let ((cx (+ 35 (* 50 i))))
        (frame (+ 16 (* 50 i)) y 38 32 'ink 1.5)
        (text cx (+ y 21) (fmt (list-ref l i) 0) 'centre 'body 'bold)
        (if (< i (- n 1))
          (begin (arc (+ cx 25) (+ y 34) 25 180 360 'ink 1)
                 (text (+ cx 25) (+ y 73) op 'centre 'small)))))))
(still (text 160 28 "Start at 5. Add 5." 'centre 'body 'bold))
(row 50 '(5 10 15 20 25 30) (if (>= (said) 1) 6 1) "+5")
(if (>= (said) 2) (text 160 160 "ends in 5, 0, 5, 0 ..." 'centre 'body))
(if (>= (said) 3) (text 160 185 "odd, even, odd, even ..." 'centre 'body))
(if (>= (said) 4) (text 160 210 "2 features" 'centre 'body 'bold))
```

---

## Going down

Features show up when a pattern goes down, too. Start at 50, subtract 5.

You get 50, 45, 40, 35, 30. The last digits take turns: 0, 5, 0, 5.

And every term is a multiple of 5.

```figure
(define (row y l)
  (for-range 0 (length l)
    (lambda (i)
      (frame (+ 40 (* 50 i)) y 38 32 'ink 1.5)
      (text (+ 59 (* 50 i)) (+ y 21) (fmt (list-ref l i) 0) 'centre 'body 'bold))))
(still
  (text 160 35 "Start at 50. Subtract 5." 'centre 'body 'bold)
  (row 60 '(50 45 40 35 30)))
(if (>= (said) 1)
  (for-range 0 5
    (lambda (i) (text (+ 59 (* 50 i)) 115 (if (even? i) "0" "5") 'centre 'small 'bold))))
(if (>= (said) 2) (text 160 180 "all multiples of 5" 'centre 'body 'bold))
```

---

## A hint of why

Why do some patterns take turns, and others do not? Look at what you add.

Add 3, an odd number, and odd and even swap each time.

Add 2 or 4, even numbers, and nothing swaps. Next time, you will see why.

```figure
(still (text 160 45 "what do you add?" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 105 "add odd: odd and even swap" 'centre 'body))
(if (>= (said) 2) (text 160 145 "add even: nothing swaps" 'centre 'body))
```

---

## In short

A feature is true of every term, but the rule does not say it.

Look at odd and even, at last digits, and at multiples.

Check every term, not just a few. Next, you will practice.

```figure
(still (text 160 60 "a feature: not in the rule" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 105 "odd and even" 'centre 'body)
    (text 160 130 "last digits" 'centre 'body)
    (text 160 155 "multiples" 'centre 'body)))
(if (>= (said) 2) (text 160 200 "check every term" 'centre 'big 'bold))
```
