# Partial quotients

```lesson
(objective "Divide a number of up to 4 digits by a two-digit number by taking away multiples of the divisor and adding the partial quotients.")
(standards "5.NBT.B.6")
(minutes 25)
```

You can divide by a two-digit number by taking away easy groups.

Find 1,512 ÷ 24. Take away groups of 24 you know:

- 50 groups: $50 * 24 = 1200$. 312 is left.
- 10 groups: $10 * 24 = 240$. 72 is left.
- 3 groups: $3 * 24 = 72$. 0 is left.

Add the partial quotients: $50 + 10 + 3 = 63$. So 1,512 ÷ 24 = 63.

```figure
(define k (slider 'k 0 3 3 "Steps" 1))
(m5p1-quot 160 22 1512 24 '(50 10 3) k)
(label 160 210 (if (= k 3) "50 + 10 + 3 = 63 groups" "") 'body 'bold)
```

```check
(number
  (ask "Find 988 ÷ 26. Take away 30 groups of 26 first.")
  (answer 38) (from "988 ÷ 26") (true "26 * 38 = 988")
  (wrong-if 30 "30 groups use 780, and 208 is left. 208 is 8 more groups of 26.")
  (wrong-if 8 "Add every partial quotient: 30 + 8.")
  (hint "30 × 26 = 780. 988 - 780 = 208.")
  (hint "How many groups of 26 are in 208?"))
```

---

## Easy multiples

Groups of 10, 20, 50 and 100 are easy to find. Make a short list first:

| Groups | of 34 |
| 1 | 34 |
| 10 | 340 |
| 20 | 680 |
| 100 | 3,400 |

For 3,672 ÷ 34: take away 100 groups (3,400), and 272 is left. Then 8
groups: $8 * 34 = 272$. So 3,672 ÷ 34 = 108.

```check
(number
  (ask "Find 2,795 ÷ 43. Start with 50 groups of 43.")
  (answer 65) (from "2795 ÷ 43") (true "43 * 65 = 2795")
  (wrong-if 50 "50 groups use 2,150, and 645 is left. Keep taking away: 10 groups, then 5.")
  (wrong-if 15 "Add the first 50 groups too: 50 + 10 + 5 = 65.")
  (hint "50 × 43 = 2,150. 2,795 - 2,150 = 645.")
  (hint "10 × 43 = 430. 645 - 430 = 215. 5 × 43 = 215."))
```

---

## Any groups work

You may take away bigger or smaller groups. Fewer steps are quicker,
but the quotient is the same.

```check
(choice
  (ask "Ana finds 897 ÷ 23 as 10 + 10 + 10 + 9. Ben finds it as 30 + 9. Who is right?")
  (right "Both: 10 + 10 + 10 + 9 = 30 + 9 = 39" (true "23 * 39 = 897"))
  (wrong "Only Ben: you must take the biggest groups." (false "10 + 10 + 10 + 9 != 39")
    "Any groups you can take away work. Ana just takes more steps.")
  (wrong "Only Ana: Ben's groups are too big." (false "23 * 30 > 897")
    "30 × 23 = 690, which is less than 897, so Ben can take 30 groups.")
  (hint "Add each person's partial quotients."))
```

---

## Worked example

```example
(example
  (problem "Divide 5,250 ÷ 42.")
  (step "100 × 42 = 4,200. 5,250 - 4,200 = 1,050.")
  (step "20 × 42 = 840. 1,050 - 840 = 210.")
  (step "5 × 42 = 210. 210 - 210 = 0.")
  (answer "100 + 20 + 5 = 125, so 5,250 ÷ 42 = 125"))
```

```example
(example
  (problem "Divide 1,938 ÷ 17.")
  (step "100 × 17 = 1,700. 238 is left.")
  (step "10 × 17 = 170. 68 is left. 4 × 17 = 68. 0 is left.")
  (step (number (ask "Add the partial quotients.") (answer 114) (from "1938 ÷ 17") (true "17 * 114 = 1938")
    (wrong-if 14 "Add the 100 groups too: 100 + 10 + 4.")))
  (answer "1,938 ÷ 17 = 114"))
```

---

## Practice

```check
(number
  (ask "Find 7,344 ÷ 36.")
  (answer 204) (from "7344 ÷ 36") (true "36 * 204 = 7344")
  (wrong-if 24 "200 groups of 36 come first: 7,200. Then 4 groups: 144. 200 + 4 = 204.")
  (hint "200 × 36 = 7,200. 7,344 - 7,200 = 144."))
```

