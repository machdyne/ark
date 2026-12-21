# How many groups?

```lesson
(objective "Find how many equal groups of a given size a total makes.")
(standards "3.OA.A.2")
(minutes 20)
```

You can find how many equal groups you can make from a total.

Sometimes you know how many go in each group, but not how many groups
there are. Ava has 15 eggs. She puts 3 eggs in each nest. How many
nests does she fill?

Make groups of 3 until no eggs are left. Then count the groups.

```figure
(md-groups 14 70 5 3 26 5 'ink)
(caption "15 eggs, 3 in each nest")
```

```check
(number
  (ask "How many nests of 3 can Ava fill with 15 eggs?")
  (answer 5) (from "15 / 3") (true "3 + 3 + 3 + 3 + 3 = 15")
  (wrong-if 3 "3 is how many eggs go in each nest. Count the nests, the circles.")
  (wrong-if 12 "12 is 15 - 3: that takes away only one nest. Keep making nests of 3 until all 15 eggs are used.")
  (hint "Count the circles."))
```

---

## This is division too

Finding how many groups is also division. Ava's eggs give the equation

$$ 15 ÷ 3 = 5 $$

Here 15 is the total, 3 is how many in each group, and 5 is how many
groups. So 15 ÷ 3 can mean "15 shared into 3 groups" or "15 in groups
of 3". Both give 5.

```check
(choice
  (ask "Which story fits 20 ÷ 4 = 5, with 4 in each group?")
  (right "20 apples go into bags of 4. There are 5 bags.")
  (wrong "20 apples go into 5 bags. There are 4 bags left."
    "Bags are not left over in division. In this story, each bag holds 4 and you count the bags: 5.")
  (wrong "4 bags each hold 20 apples."
    "That is 4 groups of 20, which is multiplication. Division starts with the total of 20.")
  (hint "The story should start with 20 and put 4 in each group."))
```

---

## Jump back on a number line

You can also jump back from the total. Each jump takes away one group.
Count the jumps until you reach 0.

```figure
(number-line 20 300 130 0 15 1 3)
(md-jumps 15 5 -3 'ink)
(nl-mark 15 'ink)
(caption "From 15, 5 jumps of 3 reach 0.")
```

```check
(number
  (ask "Start at 18. Jump back 6 each time. How many jumps reach 0?")
  (answer 3) (from "18 / 6") (true "6 + 6 + 6 = 18")
  (wrong-if 12 "12 is where you land after 1 jump. Keep jumping: 18, 12, 6, 0. Count the jumps.")
  (wrong-if 6 "6 is the size of each jump. Count how many jumps it takes to get to 0.")
  (hint "18, 12, 6, 0. Count the jumps, not the numbers."))
```

---

## Worked example

```example
(example
  (problem "There are 24 children. Each team has 6 children. How many teams are there?")
  (step "The total is 24. Each group has 6. We need the number of groups.")
  (step "Make teams of 6: 6, 12, 18, 24. That uses all 24 children.")
  (step "Count the teams: 4.")
  (answer "24 ÷ 6 = 4. There are 4 teams."))
```

```example
(example
  (problem "Ian has 14 socks. He puts them in pairs, 2 in each pair. How many pairs does he make?")
  (step "The total is 14. Each group has 2.")
  (step "Count by 2s to 14: 2, 4, 6, 8, 10, 12, 14.")
  (step (number (ask "How many 2s did you count?") (answer 7) (from "14 / 2")
    (wrong-if 12 "12 is 14 - 2, just one pair taken away. Count every 2 you said on the way to 14.")))
  (answer "14 ÷ 2 = 7. He makes 7 pairs."))
```

---

## Practice

```check
(number
  (ask "30 pencils go in boxes of 10. How many boxes are needed?")
  (answer 3) (unit "boxes") (from "30 / 10")
  (wrong-if 20 "20 is 30 - 10, just one box filled. Fill boxes of 10 until all 30 are used: 10, 20, 30.")
  (wrong-if 10 "10 is how many go in each box. Count the boxes.")
  (hint "Count by 10s to 30. How many 10s?"))
```

```check
(number
  (ask "A ribbon is 16 feet long. Lin cuts it into pieces 4 feet long. How many pieces does she get?")
  (answer 4) (unit "pieces") (from "16 / 4")
  (wrong-if 12 "12 feet is what is left after one cut. Keep cutting 4 feet at a time until none is left.")
  (hint "4, 8, 12, 16. How many 4s?"))
```

---

