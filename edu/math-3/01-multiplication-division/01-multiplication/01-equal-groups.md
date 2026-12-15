# Equal groups

```lesson
(objective "Describe a set of objects as a number of equal groups of the same size, and find the total by adding.")
(standards "3.OA.A.1")
(minutes 20)
(keywords "equal groups")
```

You can find how many there are in all when things come in equal groups.

Look at the bags of apples. Each bag holds 4 apples. When every group
has the same number of things, they are **equal groups**.

```figure
(md-groups 40 50 3 4 36 3 'ink)
(label 76 150 "4" 'body)
(label 156 150 "4" 'body)
(label 236 150 "4" 'body)
(caption "3 bags. Each bag holds 4 apples.")
```

```check
(number
  (ask "How many apples are in each bag?")
  (answer 4)
  (wrong-if 3 "3 is the number of bags. Look inside one bag and count the apples.")
  (wrong-if 12 "12 is all the apples in all the bags. The question asks about one bag.")
  (hint "Pick one bag. Count the dots inside it."))
```

---

## Same size or not?

Groups are equal only when each group has the same number. Count
every group before you say they are equal.

```figure
(label 160 22 "A" 'body 'bold)
(md-groups 52 30 3 3 30 3 'ink)
(label 160 130 "B" 'body 'bold)
(md-groups 52 138 1 2 30 3 'ink)
(md-groups 128 138 1 3 30 3 'ink)
(md-groups 204 138 1 4 30 3 'ink)
```

```check
(choice
  (ask "Which picture shows equal groups?")
  (right "A")
  (wrong "B"
    "B has 3 groups too, but they hold 2, 3 and 4 dots. The groups are not the same size, so they are not equal.")
  (wrong "Both A and B"
    "Both have 3 groups. But only in A does every group hold the same number of dots.")
  (hint "Count the dots in each group of B. Are the numbers the same?"))
```

---

## Say it in words

To describe equal groups, say 2 numbers: how many groups, and how many
in each group.

This picture shows **4 groups of 2**. The first number tells how many
groups. The second tells how many are in each group.

```figure
(md-groups 22 70 4 2 30 4 'ink)
(caption "4 groups of 2")
```

```check
(choice
  (ask "There are 5 plates. Each plate has 3 cookies. How do you describe them?")
  (right "5 groups of 3")
  (wrong "3 groups of 5"
    "The first number tells how many groups. There are 5 plates, so there are 5 groups. Each group has 3.")
  (wrong "8 groups"
    "8 is 5 + 3, but that mixes plates and cookies. Say the number of groups, then the number in each.")
  (hint "How many plates are there? That is the number of groups."))
```

---

## Add to find the total

To find how many in all, add the same number once for each group.
Move the slider to change the number of groups. Each group holds 3.

```figure
(define n (slider 'n 1 6 3 "Groups" 1))
(md-groups 64 16 n 3 28 3 'ink)
(label 160 168 (string-append (fmt n 0) " groups of 3") 'body)
(label 160 196 (string-append (md-adds 3 n) " = " (fmt (* 3 n) 0)) 'body 'bold)
```

```check
(number
  (ask "There are 5 groups of 3. How many are there in all?")
  (answer 15) (from "3 + 3 + 3 + 3 + 3")
  (wrong-if 8 "8 is 5 + 3. You need to add 3 once for each of the 5 groups: 3 + 3 + 3 + 3 + 3.")
  (wrong-if 12 "That is 4 groups of 3. Count the groups again: there are 5.")
  (hint "Write 3 five times, with + signs between.")
  (hint "Count on by 3s: 3, 6, 9, 12 ..."))
```

---

## Worked example

```example
(example
  (problem "Sam has 4 boxes. Each box holds 5 crayons. How many crayons are there in all?")
  (step "Each box holds the same number, so these are equal groups: 4 groups of 5.")
  (step "Add 5 once for each box: 5 + 5 + 5 + 5.")
  (step "5 + 5 = 10, 10 + 5 = 15, 15 + 5 = 20.")
  (answer "There are 20 crayons."))
```

```example
(example
  (problem "There are 3 vases. Each vase has 6 flowers. How many flowers are there in all?")
  (step "These are equal groups: 3 groups of 6.")
  (step "Add 6 once for each vase: 6 + 6 + 6.")
  (step (number (ask "What is 6 + 6 + 6?") (answer 18) (from "6 + 6 + 6")
    (wrong-if 12 "That is 6 + 6, only 2 vases. There are 3 vases.")))
  (answer "There are 18 flowers."))
```