```check
(number
  (ask "Find 3,842 ÷ 34.")
  (answer 113) (from "3842 ÷ 34") (true "34 * 113 = 3842")
  (wrong-if 13 "The first step is 100 groups: 3,400. Then 13 groups: 442. 100 + 13 = 113.")
  (hint "100 × 34 = 3,400. 3,842 - 3,400 = 442.")
  (hint "10 × 34 = 340. 442 - 340 = 102. 3 × 34 = 102."))
```

---

```check
(number
  (ask "A ferry carries 1,344 people in trips of 24 people each. How many trips?")
  (answer 56) (from "1344 ÷ 24") (unit "trips") (true "24 * 56 = 1344")
  (wrong-if 32256 "Putting people into equal trips is dividing: 1,344 ÷ 24.")
  (hint "50 × 24 = 1,200."))
```

```check
(number
  (ask "Find 2,346 ÷ 51.")
  (answer 46) (from "2346 ÷ 51") (true "51 * 46 = 2346")
  (wrong-if 40 "40 groups use 2,040, and 306 is left. 306 is 6 more groups of 51.")
  (hint "40 × 51 = 2,040. 2,346 - 2,040 = 306."))
```

So: take away easy groups of the divisor until nothing is left, and add
the partial quotients.

# Lecture

## Cards in packs

A card club has 1,512 trading cards. It puts them in packs of 24. How
many packs can it make?

That is 1,512 divided by 24.

In the last lesson, you estimated quotients like this one. Now you will
find the exact answer, with partial quotients.

```figure
(still
  (for-range 0 5 (lambda (i)
    (frame (+ 40 (* 42 i)) 50 32 44 'ink 1.5)
    (text (+ 56 (* 42 i)) 77 "24" 'centre 'small)))
  (text 280 77 "..." 'right 'body)
  (text 160 125 "1,512 cards, 24 in each pack" 'centre 'small))
(if (>= (said) 1) (text 160 170 "1,512 ÷ 24 = ?" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 205 "the exact answer" 'centre 'body))
```

---

## Many groups at once

Dividing asks a question: how many groups of 24 fit in 1,512?

You could take away 24, then 24 again, and again. But that would take a
very long time.

Instead, take away many groups at once. Use groups that are easy to
find.

```figure
(still (text 160 40 "how many groups of 24 in 1,512?" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 160 90 "1,512 - 24 - 24 - 24 - 24 - ..." 'centre 'small)
    (text 160 112 "one group at a time: too slow" 'centre 'small)))
(if (>= (said) 2) (text 160 160 "take many groups at once" 'centre 'body 'bold))
```

---

## Easy groups

First, make a short list of easy groups of 24. One group is 24.

Then 10 groups is 240. And 20 groups is double that, 480. And 50
groups is 5 times 240, which is 1,200.

What about 100 groups? That is 2,400, more than 1,512. So 100 groups
are too many here.

```figure
(define n (cond ((= (said) 0) 1) ((= (said) 1) 4) (else 5)))
(still
  (text 110 40 "groups" 'centre 'small 'bold)
  (text 210 40 "of 24" 'centre 'small 'bold)
  (line 60 48 260 48 'ink 1))
(for-range 0 n (lambda (i)
  (text 110 (+ 70 (* 26 i)) (list-ref '("1" "10" "20" "50" "100") i) 'centre 'body)
  (text 210 (+ 70 (* 26 i)) (list-ref '("24" "240" "480" "1,200" "2,400") i) 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (line 80 169 240 169 'ink 2)
    (text 160 205 "more than 1,512: too many" 'centre 'small 'bold)))
```

---

## Take away, step by step

Start with 1,512. Take away 50 groups, which is 1,200. That leaves 312.

From 312, take away 10 groups, which is 240. That leaves 72.

And 72 is 3 groups of 24, since 3 times 24 is 72. Take them away, and
0 is left.

Now add the partial quotients: 50 plus 10 plus 3 is 63. So 1,512
divided by 24 is 63.

```figure
(define k (min 3 (+ (said) 1)))
(m5p1-quot 160 30 1512 24 '(50 10 3) k)
(if (>= (said) 3) (text 160 200 "50 + 10 + 3 = 63" 'centre 'big 'bold))
```

---

## Why you add them

