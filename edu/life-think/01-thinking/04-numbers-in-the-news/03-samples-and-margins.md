# Samples and margins of error

```lesson
(objective "Judge a survey by its sample, and read its margin of error.")
(minutes 25)
(keywords "sample" "population (of a survey)" "random sample" "biased sample" "margin of error")
```

You can tell whether a survey's result is worth trusting.

A survey wants to know about a whole group: all the students in a
school, or all the people in a town. That whole group is the
**population**. Asking everyone is usually too slow, so the survey
asks some of them: a **sample**.

```check
(choice
  (ask "A made-up town asks 300 of its 20,000 people which park they use most. What is the sample?")
  (right "The 300 people asked")
  (wrong "The 20,000 people of the town"
    "That is the population: the whole group the survey wants to learn about. The sample is the part actually asked.")
  (wrong "The parks"
    "The parks are what the question is about. The sample is the people asked.")
  (hint "Who actually answered?"))
```

---

## Random or biased

A sample is only useful if it is like the population. In a
**random sample**, every member of the population has the same chance of being
picked, like names drawn from a hat.

A **biased sample** leans one way. Asking about sport only at a
big game, or asking about bus times only people at a bus stop,
gives answers that do not stand for everyone.

```sources
(source "Freedman, D., Pisani, R. and Purves, R., Statistics (4th ed., 2007)")
```

```check
(choice
  (ask "A school wants to know how students get to school. Which sample is best?")
  (right "50 students picked at random from the whole school list")
  (wrong "The first 50 students to arrive at the gate"
    "Early arrivals may be the ones who come by car or live close. The sample would lean one way.")
  (wrong "50 students in the cycling club"
    "Club members are likely to cycle. That sample is biased toward bikes.")
  (hint "Which way gives every student the same chance?"))
```

---

## Margin of error

Even a random sample will not match the population exactly, just by
chance. A survey's **margin of error** says how far off it might
easily be.

Suppose a survey finds 52% like a new park plan, with a margin of error
of 3 percentage points. The true share is likely between 49% and 55%.
Since that range includes values under 50%, the survey cannot tell
whether most people like the plan.

A bigger random sample gives a smaller margin of error. A bigger
biased sample does not fix the bias.

```check
(number
  (ask "A survey finds 40%, with a margin of error of 4 percentage points. What is the lowest value the true share is likely to be, in percent?")
  (answer 36) (unit "%") (from "40 - 4")
  (wrong-if 38.4 "The margin is in percentage points, not a percent of 40. Subtract 4 from 40.")
  (hint "Subtract the margin."))
```

---

## Worked example

```example
(example
  (problem "Suppose 2 made-up surveys ask whether people want a later bus. Survey A: 1000 people chosen at random, 58%, margin 3 points. Survey B: 5000 people who answered an online poll on the bus company's page, 80%. Which tells you more about all riders?")
  (step "Survey A is random, so it stands for all riders: 55% to 61%.")
  (step "Survey B is bigger but chooses itself: people who visit that page and care enough to answer.")
  (answer "Survey A: a random sample beats a bigger biased one."))
```

```example
(example
  (problem "A survey says 47% with a margin of error of 2 points. What range is the true value likely in?")
  (step "Low end: 47 - 2.")
  (step (number (ask "High end, in percent?") (answer 49) (unit "%") (from "47 + 2")
    (wrong-if 48 "Add the full margin: 47 + 2 = 49.")))
  (answer "From 45% to 49%."))
```

---

## Practice

```check
(choice
  (ask "A website asks its visitors to vote on the best sports team. 10,000 vote. Is that a random sample of all sports fans?")
  (right "No: the voters chose themselves and visit that site")
  (wrong "Yes: 10,000 is a very large number"
    "Size does not fix how the sample was chosen. People who visit that site and choose to vote may differ from other fans.")
  (hint "Did every fan have the same chance of being asked?"))
```

---

