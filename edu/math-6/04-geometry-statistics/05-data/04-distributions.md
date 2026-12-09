# Distributions

```lesson
(objective "Describe the distribution of a data set in a dot plot by where its center is, how spread out it is and its overall shape.")
(standards "6.SP.A.2")
(minutes 25)
(keywords "distribution (of data)")
```

You can describe a whole data set in a few words: where its middle is, how spread out it is, and its shape.

The **distribution** of a data set is how its values are spread over the number line. A dot plot shows it.

Two classes took the same 10-point quiz. Each class has 10 students.

```figure
(number-line 40 280 100 0 10 1 1)
(m6p4-dots '(5 6 6 7 7 7 7 8 8 9) 'ink)
(text 20 40 "Class A" 'small)
(number-line 40 280 200 0 10 1 1)
(m6p4-dots '(2 3 4 5 7 7 8 9 10 10) 'ink)
(text 20 150 "Class B" 'small)
(caption "Quiz scores, in points")
```

```check
(choice
  (ask "Around which score are Class A's dots piled up?")
  (right "About 7")
  (wrong "About 4" "Class A has no scores below 5. The tallest stack is at 7.")
  (wrong "About 10" "No one in Class A scored 10. The dots are thickest at 7.")
  (hint "Find the tallest stack in Class A."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.SP.A.2: a set of data collected to answer a statistical question has a distribution which can be described by its center, spread, and overall shape")
```

---

## Center

The center of a distribution is a value near the middle of the data. Count in from both ends of Class A's 10 scores: the 2 middle scores, the 5th and the 6th, are 7 and 7. So its center is about 7.

Class B's 2 middle scores are 7 and 7, so its center is about 7 too.

```check
(choice
  (ask "How do the centers of the two classes compare?")
  (right "They are about the same, near 7.")
  (wrong "Class B's center is higher, because it has scores of 10." "Class B also has low scores, 2, 3 and 4. Its middle scores are 7 and 7, the same as Class A's.")
  (wrong "Class A's center is higher, because its dots are taller." "Taller stacks show values that repeat. The middle of both data sets is near 7.")
  (hint "Find the middle of each data set, counting in from both ends."))
```

---

## Spread

The **spread** of a distribution is how far its values are from each other. Close together is a small spread. Far apart is a large spread.

```check
(choice
  (ask "Which class has the greater spread?")
  (right "Class B: its scores go from 2 to 10.")
  (wrong "Class A: it has taller stacks of dots." "Tall stacks show many equal scores, close together. That is a small spread.")
  (wrong "They have the same spread, since both classes have 10 students." "The number of students is the same, but Class B's scores lie much farther apart.")
  (hint "Whose dots cover more of the number line?"))
```

---

## Shape

The shape of a distribution is the pattern of its dots. Class A's dots form one hill, highest in the middle and lower on both sides. Class B's dots are spread across the line, with no clear hill.

```check
(choice
  (ask "Which description fits Class A's shape?")
  (right "One hill, tallest at 7, lower on both sides")
  (wrong "Flat: the same number of dots at every score" "The stacks are 1, 2, 4, 2 and 1 tall. That is a hill, not a flat line.")
  (wrong "Two separate groups" "All of Class A's dots touch, from 5 to 9, in one group.")
  (hint "Read the heights of the stacks from left to right."))
```

---

## A worked example

```example
(example
  (problem "Describe Class B's distribution.")
  (step "Center: the 2 middle scores are 7 and 7, so the center is about 7.")
  (step "Spread: from 2 to 10, a large spread.")
  (step "Shape: dots across most of the line, with no clear hill.")
  (answer "Class B's scores center near 7 but are widely spread, from 2 to 10, with no clear hill."))
```

```check
(choice
  (ask "Which statement compares the classes correctly?")
  (right "Both centers are near 7, but Class B's scores are more spread out.")
  (wrong "Class B did better, because its best scores are higher." "Class B also has the lowest scores. The centers are both near 7.")
  (wrong "Class A did worse, because no one in it scored 10." "No one in Class A scored below 5 either. Its center is the same as Class B's.")
  (hint "Compare center first, then spread."))
```

---

## Practice

```check
(choice
  (ask "12 plants all grew between 9 cm and 11 cm. What does that say about their distribution?")
  (right "It has a small spread.")
  (wrong "It has a large spread." "All the values are within 2 cm of each other. That is close together: a small spread.")
  (wrong "Its center is 2 cm." "2 cm is how far apart the values reach. The center is near the middle, about 10 cm.")
  (hint "Are the values close together or far apart?"))
```

```check
(choice
  (ask "Which three things describe a distribution?")
  (right "Its center, its spread and its shape")
  (wrong "Its least value, its greatest value and its units" "Those help, but a description also says where the data center and what pattern they make.")
  (wrong "The number of dots, the number line and the title" "Those describe the plot, not how the values are spread.")
  (hint "Where is the middle, how far apart, what pattern?"))
```

Describe a distribution by its center, its spread and its shape.
