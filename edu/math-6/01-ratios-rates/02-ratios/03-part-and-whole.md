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

# Lecture

## One class, two kinds

In a class, the ratio of boys to girls is 2 : 3. You can draw it as
tapes. Every part is the same size. The boys get 2 parts, and the
girls get 3.

That ratio compares one part of the class with another part. But you
can also compare a part with the whole class.

In this lesson you meet both kinds. You also see how a ratio can give
you a fraction.

```figure
(still
  (text 160 30 "boys to girls   2 : 3" 'centre 'body 'bold)
  (m6p1-tapes 100 60 36 '(("boys" 2 "") ("girls" 3 ""))))
(if (>= (said) 1)
  (begin
    (m6p1-brace 214 60 126 "5 parts")
    (text 160 160 "the whole class" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "part to part, part to whole" 'centre 'small 'bold))
```

---

## Part to part

Boys to girls, 2 : 3, is a part-to-part ratio. It compares the boys
with the girls.

Girls to boys, 3 : 2, is part to part too. It is the same class, said
the other way round, as in the last lesson.

Neither one tells you about the whole class. For that, you need to add
the parts.

```figure
(still (m6p1-tapes 100 40 36 '(("boys" 2 "") ("girls" 3 ""))))
(text 160 140 "boys to girls   2 : 3" 'centre 'body)
(if (>= (said) 1) (text 160 166 "girls to boys   3 : 2" 'centre 'body))
(if (>= (said) 2) (text 160 205 "and the whole class?" 'centre 'small 'bold))
```

---

## Part to whole

The whole class is 2 parts plus 3 parts, which is 5 parts.

So boys to the whole class is 2 : 5. Girls to the whole class is
3 : 5.

These are part-to-whole ratios. The second number is the total of all
the parts.

```figure
(still (m6p1-tapes 100 40 36 '(("boys" 2 "") ("girls" 3 ""))))
(m6p1-brace 214 40 106 "5 parts")
(if (>= (said) 1)
  (begin
    (text 160 140 "boys to class   2 : 5" 'centre 'body)
    (text 160 166 "girls to class   3 : 5" 'centre 'body)))
(if (>= (said) 2) (text 160 205 "the second number: the total" 'centre 'small 'bold))
```

---

## With real children

Say the class has 25 children. The tapes still have 5 equal parts in
all. So each part is 25 divided by 5, which is 5 children.

The boys have 2 parts, so there are 10 boys. The girls have 3 parts,
so there are 15 girls.

The ratio still fits: for every 2 boys, there are 3 girls. And the
boys are 10 of the 25 children.

```figure
(still
  (text 160 30 "25 children, 5 parts" 'centre 'body 'bold)
  (m6p1-tapes 100 60 36 '(("boys" 2 "5") ("girls" 3 "5"))))
(if (>= (said) 1)
  (begin
    (text 180 78 "= 10" 'left 'small 'bold)
    (text 216 118 "= 15" 'left 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 170 "for every 2 boys, 3 girls" 'centre 'small)
    (text 160 196 "boys: 10 of the 25 children" 'centre 'small 'bold)))
```

---

## From ratio to fraction

A part-to-whole ratio gives you a fraction. The boys are 2 of the 5
equal parts. So the boys are two fifths of the class.

The girls are 3 of the 5 parts. They are three fifths of the class.

Check with the children. 10 out of 25 is ten twenty-fifths, and that
is equal to two fifths. It works.

And the two fractions make the whole: two fifths and three fifths are
five fifths, which is 1.

```figure
(still
  (text 160 30 "boys to girls   2 : 3" 'centre 'body 'bold)
  (frac-bar-at 70 44 180 30 5 2 'warm)
  (text 106 94 "boys" 'centre 'small)
  (text 196 94 "girls" 'centre 'small))
(math 106 136 "2/5" 22)
(if (>= (said) 1) (math 196 136 "3/5" 22))
(if (= (said) 2) (math 160 190 "10/25 = 2/5" 20))
(if (>= (said) 3) (math 160 190 "2/5 + 3/5 = 5/5 = 1" 20))
```

---

## Not two thirds

Here is the big mix-up. Boys to girls is 2 : 3, so some people say the
boys are two thirds of the class.

