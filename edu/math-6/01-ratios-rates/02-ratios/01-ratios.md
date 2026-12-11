# Ratios

```lesson
(objective "Describe a ratio relationship between two quantities with ratio language, such as \"for every 2 cats there are 3 dogs\", and write it as 2 : 3 or 2 to 3.")
(standards "6.RP.A.1")
(minutes 20)
(keywords "ratio")
```

You can compare two quantities by saying how many of one there are for
every so many of the other.

At a shelter, the animals are in groups. Each group has 2 cats and 3
dogs. So for every 2 cats there are 3 dogs.

A **ratio** compares two quantities in this way. The ratio of cats to
dogs is 2 to 3. You can also write it 2 : 3, and say "2 to 3".

```figure
(m6p1-groups 40 80 3 2 3)
(label 160 160 "for every 2 cats, 3 dogs" 'small)
(caption "Circles are cats, squares are dogs")
```

```check
(choice
  (ask "In the picture, which sentence is true?")
  (right "For every 2 cats there are 3 dogs.")
  (wrong "For every 2 dogs there are 3 cats." "Look at one group: it has 2 circles (cats) and 3 squares (dogs). There are more dogs than cats.")
  (wrong "For every 1 cat there is 1 dog." "Each group has 2 cats and 3 dogs, not the same number of each.")
  (hint "Count the circles and the squares in one group."))
```

---

## Three ways to write it

A ratio of 2 cats to 3 dogs can be written:

- 2 : 3 (with a colon)
- 2 to 3
- for every 2 cats, 3 dogs

All three say the same thing. Each number goes with its quantity: 2
with the cats, 3 with the dogs.

```check
(text
  (ask "A bowl has 1 apple for every 4 plums. Write the ratio of apples to plums, such as 2:3.")
  (accept "1:4") (accept "1 : 4") (accept "1 to 4")
  (wrong-if "4:1" "That is plums to apples. The question names apples first, so 1 comes first.")
  (wrong-if "1:5" "5 is the apples and plums together. Compare apples with plums: 1 to 4.")
  (hint "How many apples? How many plums for those apples?"))
```

---

## Ratio language

Ratio language uses words like "for every", "for each" and "to". A
recipe says "3 cups of water for each cup of rice". The ratio of water
to rice is 3 to 1.

```check
(number
  (ask "A drink is 5 cups of water for every 2 cups of juice. In the ratio of water to juice, what is the first number?")
  (answer 5) (from "10 ÷ 2")
  (wrong-if 2 "2 is the juice. The question names water first.")
  (wrong-if 7 "7 cups is the whole drink. The ratio compares water with juice.")
  (hint "Water comes first."))
```

```check
(number
  (ask "And the second number?")
  (answer 2) (from "4 ÷ 2")
  (wrong-if 5 "5 is the water. Juice comes second.")
  (hint "How many cups of juice?"))
```

---

## Worked example

```example
(example
  (problem "A bag has 7 red marbles and 4 blue marbles. Describe the ratio of red to blue.")
  (step "Name the quantities in the order asked: red, then blue.")
  (step "There are 7 red marbles and 4 blue marbles.")
  (step "In ratio language: for every 7 red marbles there are 4 blue marbles.")
  (answer "7 : 4, or 7 to 4"))
```

Now one to finish: a team has 9 players. 5 wear glasses and 4 do not.

```check
(text
  (ask "Write the ratio of players with glasses to players without, such as 2:3.")
  (accept "5:4") (accept "5 : 4") (accept "5 to 4")
  (wrong-if "4:5" "That puts the players without glasses first. Write the quantities in the order the question names them.")
  (wrong-if "5:9" "9 is all the players. Without glasses there are 4.")
  (hint "With glasses: 5. Without: 4."))
```

---

## Practice

