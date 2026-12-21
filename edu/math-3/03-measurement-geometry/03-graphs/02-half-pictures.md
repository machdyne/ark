# Half pictures

```lesson
(objective "Read half a picture on a picture graph with a scale.")
(standards "3.MD.B.3")
(minutes 20)
```

You can read a half picture on a picture graph.

Sometimes a row ends with half a picture. Half a picture stands for half of the scale.

Here each circle is 2 votes. So half a circle is 1 vote.

```figure
(ms-pgraph '(("Soccer" 3.5) ("Swim" 2) ("Tennis" 1.5)) "= 2 votes")
(label 160 14 "Favorite sport" 'small 'bold)
```

```check
(number
  (ask "Each circle is 2 votes. How many votes is half a circle?")
  (answer 1) (from "2 / 2")
  (wrong-if 2 "2 votes is a whole circle. Half a circle is half of 2.")
  (hint "What is half of 2?"))
```

---

## Count the whole pictures, then the half

Soccer has 3 whole circles and a half. Count by 2s for the whole circles: 2, 4, 6. Then add 1 for the half.

$$ 6 + 1 = 7 $$

```figure
(ms-pgraph '(("Soccer" 3.5) ("Swim" 2) ("Tennis" 1.5)) "= 2 votes")
(label 160 14 "Favorite sport" 'small 'bold)
```

```check
(number
  (ask "How many votes did tennis get?")
  (answer 3) (from "2 + 1")
  (wrong-if 4 "The second circle is only half. It is 1 vote, not 2. So 2 + 1 = 3.")
  (wrong-if 2 "Do not forget the half circle. It is 1 more vote.")
  (hint "Tennis has 1 whole circle and a half.")
  (hint "1 whole circle is 2. Half is 1."))
```

---

## Half of 10

When each picture is 10, half a picture is 5.

```figure
(ms-pgraph '(("Plums" 2.5) ("Figs" 4) ("Limes" 3.5)) "= 10 fruits")
(label 160 14 "Fruit sold" 'small 'bold)
```

```check
(number
  (ask "How many limes were sold?")
  (answer 35) (from "3 * 10 + 5")
  (wrong-if 40 "The last circle is only half. Half of 10 is 5, not 10.")
  (wrong-if 31 "Half a circle is half of 10, which is 5, not 1.")
  (hint "3 whole circles are 30.")
  (hint "Half a circle is half of 10."))
```

---

## A worked example

```figure
(ms-pgraph '(("Plums" 2.5) ("Figs" 4) ("Limes" 3.5)) "= 10 fruits")
(label 160 14 "Fruit sold" 'small 'bold)
```

```example
(example
  (problem "How many plums were sold?")
  (step "The key says 1 circle is 10 fruits.")
  (step "Plums have 2 whole circles: 10, 20.")
  (step "The half circle is half of 10, which is 5.")
  (step (number (ask "20 + 5 = ?") (answer 25) (from "20 + 5")
          (wrong-if 30 "The half circle is 5, not 10. 20 + 5 = 25.")))
  (answer "25 plums were sold."))
```

---

## Now you finish one

```figure
(ms-pgraph '(("Red" 4.5) ("Blue" 2) ("Gold" 1.5)) "= 4 beads")
(label 160 14 "Beads in a jar" 'small 'bold)
```

Each circle is 4 beads. Red has 4 whole circles and a half. 4 whole circles are 16 beads.

```check
(number
  (ask "How many red beads are there?")
  (answer 18) (from "4 * 4 + 2")
  (wrong-if 20 "The last circle is only half. Half of 4 is 2, so add 2, not 4.")
  (wrong-if 17 "Half a circle is half of 4, which is 2, not 1.")
  (hint "Half of 4 is 2.")
  (hint "16 + 2 = ?"))
```

---

## Practice

```figure
(ms-pgraph '(("Red" 4.5) ("Blue" 2) ("Gold" 1.5)) "= 4 beads")
(label 160 14 "Beads in a jar" 'small 'bold)
```

```check
(number
  (ask "How many gold beads are there?")
  (answer 6) (from "4 + 2")
  (wrong-if 8 "The second circle is only half. It is 2 beads, not 4.")
  (wrong-if 5 "Half a circle is half of 4, which is 2, not 1.")
  (hint "1 whole circle is 4. Half a circle is 2."))
```

```check
(choice
  (ask "A key says each picture is 6 apples. What does half a picture stand for?")
  (right "3 apples" (true "6 / 2 = 3"))
  (wrong "6 apples" (false "6 / 2 = 6")
    "6 apples is a whole picture. Half a picture is half of 6.")
  (wrong "1 apple" (false "6 / 2 = 1")
    "Half a picture is not always 1. It is half of the scale, and half of 6 is 3.")
  (hint "What is half of 6?"))
```

---

```check
(choice
  (ask "Each picture is 10 votes. Which row shows 15 votes?")
  (right "1 whole picture and a half")
  (wrong "1 whole picture and 5 more pictures"
    "5 more pictures would be 50 more votes. Half a picture is 5 votes.")
  (wrong "15 pictures"
    "15 pictures would be 150 votes. Each picture stands for 10.")
  (hint "1 picture is 10. How do you show 5 more?"))
```

Now you can read half a picture: it stands for half of the scale.

# Lecture

## One vote too many

A class voted for a favorite sport. On this graph, each circle stands for 2 votes.

Soccer got 7 votes. 3 circles make 6 votes. But 7 is 1 more than 6.

A 4th whole circle would make 8. That is too many. So the graph shows half a circle.

