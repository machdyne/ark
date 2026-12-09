# Parts and the whole

```lesson
(objective "Write part-to-part and part-to-whole ratios for one situation, and find what fraction of the whole each part is, such as boys to girls 2 : 3, so the boys are 2/5 of the class.")
(standards "6.RP.A.1")
(minutes 25)
```

You can compare a part with another part, or a part with the whole.

In a class, the ratio of boys to girls is 2 : 3. Each part of the tape
below is the same size. The boys have 2 parts, the girls 3 parts. The
whole class has 2 + 3 = 5 parts.

- boys to girls: 2 : 3 (part to part)
- boys to the whole class: 2 : 5 (part to whole)

```figure
(m6p1-tapes 100 60 36 '(("boys" 2 "") ("girls" 3 "")))
(m6p1-brace 214 60 126 "5 parts")
(label 160 170 "the whole class" 'small)
(caption "Every part is the same size")
```

```check
(text
  (ask "Write the ratio of girls to the whole class, such as 4:7.")
  (accept "3:5") (accept "3 : 5") (accept "3 to 5")
  (wrong-if "3:2" "That is girls to boys, part to part. The whole class is 2 + 3 = 5 parts.")
  (wrong-if "2:5" "That is boys to the class. Girls have 3 parts.")
  (hint "The class has 2 + 3 parts."))
```

---

## Ratios and fractions

A part-to-whole ratio gives a fraction. The boys are 2 parts out of 5
equal parts. So the boys are $2/5$ of the class.

A part-to-part ratio does not. Boys to girls 2 : 3 does **not** say the
boys are $2/3$ of the class. $2/3$ compares the boys with the girls only:
the boys are $2/3$ as many as the girls.

```check
(fraction
  (ask "Boys to girls is 2 : 3. What fraction of the class are girls?")
  (answer 3 5) (equivalent)
  (wrong-if (3 2) "3/2 compares girls with boys. The class is 5 parts, and girls are 3 of them.")
  (wrong-if (2 3) "2/3 compares boys with girls. Girls are 3 parts of the 5 parts of the class.")
  (wrong-if (2 5) "2/5 of the class are boys. Girls are the other 3 parts.")
  (hint "How many parts is the whole class?"))
```

---

## A mistake to avoid

```check
(choice
  (ask "A bag has red and green apples in the ratio 1 : 3. Jo says, \"1/3 of the apples are red.\" Is Jo right?")
  (right "No. 1 : 3 is red to green. The bag has 1 + 3 = 4 parts, so 1/4 are red.")
  (wrong "Yes. The ratio 1 : 3 is the fraction 1/3." "1 : 3 compares red with green, part to part. Out of all the apples, red is 1 part of 4: 1/4.")
  (wrong "No. 3/1 of the apples are red." "3/1 is more than all the apples. Red is 1 part of the 4 parts.")
  (hint "How many equal parts are there in all?"))
```

---

## Worked example

```example
(example
  (problem "A paint is blue and white in the ratio 3 : 4. What fraction of the paint is white?")
  (step "Blue to white 3 : 4 is part to part.")
  (step "The whole is 3 + 4 = 7 equal parts.")
  (step "White is 4 of the 7 parts.")
  (answer "4/7 of the paint is white."))
```

Now one to finish: a fruit mix has nuts and raisins in the ratio 5 : 3.

```check
(fraction
  (ask "What fraction of the mix is raisins?")
  (answer 3 8) (equivalent)
  (wrong-if (3 5) "3/5 compares raisins with nuts. The whole mix is 5 + 3 = 8 parts.")
  (wrong-if (5 8) "5/8 is the nuts. Raisins are the other 3 parts.")
  (hint "The whole is 5 + 3 parts."))
```

---

## Practice

```check
(text
  (ask "A team won 7 games and lost 2. There were no ties. Write the ratio of games won to all games, such as 4:7.")
  (accept "7:9") (accept "7 : 9") (accept "7 to 9")
  (wrong-if "7:2" "That is won to lost, part to part. All games: 7 + 2 = 9.")
  (hint "All games: 7 + 2."))
```

```check
(fraction
  (ask "In a club, the ratio of members who walk to school to members who ride is 1 : 4. What fraction of the members walk?")
  (answer 1 5) (equivalent)
  (wrong-if (1 4) "1/4 compares walkers with riders. All members: 1 + 4 = 5 parts.")
  (wrong-if (4 5) "4/5 is the riders.")
  (hint "The whole club is 1 + 4 parts."))
```

---

```check
(choice
  (ask "In a jar, 2/7 of the marbles are red and the rest are yellow. What is the ratio of red to yellow?")
  (right "2 : 5" (true "7 - 2 = 5"))
  (wrong "2 : 7" "2 : 7 is red to all marbles. Yellow is the rest: 7 - 2 = 5 parts.")
  (wrong "5 : 2" "That is yellow to red. Red is named first.")
  (hint "Out of 7 parts, 2 are red. How many are yellow?"))
```

So: a part-to-part ratio compares two parts; add the parts to get the whole, and each part is its number of parts over that total, as a fraction of the whole.
