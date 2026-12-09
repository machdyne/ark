# Ratio problems with tape diagrams

```lesson
(objective "Solve ratio problems with tape diagrams when the total or the difference is known, such as red to blue beads 2 : 3 with 30 beads in all.")
(standards "6.RP.A.3")
(minutes 30)
```

You can use a tape diagram to find the quantities in a ratio when you
know their total.

A bag has red and blue beads in the ratio 2 : 3. There are 30 beads in
all. Draw a tape of 2 equal parts for red and 3 for blue. All the parts
are the same size.

- 5 parts are 30 beads.
- 1 part is 30 ÷ 5 = 6 beads.
- Red: 2 × 6 = 12. Blue: 3 × 6 = 18.

```figure
(m6p1-tapes 90 70 40 '(("red" 2 "6") ("blue" 3 "6")))
(m6p1-brace 216 70 136 "30 in all")
(caption "5 equal parts make 30")
```

```check
(number
  (ask "Red to blue is 2 : 3 with 30 beads. How many beads is 1 part of the tape?")
  (answer 6) (from "30 ÷ 5")
  (wrong-if 15 "15 is 30 ÷ 2. There are 2 + 3 = 5 parts in all.")
  (wrong-if 10 "10 is 30 ÷ 3. The tape has 5 parts, not 3.")
  (hint "Count all the parts: 2 + 3."))
```

---

## Check with the ratio

12 red and 18 blue make 30. And 12 : 18 is 2 : 3 in simplest form,
dividing both by 6. So the answer keeps the ratio.

```check
(number
  (ask "Apples to pears in a box are 3 : 1, with 24 fruits in all. How many apples are there?")
  (answer 18) (from "3 * (24 ÷ 4)")
  (wrong-if 6 "6 is 1 part, the pears. Apples are 3 parts: 3 × 6.")
  (wrong-if 8 "8 is 24 ÷ 3. The tape has 3 + 1 = 4 parts.")
  (wrong-if 21 "21 is 24 - 3. Split 24 into 4 equal parts first.")
  (hint "The tape has 4 equal parts. Each is 24 ÷ 4.")
  (hint "Apples are 3 of the parts."))
```

---

## When the difference is known

Ann's and Ben's stickers are in the ratio 3 : 5. Ben has 12 more than
Ann. On the tapes, Ben has 2 more parts than Ann. So 2 parts are 12
stickers, and 1 part is 6.

- Ann: 3 × 6 = 18 stickers.
- Ben: 5 × 6 = 30 stickers.

```figure
(m6p1-tapes 80 60 36 '(("Ann" 3 "6") ("Ben" 5 "6")))
(frame 188 60 72 26 'grey 1)
(label 224 78 "12 more" 'small)
(caption "Ben's 2 extra parts are 12")
```

```check
(number
  (ask "Kim's and Lou's marbles are in the ratio 2 : 5. Lou has 15 more than Kim. How many marbles is 1 part?")
  (answer 5) (from "15 ÷ 3")
  (wrong-if 3 "3 is 15 ÷ 5. The 15 extra marbles are the 3 parts Lou has more than Kim: 5 - 2.")
  (wrong-if 15 "15 is the difference, which is 3 parts, not 1.")
  (hint "Lou has 5 - 2 = 3 more parts than Kim."))
```

---

## Worked example

```example
(example
  (problem "A juice is orange and pineapple in the ratio 4 : 1. You make 15 cups. How many cups are orange?")
  (step "Draw 4 parts for orange and 1 for pineapple: 5 equal parts.")
  (step "5 parts are 15 cups, so 1 part is 15 ÷ 5 = 3 cups.")
  (step "Orange is 4 parts: 4 × 3 = 12 cups.")
  (step "Check: 12 + 3 = 15, and 12 : 3 is 4 : 1.")
  (answer "12 cups of orange juice"))
```

Now one to finish: the ratio of girls to boys in a choir is 5 : 4, and
there are 36 singers.

```check
(number
  (ask "How many girls are in the choir?")
  (answer 20) (from "5 * (36 ÷ 9)")
  (wrong-if 4 "4 singers is 1 part: 36 ÷ 9. Girls are 5 parts.")
  (wrong-if 16 "16 is the boys: 4 parts of 4.")
  (wrong-if 31 "31 is 36 - 5. Split 36 into 9 equal parts first.")
  (hint "5 + 4 = 9 parts. 1 part is 36 ÷ 9."))
```

---

## Practice

```check
(number
  (ask "Dogs to cats at a vet are 3 : 2. There are 8 more dogs than cats. How many dogs are there?")
  (answer 24) (from "3 * 8")
  (true "24 - 16 = 8")
  (wrong-if 8 "8 is the difference, which is 1 part here (3 - 2 = 1). Dogs are 3 parts.")
  (wrong-if 16 "16 is the cats: 2 parts of 8.")
  (hint "The dogs have 1 more part than the cats. That part is 8."))
```

```check
(number
  (ask "Sand and gravel are mixed in the ratio 2 : 7 to make 45 buckets. How many buckets of gravel?")
  (answer 35) (from "7 * (45 ÷ 9)")
  (wrong-if 10 "10 buckets is the sand: 2 parts of 5.")
  (wrong-if 5 "5 buckets is 1 part. Gravel is 7 parts.")
  (hint "2 + 7 = 9 parts. 1 part is 45 ÷ 9."))
```

---

```check
(choice
  (ask "Red to green apples are 1 : 3, with 20 apples. Lee says there are 5 red apples, because 20 ÷ 4 = 5. Is Lee right?")
  (right "Yes. 4 equal parts of 5, and red is 1 part." (true "20 ÷ 4 = 5"))
  (wrong "No. Red is 1/3 of 20." "1 : 3 is red to green, part to part. Red is 1 part of 4, so 20 ÷ 4 = 5.")
  (wrong "No. There are 15 red apples." (true "3 * 5 = 15") "15 is the green apples, 3 parts of 5.")
  (hint "How many parts does the tape have in all?"))
```

So: draw a tape of equal parts for each quantity, find 1 part from the total or the difference, then multiply.
