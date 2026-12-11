# Secret codes

```lesson
(objective "Use a code that gives each letter a number to write and read a message.")
(minutes 15)
```

You can turn letters into numbers with a code, and numbers back into
letters.

A **code** is a rule that swaps one thing for another. Here is a
simple code: A is 1, B is 2, C is 3, and so on, up to Z, which is 26.

With this code, the word HI is 8 9.

```figure
(define s (slider 's 1 26 8 "Letter" 1))
(for-range 0 26
  (lambda (k)
    (let ((x (+ 16 (* (modulo k 13) 24))) (y (if (< k 13) 40 120)))
      (text x y (string (integer->char (+ 65 k))) 'centre 'body 'bold)
      (text x (+ y 22) (fmt (+ k 1) 0) 'centre 'small)
      (if (= (+ k 1) s) (frame (- x 11) (- y 18) 22 46 'ink 2)))))
(text 160 210 (string-append (string (integer->char (+ 64 s))) " is " (fmt s 0)) 'centre 'big 'bold)
```

```check
(number
  (ask "With this code, what number is the letter E?")
  (answer 5)
  (wrong-if 4 "Count again from A: A is 1, B is 2, C is 3, D is 4, E is ...")
  (hint "A is 1. Count on to E."))
```

---

## Reading a message

To read a message, swap each number back for its letter.

```example
(example
  (problem "Read the message 3 1 20.")
  (step "3 is C.")
  (step "1 is A.")
  (step "20 is T.")
  (answer "The message is CAT."))
```

```example
(example
  (problem "Read the message 4 15 7.")
  (step "4 is D.")
  (step "15 is O.")
  (step (text (ask "7 is which letter? Then write the whole word.")
    (accept "DOG")
    (wrong-if "DOH" "H is 8. Count again: 7 is one before H.")))
  (answer "The message is DOG."))
```

```check
(text
  (ask "Read the message 2 5 5.")
  (accept "BEE")
  (wrong-if "BE" "There are three numbers, so there are three letters. 5 comes twice.")
  (wrong-if "CFF" "That counts from A as 0. In this code A is 1, so 2 is B.")
  (hint "2 is B. 5 is E."))
```

---

## Both sides need the same code

A code works only if the sender and the reader use the same rule. If
the reader uses a different rule, the numbers turn into the wrong
letters.

```check
(choice
  (ask "Ana sends 8 9 with the code A is 1. Ben reads it with a code where A is 0, B is 1, and so on. What does Ben read?")
  (right "IJ, not HI")
  (wrong "HI, the same as Ana"
    "In Ben's code every number means the next letter: 8 is I, not H. A code works only when both use the same rule.")
  (hint "In Ben's code, which letter is 8?"))
```

---

## Practice

```check
(number
  (ask "With the code A is 1, what number is the letter Z?")
  (answer 26)
  (wrong-if 25 "That counts from A as 0. In this code A is 1, so Z, the 26th letter, is 26.")
  (hint "Z is the last letter of the alphabet. How many letters are there?"))
```

---

```check
(text
  (ask "Read the message 12 9 7 8 20.")
  (accept "LIGHT")
  (wrong-if "LIGHS" "S is 19. 20 is the letter after S.")
  (hint "12 is L, 9 is I.")
  (hint "7 is G, 8 is H, and 20 is T."))
```

So: a code swaps letters for numbers, and the reader must use the same
code as the writer.

# Lecture

## Swapping things

A code is a rule that swaps one thing for another.

You can swap letters for numbers. Then you can send a message that looks like a list of numbers.

Someone who knows the rule can turn the numbers back into words.

```figure
(still (text 160 50 "a code: a rule for swapping" 'centre 'body 'bold))
(define on (= 0 (modulo (floor (/ (seconds) 2)) 2)))
(if (>= (said) 1) (text 160 120 (if on "H I" "8 9") 'centre 'big 'bold))
(if (>= (said) 1) (arrow 100 116 130 116 'ink 1.5))
(if (>= (said) 1) (arrow 220 116 190 116 'ink 1.5))
(if (>= (said) 2) (text 160 190 "you need the rule to read it" 'centre 'body))
```

---

## The letter code

Here is a simple code. A is 1. B is 2. C is 3.

It goes on like that, one letter at a time, up to Z. Z is the last letter, so it is 26.

```figure
(define s (if (>= (said) 1) (+ 1 (modulo (floor (* 2 (seconds))) 26)) (+ 1 (modulo (floor (/ (seconds) 1.5)) 3))))
(for-range 0 26
  (lambda (k)
    (let ((x (+ 16 (* (modulo k 13) 24))) (y (if (< k 13) 40 120)))
      (text x y (string (integer->char (+ 65 k))) 'centre 'body 'bold)
      (text x (+ y 22) (fmt (+ k 1) 0) 'centre 'small)
      (if (= (+ k 1) s) (frame (- x 11) (- y 18) 22 46 'ink 2)))))
(text 160 210 (string-append (string (integer->char (+ 64 s))) " is " (fmt s 0)) 'centre 'big 'bold)
```