---

## Practice

```figure
(md-groups 14 60 4 4 32 4 'ink)
```

```check
(choice
  (ask "How do you describe the picture?")
  (right "4 groups of 4")
  (wrong "16 groups of 1"
    "There are 16 dots, but they are in 4 circles. Each circle is 1 group.")
  (wrong "4 groups of 16"
    "16 is all the dots. Each group holds only the dots in its own circle.")
  (hint "Count the circles. Then count the dots in one circle."))
```

```check
(number
  (ask "How many dots are there in all?")
  (answer 16) (from "4 + 4 + 4 + 4")
  (wrong-if 8 "8 is 4 + 4, which is only 2 groups. Add 4 once for each of the 4 groups.")
  (hint "Add 4 + 4 + 4 + 4."))
```

---

```check
(number
  (ask "A bike has 2 wheels. How many wheels do 6 bikes have?")
  (answer 12) (unit "wheels") (from "2 + 2 + 2 + 2 + 2 + 2")
  (wrong-if 8 "8 is 6 + 2. Each bike is a group of 2 wheels, so add 2 six times.")
  (hint "There are 6 groups of 2.")
  (hint "Count by 2s six times: 2, 4, 6 ..."))
```

```check
(choice
  (ask "Mia puts 10 marbles into 3 cups: 4, 3 and 3. Are these equal groups?")
  (right "No: the cups do not all hold the same number")
  (wrong "Yes: every cup has marbles"
    "Groups are equal only when each one has the same number. One cup has 4, and the others have 3.")
  (wrong "Yes: there are 3 cups"
    "The number of cups does not matter. What matters is that each cup holds the same number, and here they do not.")
  (hint "Look at the 3 numbers: 4, 3 and 3. Are they all the same?"))
```

So: equal groups all hold the same number. To find the total, add that number once for each group.

# Lecture

## Bags of apples

Here are 3 bags of apples. Look inside each bag.

Count the apples in one bag. There are 4. Now count the next bag. It has 4 too. So does the last bag.

When every group has the same number, the groups are called equal groups.

```figure
(still (md-groups 40 40 3 4 36 3 'ink))
(if (>= (said) 1)
  (begin
    (text 76 140 "4" 'centre 'body 'bold)
    (text 156 140 "4" 'centre 'body 'bold)
    (text 236 140 "4" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 190 "equal groups" 'centre 'big 'bold))
```

---

## Count every group

Are these groups equal? You have to count to know.

The top row has 3, 3 and 3. They are all the same. These groups are equal.

The bottom row has 2, 3 and 4. They are not the same. These groups are not equal.

Both rows have 3 groups. That is not enough. Each group must hold the same number.

```figure
(still
  (md-groups 52 30 3 3 30 3 'ink)
  (md-groups 52 128 1 2 30 3 'ink)
  (md-groups 128 128 1 3 30 3 'ink)
  (md-groups 204 128 1 4 30 3 'ink))
(if (>= (said) 1) (text 160 114 "3, 3, 3: equal" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 212 "2, 3, 4: not equal" 'centre 'small 'bold))
```

---

## Say it in words

To tell about equal groups, you say 2 numbers.

First, say how many groups. Here there are 4 groups.

Then, say how many are in each group. Each group has 2.

So you say: 4 groups of 2. The number of groups comes first.

```figure
(still (md-groups 22 60 4 2 30 4 'ink))
(if (>= (said) 1)
  (begin
    (text 52 48 "1" 'centre 'small)
    (text 120 48 "2" 'centre 'small)
    (text 188 48 "3" 'centre 'small)
    (text 256 48 "4" 'centre 'small)
    (text 160 150 "4 groups" 'centre 'body)))
(if (>= (said) 2) (text 160 176 "2 in each" 'centre 'body))
(if (>= (said) 3) (text 160 210 "4 groups of 2" 'centre 'big 'bold))
```

---

## Which number comes first?

Here is a slip people make. There are 5 plates. Each plate has 3 cookies.

That is 5 groups of 3. There are 5 plates, so there are 5 groups.

It is not 3 groups of 5. That would be 3 plates, with 5 cookies on each.

The two pictures look different. So say the number of groups first.

