# Order does not matter

```lesson
(objective "Use the commutative property: 3 x 7 and 7 x 3 have the same product.")
(standards "3.OA.B.5")
(minutes 20)
(keywords "property (of multiplication)" "commutative property")
```

You can swap the factors in a multiplication and get the same product.

Look at the array. It has 3 rows of 7, so it shows 3 × 7. Now turn it
on its side. It has 7 rows of 3: 7 × 3. The dots did not change, so
the product did not change.

```figure
(define t (toggle 'turn "Turn the array"))
(if t (dot-array 136 22 7 3 24 'ink) (dot-array 88 60 3 7 24 'ink))
(label 160 210 (if t "7 rows of 3: 7 × 3 = 21" "3 rows of 7: 3 × 7 = 21") 'body)
```

```check
(number
  (ask "3 × 7 = 21. What is 7 × 3?")
  (answer 21) (from "7 * 3")
  (wrong-if 10 "10 is 7 + 3. 7 × 3 is 7 groups of 3. It is the same array turned, so it has the same 21 dots.")
  (hint "Turn the array. Do the dots change?"))
```

---

## A rule for all numbers

A **property** of multiplication is a rule that is true for every
number. You can count on it every time.

Here is one: you can multiply factors in either order. 4 × 9 and
9 × 4 have the same product, and so do 2 × 8 and 8 × 2.

```check
(choice
  (ask "Is 6 × 8 the same as 8 × 6?")
  (right "Yes: the factors are swapped, so the product is the same")
  (wrong "No: 6 groups of 8 is not 8 groups of 6"
    "The groups look different, but the total is the same. An array of 6 rows of 8 turned on its side is 8 rows of 6.")
  (hint "Picture the array turned on its side."))
```

---

## The commutative property

This rule has a name. The **commutative property** of multiplication
says that changing the order of the factors does not change the
product.

$$ 3 × 7 = 7 × 3 $$

```check
(choice
  (ask "Which equation shows the commutative property?")
  (right "5 × 2 = 2 × 5")
  (wrong "5 × 2 = 2 + 5" (false "5 * 2 = 2 + 5")
    "This swaps the numbers, but it also changes × to +. 2 + 5 is 7, not 10. Keep the × sign and swap the factors.")
  (wrong "5 × 2 = 10"
    "This is a true fact, but nothing is swapped. The commutative property says the factors can change order.")
  (hint "Look for the same 2 factors in the other order."))
```

---

## Use it

If you know one fact, you know the swapped one too. You know
2 × 9 = 18. So 9 × 2 = 18 as well. Counting by 2s 9 times is easier
than counting by 9s.

```example
(example
  (problem "Find 9 × 5.")
  (step "Swap the factors: 9 × 5 = 5 × 9.")
  (step "5 × 9 is 5 nines, or 9 fives. Count by 5s 9 times.")
  (step "5, 10, 15, 20, 25, 30, 35, 40, 45.")
  (answer "9 × 5 = 45"))
```

```example
(example
  (problem "Find 8 × 2.")
  (step "Swap the factors: 8 × 2 = 2 × 8.")
  (step "2 × 8 is 8 + 8.")
  (step (number (ask "8 + 8 = ?") (answer 16) (from "8 + 8")
    (wrong-if 10 "10 is 8 + 2. 2 × 8 means 2 eights: 8 + 8.")))
  (answer "8 × 2 = 16"))
```

---

## Practice

```check
(number
  (ask "4 × 10 = 40. What is 10 × 4?")
  (answer 40) (from "10 * 4")
  (wrong-if 14 "14 is 10 + 4. Swapping the factors keeps the product the same: 40.")
  (hint "The factors are swapped."))
```

```check
(number
  (ask "Find the missing factor: 6 × 7 = 7 × ?")
  (answer 6) (true "6 * 7 = 7 * 6")
  (wrong-if 7 "7 × 7 is 49, but 6 × 7 is 42. Swap the factors: 6 × 7 = 7 × 6.")
  (wrong-if 42 "42 is the product. The missing number is a factor: swap 6 and 7.")
  (hint "The same 2 factors, in the other order."))
```

---

```check
(choice
  (ask "Lea has 3 bags of 8 shells. Kai has 8 bags of 3 shells. Who has more?")
  (right "They have the same number")
  (wrong "Lea, because her bags hold more"
    "Lea's bags hold more, but Kai has more bags. 3 × 8 and 8 × 3 are both 24.")
  (wrong "Kai, because he has more bags"
    "Kai has more bags, but each holds fewer. 8 × 3 and 3 × 8 are both 24.")
  (hint "Compare 3 × 8 and 8 × 3."))
```

So: by the commutative property, you can swap the factors and the product stays the same.

# Lecture

## An array

Here is an array. It is dots in rows. Every row has the same number of dots.

This array has 3 rows. Each row has 7 dots. So it shows 3 times 7.

Count all the dots. There are 21.

```figure
(still (dot-array 88 60 3 7 24 'ink))
(if (>= (said) 1) (text 160 160 "3 rows of 7: 3 × 7" 'centre 'body))
(if (>= (said) 2) (text 160 192 "3 × 7 = 21" 'centre 'big 'bold))
```

---

## Turn it

Now turn the array on its side. Watch it turn.

Now it has 7 rows. Each row has 3 dots. That is 7 times 3.

Did any dot go away? No. Did any dot come in? No. The dots just moved.

So 7 times 3 is 21 too.

