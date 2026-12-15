# Probability

```lesson
(objective "Give the probability of an event as a fraction, a decimal and a percent.")
(minutes 20)
(keywords "probability" "outcome" "event")
```

You can put a number on how likely something is.

When you roll a fair 6-sided die, it can land on 1, 2, 3, 4, 5 or 6.
Each possible result is an **outcome**. An **event** is one or more
outcomes you care about: "roll a 6", or "roll an even number".

```check
(number
  (ask "How many outcomes make up the event \"roll an even number\" on a 6-sided die?")
  (answer 3) (from "6 / 2")
  (wrong-if 2 "The even numbers on a die are 2, 4 and 6. That is 3 outcomes.")
  (hint "List the even numbers from 1 to 6."))
```

---

## Probability as a fraction

The **probability** of an event is how likely it is, from 0 (it cannot
happen) to 1 (it is certain). When every outcome is equally likely:

probability = (outcomes in the event) ÷ (all the outcomes)

So the probability of rolling a 6 is $1/6$, and of rolling an even
number is $3/6$, which is $1/2$.

```check
(fraction
  (ask "A bag holds 4 red and 6 blue marbles, all the same size. You pick 1 without looking. What is the probability it is red?")
  (answer 4 10) (equivalent)
  (wrong-if (4 6) "6 is the number of blue marbles. Divide by all the marbles: 4 + 6 = 10.")
  (wrong-if (6 10) "That is the probability of blue. Red is 4 of the 10.")
  (hint "How many marbles are there in all?")
  (hint "4 red out of 10 marbles."))
```

---

## Fraction, decimal, percent

A probability can be written 3 ways. $1/4$ is 0.25 is 25%. The news
often says "a 30% chance of rain": that is $30/100$, or 0.3.

```check
(number
  (ask "The chance of rain is 3/4. What is that as a percent?")
  (answer 75) (unit "%") (from "3/4 * 100")
  (wrong-if 34 "3/4 is not 34%. It means 3 out of 4, which is 75 out of 100.")
  (hint "3/4 = 0.75."))
```

---

## Worked example

```example
(example
  (problem "Suppose a class raffle sells 50 tickets and you buy 2. One ticket wins. What is your probability of winning, as a percent?")
  (step "Outcomes in the event: your 2 tickets. All outcomes: 50 tickets.")
  (step "Probability: 2/50 = 1/25 = 0.04.")
  (answer "4%"))
```

```example
(example
  (problem "A spinner has 8 equal parts: 3 are shaded. What is the probability it stops on a shaded part, as a decimal?")
  (step "3 shaded parts out of 8 equal parts: 3/8.")
  (step (number (ask "3/8 as a decimal?") (answer 0.375) (from "3/8")
    (wrong-if 0.38 "Round only if asked: 3/8 is exactly 0.375.")))
  (answer "0.375"))
```

---

## Practice

```check
(fraction
  (ask "A fair coin is tossed once. What is the probability of heads?")
  (answer 1 2) (equivalent)
  (hint "2 outcomes, equally likely."))
```

---

```check
(choice
  (ask "Which probability is impossible?")
  (right "1.5")
  (wrong "0"
    "0 is a real probability: it means the event cannot happen, like rolling a 7 on a 6-sided die.")
  (wrong "1"
    "1 is the probability of something certain. Probabilities go from 0 to 1, so 1 is allowed.")
  (hint "Probabilities run from 0 to 1."))
```

---

```check
(number
  (ask "A drawer has 2 black socks and 8 white socks. You take 1 without looking. What is the probability, as a percent, that it is black?")
  (answer 20) (unit "%") (from "2/10 * 100")
  (wrong-if 25 "2 out of 8 divides by the white socks only. There are 10 socks in all: 2/10 = 20%.")
  (hint "2 out of how many socks?"))
```

So: probability is the outcomes you want over all the equally likely
outcomes, from 0 to 1.

