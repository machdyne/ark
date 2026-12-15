# Sharing equally

```lesson
(objective "Find how many are in each group when a total is shared equally among a number of groups.")
(standards "3.OA.A.2")
(minutes 20)
(keywords "division" "divide")
```

You can share a total fairly, so that every group gets the same number.

Max has 12 grapes. He shares them with 2 friends, so 3 people get
grapes. Each person must get the same number. To **divide** is to
share a total into equal groups.

```figure
(md-groups 40 50 3 4 36 3 'ink)
(caption "12 grapes shared by 3 people")
```

```check
(number
  (ask "Max divides 12 grapes among 3 people. How many grapes does each person get?")
  (answer 4) (from "12 / 3") (true "4 + 4 + 4 = 12")
  (wrong-if 9 "9 is 12 - 3. Sharing does not take 3 away. It makes 3 equal groups out of all 12.")
  (wrong-if 3 "3 is the number of people. Count the grapes in one group.")
  (hint "Look at one circle. Count the dots."))
```

---

## The division sign

Sharing equally is **division**. Division has its own sign, ÷. You
read it as "divided by".

$$ 12 ÷ 3 = 4 $$

You say: 12 divided by 3 is 4. The first number is the total. In a
sharing story, the second is how many groups share it. The answer is how many each group
gets.

```check
(choice
  (ask "What does 15 ÷ 3 mean here?")
  (right "15 shared equally into 3 groups")
  (wrong "15 groups of 3"
    "15 is the total, not the number of groups. 15 ÷ 3 shares 15 things into 3 groups.")
  (wrong "15 take away 3"
    "Taking away is subtraction. Division shares the whole 15 into equal groups.")
  (hint "The first number is the total. The second is the number of groups."))
```

---

## Share one at a time

One way to share is to deal: give 1 to each group, then 1 more to
each, until none are left. Then count one group.

Pick how many groups share 12. Each group always gets the same number.

```figure
(define i (choice 'g '("2" "3" "4" "6") "Groups"))
(define g (if (= i 0) 2 (if (= i 1) 3 (if (= i 2) 4 6))))
(md-groups (- 160 (* 25 g)) 50 g (/ 12 g) 22 6 'ink)
(label 160 140 (string-append "12 ÷ " (fmt g 0) " = " (fmt (/ 12 g) 0)) 'big)
(caption (string-append (fmt g 0) " groups, " (fmt (/ 12 g) 0) " in each"))
```

```check
(number
  (ask "12 stickers are shared equally by 4 children. How many does each child get?")
  (answer 3) (from "12 / 4") (true "3 + 3 + 3 + 3 = 12")
  (wrong-if 8 "8 is 12 - 4. Sharing makes 4 equal groups from all 12 stickers.")
  (wrong-if 4 "4 is the number of children. Deal the 12 stickers out one at a time and count one child's pile.")
  (hint "Deal 1 to each child until all 12 are gone.")
  (hint "After each child has 3, how many are left?"))
```

---

## Worked example

```example
(example
  (problem "Mom shares 10 crackers equally between 2 plates. How many go on each plate?")
  (step "The total is 10. It is shared into 2 equal groups.")
  (step "Deal 1 to each plate at a time. After 5 deals, all 10 are gone.")
  (step "Each plate gets 5. Check: 5 + 5 = 10.")
  (answer "10 ÷ 2 = 5. Each plate has 5 crackers."))
```

```example
(example
  (problem "18 books are put equally on 3 shelves. How many books go on each shelf?")
  (step "The total is 18. It is shared into 3 equal groups.")
  (step "Deal the books out: each shelf gets 1, then 2, and so on.")
  (step (number (ask "18 ÷ 3 = ?") (answer 6) (from "18 / 3")
    (wrong-if 15 "15 is 18 - 3. Share all 18 books into 3 equal groups: 6 + 6 + 6 = 18.")))
  (answer "18 ÷ 3 = 6. Each shelf has 6 books."))
```

---

## Practice

```check
(number
  (ask "20 ÷ 5 = ?")
  (answer 4) (from "20 / 5") (true "4 + 4 + 4 + 4 + 4 = 20")
  (wrong-if 15 "15 is 20 - 5. 20 ÷ 5 shares 20 into 5 equal groups.")
  (wrong-if 25 "25 is 20 + 5. Dividing shares a total out. Each group gets less than the total.")
  (hint "Share 20 into 5 equal groups. How many in each?"))
```