```check
(choice
  (ask "Survey 1: 51% for plan X, margin 3 points. Survey 2: 49% for plan X, margin 3 points. What can you say?")
  (right "The surveys agree: both ranges overlap, and neither shows a clear majority")
  (wrong "Opinion has changed from for to against"
    "Both results are within each other's margins. The difference of 2 points can come from chance alone.")
  (wrong "One of the surveys must be wrong"
    "Random samples differ a little by chance. Both are consistent with a true value near 50%.")
  (hint "Write each as a range."))
```

So: ask who was asked, how they were picked, and how big the margin of
error is.

# Lecture

## Which park?

Imagine a town called Hollin, with twenty thousand people. The council
wants to know which park people use most.

Asking everyone would take months. So the council asks three hundred
people, and counts their answers.

Can three hundred people speak for twenty thousand? Sometimes very
well. Sometimes not at all. It depends on how they were picked.

```figure
(still (text 160 50 "Hollin: 20,000 people" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 110 "asked: 300" 'centre 'body))
(if (>= (said) 2) (text 160 170 "How were they picked?" 'centre 'body 'bold))
```

---

## Population and sample

The whole group a survey wants to learn about is the population. Here,
that is all twenty thousand people of Hollin.

The part that is actually asked is the sample: the three hundred.

The survey's whole job is to learn about the population from the
sample. So the sample has to be like the population.

```figure
(still
  (th-people 24 40 0 'grey)
  (text 192 60 "population:" 'small 'bold)
  (text 192 76 "everyone" 'small))
(if (>= (said) 1)
  (begin
    (for-range 0 10
      (lambda (i)
        (let ((k (modulo (+ 7 (* 37 i)) 100)))
          (rect (+ 24 (* 16 (modulo k 10))) (+ 40 (* 16 (quotient k 10))) 14 14 'warm))))
    (text 192 116 "sample:" 'small 'bold)
    (text 192 132 "the ones asked" 'small)))
(if (>= (said) 2)
  (begin
    (text 192 172 "like the" 'small)
    (text 192 188 "population?" 'small 'bold)))
```

---

## Names from a hat

In a random sample, every member of the population has the same chance
of being picked. Think of every name in the town on a slip of paper, in
a hat, and drawing three hundred.

Nobody chooses who gets in: not the person asking, and not the people
themselves.

Then the sample is like the town, give or take a little chance: about
the same mix of young and old, cyclists and drivers.

```figure
(still (th-people 80 42 0 'grey))
(define t (seconds))
(define n (if (> (floor (* 1.5 t)) 15) 15 (floor (* 1.5 t))))
(for-range 0 n
  (lambda (i)
    (let ((k (modulo (+ 7 (* 37 i)) 100)))
      (rect (+ 80 (* 16 (modulo k 10))) (+ 42 (* 16 (quotient k 10))) 14 14 'warm))))
(if (>= (said) 1) (text 160 34 "nobody chooses who gets in" 'centre 'small 'bold))
(text 160 214 (if (>= (said) 2) "like the town, give or take chance" "every name: the same chance") 'centre 'small)
```

---

## Samples that lean

A biased sample leans one way. Ask about sport only at a big game, and
you hear mostly from people who love sport.

Ask about bus times only at a bus stop, and you miss everyone who gave
up on the bus.

Another common lean: people who choose themselves. An online vote hears
from whoever visits that page and cares enough to answer.

```figure
(still
  (th-people 24 44 0 'grey)
  (text 160 34 "a sample that leans" 'centre 'small 'bold))
(for-range 0 15
  (lambda (i)
    (rect (+ 24 (* 16 (modulo i 5))) (+ 44 (* 16 (quotient i 5))) 14 14 'warm)))
(text 192 70 "only the game" 'small)
(if (>= (said) 1) (text 192 110 "only the stop" 'small))
(if (>= (said) 2) (text 192 150 "self-chosen" 'small 'bold))
```

---

## A famous miss

In 1936, an American magazine, the Literary Digest, polled voters about
the race for president. About 2.4 million people replied.

Its lists came largely from phone books and car registrations. In those
hard times, many poorer voters had neither.