# Lecture

## How likely?

We talk about chance all the time. "It will probably rain." "You've got
no chance." "It's a sure thing."

Those words are vague. "Probably" means one thing to you and another to
your friend.

Probability puts a number on how likely something is. With a number,
two people can compare, check and argue about the same thing.

```figure
(still (text 160 40 "\"probably\"" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 90 90 "you: most days" 'centre 'small)
    (text 230 90 "a friend: maybe" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (line 40 160 280 160 'ink 1.5)
    (line 40 154 40 166 'ink 1.5)
    (line 280 154 280 166 'ink 1.5)
    (text 40 185 "0" 'centre 'small)
    (text 280 185 "1" 'centre 'small)
    (dot 220 160 'warm)
    (text 220 145 "a number" 'centre 'small 'bold)))
```

---

## Outcomes and events

Take a fair die with 6 sides. When you roll it, it can land on 1, 2,
3, 4, 5 or 6. Each possible result is an outcome.

An event is one or more outcomes you care about. "Roll a 6" is an event
with one outcome.

"Roll an even number" is an event too. It has three outcomes:
2, 4 and 6.

```figure
(still
  (for-range 0 6
    (lambda (i)
      (frame (+ 40 (* 42 i)) 70 34 34 'ink 1.5)
      (text (+ 57 (* 42 i)) 92 (+ i 1) 'centre 'body))))
(text 160 40 "six outcomes" 'centre 'small 'bold)
(if (= (said) 1)
  (begin
    (frame 244 64 46 46 'ink 2)
    (text 160 150 "the event: roll a 6" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (frame 76 64 46 46 'ink 2)
    (frame 160 64 46 46 'ink 2)
    (frame 244 64 46 46 'ink 2)
    (text 160 150 "the event: roll an even number" 'centre 'small 'bold)
    (text 160 175 "three outcomes" 'centre 'small)))
```

---

## From 0 to 1

A probability runs from 0 to 1. Zero means the event cannot happen,
like rolling a 7 on a six-sided die.

One means it is certain, like rolling a number less than 7.

Everything else lies in between. A half is right in the middle: as
likely to happen as not.

So a probability of 1.5 is not a small mistake. It cannot be a
probability at all. Nothing is more than certain.

```figure
(still
  (line 40 110 280 110 'ink 1.5)
  (line 40 102 40 118 'ink 1.5)
  (line 280 102 280 118 'ink 1.5)
  (text 40 140 "0" 'centre 'body)
  (text 280 140 "1" 'centre 'body))
(text 40 80 "cannot" 'centre 'small)
(if (>= (said) 1) (text 280 80 "certain" 'centre 'small))
(if (>= (said) 2)
  (begin
    (line 160 104 160 116 'ink 1.5)
    (text 160 140 "1/2" 'centre 'body)
    (text 160 80 "as likely as not" 'centre 'small)))
(if (>= (said) 3) (text 160 195 "1.5: not a probability" 'centre 'small 'bold))
```

---

## Counting it out

When every outcome is equally likely, there is a simple rule. Count
the outcomes in the event. Divide by all the outcomes.

Rolling a 6: one outcome out of six. The probability is one sixth.

Rolling an even number: three outcomes out of six. That is three
sixths, which is one half.

```figure
(still (text 160 40 "outcomes in the event" 'centre 'small 'bold))
(still (line 70 52 250 52 'ink 1.5))
(still (text 160 72 "all the outcomes" 'centre 'small 'bold))
(if (>= (said) 1) (text 160 130 "a 6:   1 / 6" 'centre 'body))
(if (>= (said) 2) (text 160 170 "even:   3 / 6 = 1/2" 'centre 'body))
```

---

## Marbles in a bag

A bag holds 4 red marbles and 6 blue ones, all the same size. You pick
one without looking. What is the chance it is red?

Four outcomes are red. There are ten marbles in all. So the probability
is four tenths.

