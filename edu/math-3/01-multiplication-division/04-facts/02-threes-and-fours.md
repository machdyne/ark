# Threes and fours

```lesson
(objective "Know the multiplication facts of 3 and 4.")
(standards "3.OA.C.7")
(minutes 20)
```

You can learn the facts of 3 and 4 by counting and doubling.

## Threes

Count by 3s: 3, 6, 9, 12, 15, 18, 21, 24, 27, 30. These are the first
10 multiples of 3. Each one is 3 more than the one before.

Pick 3 or 4 to see its facts in the table.

```figure
(define i (choice 'k '("3" "4") "Facts of"))
(md-table 50 8 1 10 20 (+ 3 i) 0 #f)
```

```check
(number
  (ask "3 × 6 = ?")
  (answer 18) (from "3 * 6")
  (wrong-if 9 "9 is 3 + 6. 3 × 6 is 3 groups of 6, or 6 threes: 3, 6, 9, 12, 15, 18.")
  (wrong-if 15 "15 is 3 × 5. One more 3 makes 18.")
  (hint "Count by 3s, 6 times."))
```

---

## A trick for 3s

3 × a number is double the number, plus the number once more.

3 × 7: double 7 is 14, and 14 + 7 = 21. So 3 × 7 = 21.

```check
(number
  (ask "3 × 8 = ?")
  (answer 24) (from "3 * 8") (true "8 + 8 + 8 = 24")
  (wrong-if 16 "16 is double 8, which is 2 × 8. Add one more 8: 16 + 8 = 24.")
  (wrong-if 11 "11 is 3 + 8. 3 × 8 is 8 + 8 + 8.")
  (hint "Double 8 is 16. Add 8 more."))
```

---

## Fours

4 is double 2. So 4 × a number is double the 2s fact. 4 × 7: 2 × 7 = 14,
and 14 + 14 = 28.

The first 10 multiples of 4 are 4, 8, 12, 16, 20, 24, 28, 32, 36, 40. They are all
even.

```check
(number
  (ask "4 × 6 = ?")
  (answer 24) (from "4 * 6")
  (wrong-if 10 "10 is 4 + 6. Double 2 × 6 = 12: 12 + 12 = 24.")
  (wrong-if 20 "20 is 4 × 5. One more 4 makes 24.")
  (hint "2 × 6 = 12. Double 12."))
```

---

## Worked example

```example
(example
  (problem "Find 4 × 9.")
  (step "4 is double 2. First find 2 × 9 = 18.")
  (step "Double 18: 18 + 18.")
  (step "10 + 10 = 20 and 8 + 8 = 16. 20 + 16 = 36.")
  (answer "4 × 9 = 36"))
```

```example
(example
  (problem "Find 3 × 9.")
  (step "Double 9 is 18.")
  (step "Add one more 9: 18 + 9.")
  (step (number (ask "18 + 9 = ?") (answer 27) (from "18 + 9") (true "3 * 9 = 27")
    (wrong-if 26 "18 + 9: 18 + 2 = 20, then 7 more is 27.")))
  (answer "3 × 9 = 27"))
```

---

## Practice

```check
(number
  (ask "4 × 8 = ?")
  (answer 32) (from "4 * 8")
  (wrong-if 12 "12 is 4 + 8. Double 2 × 8 = 16: 16 + 16 = 32.")
  (hint "2 × 8 = 16. Double it."))
```

```check
(number
  (ask "3 × 4 = ?")
  (answer 12) (from "3 * 4")
  (wrong-if 7 "7 is 3 + 4. 3 × 4 is 4 + 4 + 4.")
  (hint "Count by 4s, 3 times."))
```

```check
(number
  (ask "4 × 4 = ?")
  (answer 16) (from "4 * 4")
  (wrong-if 8 "8 is 4 + 4, which is only 2 fours. 4 × 4 is 4 fours: 4, 8, 12, 16.")
  (hint "2 × 4 = 8. Double it."))
```

---

```check
(number
  (ask "Each table in a room has 4 legs. How many legs do 7 tables have?")
  (answer 28) (unit "legs") (from "7 * 4")
  (wrong-if 11 "11 is 7 + 4. 7 tables of 4 legs is 7 × 4, the same as 4 × 7.")
  (hint "4 × 7: double 2 × 7 = 14."))
```