```check
(choice
  (ask "In an election, Ann got 30 votes and Cal got 90 votes. Which sentence describes the votes?")
  (right "For every vote Ann got, Cal got 3 votes." (true "90 ÷ 30 = 3"))
  (wrong "For every vote Cal got, Ann got 3 votes." "Cal got more votes than Ann, not fewer. 90 is 3 times 30.")
  (wrong "For every vote Ann got, Cal got 60 votes." (true "90 - 30 = 60") "60 is how many more votes Cal got. A ratio compares by groups: 30 groups of 1 vote to 3 votes.")
  (hint "How many times 30 is 90?"))
```

```check
(text
  (ask "A garden has 6 rows of beans and 1 row of corn. Write the ratio of corn rows to bean rows, such as 2:3.")
  (accept "1:6") (accept "1 : 6") (accept "1 to 6")
  (wrong-if "6:1" "That is beans to corn. The question asks for corn first.")
  (wrong-if "1:7" "7 is all the rows. Compare corn with beans.")
  (hint "Corn first, then beans."))
```

---

```check
(choice
  (ask "Which describes 3 : 8?")
  (right "for every 3 of one quantity, 8 of the other")
  (wrong "3 out of 8 in all" "3 : 8 compares two quantities: 3 of one and 8 of the other. In all there are 3 + 8 = 11.")
  (wrong "3 divided by 8 is 0.375 of one thing" "3 : 8 is a comparison of two quantities, read \"3 to 8\".")
  (hint "Read it aloud: 3 to 8."))
```

So: a ratio compares two quantities, "for every 2 of one, 3 of the other", written 2 : 3 or 2 to 3.

# Lecture

## At the shelter

An animal shelter keeps its cats and dogs in groups. Every group is
the same.

Look at one group. It has 2 cats and 3 dogs.

Now look at all three groups. There are 6 cats and 9 dogs. But the
pattern is the same in each group: 2 cats, then 3 dogs.

A short way to say this is "for every 2 cats, there are 3 dogs".

```figure
(still (text 160 30 "circles: cats   squares: dogs" 'centre 'small))
(define ng (if (>= (said) 2) 3 1))
(m6p1-groups 40 70 ng 2 3)
(if (>= (said) 1) (text 68 140 "2 cats, 3 dogs" 'centre 'small))
(if (>= (said) 2) (text 160 170 "in all: 6 cats, 9 dogs" 'centre 'small))
(if (>= (said) 3) (text 160 205 "for every 2 cats, 3 dogs" 'centre 'body 'bold))
```

---

## What a ratio is

A ratio compares two amounts. It tells you how many of one there are
for every so many of the other.

The ratio of cats to dogs is 2 to 3. It does not say how many animals
there are in all. It says how they come in groups.

Three groups or thirty groups: the ratio is still 2 to 3.

```figure
(still (text 160 40 "a ratio compares two amounts" 'centre 'body 'bold))
(define n (+ 1 (modulo (floor (seconds)) 4)))
(if (>= (said) 1)
  (begin
    (m6p1-groups 40 80 n 2 3)
    (text 160 160 (string-append (fmt (* 2 n) 0) " cats, " (fmt (* 3 n) 0) " dogs") 'centre 'small)))
(if (>= (said) 2) (text 160 200 "still 2 to 3" 'centre 'big 'bold))
```

---

## Three ways to write it

You can write a ratio in three ways. With a colon: 2 : 3.

With the word "to": 2 to 3.

Or in words: for every 2 cats, 3 dogs.

All three say the same thing. You read the colon as "to".

```figure
(text 160 60 "2 : 3" 'centre 'big 'bold)
(if (>= (said) 1) (text 160 105 "2 to 3" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 150 "for every 2 cats, 3 dogs" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 200 "read the colon as \"to\"" 'centre 'small))
```

---

## Order matters

Each number goes with its own amount. In 2 : 3, the 2 is the cats and
the 3 is the dogs.

If someone asks for dogs to cats, you turn it around: 3 : 2.

So read the question first. Whatever it names first goes first.