Test it. Two thirds is more than half. But there are fewer boys than
girls! So the boys must be less than half the class.

The 3 in 2 : 3 is the girls, not the whole class. The right fraction
is two fifths.

Two thirds does tell you something. It compares the boys with the
girls: there are two thirds as many boys as girls. 10 is two thirds
of 15.

```figure
(still
  (frac-bar-at 70 30 180 30 5 2 'warm)
  (text 106 80 "boys" 'centre 'small)
  (text 196 80 "girls" 'centre 'small))
(text 105 126 "the boys are" 'right 'small)
(math 125 130 "2/3" 20)
(text 142 126 (if (>= (said) 3) "as many as the girls" "of the class?") 'left 'small)
(if (>= (said) 1) (text 160 166 "fewer boys than girls: less than half" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 105 200 "the boys are" 'right 'small)
    (math 125 204 "2/5" 20)
    (text 142 200 "of the class" 'left 'small 'bold)))
```

---

## From a fraction back to a ratio

You can go the other way too. In a jar, two sevenths of the marbles
are red. The rest are yellow.

Think of 7 equal parts. Red has 2 of them. Yellow has the rest: 7
minus 2, which is 5 parts.

So red to yellow is 2 : 5, part to part. Red to all the marbles is
2 : 7, part to whole.

```figure
(still
  (text 120 42 "red:" 'right 'body 'bold)
  (math 145 46 "2/7" 20)
  (text 165 42 "of the jar" 'left 'body))
(if (>= (said) 1)
  (begin
    (frac-bar-at 55 66 210 30 7 2 'warm)
    (text 85 116 "red: 2" 'centre 'small)
    (text 190 116 "yellow: 7 - 2 = 5" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 160 "red to yellow   2 : 5" 'centre 'body 'bold)
    (text 160 190 "red to all   2 : 7" 'centre 'body)))
```

---

## One more, slowly

A paint is blue and white in the ratio 3 : 4. What fraction of the
paint is white?

Blue to white is part to part. So first find the whole: 3 plus 4 is
7 equal parts.

White is 4 of the 7 parts. So four sevenths of the paint is white.

Blue is the other three sevenths. Check: three sevenths and four
sevenths make seven sevenths, the whole can of paint.

```figure
(text 20 34 "blue to white   3 : 4" 'body 'bold)
(if (>= (said) 1) (text 20 70 "whole: 3 + 4 = 7 parts" 'body))
(if (>= (said) 2)
  (begin
    (text 20 106 "white: 4 of 7 parts" 'body)
    (math 240 110 "4/7" 20)))
(if (>= (said) 3)
  (begin
    (text 20 146 "blue: 3 of 7 parts" 'body)
    (math 240 150 "3/7" 20)
    (math 160 196 "3/7 + 4/7 = 7/7 = 1" 20)))
```

---

## In a season

You see both kinds of ratio in sport. A team won 7 games and lost 2.
There were no ties.

Won to lost is 7 : 2. That is part to part.

Won to all games is 7 : 9, because 7 plus 2 is 9. That is part to
whole. So the team won seven ninths of its games.

```figure
(still
  (for-range 0 7 (lambda (i) (circle (+ 60 (* 24 i)) 50 8 'good)))
  (for-range 0 2 (lambda (i) (circle (+ 228 (* 24 i)) 50 8 'bad)))
  (text 132 80 "won" 'centre 'small)
  (text 240 80 "lost" 'centre 'small))
(if (>= (said) 1) (text 160 120 "won to lost   7 : 2" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 150 "won to all   7 : 9" 'centre 'body 'bold)
    (text 140 190 "won:" 'right 'small)
    (math 160 194 "7/9" 20)
    (text 178 190 "of the games" 'left 'small)))
```

---

## In short

A part-to-part ratio compares two parts, such as boys with girls.

Add the parts to get the whole. A part-to-whole ratio compares one
part with that total.

A part-to-whole ratio gives a fraction. Boys to girls 2 : 3 makes the
boys two fifths of the class, not two thirds.

```figure
(still (text 160 40 "part to part: 2 : 3" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 80 "part to whole: 2 : 5" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 130 130 "boys:" 'right 'body)
    (math 155 134 "2/5" 22)
    (text 180 130 "not" 'left 'small)
    (math 222 134 "2/3" 22)))
```