```check
(choice
  (ask "Which number is a multiple of 3?")
  (right "21" (true "3 * 7 = 21"))
  (wrong "13"
    "13 has a 3 in it, but the 3s count goes 12, 15. It skips 13.")
  (wrong "20"
    "The 3s count goes 18, 21. It skips 20.")
  (hint "Count by 3s: 3, 6, 9, 12, 15, 18, 21 ..."))
```

So: count by 3s or use double plus one more for 3s, and double the 2s for 4s.

# Lecture

## Counting by 3s

In the last lesson, you learned the 2s, 5s and 10s. Now come the 3s and the 4s.

Count by 3s with me: 3, 6, 9, 12, 15, 18, 21, 24, 27, 30.

Each number is 3 more than the one before. These are the first 10 multiples of 3.

```figure
(number-line 30 290 110 0 30 3 6)
(define k (if (>= (said) 2) 10 (if (= (said) 1) (clamp (floor (/ (seconds) 0.7)) 0 10) 0)))
(md-jumps 0 k 3 'ink)
(if (>= (said) 1) (text 160 160 "3, 6, 9, 12, 15, 18, 21, 24, 27, 30" 'centre 'small))
(if (>= (said) 2) (text 160 200 "multiples of 3" 'centre 'body 'bold))
```

---

## No last-digit clue

For 2s, 5s and 10s, the last digit gave you a clue. For 3s, it does not.

13 has a 3 in it. But the 3s count goes 12, 15. It skips 13.

21 ends in 1. But 21 is a multiple of 3. 3 times 7 is 21.

So for 3s, you need to know the count, or work it out.

```figure
(still
  (for-range 0 10
    (lambda (i)
      (text (+ 64 (* 48 (modulo i 5))) (+ 50 (* 30 (quotient i 5))) (fmt (* 3 (+ i 1)) 0) 'centre 'body))))
(if (>= (said) 1)
  (begin
    (text 90 140 "13" 'centre 'big)
    (line 76 134 104 134 'ink 2)
    (text 90 164 "not on the list" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (ring 112 75 14 'ink 1.5)
    (text 230 140 "21" 'centre 'big 'bold)
    (text 230 164 "3 × 7 = 21" 'centre 'small)))
(if (>= (said) 3) (text 160 206 "know the count" 'centre 'body 'bold))
```

---

## Double, plus one more

Here is a trick for 3s. 3 times a number is double the number, plus the number once more.

Try 3 times 7. Here are 3 rows of 7.

The first 2 rows are double 7. That is 14.

The last row is one more 7. 14 plus 7 is 21. So 3 times 7 is 21.

```figure
(still (dot-array 88 50 3 7 24 'ink))
(if (>= (said) 2)
  (begin
    (frame 74 36 172 52 'ink 1.5)
    (text 270 68 "14" 'centre 'body 'bold)
    (text 160 150 "double 7 is 14" 'centre 'body)))
(if (>= (said) 3)
  (begin
    (frame 74 88 172 24 'ink 1.5)
    (text 270 106 "7" 'centre 'body 'bold)
    (text 160 176 "14 + 7 = 21" 'centre 'body)
    (text 160 210 "3 × 7 = 21" 'centre 'big 'bold)))
```

---

## An example, slowly

Let's find 3 times 9, one step at a time.

First, double 9. 9 plus 9 is 18.

Then add one more 9. 18 plus 2 is 20. Then 7 more makes 27.

So 3 times 9 is 27.

```figure
(still (text 60 50 "3 × 9 = ?" 'left 'big))
(if (>= (said) 1) (text 60 90 "9 + 9 = 18" 'left 'body))
(if (>= (said) 2)
  (begin
    (text 60 124 "18 + 9" 'left 'body)
    (text 60 148 "18 + 2 = 20, 20 + 7 = 27" 'left 'body)))
(if (>= (said) 3) (text 60 196 "3 × 9 = 27" 'left 'big 'bold))
```

---

## Fours: double, then double again

Now the 4s. 4 is double 2. So a 4s fact is double a 2s fact.

Try 4 times 7. Here are 4 rows of 7. The top 2 rows show 2 times 7. That is 14.

The bottom 2 rows show 14 more. Double 14 is 28.

So 4 times 7 is 28. You double, and then you double again.