```check
(choice
  (ask "Which question does 21 ÷ 7 answer, with 7 in each group?")
  (right "21 days. How many weeks of 7 days?")
  (wrong "7 weeks. How many days?"
    "7 weeks of 7 days is 7 groups of 7: multiplication. The division starts with the total, 21 days.")
  (wrong "21 days. 7 days pass. How many days are left?"
    "Days passing takes some away: that is 21 - 7. Division counts how many weeks fit in 21 days.")
  (hint "The total is 21. Each group is 7."))
```

So: when you know how many go in each group, divide the total by that number to find how many groups.

# Lecture

## The question turns around

In the last lesson, you knew how many groups there were. You found how many each group gets.

Now the question turns around. You know how many go in each group. You need to find how many groups.

Ava has 15 eggs. She puts 3 eggs in each nest. How many nests does she fill?

```figure
(if (= (said) 0)
  (begin
    (text 160 40 "3 groups: how many in each?" 'centre 'body 'bold)
    (ring 76 120 32 'ink 1.5)
    (ring 160 120 32 'ink 1.5)
    (ring 244 120 32 'ink 1.5)
    (text 76 126 "?" 'centre 'body)
    (text 160 126 "?" 'centre 'body)
    (text 244 126 "?" 'centre 'body)))
(if (= (said) 1)
  (begin
    (text 160 40 "3 in each: how many groups?" 'centre 'body 'bold)
    (ring 160 120 32 'ink 1.5)
    (md-dots 160 120 3 32 'ink)
    (text 160 190 "? groups" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (for-range 0 15
      (lambda (i) (circle (+ 112 (* 24 (modulo i 5))) (+ 60 (* 24 (quotient i 5))) 8 'ink)))
    (text 160 150 "15 eggs, 3 in each nest" 'centre 'body)
    (text 160 190 "how many nests?" 'centre 'body 'bold)))
```

---

## Make groups of 3

Here is one way. Take 3 eggs and put them in a nest.

Then take 3 more for the next nest. Keep going until no eggs are left.

Now count the nests: 1, 2, 3, 4, 5. Ava fills 5 nests.

```figure
(define k (if (>= (said) 2) 5 (clamp (floor (/ (seconds) 1.2)) 0 5)))
(for-range (* 3 k) 15
  (lambda (i) (circle (+ 112 (* 24 (modulo i 5))) (+ 30 (* 24 (quotient i 5))) 8 'ink)))
(md-groups 14 116 k 3 26 5 'ink)
(if (= k 5) (text 160 100 "no eggs left" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 40 186 "1" 'centre 'small 'bold)
    (text 100 186 "2" 'centre 'small 'bold)
    (text 160 186 "3" 'centre 'small 'bold)
    (text 220 186 "4" 'centre 'small 'bold)
    (text 280 186 "5" 'centre 'small 'bold)
    (text 160 212 "5 nests" 'centre 'body 'bold)))
```

---

## It is still division

Finding how many groups is division too. Ava's eggs give 15 divided by 3 equals 5.

15 is the total. 3 is how many go in each nest. 5 is how many nests.

So 15 divided by 3 can mean two things. It can mean 15 shared into 3 groups. Then each group gets 5.

Or it can mean 15 in groups of 3. Then there are 5 groups. Both ways give 5.

```figure
(still
  (text 80 44 "15" 'centre 'big)
  (text 120 44 "÷" 'centre 'big)
  (text 160 44 "3" 'centre 'big)
  (text 200 44 "=" 'centre 'big)
  (text 240 44 "5" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 80 68 "total" 'centre 'small)
    (text 160 68 "in each" 'centre 'small)
    (text 240 68 "groups" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (md-groups 20 96 3 5 20 3 'ink)
    (text 88 160 "3 groups of 5" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (md-groups 176 92 5 3 16 3 'ink)
    (text 232 186 "5 groups of 3" 'centre 'small)
    (text 160 212 "both give 5" 'centre 'body 'bold)))
```

---

## Jump back to 0

You can also use a number line. Start at 15, the total.

Jump back 3 at a time. Each jump takes away one nest of 3 eggs.

15, 12, 9, 6, 3, 0. Now count the jumps, not the numbers. There are 5.

```figure
(number-line 30 290 120 0 15 1 3)
(define k (if (>= (said) 2) 5 (if (= (said) 1) (clamp (floor (/ (seconds) 1)) 0 5) 0)))
(md-jumps 15 k -3 'ink)
(nl-mark 15 'ink)
(if (>= (said) 2)
  (begin
    (text 160 180 "5 jumps of 3 reach 0" 'centre 'body)
    (text 160 210 "15 ÷ 3 = 5" 'centre 'big 'bold)))
```