```figure
(define a (if (>= (said) 1) (/ pi 2) (* (/ pi 2) (clamp (/ (- (seconds) 1.5) 3) 0 1))))
(define ca (cos a))
(define sa (sin a))
(for-range 0 3
  (lambda (r)
    (for-range 0 7
      (lambda (c)
        (let ((dx (* 22 (- c 3))) (dy (* 22 (- r 1))))
          (circle (+ 160 (- (* dx ca) (* dy sa))) (+ 100 (+ (* dx sa) (* dy ca))) 6 'ink))))))
(text 160 192 (if (>= (said) 1) "7 rows of 3: 7 × 3" "3 rows of 7: 3 × 7") 'centre 'body)
(if (>= (said) 2) (text 262 104 "21 dots" 'centre 'small))
(if (>= (said) 3) (text 160 215 "7 × 3 = 21" 'centre 'body 'bold))
```

---

## A rule for every number

This is not just true for 3 and 7.

4 times 9 is 36. And 9 times 4 is 36 too.

2 times 8 is 16. And 8 times 2 is 16 too.

A rule that is true for every number is called a property. You can count on it every time.

```figure
(still (text 160 50 "3 × 7 = 21     7 × 3 = 21" 'centre 'body))
(if (>= (said) 1) (text 160 90 "4 × 9 = 36     9 × 4 = 36" 'centre 'body))
(if (>= (said) 2) (text 160 130 "2 × 8 = 16     8 × 2 = 16" 'centre 'body))
(if (>= (said) 3)
  (begin
    (text 160 180 "a property:" 'centre 'body 'bold)
    (text 160 204 "true for every number" 'centre 'body)))
```

---

## Its name

This rule has a long name. It is called the commutative property.

It says you can change the order of the factors. The product stays the same.

The factors are the numbers you multiply. The product is the answer.

```figure
(still (text 160 50 "commutative property" 'centre 'body 'bold))
(define p (if (>= (said) 1) (clamp (- 0.5 (* 0.7 (cos (/ (* 2 pi (seconds)) 4)))) 0 1) 0))
(define lift (* 24 (sin (* pi p))))
(text (lerp 110 170 p) (- 120 lift) "3" 'centre 'big)
(text (lerp 170 110 p) (+ 120 lift) "7" 'centre 'big)
(text 140 120 "×" 'centre 'big)
(text 195 120 "=" 'centre 'big)
(text 228 120 "21" 'centre 'big 'bold)
(if (>= (said) 2)
  (begin
    (text 110 170 "factor" 'centre 'small)
    (text 170 170 "factor" 'centre 'small)
    (text 236 170 "product" 'centre 'small)))
```

---

## Use it

Here is how the rule helps. Say you need 9 times 5.

Counting by 9s is hard. So swap the factors. 9 times 5 is the same as 5 times 9.

Now count by 5s, 9 times: 5, 10, 15, 20, 25, 30, 35, 40, 45.

So 9 times 5 is 45. When you know one fact, you know two.

```figure
(text 160 44 (if (>= (said) 1) "9 × 5 = 5 × 9" "9 × 5 = ?") 'centre 'body 'bold)
(define j (if (>= (said) 3) 9 (if (>= (said) 2) (clamp (floor (/ (seconds) 0.8)) 0 9) 0)))
(if (>= (said) 2)
  (begin
    (number-line 30 290 130 0 50 5 10)
    (for-range 0 j (lambda (i) (nl-jump (* 5 i) (* 5 (+ i 1)) 'warm)))
    (text 160 196
      (let loop ((i 1) (s ""))
        (if (> i j) s (loop (+ i 1) (string-append s (if (= i 1) "" ", ") (fmt (* 5 i) 0)))))
      'centre 'small)))
(if (>= (said) 3) (text 160 215 "9 × 5 = 45" 'centre 'body 'bold))
```

---

## The egg box

An egg box is an array too. This one has 2 rows of 6 eggs.

Turn the box around. Now it has 6 rows of 2 eggs.

It is the same box, with the same 12 eggs. 2 times 6 and 6 times 2 are both 12.

```figure
(still
  (frame 30 60 150 54 'ink 1.5)
  (for-range 0 6
    (lambda (i)
      (circle (+ 45 (* 24 i)) 75 9 'grey)
      (circle (+ 45 (* 24 i)) 99 9 'grey)))
  (text 105 140 "2 rows of 6" 'centre 'small))
(if (>= (said) 1)
  (begin
    (frame 222 38 54 134 'ink 1.5)
    (for-range 0 6
      (lambda (i)
        (circle 237 (+ 50 (* 22 i)) 9 'grey)
        (circle 261 (+ 50 (* 22 i)) 9 'grey)))
    (text 249 192 "6 rows of 2" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 105 164 "2 × 6 = 12" 'centre 'body 'bold)
    (text 249 214 "6 × 2 = 12" 'centre 'body 'bold)))
```

---

## Same total, different groups

Here is a puzzle. Lea has 3 bags with 8 shells in each. Kai has 8 bags with 3 shells in each.

Lea's bags hold more. But Kai has more bags.

So who has more shells? Neither! 3 times 8 is 24, and 8 times 3 is 24.

The groups look different. But the total is the same.

```figure
(still
  (md-groups 80 30 3 8 24 3 'ink)
  (md-groups 92 110 8 3 14 4 'ink)
  (text 40 58 "Lea" 'centre 'small)
  (text 40 146 "Kai" 'centre 'small))
(if (>= (said) 2) (text 160 206 "3 × 8 = 24     8 × 3 = 24" 'centre 'body 'bold))
```

---

## In short

You can swap the factors. The product stays the same.

That rule is the commutative property.

So when you know one fact, you also know the swapped one.

```figure
(still (dot-array 40 60 3 7 14 'ink) (dot-array 222 32 7 3 14 'ink))
(text 160 180 "3 × 7 = 7 × 3" 'centre 'big 'bold)
(if (>= (said) 1) (text 160 206 "the commutative property" 'centre 'body))
```
