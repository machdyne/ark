# Relative and absolute risk

```lesson
(objective "Turn a relative risk into an absolute one, and see which a headline uses.")
(minutes 20)
(keywords "risk" "absolute risk" "relative risk")
```

You can see how big a risk really is, whatever a headline says.

A **risk** is the probability that something bad happens. The
**absolute risk** is that probability itself: "2 in 100 people" or 2%.

Suppose, in a made-up example, 2 in every 100 people who go on a
certain boat trip get seasick. The grid shows 100 people; shaded ones
get seasick. Tick the box for a rougher boat.

```figure
(define rough (toggle 'rough "Rougher boat"))
(define n (if rough 3 2))
(th-people 80 14 n 'bad)
(text 160 196 (string-append (number->string n) " in 100 get seasick") 'centre 'body)
(caption "Each square is 1 person. Numbers are made up.")
```

```check
(number
  (ask "On the rougher boat, what is the absolute risk of seasickness, as a percent?")
  (answer 3) (unit "%") (from "3/100 * 100")
  (wrong-if 50 "50% is how much the risk went up, compared with before. The absolute risk is 3 in 100: 3%.")
  (hint "Count the shaded squares with the box ticked."))
```

---

## Relative risk

The **relative risk** compares 2 risks: how many times bigger one is
than the other. News often gives it as a percent change: 1.5 times as
big is a rise of 50%.

From 2 in 100 to 3 in 100 is a rise of 1 in 100. That 1 is half of 2,
so a headline can say: "Rough boats raise seasickness by 50%!"

Both are true. But "50%" sounds huge, and "1 more person in 100" does
not.

```sources
(source "Gigerenzer, G. (2002), Calculated Risks: How to Know When Numbers Deceive You")
```

```check
(number
  (ask "A risk goes from 4 in 1000 to 8 in 1000. By what percent did the risk go up (the relative change)?")
  (answer 100) (unit "%") (from "(8 - 4) / 4 * 100")
  (wrong-if 4 "4 is how many more people in 1000. Relative change compares the rise, 4, with the start, 4: that doubles it, a 100% rise.")
  (hint "The risk doubled.")
  (hint "Doubling is a rise of 100%."))
```

---

## Always ask: out of how many?

When you hear "risk doubles" or "50% higher", ask for the absolute
risk: how many people in 100 (or 1000) before, and how many after?
Doubling a tiny risk still leaves a small one.

```check
(choice
  (ask "A headline says a made-up snack \"doubles the risk\" of a rare rash. What do you most need to know?")
  (right "How many people in 1000 get the rash, with and without the snack")
  (wrong "Who makes the snack"
    "That can matter for trust, but it does not tell you how big the risk is. You need the absolute numbers.")
  (wrong "Nothing more: doubling is always serious"
    "Doubling 1 in a million gives 2 in a million: still tiny. The size of the start matters.")
  (hint "Doubled from what?"))
```

---

## Worked example

```example
(example
  (problem "Suppose, with made-up numbers, a habit raises a risk from 10 in 1000 to 15 in 1000. Give the absolute and the relative change.")
  (step "Absolute: 15 - 10 = 5 more people in 1000.")
  (step "Relative: 5 is half of 10, so a 50% rise.")
  (answer "5 more in 1000 (absolute); 50% higher (relative)."))
```

```example
(example
  (problem "Suppose a risk falls from 6 in 100 to 3 in 100. What is the relative change?")
  (step "The fall is 6 - 3 = 3 in 100.")
  (step (number (ask "3 is what percent of the starting 6?") (answer 50) (unit "%") (from "3/6 * 100")
    (wrong-if 3 "3 is the absolute fall. Relative compares it with the start: 3/6 = 50%.")))
  (answer "A 50% fall in relative terms; 3 fewer in 100 in absolute terms."))
```

---

## Practice

```check
(number
  (ask "Suppose a risk rises from 1 in 1000 to 3 in 1000. How many more people in 1000 is that?")
  (answer 2) (from "3 - 1")
  (wrong-if 200 "200% is the relative rise. The question asks how many more people: 3 - 1 = 2 in 1000.")
  (hint "Subtract."))
```

---

```check
(choice
  (ask "Which statement gives an absolute risk?")
  (right "\"5 in 100 users had a side effect.\"")
  (wrong "\"Users were 40% more likely to have a side effect.\""
    "This compares 2 risks without saying how big either is. It is a relative risk.")
  (wrong "\"The risk was cut in half.\""
    "Half of what? This is relative: it gives no starting size.")
  (hint "Which one tells you how many people?"))
```

So: a relative risk says how much a risk changed; the absolute risk
says how many people it affects. Ask for both.

# Lecture

## A scary headline

Imagine you read this headline: "Rough boats raise seasickness by 50
percent!"

That sounds alarming. Half as much again! Should you cancel your boat
trip?

The headline may be perfectly true. And yet it may tell you almost
nothing about how likely you are to be sick. This lesson shows you
why, and what to ask instead. The numbers here are made up.

```figure
(still (frame 30 60 260 70 'ink 1.5))
(text 160 92 "Rough boats raise" 'centre 'body 'bold)
(text 160 114 "seasickness by 50%!" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 170 "cancel the trip?" 'centre 'small))
(if (>= (said) 2) (text 160 205 "true, but how likely?" 'centre 'small 'bold))
```

---

## Absolute risk

A risk is the probability that something bad happens. The absolute
risk is that probability itself.

Say 2 in every 100 people on a certain boat trip get seasick. Here are
100 people. Two of them are shaded.

