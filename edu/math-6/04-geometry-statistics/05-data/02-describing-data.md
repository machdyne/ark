# Describing a data set

```lesson
(objective "Describe a data set by the number of observations, what was measured, how it was measured and in which units.")
(standards "6.SP.B.5a" "6.SP.B.5b")
(minutes 20)
(keywords "observation (in data)")
```

Before you study data, say how many values there are, what they measure, how, and in which units.

Ms. Diaz asked 12 students, "How many minutes did you spend on homework last night?" Their answers:

30, 45, 20, 60, 30, 40, 50, 30, 25, 45, 35, 40

Each value in a data set is an **observation**. Here each student's answer is one observation.

```check
(number
  (ask "How many observations are in Ms. Diaz's data set?")
  (answer 12) (unit "observations") (from "12")
  (wrong-if 8 "8 counts each different value once. But 30 appears 3 times, and 45 and 40 twice: each answer is its own observation.")
  (wrong-if 60 "60 is the greatest value, not the number of values. Count the answers.")
  (hint "Count every value in the list, repeats too."))
```

```sources
(source "Common Core State Standards for Mathematics (2010), Grade 6, 6.SP.B.5a and 6.SP.B.5b: report the number of observations; describe the nature of the attribute under investigation, including how it was measured and its units of measurement")
```

---

## What was measured, and in what units

To describe data, say what attribute was measured and in which units.

In Ms. Diaz's data, the attribute is the time each student spent on homework. The units are minutes.

```check
(choice
  (ask "What do the numbers 30, 45, 20, ... in Ms. Diaz's data count?")
  (right "Minutes of homework for each student")
  (wrong "Students" "There are 12 students, but each number is one student's time, not a number of students.")
  (wrong "Hours of homework" "The question asked for minutes. 60 hours of homework in one night is not possible.")
  (hint "Read the question Ms. Diaz asked."))
```

---

## How it was measured

Say how the data were collected. Ms. Diaz asked each student, so the times are what the students said, not timed with a clock. A student may have guessed or rounded.

A science class measured 9 bean plants with a ruler, to the nearest half centimeter:

12.5, 14, 11.5, 13, 15.5, 12, 14.5, 13.5, 12.5

```check
(choice
  (ask "Which description of the bean data is complete?")
  (right "9 observations: plant heights, measured with a ruler, in centimeters")
  (wrong "9 plants" "That gives the number of observations, but not what was measured, how, or the units.")
  (wrong "Heights from 11.5 to 15.5" "That gives the values but not how many there are, how they were measured, or the units.")
  (hint "A full description says how many, what, how, and which units."))
```

---

## A worked example

```example
(example
  (problem "A coach times 15 runners in a 100-meter race with a stopwatch, in seconds. Describe the data set.")
  (step "Number of observations: 15, one time for each runner.")
  (step "Attribute: the time to run 100 meters.")
  (step "How: with a stopwatch.")
  (step "Units: seconds.")
  (answer "15 observations of 100-meter race times, measured with a stopwatch, in seconds."))
```

```check
(choice
  (ask "In the coach's data, what are the units?")
  (right "Seconds")
  (wrong "Meters" "100 meters is the length of the race, the same for everyone. The data are times.")
  (wrong "Runners" "Runners are who was measured. Each value is a time.")
  (hint "What did the stopwatch measure?"))
```

---

## Practice

```check
(number
  (ask "Jo weighs each of the 7 pumpkins in a garden on a scale, in pounds: 8.5, 12, 6, 15, 9.5, 11, 7. How many observations are there?")
  (answer 7) (unit "observations") (from "7")
  (wrong-if 15 "15 is the heaviest pumpkin. Count the values.")
  (hint "One observation for each pumpkin."))
```

```check
(choice
  (ask "In Jo's data, what is the attribute, and how was it measured?")
  (right "The weight of each pumpkin, measured on a scale")
  (wrong "The number of pumpkins, counted by hand" "The number of pumpkins is the number of observations. Each value is one pumpkin's weight.")
  (wrong "The size of the garden, in pounds" "Pounds measure weight. Jo weighed the pumpkins, not the garden.")
  (hint "What does each number tell about one pumpkin?"))
```

Describe a data set by its number of observations, the attribute measured, how it was measured, and its units.