```figure
(ms-pgraph (list (list "Soccer" (if (>= (said) 2) 3.5 3)) (list "Swim" 2) (list "Tennis" 1.5)) "= 2 votes")
(if (>= (said) 1) (text 160 150 "3 circles: 6 votes" 'centre 'body))
(if (>= (said) 2) (text 160 174 "half a circle: 1 more" 'centre 'body 'bold))
```

---

## Half of the scale

A whole circle stands for 2 votes. That is the scale.

Half a circle stands for half of that. Half of 2 is 1.

So on this graph, half a circle is 1 vote.

```figure
(still
  (ms-sym 100 90 #f)
  (text 100 130 "2 votes" 'centre 'body))
(if (>= (said) 1)
  (begin
    (ms-sym 220 90 #t)
    (text 220 130 "half of 2" 'centre 'small)))
(if (>= (said) 2) (text 220 160 "1 vote" 'centre 'body 'bold))
```

---

## Wholes first, then the half

Now read soccer. Count the whole circles first, by 2s: 2, 4, 6.

Then add the half circle. It is 1 more vote.

So 6 + 1 = 7. Soccer got 7 votes.

```figure
(still
  (ms-pgraph '(("Soccer" 3.5) ("Swim" 2) ("Tennis" 1.5)) "= 2 votes")
  (text 160 150 "2, 4, 6" 'centre 'body))
(if (>= (said) 1)
  (begin
    (ring 174 36 14 'ink 2)
    (text 160 174 "the half: 1 more" 'centre 'small)))
(if (>= (said) 2) (text 200 40 "7 votes" 'left 'small 'bold))
```

---

## A slip to watch for

Tennis has 1 whole circle and a half.

Some people count the half as a whole circle. They count 2, 4, and say 4 votes.

But the half circle is only 1 vote. So tennis got 2 + 1 = 3 votes.

```figure
(still
  (ms-pgraph '(("Soccer" 3.5) ("Swim" 2) ("Tennis" 1.5)) "= 2 votes")
  (ring 126 100 14 'ink 2))
(if (>= (said) 1) (text 160 150 "not 4" 'centre 'body))
(if (>= (said) 2) (text 160 174 "2 + 1 = 3 votes" 'centre 'body 'bold))
```

---

## Half of 10

Graphs can have other scales. On this one, each circle stands for 10 pages read.

Half of 10 is 5. So half a circle here stands for 5, not 1.

Wednesday has 4 whole circles and a half. Count 10, 20, 30, 40. Then add 5 more. That is 45 pages.

```figure
(still (ms-pgraph '(("Mon" 3) ("Tue" 1.5) ("Wed" 4.5)) "= 10 pages"))
(if (>= (said) 1) (text 160 150 "half of 10 = 5" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 174 "10, 20, 30, 40, then 45" 'centre 'small)
    (text 236 104 "45" 'centre 'body 'bold)))
```

---

## Not always 1

Here is another slip. Some people think half a picture is always 1.

But half a picture is half of the scale. If a picture is 4, half is 2. If a picture is 10, half is 5.

So find half of the key's number first.

```figure
(still
  (ms-sym 90 70 #f) (text 106 75 "= 2" 'left 'small)
  (ms-sym 200 70 #t) (text 216 75 "= 1" 'left 'small))
(if (>= (said) 1)
  (begin
    (ms-sym 90 110 #f) (text 106 115 "= 4" 'left 'small)
    (ms-sym 200 110 #t) (text 216 115 "= 2" 'left 'small)
    (ms-sym 90 150 #f) (text 106 155 "= 10" 'left 'small)
    (ms-sym 200 150 #t) (text 216 155 "= 5" 'left 'small)))
(if (>= (said) 2) (text 160 200 "half of the scale" 'centre 'body 'bold))
```

---

## An example, slowly

Each circle stands for 4 stickers. How many stickers does Ava have?

First, read the key. 1 circle is 4 stickers. So half a circle is 2.

Ava has 3 whole circles. Count by 4s: 4, 8, 12.

Then add 2 for the half. 12 + 2 = 14. Ava has 14 stickers.

```figure
(still (ms-pgraph '(("Ava" 3.5) ("Ben" 2) ("Cy" 5)) "= 4 stickers"))
(if (>= (said) 1) (text 160 150 "whole: 4. half: 2." 'centre 'body))
(if (>= (said) 2) (text 160 174 "4, 8, 12" 'centre 'small))
(if (>= (said) 3) (text 216 44 "14" 'centre 'body 'bold))
```

---

## Why half pictures?

Why draw half pictures at all?

With a scale of 2, whole circles can show only 2, 4, 6, 8 and so on.

Half circles let the graph show 1, 3, 5 and 7 too. Now every number of votes fits.

```figure
(define (row y n lab)
  (text 80 (+ y 4) lab 'right 'small)
  (for-range 0 (ceiling n) (lambda (i) (ms-sym (+ 102 (* 24 i)) y (< (- n i) 1)))))
(if (>= (said) 1)
  (begin (row 50 1 "2") (row 80 2 "4") (row 110 3 "6")))
(if (>= (said) 2)
  (begin
    (row 150 0.5 "1") (row 180 1.5 "3")
    (text 216 170 "halves fill the gaps" 'centre 'small 'bold)))
```

---

## In short

Half a picture stands for half of the scale.

Count the whole pictures by the scale. Then add half of the scale.

Read the key first. Half of 2 is 1, but half of 10 is 5.

```figure
(still
  (ms-sym 120 80 #f) (text 136 85 "= 10" 'left 'small)
  (ms-sym 220 80 #t) (text 236 85 "= 5" 'left 'small))
(if (>= (said) 1) (text 160 140 "wholes by the scale, then the half" 'centre 'small))
(if (>= (said) 2) (text 160 180 "key first" 'centre 'body 'bold))
```