```figure
(still (dot-array 88 40 4 7 24 'ink))
(if (>= (said) 1)
  (begin
    (frame 74 26 172 48 'ink 1.5)
    (text 270 56 "14" 'centre 'body 'bold)
    (text 160 158 "2 × 7 = 14" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (frame 74 76 172 48 'ink 1.5)
    (text 270 106 "14" 'centre 'body 'bold)
    (text 160 182 "14 + 14 = 28" 'centre 'body)))
(if (>= (said) 3) (text 160 212 "4 × 7 = 28" 'centre 'big 'bold))
```

---

## Fours are even

Count by 4s: 4, 8, 12, 16, 20, 24, 28, 32, 36, 40.

Every one of them is even. The last digits go 4, 8, 2, 6, 0, and then again.

That makes sense. Each 4s fact is a double, and a double is always even.

So every 4s number is on the 2s count too. The 4s just skip every other one.

```figure
(define n (if (>= (said) 1) 10 (clamp (+ 1 (floor (/ (seconds) 0.6))) 1 10)))
(for-range 0 n
  (lambda (i)
    (let ((x (+ 64 (* 48 (modulo i 5)))) (y (+ 60 (* 40 (quotient i 5)))) (v (* 4 (+ i 1))))
      (text x y (fmt v 0) 'centre 'big)
      (if (>= (said) 1)
        (if (< v 10) (line (- x 5) (+ y 5) (+ x 5) (+ y 5) 'ink 2)
                     (line x (+ y 5) (+ x 10) (+ y 5) 'ink 2))))))
(if (>= (said) 1) (text 160 150 "4, 8, 2, 6, 0, and again" 'centre 'body))
(if (>= (said) 2) (text 160 178 "a double is always even" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 208 "2s: 2, 4, 6, 8, 10, 12 ..." 'centre 'small))
```

---

## Double twice

Here is a slip to watch for. Find 4 times 8.

2 times 8 is 16. Some people stop there. But 16 is only 2 eights.

You must double again. 16 plus 16 is 32. So 4 times 8 is 32.

And do not just add 4 and 8. That makes 12, which is far too small.

```figure
(still (text 160 44 "4 × 8 = ?" 'centre 'big))
(if (>= (said) 1)
  (begin
    (text 160 86 "2 × 8 = 16" 'centre 'body)
    (text 160 106 "only 2 eights: not done" 'centre 'small)))
(if (>= (said) 2) (text 160 146 "16 + 16 = 32" 'centre 'big 'bold))
(if (>= (said) 3)
  (begin
    (text 160 196 "4 + 8 = 12" 'centre 'body)
    (line 112 191 208 191 'ink 2)))
```

---

## Legs and wheels

Threes and fours are all around you. A table has 4 legs.

So 7 tables have 7 times 4 legs. That is the same as 4 times 7: 28 legs.

A tricycle has 3 wheels. 5 tricycles have 5 times 3 wheels. Count by 3s: 3, 6, 9, 12, 15.

```figure
(define (tab x)
  (rect x 40 28 5 'ink)
  (line (+ x 2) 45 (+ x 2) 64 'ink 1.5)
  (line (+ x 9) 45 (+ x 9) 60 'ink 1.5)
  (line (+ x 19) 45 (+ x 19) 60 'ink 1.5)
  (line (+ x 26) 45 (+ x 26) 64 'ink 1.5))
(define (trike x)
  (ring x 146 9 'ink 1.5)
  (ring (+ x 24) 150 5 'ink 1.5)
  (ring (+ x 36) 150 5 'ink 1.5)
  (line x 146 (+ x 30) 146 'ink 1.5))
(still
  (for-range 0 7 (lambda (i) (tab (+ 30 (* 38 i)))))
  (for-range 0 5 (lambda (i) (trike (+ 40 (* 52 i))))))
(if (>= (said) 1) (text 160 98 "7 × 4 = 28 legs" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 196 "5 × 3 = 15 wheels" 'centre 'body 'bold))
```

---

## In short

For 3s, count by 3s. Or double the number, and add it once more.

For 4s, double the 2s fact. That is double, then double again.

And every multiple of 4 is even.

```figure
(still (text 160 60 "3s: double, plus one more" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 110 "4s: double, then double again" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 160 "multiples of 4 are even" 'centre 'body))
```