The slip people make is to divide by the blue marbles: four sixths.
But you could pick any of the ten. The bottom number is always all the
outcomes.

```figure
(still
  (for-range 0 10
    (lambda (i)
      (if (< i 4)
        (circle (+ 50 (* 24 i)) 70 9 'warm)
        (ring (+ 50 (* 24 i)) 70 9 'ink 1.5))))
  (text 86 105 "4 red" 'centre 'small)
  (text 206 105 "6 blue" 'centre 'small))
(if (>= (said) 1) (text 160 150 "red: 4 / 10" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 190 "not 4 / 6: count them all" 'centre 'small))
```

---

## Three ways to write it

A probability can be written three ways. One quarter, as a fraction.
Nought point two five, as a decimal. Or twenty-five percent.

They are the same amount. Percent means "out of a hundred". Picture a
hundred people: twenty-five of them is one quarter.

To go from a fraction to a decimal, divide the top by the bottom. To
go from a decimal to a percent, multiply by a hundred.

```figure
(still (th-people 20 40 25 'grey))
(if (>= (said) 0)
  (begin
    (text 250 70 "1/4" 'centre 'body 'bold)
    (text 250 110 "0.25" 'centre 'body 'bold)
    (text 250 150 "25%" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 250 190 "1 / 4 = 0.25" 'centre 'small)
    (text 250 210 "x 100 = 25%" 'centre 'small)))
```

---

## A chance of rain

The weather report says "a thirty percent chance of rain". That is
thirty out of a hundred: three tenths, or nought point three.

It is less than a half, so rain is less likely than no rain. But thirty
out of a hundred is far from zero.

On a hundred days with that forecast, you would expect rain on about
thirty of them. On those days, you will be glad you took the
umbrella.

```figure
(still (th-people 20 40 30 'cool))
(text 250 80 "30%" 'centre 'big 'bold)
(if (>= (said) 0) (text 250 110 "= 0.3" 'centre 'small))
(if (>= (said) 1) (text 250 150 "under 1/2" 'centre 'small))
(if (>= (said) 2) (text 250 180 "not 0" 'centre 'small 'bold))
```

---

## A raffle, slowly

A class raffle sells 50 tickets, and you buy 2. One ticket wins. What
is your chance?

The outcomes in your event are your 2 tickets. All the outcomes are the
50 tickets.

So the probability is two fiftieths. That is the same as one in
twenty-five.

As a decimal, it is nought point nought four. As a percent, it is four
percent. You will probably not win, but someone will.

```figure
(still (text 160 36 "50 tickets, you have 2" 'centre 'small 'bold))
(if (>= (said) 1) (text 160 80 "your tickets / all tickets" 'centre 'small))
(if (>= (said) 2) (text 160 115 "2 / 50 = 1 / 25" 'centre 'body))
(if (>= (said) 3)
  (begin
    (text 160 150 "= 0.04" 'centre 'body)
    (text 160 185 "= 4%" 'centre 'body 'bold)))
```

---

## Equally likely, or not

The counting rule needs one thing: every outcome must be equally
likely. A fair die, a shuffled deck, a bag of marbles of the same size.

Here is the trap. "Tomorrow it either rains or it does not. Two
outcomes, so a half." That is wrong. The two outcomes are not equally
likely, and the forecast may say ten percent.

The same goes for "I either win the lottery or I don't". Two outcomes,
but nowhere near a half each.

Next, you will work out some probabilities yourself.

```figure
(still (text 160 36 "equally likely?" 'centre 'body 'bold))
(if (>= (said) 0) (text 60 80 "a fair die: yes" 'small))
(if (>= (said) 1)
  (begin
    (text 60 120 "rain or no rain: no" 'small)
    (text 60 140 "not 1/2" 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 60 180 "win or lose: no" 'small)
    (text 60 200 "not 1/2" 'small 'bold)))
```