```check
(number
  (ask "A coach shares 16 balls equally among 2 teams. How many balls does each team get?")
  (answer 8) (unit "balls") (from "16 / 2")
  (wrong-if 14 "14 is 16 - 2. Each team gets an equal part of all 16 balls.")
  (hint "Which number plus itself makes 16?"))
```

---

```check
(choice
  (ask "Which story is about sharing equally?")
  (right "24 cards are dealt to 4 players. Each gets the same number.")
  (wrong "24 cards are in a box. 4 are lost."
    "Losing 4 cards takes them away. That is subtraction, not sharing into equal groups.")
  (wrong "4 players each bring 24 cards."
    "This story has 4 groups of 24, so it is multiplication. Sharing starts with a total and splits it.")
  (hint "Look for a total that is split into equal groups."))
```

So: to divide is to share a total into equal groups, and the answer tells how many each group gets.

# Lecture

## Fair shares

Max has 12 grapes. He wants to share them with 2 friends.

That makes 3 people. Each person must get the same number. That is fair.

When you share a total into equal groups, you divide.

```figure
(still
  (for-range 0 12
    (lambda (i) (circle (+ 100 (* 24 (modulo i 6))) (+ 44 (* 24 (quotient i 6))) 8 'ink)))
  (text 160 100 "12 grapes" 'centre 'small))
(if (>= (said) 1)
  (begin
    (ring 76 160 32 'ink 1.5)
    (ring 160 160 32 'ink 1.5)
    (ring 244 160 32 'ink 1.5)
    (text 76 166 "?" 'centre 'body)
    (text 160 166 "?" 'centre 'body)
    (text 244 166 "?" 'centre 'body)))
(if (>= (said) 2) (text 160 216 "divide: share into equal groups" 'centre 'small 'bold))
```

---

## Deal them out

One good way to share is to deal.

Give 1 grape to each person. Then give 1 more to each. Keep going around.

Stop when no grapes are left. Every person had the same number of turns.

Now count one group. Each person has 4 grapes.

```figure
(still
  (ring 76 150 34 'ink 1.5)
  (ring 160 150 34 'ink 1.5)
  (ring 244 150 34 'ink 1.5))
(define k (if (>= (said) 2) 12 (clamp (floor (/ (seconds) 0.8)) 0 12)))
(for-range k 12
  (lambda (i) (circle (+ 100 (* 24 (modulo i 6))) (+ 44 (* 24 (quotient i 6))) 8 'ink)))
(for-range 0 3
  (lambda (j) (md-dots (+ 76 (* 84 j)) 150 (floor (/ (+ (- k j) 2) 3)) 34 'ink)))
(if (>= (said) 2) (text 160 60 "none left" 'centre 'small))
(if (>= (said) 3)
  (begin
    (text 76 210 "4" 'centre 'body 'bold)
    (text 160 210 "4" 'centre 'body 'bold)
    (text 244 210 "4" 'centre 'body 'bold)))
```

---

## The division sign

Sharing equally is called division. It has its own sign. It is a short line with a dot above and a dot below.

You read the sign as "divided by".

So you can say: 12 divided by 3 is 4.

The first number is the total. When you share, the second is how many groups share it. The answer is how many each group gets.

```figure
(text 130 90 "÷" 'centre 'big)
(if (>= (said) 1) (text 130 56 "divided by" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 90 90 "12" 'centre 'big)
    (text 165 90 "3" 'centre 'big)
    (text 200 90 "=" 'centre 'big)
    (text 235 90 "4" 'centre 'big 'bold)
    (md-groups 86 146 3 4 22 3 'ink)))
(if (>= (said) 3)
  (begin
    (text 90 122 "total" 'centre 'small)
    (text 165 122 "groups" 'centre 'small)
    (text 235 122 "each" 'centre 'small)))
```

---

## Many ways to share 12

You can share 12 in other ways too.

With 2 groups, each gets 6. With 3 groups, each gets 4.

With 4 groups, each gets 3. With 6 groups, each gets 2.

Do you see the pattern? More groups means fewer in each group.