The poll said Alf Landon would win. Franklin Roosevelt won by a
landslide, carrying 46 of the 48 states.

George Gallup, with a far smaller sample, picked Roosevelt. Size had
not saved the Digest.

```figure
(still (text 160 40 "Literary Digest, 1936" 'centre 'body 'bold))
(text 160 75 "about 2.4 million replies" 'centre 'small)
(if (>= (said) 1) (text 160 110 "lists: phone books, car owners" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 145 "poll: Landon wins" 'centre 'small)
    (text 160 167 "won: Roosevelt, 46 of 48 states" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 205 "big, but biased" 'centre 'body 'bold))
```

```sources
(source "Freedman, Pisani and Purves, Statistics, 4th ed. (2007)")
```

---

## Chance still wiggles

Even a perfect random sample will not match the population exactly.
Draw three hundred names twice, and you get two slightly different
groups, with slightly different answers.

Suppose that, in truth, exactly half the town likes a new park plan.
One random sample might find 52 percent. The next, 48. The next, 51.

The answers bunch around the truth, but they wiggle.

```figure
(define (vx v) (+ 40 (* 12 (- v 40))))
(define (nth l k) (if (= k 0) (car l) (nth (cdr l) (- k 1))))
(define vals '(52 48 51 49.5 50.5 47 53 50 49 51.5))
(still
  (line 40 160 280 160 'ink 1.5)
  (for-range 0 5
    (lambda (j)
      (line (+ 40 (* 60 j)) 156 (+ 40 (* 60 j)) 164 'ink 1)
      (text (+ 40 (* 60 j)) 180 (string-append (fmt (+ 40 (* 5 j)) 0) "%") 'centre 'small))))
(define n (+ 1 (modulo (floor (/ (seconds) 0.7)) 10)))
(for-range 0 n
  (lambda (i) (circle (vx (nth vals i)) (- 148 (* 10 i)) 4 'warm)))
(if (>= (said) 1)
  (begin
    (line 160 50 160 160 'grey 1)
    (text 160 40 "the truth: 50%" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 208 "bunched, but wiggling" 'centre 'small 'bold))
```

---

## The margin of error

A survey's margin of error says how far off it might easily be, just by
chance.

Say a survey finds 52 percent like the park plan, with a margin of
error of 3 percentage points. Take 3 off and add 3: the true share is
likely between 49 and 55 percent.

That range dips below 50. So the survey cannot tell whether most people
like the plan, even though 52 is more than half.

The margin is counted in percentage points. A margin of 4 points on 40
percent means 36 to 44 percent.

```figure
(define (vx v) (+ 40 (* 12 (- v 40))))
(still
  (line 40 160 280 160 'ink 1.5)
  (for-range 0 5
    (lambda (j)
      (line (+ 40 (* 60 j)) 156 (+ 40 (* 60 j)) 164 'ink 1)
      (text (+ 40 (* 60 j)) 180 (string-append (fmt (+ 40 (* 5 j)) 0) "%") 'centre 'small))))
(text 160 36 "how far off, by chance?" 'centre 'small)
(if (>= (said) 1)
  (begin
    (rect (vx 49) 116 (- (vx 55) (vx 49)) 8 'grey)
    (frame (vx 49) 116 (- (vx 55) (vx 49)) 8 'ink 1)
    (circle (vx 52) 120 4 'ink)
    (text (vx 52) 104 "52%" 'centre 'small 'bold)
    (text (vx 49) 142 "49" 'centre 'small)
    (text (vx 55) 142 "55" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (rect (vx 49) 116 (- (vx 50) (vx 49)) 8 'warm)
    (line 160 60 160 160 'grey 1)
    (text 160 56 "half" 'centre 'small)
    (text 160 198 "below half is possible" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 215 "40% +/- 4 points: 36 to 44%" 'centre 'small))
```

---

## Bigger, but only if random

A bigger random sample wiggles less, so its margin is smaller. For a
random sample of about a thousand people, it is about 3 points.