---

## Count the groups

Here are two slips to watch for.

Some people answer 3. But 3 is how many eggs go in each nest. The question asks how many nests.

Some people answer 12. That is 15 take away 3. It uses up only one nest.

Keep making nests until all 15 eggs are used. Then count the nests.

```figure
(still (text 160 30 "15 eggs, 3 in each. How many nests?" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 80 72 "3" 'centre 'big)
    (line 66 66 94 66 'ink 2)
    (text 80 94 "that is in each" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 240 72 "12" 'centre 'big)
    (line 222 66 258 66 'ink 2)
    (text 240 94 "only 1 nest used" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (md-groups 14 112 5 3 26 5 'ink)
    (text 160 202 "5 nests" 'centre 'big 'bold)))
```

---

## Count up instead

You can also count up. There are 24 children. Each team has 6. How many teams?

Count by 6s until you reach 24: 6, 12, 18, 24.

You said 4 numbers. So there are 4 teams. 24 divided by 6 is 4.

```figure
(still
  (for-range 0 24
    (lambda (i) (circle (+ 90 (* 20 (modulo i 6))) (+ 50 (* 30 (quotient i 6))) 6 'ink))))
(if (>= (said) 1)
  (for-range 0 4
    (lambda (r)
      (frame 76 (+ 38 (* 30 r)) 128 24 'ink 1)
      (text 236 (+ 55 (* 30 r)) (fmt (* 6 (+ r 1)) 0) 'centre 'body 'bold))))
(if (>= (said) 2)
  (begin
    (text 160 182 "4 teams of 6" 'centre 'body)
    (text 160 210 "24 ÷ 6 = 4" 'centre 'big 'bold)))
```

---

## An example, slowly

Ian has 14 socks. He puts them in pairs. A pair is 2 socks. How many pairs does he make?

The total is 14. Each group has 2.

Count by 2s up to 14: 2, 4, 6, 8, 10, 12, 14.

Now count how many 2s you said. There are 7.

So 14 divided by 2 is 7. Ian makes 7 pairs.

```figure
(define (pair i)
  (let ((px (+ 30 (* 38 i))))
    (rect (+ px 5) 46 9 28 'grey)
    (rect (+ px 18) 46 9 28 'grey)))
(still (for-range 0 7 pair))
(if (>= (said) 1)
  (begin
    (for-range 0 7 (lambda (i) (frame (+ 30 (* 38 i)) 40 32 40 'ink 1)))
    (text 160 140 "total 14, 2 in each" 'centre 'body)))
(if (>= (said) 2)
  (for-range 0 7
    (lambda (i) (text (+ 46 (* 38 i)) 100 (fmt (* 2 (+ i 1)) 0) 'centre 'small 'bold))))
(if (>= (said) 3)
  (for-range 0 7
    (lambda (i) (text (+ 46 (* 38 i)) 30 (fmt (+ i 1) 0) 'centre 'small))))
(if (>= (said) 4) (text 160 200 "14 ÷ 2 = 7 pairs" 'centre 'big 'bold))
```

---

## Days and weeks

This kind of division is all around you. A week has 7 days.

How many weeks are in 21 days? Count by 7s: 7, 14, 21. That is 3 weeks.

So 21 divided by 7 is 3.

```figure
(still
  (grid 75 40 7 3 24)
  (for-range 0 21
    (lambda (i)
      (text (+ 87 (* 24 (modulo i 7))) (+ 57 (* 24 (quotient i 7))) (fmt (+ i 1) 0) 'centre 'small))))
(if (>= (said) 1)
  (begin
    (text 266 57 "7" 'centre 'body 'bold)
    (text 266 81 "14" 'centre 'body 'bold)
    (text 266 105 "21" 'centre 'body 'bold)
    (text 160 150 "3 weeks" 'centre 'body)))
(if (>= (said) 2) (text 160 196 "21 ÷ 7 = 3" 'centre 'big 'bold))
```

---

## In short

Sometimes you know how many go in each group. Then you divide to find how many groups.

Make groups until none are left. Or jump back to 0, or count up. Then count the groups.

15 divided by 3 is 5. That is 5 groups of 3.

```figure
(still (md-groups 14 30 5 3 26 5 'ink))
(text 160 120 "you know: how many in each" 'centre 'small)
(text 160 140 "you find: how many groups" 'centre 'small 'bold)
(if (>= (said) 1) (text 160 170 "make groups, jump back, count up" 'centre 'small))
(if (>= (said) 2) (text 160 206 "15 ÷ 3 = 5" 'centre 'big 'bold))
```