```figure
(still (md-groups 34 50 5 3 22 5 'ink))
(if (>= (said) 1) (text 160 122 "5 groups of 3" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (md-groups 86 140 3 5 22 3 'ink)
    (text 160 212 "3 groups of 5" 'centre 'body)))
```

---

## Add to find how many

How many apples are there in all? You can add to find out.

Add 4 once for each bag. That is 4 plus 4 plus 4.

First, 4 and 4 make 8. Then 8 and 4 make 12.

So 3 groups of 4 make 12 apples in all.

```figure
(still (md-groups 40 30 3 4 36 3 'ink))
(if (>= (said) 1)
  (text 160 172 (if (>= (said) 3) "4 + 4 + 4 = 12" "4 + 4 + 4") 'centre 'big))
(if (>= (said) 2)
  (begin
    (text 76 130 "4" 'centre 'small 'bold)
    (text 156 130 "8" 'centre 'small 'bold)
    (text 236 130 "12" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 206 "12 apples" 'centre 'body 'bold))
```

---

## More and more groups

Watch the groups grow. Each new group holds 3.

Each new group adds 3 more. So the total goes 3, 6, 9, 12, 15, 18.

That is counting by 3s. It is a fast way to add equal groups.

```figure
(define n (+ 1 (modulo (floor (/ (seconds) 1.5)) 6)))
(md-groups 64 24 n 3 28 3 'ink)
(text 160 164 (string-append (fmt n 0) " groups of 3") 'centre 'body)
(text 160 188 (string-append (md-adds 3 n) " = " (fmt (* 3 n) 0)) 'centre 'body 'bold)
(if (>= (said) 1) (text 160 214 "3, 6, 9, 12, 15, 18" 'centre 'small))
```

---

## An example, slowly

Sam has 4 boxes of crayons. Each box holds 5 crayons. How many crayons are there?

Every box holds the same number. So these are equal groups: 4 groups of 5.

Add 5 once for each box. 5 plus 5 is 10.

Add the next box: 10 plus 5 is 15. Add the last box: 15 plus 5 is 20.

So Sam has 20 crayons in all.

```figure
(still (md-groups 22 30 4 5 30 4 'ink))
(if (>= (said) 1) (text 40 122 "4 groups of 5" 'left 'body))
(if (>= (said) 2) (text 40 146 "5 + 5 = 10" 'left 'body))
(if (>= (said) 3) (text 40 170 "10 + 5 = 15, 15 + 5 = 20" 'left 'body))
(if (>= (said) 4) (text 40 204 "20 crayons" 'left 'big 'bold))
```

---

## Equal groups all around

Equal groups are all around you.

A bike has 2 wheels. So 6 bikes are 6 groups of 2 wheels.

Add 2 once for each bike: 2, 4, 6, 8, 10, 12. That is 12 wheels.

Eggs come in boxes. Socks come in pairs. Look for equal groups today.

```figure
(define (bike x y)
  (ring (- x 14) y 10 'ink 1.5)
  (ring (+ x 14) y 10 'ink 1.5)
  (path (list (- x 14) y (- x 2) (- y 14) (+ x 10) (- y 14) (+ x 14) y) 'ink 1.5))
(still
  (bike 70 70) (bike 160 70) (bike 250 70)
  (bike 70 140) (bike 160 140) (bike 250 140))
(if (>= (said) 1) (text 160 190 "6 groups of 2" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 70 44 "2" 'centre 'small 'bold)
    (text 160 44 "4" 'centre 'small 'bold)
    (text 250 44 "6" 'centre 'small 'bold)
    (text 70 114 "8" 'centre 'small 'bold)
    (text 160 114 "10" 'centre 'small 'bold)
    (text 250 114 "12" 'centre 'small 'bold)
    (text 160 214 "2 + 2 + 2 + 2 + 2 + 2 = 12" 'centre 'small 'bold)))
```

---

## In short

Equal groups all hold the same number.

To tell about them, say how many groups. Then say how many are in each.

To find how many in all, add that number once for each group.

```figure
(still (md-groups 62 20 3 4 30 3 'ink))
(text 160 110 "the same number in each" 'centre 'body)
(if (>= (said) 1) (text 160 140 "3 groups of 4" 'centre 'body))
(if (>= (said) 2) (text 160 178 "4 + 4 + 4 = 12" 'centre 'big 'bold))
```