But it shrinks slowly. To halve the margin, you need about four times
as many people.

And size never fixes bias. The Literary Digest had millions of replies.
A bigger biased sample only gives the wrong answer with more people
behind it.

```figure
(define (row y who m lab)
  (text 24 (+ y 10) who 'small)
  (rect (- 200 (* 12 m)) y (* 24 m) 10 'grey)
  (frame (- 200 (* 12 m)) y (* 24 m) 10 'ink 1)
  (text 200 (- y 6) lab 'centre 'small))
(still (line 200 40 200 180 'ink 1))
(row 105 "1,000 asked" 3.1 "+/- 3 points")
(if (>= (said) 1)
  (begin
    (row 60 "250 asked" 6.2 "+/- 6 points")
    (row 150 "4,000 asked" 1.55 "+/- 1.5")))
(if (>= (said) 2) (text 160 208 "bigger and biased: still wrong" 'centre 'small 'bold))
```

---

## Two bus surveys, slowly

Two surveys ask whether people want a later bus.

Survey A asked one thousand riders, chosen at random. It found 58
percent, with a margin of 3 points: 55 to 61 percent.

Survey B is five times bigger: five thousand people who answered a poll
on the bus company's web page. It found 80 percent.

B is bigger, but it chose itself: people who visit that page and care
enough to answer. A tells you more about all riders.

```figure
(still (line 160 30 160 150 'grey 1))
(text 80 40 "Survey A" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 80 75 "1,000 random" 'centre 'small)
    (text 80 100 "58% +/- 3" 'centre 'small)
    (text 80 122 "55 to 61%" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 240 40 "Survey B" 'centre 'body 'bold)
    (text 240 75 "5,000 online" 'centre 'small)
    (text 240 100 "80%" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (text 240 122 "chose itself" 'centre 'small 'bold)
    (text 160 190 "A tells you more" 'centre 'body 'bold)))
```

---

## Two surveys that agree

One more trap. A survey finds 51 percent for a plan. A week later,
another finds 49 percent. Each has a margin of 3 points.

A headline might say opinion has turned against the plan. But write
each as a range: 48 to 54, and 46 to 52.

The ranges overlap a lot. A change of 2 points can come from chance
alone. Both surveys fit a true value near 50.

```figure
(define (vx v) (+ 40 (* 12 (- v 40))))
(still
  (line 40 160 280 160 'ink 1.5)
  (for-range 0 5
    (lambda (j)
      (line (+ 40 (* 60 j)) 156 (+ 40 (* 60 j)) 164 'ink 1)
      (text (+ 40 (* 60 j)) 180 (string-append (fmt (+ 40 (* 5 j)) 0) "%") 'centre 'small))))
(text 24 84 "first" 'small)
(text 24 129 "later" 'small)
(if (>= (said) 1)
  (begin
    (frame (vx 48) 74 (- (vx 54) (vx 48)) 12 'ink 1)
    (frame (vx 46) 119 (- (vx 52) (vx 46)) 12 'ink 1)))
(if (>= (said) 2)
  (begin
    (rect (vx 48) 74 (- (vx 52) (vx 48)) 12 'warm)
    (rect (vx 48) 119 (- (vx 52) (vx 48)) 12 'warm)
    (text 160 208 "overlap: no clear change" 'centre 'small 'bold)))
(circle (vx 51) 80 4 'ink)
(circle (vx 49) 125 4 'ink)
(text (vx 51) 64 "51%" 'centre 'small)
(text (vx 49) 112 "49%" 'centre 'small)
```

---

## Three questions

So, when you meet a survey, ask three things.

Who was asked? How were they picked: at random, or in a way that
leans? And how big is the margin of error?

Next, you will practise on some surveys yourself.

```figure
(still (text 160 40 "Before you trust a survey" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 90 "Who was asked?" 'centre 'body)
    (text 160 130 "How were they picked?" 'centre 'body)
    (text 160 170 "How big is the margin?" 'centre 'body)))
```
