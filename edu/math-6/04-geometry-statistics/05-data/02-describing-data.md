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

# Lecture

## Some data

Last time, you saw that a statistical question collects data that
vary. Now you have some data. What do you say about it first?

Ms. Diaz asked 12 students: how many minutes did you spend on homework
last night? Here are their answers.

Before you study the numbers, describe the data set. Say how many
values there are, what they measure, how they were measured, and in
which units.

```figure
(still
  (for-range 0 12 (lambda (i)
    (let ((vals '("30" "45" "20" "60" "30" "40" "50" "30" "25" "45" "35" "40"))
          (x (+ 46 (* 40 (modulo i 6)))) (y (+ 70 (* 34 (floor (/ i 6))))))
      (frame x y 34 26 'ink 1.5)
      (text (+ x 17) (+ y 18) (list-ref vals i) 'centre 'small)))))
(if (>= (said) 2) (text 160 185 "how many? what? how? units?" 'centre 'body 'bold))
```

---

## Observations

Each value in a data set is called an observation. Here, each student's
answer is one observation.

So there are 12 observations: one for each student.

Be careful with repeats. 30 shows up 3 times, and 45 and 40 twice
each. There are only 8 different values, but every answer counts. So
there are 12 observations, not 8.

```figure
(still
  (for-range 0 12 (lambda (i)
    (let ((vals '("30" "45" "20" "60" "30" "40" "50" "30" "25" "45" "35" "40"))
          (x (+ 46 (* 40 (modulo i 6)))) (y (+ 70 (* 34 (floor (/ i 6))))))
      (frame x y 34 26 'ink 1.5)
      (text (+ x 17) (+ y 18) (list-ref vals i) 'centre 'small)))))
(define (cx i) (+ 46 (* 40 (modulo i 6))))
(define (cy i) (+ 70 (* 34 (floor (/ i 6)))))
(text 160 160 "1 answer = 1 observation" 'centre 'small)
(if (= (said) 1)
  (for-range 0 (min 12 (floor (* 2 (seconds)))) (lambda (i) (frame (cx i) (cy i) 34 26 'warm 3))))
(if (>= (said) 1) (text 160 185 "12 observations" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (frame (cx 0) (cy 0) 34 26 'warm 3)
    (frame (cx 4) (cy 4) 34 26 'warm 3)
    (frame (cx 7) (cy 7) 34 26 'warm 3)
    (text 160 210 "30 three times: count each one" 'centre 'small)))
```

---

## What was measured

Next, say what was measured. That is the attribute: here, the time
each student spent on homework.

Then give the units. The question asked for minutes, so the units are
minutes.

The numbers are not students, and they are not hours. 60 hours of
homework in one night is not possible.

```figure
(still
  (for-range 0 12 (lambda (i)
    (let ((vals '("30" "45" "20" "60" "30" "40" "50" "30" "25" "45" "35" "40"))
          (x (+ 46 (* 40 (modulo i 6)))) (y (+ 70 (* 34 (floor (/ i 6))))))
      (frame x y 34 26 'ink 1.5)
      (text (+ x 17) (+ y 18) (list-ref vals i) 'centre 'small)))))
(text 160 160 "attribute: homework time" 'centre 'body)
(if (>= (said) 1) (text 160 185 "units: minutes" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 210 "not students, not hours" 'centre 'small))
```

---

## How it was measured

Last, say how the data were collected. Ms. Diaz asked each student.
Nobody timed the homework with a clock.

So these are the times the students said. Some may have guessed, or
rounded.

Look closely: every answer ends in 0 or 5. That is a clue that people
rounded their times.

```figure
(still
  (for-range 0 12 (lambda (i)
    (let ((vals '("30" "45" "20" "60" "30" "40" "50" "30" "25" "45" "35" "40"))
          (x (+ 46 (* 40 (modulo i 6)))) (y (+ 70 (* 34 (floor (/ i 6))))))
      (frame x y 34 26 'ink 1.5)
      (text (+ x 17) (+ y 18) (list-ref vals i) 'centre 'small)))))
(text 160 160 "how: the students were asked" 'centre 'body)
(if (>= (said) 1) (text 160 185 "what they said, maybe rounded" 'centre 'small))
(if (>= (said) 2) (text 160 210 "every value ends in 0 or 5" 'centre 'small 'bold))
```

---

## Bean plants

Here is a different data set. A science class measured 9 bean plants
with a ruler, to the nearest half centimeter.

The heights were 12.5, 14, 11.5, 13, 15.5, 12, 14.5, 13.5 and 12.5.

A full description: 9 observations of plant heights, measured with a
ruler, in centimeters.

Each value is a whole number or a half. That fits, because the ruler
was read to the nearest half centimeter.

```figure
(still
  (text 160 45 "bean plant heights" 'centre 'small 'bold)
  (for-range 0 9 (lambda (i)
    (let ((h (* 6 (list-ref '(12.5 14 11.5 13 15.5 12 14.5 13.5 12.5) i))))
      (rect (+ 45 (* 26 i)) (- 175 h) 18 h 'cool)
      (frame (+ 45 (* 26 i)) (- 175 h) 18 h 'ink 1))))
  (line 40 175 280 175 'ink 1.5))
(if (>= (said) 1) (text 160 70 "one bar for each plant" 'centre 'small))
(if (>= (said) 2) (text 160 195 "9 observations, ruler, cm" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 213 "whole numbers and halves" 'centre 'small))
```

---

## An example, slowly

A coach times 15 runners in a 100-meter race with a stopwatch.
Describe the data set.

Number of observations: 15, one time for each runner.

Attribute: the time to run 100 meters. How: with a stopwatch.

Units: seconds. Not meters! 100 meters is the length of the race, the
same for everyone. The data are times.

```figure
(still (text 160 45 "15 runners, 100 m, a stopwatch" 'centre 'small 'bold))
(if (>= (said) 1) (text 160 85 "how many: 15" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 115 "what: time for 100 m" 'centre 'body)
    (text 160 145 "how: a stopwatch" 'centre 'body)))
(if (>= (said) 3)
  (begin
    (text 160 175 "units: seconds" 'centre 'body 'bold)
    (text 160 205 "not meters" 'centre 'small)))
```

---

## Why describe it?

Why all this? Numbers on their own say very little. A 30 could be
minutes, pounds or centimeters.

A good description lets anyone who reads your data understand it. It
also lets them collect more data the same way.

Scientists and news reports do this too. They say how many people or
things were measured, and how.

```figure
(still (text 160 70 "30 ?" 'centre 'big 'bold))
(text 160 105 "minutes? pounds? centimeters?" 'centre 'small)
(if (>= (said) 1) (text 160 150 "understand it, or repeat it" 'centre 'body))
(if (>= (said) 2) (text 160 195 "how many, what, how, units" 'centre 'small 'bold))
```

---

## In short

Each value in a data set is an observation. Count them all, repeats
too.

Then say what was measured, how it was measured, and in which units.

How many, what, how, and units: four things to say before you study
any data.

```figure
(still (text 160 50 "observation: one value" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 100 "what was measured" 'centre 'body)
    (text 160 125 "how it was measured" 'centre 'body)
    (text 160 150 "in which units" 'centre 'body)))
(if (>= (said) 2) (text 160 195 "before you study the data" 'centre 'small 'bold))
```