```figure
(define t (floor (/ (seconds) 2.5)))
(define i (if (= (said) 1) (modulo t 2) (if (= (said) 2) (+ 2 (modulo t 2)) (modulo t 4))))
(define g (if (= i 0) 2 (if (= i 1) 3 (if (= i 2) 4 6))))
(md-groups (- 164 (* 24 g)) 40 g (/ 12 g) 20 6 'ink)
(text 160 130 (string-append "12 ÷ " (fmt g 0) " = " (fmt (/ 12 g) 0)) 'centre 'big)
(text 160 156 (string-append (fmt g 0) " groups, " (fmt (/ 12 g) 0) " in each") 'centre 'small)
(if (>= (said) 3) (text 160 206 "more groups, fewer in each" 'centre 'body 'bold))
```

---

## Not take away

Here is a mix-up to watch for.

Some people see 12 and 3, and they take away. 12 take away 3 is 9.

But sharing does not take 3 away. All 12 grapes are given out.

Each of the 3 people gets 4. Check by adding: 4 plus 4 plus 4 is 12.

```figure
(still (text 160 44 "12 ÷ 3 = ?" 'centre 'body))
(if (>= (said) 1) (text 160 78 "12 - 3 = 9" 'centre 'big))
(if (>= (said) 2)
  (begin
    (line 102 71 218 71 'bad 2)
    (text 160 100 "nothing is taken away" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (md-groups 74 112 3 4 26 3 'ink)
    (text 160 190 "4 + 4 + 4 = 12" 'centre 'body)
    (text 160 214 "12 ÷ 3 = 4" 'centre 'body 'bold)))
```

---

## An example, slowly

Mom has 10 crackers. She shares them equally on 2 plates.

She deals them. 1 goes on each plate. Then 1 more goes on each plate.

After 5 rounds, all 10 crackers are gone.

Each plate has 5. So 10 divided by 2 is 5.

Check by adding. 5 plus 5 is 10. It works.

```figure
(still
  (ring 100 120 40 'ink 1.5)
  (ring 220 120 40 'ink 1.5))
(define k (if (>= (said) 2) 10 (if (>= (said) 1) (clamp (floor (/ (- (seconds) 3) 0.7)) 0 10) 0)))
(for-range k 10 (lambda (i) (circle (+ 52 (* 24 i)) 44 8 'ink)))
(md-dots 100 120 (floor (/ (+ k 1) 2)) 40 'ink)
(md-dots 220 120 (floor (/ k 2)) 40 'ink)
(if (>= (said) 3) (text 160 192 "10 ÷ 2 = 5" 'centre 'big 'bold))
(if (>= (said) 4) (text 160 216 "5 + 5 = 10" 'centre 'body))
```

---

## Where you share

You share things all the time.

When you play a card game, you deal the cards. Each player gets the same number.

Say there are 24 cards and 4 players. Deal them out, and each player gets 6.

So 24 divided by 4 is 6. Sharing equally is division.

```figure
(define k (if (>= (said) 2) 24 (clamp (floor (/ (seconds) 0.4)) 0 24)))
(for-range 0 4
  (lambda (j)
    (for-range 0 (floor (/ (+ (- k j) 3) 4))
      (lambda (c)
        (rect (+ 42 (* 64 j) (* 7 c)) 70 16 22 'paper)
        (frame (+ 42 (* 64 j) (* 7 c)) 70 16 22 'ink 1)))))
(if (>= (said) 2)
  (begin
    (text 67 130 "6" 'centre 'body 'bold)
    (text 131 130 "6" 'centre 'body 'bold)
    (text 195 130 "6" 'centre 'body 'bold)
    (text 259 130 "6" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 190 "24 ÷ 4 = 6" 'centre 'big 'bold))
```

---

## In short

To divide is to share a total into equal groups.

You can deal one at a time until none are left.

Then count one group. That tells how many each group gets.

```figure
(still (md-groups 86 30 3 4 22 3 'ink))
(text 160 116 "12 ÷ 3 = 4" 'centre 'big 'bold)
(text 160 150 "share into equal groups" 'centre 'body)
(if (>= (said) 1) (text 160 176 "deal one at a time" 'centre 'body))
(if (>= (said) 2) (text 160 202 "count one group" 'centre 'body))
```