---

## Writing a word

To write a word in code, swap each letter for its number.

Take the word HI. H is the eighth letter, so H is 8. I comes next, so I is 9.

So HI is written 8, 9.

```figure
(still (text 160 60 "H I" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (arrow 150 70 130 110 'ink 1.5)
    (text 125 130 "8" 'centre 'big 'bold)))
(if (>= (said) 1)
  (if (>= (seconds) 1.5)
      (begin
        (arrow 170 70 190 110 'ink 1.5)
        (text 195 130 "9" 'centre 'big 'bold))))
(if (>= (said) 2) (text 160 190 "HI is 8 9" 'centre 'body 'bold))
```

---

## An example, slowly

Let's write the word BUS together.

B is the second letter. So B is 2.

U is far along the alphabet. Count on, and U is 21.

S comes two letters before U. So S is 19. The message is 2, 21, 19.

```figure
(still (text 160 50 "B U S" 'centre 'big 'bold))
(if (>= (said) 1) (text 100 120 "2" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 120 "21" 'centre 'big 'bold))
(if (>= (said) 3)
  (begin
    (text 220 120 "19" 'centre 'big 'bold)
    (text 160 190 "BUS is 2 21 19" 'centre 'body 'bold)))
(if (>= (said) 1) (text 100 150 "B" 'centre 'small))
(if (>= (said) 2) (text 160 150 "U" 'centre 'small))
(if (>= (said) 3) (text 220 150 "S" 'centre 'small))
```

---

## Reading a message

To read a message, you go the other way. Swap each number back for its letter.

Say a friend sends you 6, 15, 24. Six is F. Fifteen is O. Twenty-four is X.

The message is FOX.

```figure
(still (text 160 50 "6   15   24" 'centre 'big 'bold))
(define n (if (>= (said) 1) (min 3 (+ 1 (floor (/ (seconds) 1.2)))) 0))
(if (>= n 1) (text 106 120 "F" 'centre 'big 'bold))
(if (>= n 2) (text 160 120 "O" 'centre 'big 'bold))
(if (>= n 3) (text 214 120 "X" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 190 "FOX" 'centre 'big 'bold))
```

---

## Every number counts

Each number is one letter. So three numbers make three letters.

Read 2, 5, 5. Two is B. Five is E. And five again is E again.

The word is BEE, not BE. A letter that comes twice is written twice.

```figure
(still (text 160 50 "2   5   5" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 112 120 "B" 'centre 'big 'bold)
    (text 160 120 "E" 'centre 'big 'bold)
    (text 208 120 "E" 'centre 'big 'bold)))
(if (>= (said) 2) (text 160 190 "3 numbers: 3 letters" 'centre 'body 'bold))
```

---

## The same code on both sides

A code works only if the writer and the reader use the same rule.

Say Ana writes 8, 9 with our code, where A is 1. She means HI.

But Ben reads it with a code where A is 0, B is 1, and so on. In his code, 8 is I and 9 is J. He reads IJ!

So before you send a secret message, agree on the code. Starting from 0 by mistake is a common slip.

```figure
(still (text 160 40 "8   9" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 80 90 "Ana: A is 1" 'centre 'small)
    (text 80 130 "HI" 'centre 'big 'bold)))
(if (>= (said) 2)
  (begin
    (text 240 90 "Ben: A is 0" 'centre 'small)
    (text 240 130 "IJ" 'centre 'big 'bold)))
(if (>= (said) 3) (text 160 200 "agree on the code first" 'centre 'body 'bold))
```

---

## Codes in a computer

A computer uses a code like this too. Each letter you type is kept as a number.

Its code uses different numbers from ours. But the idea is the same: letters are swapped for numbers.

And the numbers are kept as bits. That is how a computer can keep words.

```figure
(still
  (frame 90 40 140 50 'ink 2)
  (text 160 72 "C A T" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (arrow 160 96 160 126 'ink 1.5)
    (text 160 150 "numbers" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (arrow 160 160 160 180 'ink 1.5)
    (text 160 204 "bits: 1s and 0s" 'centre 'body)))
```

---

## In short

A code is a rule that swaps one thing for another. In our code, A is 1, B is 2, and Z is 26.

To write in code, swap each letter for its number. To read, swap each number back.

And the reader must use the same code as the writer.

```figure
(still (text 160 50 "A 1   B 2   C 3  ...  Z 26" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 110 "write: letter to number" 'centre 'body)
    (text 160 140 "read: number to letter" 'centre 'body)))
(if (>= (said) 2) (text 160 200 "same code on both sides" 'centre 'body 'bold))
```