Why can you add the partial quotients? Each step took away whole groups
of 24.

First 50 groups, then 10 groups, then 3 groups. Together that is 63
groups.

And those 63 groups used up all 1,512 cards. So you can check by
multiplying: 63 times 24 is 1,512.

```figure
(still
  (text 160 36 "not to scale" 'centre 'small)
  (path (list 30 72 30 64 290 64 290 72) 'ink 1)
  (text 160 58 "1,512 cards" 'centre 'small 'bold)
  (frame 30 80 170 40 'ink 1.5)
  (frame 200 80 55 40 'ink 1.5)
  (frame 255 80 35 40 'ink 1.5)
  (text 115 140 "1,200" 'centre 'small)
  (text 227 140 "240" 'centre 'small)
  (text 272 140 "72" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 115 105 "50 groups" 'centre 'small)
    (text 227 105 "10" 'centre 'small)
    (text 272 105 "3" 'centre 'small)
    (text 160 175 "50 + 10 + 3 = 63 groups" 'centre 'body)))
(if (>= (said) 2) (text 160 210 "63 × 24 = 1,512" 'centre 'big 'bold))
```

---

## Any groups work

You do not have to pick the biggest groups. Tess takes 20 groups at a
time: 20, then 20, then 20. That uses 1,440 cards. Then Tess takes 3
more groups.

Tess adds 20, 20, 20 and 3. That makes 63.

Omar takes 60 groups at once, which is also 1,440. Then Omar takes 3
more. That is 63 too.

Fewer steps are quicker. But any groups you can take away give the
same quotient.

```figure
(still
  (text 90 40 "Tess" 'centre 'body 'bold)
  (text 230 40 "Omar" 'centre 'body 'bold)
  (line 160 28 160 185 'grey 1)
  (for-range 0 4 (lambda (i)
    (text 90 (+ 70 (* 22 i)) (list-ref '("20 groups" "20 groups" "20 groups" "3 groups") i) 'centre 'small))))
(if (>= (said) 1) (text 90 175 "63 groups" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 230 70 "60 groups" 'centre 'small)
    (text 230 92 "3 groups" 'centre 'small)
    (text 230 175 "63 groups" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 210 "fewer steps, same answer" 'centre 'small 'bold))
```

---

## A common slip

Here is a slip to watch for. Someone finds 3,672 divided by 34.

They take away 100 groups, 3,400, and 272 is left. Then 8 groups use up
the 272. They write 8 as the answer.

But 8 is only the last step. Add every partial quotient: 100 plus 8
is 108.

Another slip is taking away more than is left. With 272 left, 10 groups
of 34 is 340. That is too many.

```figure
(m5p1-quot 160 30 3672 34 '(100 8) (if (>= (said) 1) 2 0))
(if (= (said) 1) (text 160 160 "the answer is 8?" 'centre 'body))
(if (>= (said) 2) (text 160 160 "100 + 8 = 108" 'centre 'big 'bold))
(if (>= (said) 3) (text 160 200 "272 left: 10 × 34 = 340 is too many" 'centre 'small))
```

---

## An example, slowly

Let us divide 5,250 by 42.

Take away 100 groups of 42, which is 4,200. That leaves 1,050.

Take away 20 groups, which is 840. That leaves 210.

Then 5 groups is 210. Take it away, and 0 is left.

Add the partial quotients: 100 plus 20 plus 5 is 125. Check: 125 times
42 is 5,250.

```figure
(m5p1-quot 170 22 5250 42 '(100 20 5) (min 3 (said)))
(if (>= (said) 4)
  (begin
    (text 160 180 "100 + 20 + 5 = 125" 'centre 'big 'bold)
    (text 160 205 "check: 125 × 42 = 5,250" 'centre 'body)))
```

---

## In short

So the card club can make 63 packs of 24 cards.

To divide with partial quotients, take away easy groups of the divisor
until nothing is left.

Then add the partial quotients, and check by multiplying. Next, you will
try it yourself.

```figure
(still
  (text 160 40 "1,512 ÷ 24 = 63" 'centre 'big 'bold)
  (text 160 64 "63 packs of 24 cards" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 110 "take away easy groups" 'centre 'body)
    (text 160 132 "until nothing is left" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (text 160 175 "add the partial quotients" 'centre 'body 'bold)
    (text 160 200 "check: 63 × 24 = 1,512" 'centre 'small)))
```