That is an absolute risk of 2 in 100, or 2 percent. It tells you
directly how many people are affected.

```figure
(still (th-people 80 24 0 'bad))
(if (>= (said) 1)
  (begin
    (rect 80 24 14 14 'bad)
    (rect 96 24 14 14 'bad)))
(if (>= (said) 2) (text 160 210 "2 in 100: 2%" 'centre 'body 'bold))
```

---

## Relative risk

Now take a rougher boat. On it, 3 in 100 get seasick. That is one more
person in every hundred.

The relative risk compares the two: how many times bigger one is than
the other. Three is one and a half times two.

News often gives this as a percent change. One and a half times as big
is a rise of 50 percent. That one extra person is half of the two.

```figure
(still (th-people 80 24 0 'bad))
(rect 80 24 14 14 'bad)
(rect 96 24 14 14 'bad)
(rect 112 24 14 14 'warm)
(if (= (said) 0) (text 160 210 "2 in 100, then 3 in 100" 'centre 'small 'bold))
(if (= (said) 1) (text 160 210 "3 is 1.5 times 2" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 210 "1.5 times: a 50% rise" 'centre 'small 'bold))
```

---

## Both true

So both of these are true. "Seasickness rises by 50 percent." And "one
more person in a hundred gets seasick."

They describe the very same change. But "50 percent" sounds huge, and
"one more person in a hundred" does not.

The relative risk tells you how much a risk changed. The absolute risk
tells you how many people it affects. To judge a risk, you need both.

```figure
(still
  (text 90 50 "relative" 'centre 'body 'bold)
  (text 230 50 "absolute" 'centre 'body 'bold))
(text 90 90 "+50%" 'centre 'big 'bold)
(text 230 90 "+1 in 100" 'centre 'big 'bold)
(if (>= (said) 1) (text 160 140 "the same change" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 90 180 "how much it changed" 'centre 'small)
    (text 232 180 "how many people" 'centre 'small)))
```

---

## Doubled from what?

The gap grows when a risk is small. Take a risk that goes from 4
in 1,000 to 8 in 1,000. It doubled: a rise of 100 percent. In people, it
is 4 more in a thousand.

Now a rare rash that goes from 1 in a million to 2 in a million. That
is also "double the risk". But it is still tiny.

So when you hear "risk doubles", ask: doubled from what?

```figure
(still (text 160 40 "\"risk doubles\"" 'centre 'body 'bold))
(text 40 90 "4 in 1,000 to 8" 'small)
(text 290 90 "+4 in 1,000" 'right 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 40 130 "1 in a million to 2" 'small)
    (text 290 130 "+1 in a million" 'right 'small 'bold)))
(if (>= (said) 2) (text 160 196 "Doubled from what?" 'centre 'body 'bold))
```

---

## Falls too

The same goes for good news. Say a risk falls from 6 in 100 to 3
in 100.

In relative terms, that is a 50 percent cut: the risk is halved.

In absolute terms, it is 3 fewer people in every hundred.

Both are true again. "Halved" sounds bigger, but here it is a real
help to 3 people in 100. Had the risk fallen from 6 in a million to 3
in a million, "halved" would mean far less.

```figure
(still (th-people 80 24 0 'bad))
(for-range 0 6
  (lambda (i)
    (if (or (< (said) 1) (< i 3))
      (rect (+ 80 (* 16 i)) 24 14 14 'bad)
      (rect (+ 80 (* 16 i)) 24 14 14 'grey))))
(if (>= (said) 1) (text 160 198 "halved: a 50% cut" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 214 "3 fewer in 100" 'centre 'small))
```

---

## One example, slowly

Let's take one slowly. Say a habit raises a risk from 10 in 1,000 to 15
in 1,000.

First, the absolute change. Subtract: 15 minus 10 is 5 more people in
every thousand.

Then the relative change. Compare the rise with the start: 5 is half
of 10. That is a 50 percent rise.

So the same habit can be reported as "5 more in 1,000" or "50 percent
higher". Both are right. Only one tells you how many people.

```figure
(still (text 160 40 "10 in 1,000 to 15 in 1,000" 'centre 'small))
(if (>= (said) 1) (text 160 84 "absolute: 15 - 10 = 5 more" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 120 "relative: 5 of 10 = 50% rise" 'centre 'small 'bold))
(if (>= (said) 3)
  (begin
    (text 160 170 "\"5 more in 1,000\"" 'centre 'small)
    (text 160 192 "\"50% higher\"" 'centre 'small)))
```

---

## Why both are used

Why do headlines so often use the relative number? Partly because it
is bigger, and a bigger number grabs attention.

The psychologist Gerd Gigerenzer has argued that risks are easier to
understand as counts: how many people out of how many.

Relative risk has a real use too. If you already know your own
starting risk, it tells you how much a change would move it.

```figure
(still (text 160 50 "relative: grabs attention" 'centre 'small))
(if (>= (said) 1) (text 160 100 "counts: how many of how many" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 150 "useful if you know the start" 'centre 'small))
```

```sources
(source "Gigerenzer, Calculated Risks (2002)")
```

---

## Out of how many?

So here is the question to carry. When you hear "risk doubles" or "50
percent higher", ask: out of how many?

How many people in 100, or in 1,000, before? And how many after?

A relative risk says how much a risk changed. An absolute risk says
how many people it affects. Ask for both.

Next, you will practise turning one into the other.

```figure
(still (text 160 70 "Out of how many?" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 120 "before? after?" 'centre 'body))
(if (>= (said) 2) (text 160 170 "ask for both" 'centre 'body 'bold))
```