```figure
(still (m6p1-groups 104 60 1 2 3))
(text 160 140 "cats to dogs   2 : 3" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 170 "dogs to cats   3 : 2" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 210 "named first, written first" 'centre 'small))
```

---

## Ratio words

Ratio language uses words like "for every", "for each", "per" and
"to".

A rice recipe says: 3 cups of water for each cup of rice. The ratio of
water to rice is 3 to 1.

Double the recipe: 6 cups of water and 2 cups of rice. It is still 3
cups of water for each cup of rice.

```figure
(still (text 160 30 "for every, for each, per, to" 'centre 'small 'bold))
(if (>= (said) 1)
  (m6p1-tapes 110 60 40 '(("water" 3 "1") ("rice" 1 "1"))))
(if (>= (said) 1) (text 160 150 "water to rice: 3 to 1" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 190 "doubled: 6 cups to 2 cups" 'centre 'small))
```

---

## A part, not the whole

Here is a common slip. A bowl has 1 apple and 4 plums. What is the
ratio of apples to plums?

Some people say 1 to 5. But 5 is all the fruit together. The plums
alone are 4.

A ratio like this compares one part with the other part. Apples to
plums is 1 to 4.

```figure
(still
  (circle 70 80 12 'warm)
  (for-range 0 4 (lambda (i) (circle (+ 130 (* 34 i)) 80 12 'cool))))
(text 70 112 "apple" 'centre 'small)
(text 181 112 "plums" 'centre 'small)
(if (>= (said) 1) (text 160 150 "not 1 to 5: 5 is all the fruit" 'centre 'small))
(if (>= (said) 2) (text 160 190 "apples to plums: 1 to 4" 'centre 'body 'bold))
```

---

## Groups, not differences

In a vote, Ann got 30 votes and Cal got 90. How do they compare?

You could say Cal got 60 more. That is true, but it is a difference, not
a ratio.

A ratio compares by groups. 90 is 3 times 30. So for every vote Ann
got, Cal got 3 votes.

```figure
(still
  (text 60 70 "Ann" 'right 'small 'bold)
  (text 60 120 "Cal" 'right 'small 'bold)
  (frame 70 52 60 26 'ink 1.5)
  (text 100 70 "30" 'centre 'small))
(for-range 0 3 (lambda (i)
  (frame (+ 70 (* 60 i)) 102 60 26 'ink 1.5)
  (text (+ 100 (* 60 i)) 120 "30" 'centre 'small)))
(if (>= (said) 1) (text 160 165 "60 more: a difference" 'centre 'small))
(if (>= (said) 2) (text 160 200 "for every 1 vote, 3 votes" 'centre 'body 'bold))
```

---

## An example, slowly

A bag has 7 red marbles and 4 blue marbles. Describe the ratio of red
to blue.

First, name the amounts in the order asked: red, then blue.

There are 7 red and 4 blue. So the ratio is 7 : 4, or 7 to 4.

In words: for every 7 red marbles, there are 4 blue marbles.

```figure
(still
  (for-range 0 7 (lambda (i) (circle (+ 50 (* 22 i)) 50 8 'bad)))
  (for-range 0 4 (lambda (i) (circle (+ 50 (* 22 i)) 80 8 'cool))))
(if (>= (said) 1) (text 160 125 "red first, then blue" 'centre 'small))
(if (>= (said) 2) (text 160 160 "7 : 4    7 to 4" 'centre 'big 'bold))
(if (>= (said) 3) (text 160 200 "for every 7 red, 4 blue" 'centre 'body))
```

---

## In short

A ratio compares two amounts: for every 2 of one, 3 of the other.

You can write it 2 : 3, or 2 to 3. The amount named first goes first.

Next, you will practice writing ratios yourself.

```figure
(text 160 70 "for every 2 of one, 3 of the other" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 160 120 "2 : 3     2 to 3" 'centre 'big 'bold)
    (text 160 160 "named first, written first" 'centre 'small)))
(m6p1-groups 104 180 1 2 3)
```
