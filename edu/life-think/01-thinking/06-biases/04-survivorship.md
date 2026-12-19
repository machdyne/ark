# Survivorship bias

```lesson
(objective "Notice when only the survivors are counted, and look back over the course.")
(minutes 20)
(keywords "survivorship bias")
```

You can ask "What about the ones I cannot see?"

**Survivorship bias** is judging from only the cases that made it
through some test, because the others have dropped out of sight.

> "Old houses were built so much better than new ones. Look how many
> are still standing after 150 years!"

The old houses you see are the ones that lasted. Many badly built old
houses fell down or were knocked down long ago, so you never see them.

```check
(choice
  (ask "Why might \"old houses were built better\" be misleading?")
  (right "We only see the old houses that survived; the weak ones are gone")
  (wrong "Old houses were in fact all built badly"
    "That is not the point. Some were built well. The problem is that we only see the survivors, so we cannot judge them all.")
  (wrong "New houses will all fall down"
    "Nothing in the argument shows that. The mistake is about which old houses we can see.")
  (hint "Which old houses can you no longer see?"))
```

---

## Success stories

A made-up magazine features 5 people who quit school and became rich.
It says: "Quitting school is the way to success!" But you do not hear
from the many people who quit and did not get rich. The magazine
counts only the survivors.

To check, ask: "Out of everyone who did this, how many did well?"

```check
(choice
  (ask "A made-up book profiles 10 bands that got famous after playing in a certain bar. It says the bar makes bands famous. What is missing?")
  (right "The many bands that played there and never got famous")
  (wrong "More details about the 10 famous bands"
    "More about the winners does not help. You need to know about all the bands that played there.")
  (wrong "Nothing: 10 famous bands is strong evidence"
    "Without knowing how many played there in all, 10 could be a tiny share.")
  (hint "Out of how many bands?"))
```

---

## Worked example

```example
(example
  (problem "A made-up gym shows photos of 20 members who lost weight. What should you ask before you join?")
  (step "These are the members who did well: the survivors.")
  (step "How many members joined in all, and how many did well?")
  (answer "If 20 did well out of 2000, the photos say little about your own chances."))
```

---

## Looking back

You now have a toolkit:

- **Arguments**: find the premises, the conclusion and the hidden premise; ask if it is valid and sound.
- **Fallacies**: name the weak step, but judge the claim on its own evidence.
- **Chance and risk**: ask for base rates and absolute risks.
- **Numbers**: points or percent? Mean or median? Who was in the sample? Correlation or cause? Where does the axis start?
- **Sources and science**: who, why, what evidence; read laterally; wait for replication.
- **Biases**: look for what would prove you wrong, make your own estimate first, check how often, and ask about the cases you cannot see.

```check
(choice
  (ask "A made-up ad: \"8 out of 10 of our customers who stayed with us for 5 years say we are the best!\" Which bias does this invite?")
  (right "Survivorship bias: unhappy customers who left are not asked")
  (wrong "Anchoring"
    "No first number pulls a later estimate here. The problem is who gets asked: only those who stayed.")
  (wrong "Availability heuristic"
    "This is not about how easily examples come to mind. It counts only the customers who stayed.")
  (hint "Who is missing from the count?"))
```

---

## Practice

```check
(choice
  (ask "\"Everyone I know who tried this diet lost weight.\" Which questions help most?")
  (several)
  (right "How many tried it and did not lose weight, or stopped talking about it?")
  (right "How many people did you ask, and how were they chosen?")
  (wrong "Which celebrity recommends the diet?"
    "That is an appeal to authority, and a celebrity is rarely an expert in diet. It does not answer who is missing.")
  (hint "Pick 2: think survivors and samples."))
```

So: the cases you cannot see matter as much as the ones you can; with
the tools of this course, you can weigh claims for yourself.

# Lecture

## Old houses

Gran walks through an old part of town and says: "Old houses were built
so much better than new ones. Look how many are still standing after
150 years!"

But think about which old houses Gran can see. Only the ones that
lasted. Many badly built houses fell down or were knocked down long
ago.

They are not there to be counted. So the old houses look better than
old houses really were.

```figure
(define (house x y)
  (rect x y 28 22 'grey)
  (frame x y 28 22 'ink 1)
  (poly (list (- x 4) y (+ x 14) (- y 14) (+ x 32) y) 'ink))
(define (ghost x y)
  (frame x y 28 22 'grey 1)
  (path (list (- x 4) y (+ x 14) (- y 14) (+ x 32) y) 'grey 1))
(still
  (line 20 180 300 180 'ink 1.5)
  (line 20 120 300 120 'ink 1.5)
  (house 50 98) (house 170 98) (house 90 158) (house 250 158))
(text 160 40 "still standing after 150 years" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (ghost 90 98) (ghost 130 98) (ghost 210 98) (ghost 250 98)
    (ghost 50 158) (ghost 130 158) (ghost 170 158) (ghost 210 158)
    (text 160 208 "the ones you never see" 'centre 'small)))
```

---

## Survivorship bias

Survivorship bias is judging from only the cases that made it through
some test, because the others have dropped out of sight.

The test can be time, like the houses. It can be a battle, a market,
or a competition.

Whatever it is, the cases that failed are hard to see. And so we
forget to count them.

```figure
(still
  (text 160 40 "survivorship bias" 'centre 'big 'bold)
  (line 160 70 160 180 'ink 2))
(define t (modulo (seconds) 4))
(for-range 0 6
  (lambda (i)
    (let ((y (+ 80 (* 18 i)))
          (pass (or (= i 1) (= i 4))))
      (if (or pass (< t 2))
        (circle (+ 60 (* 40 (if (< t 2) t 2)) (if pass (* 40 (if (< t 2) 0 (- t 2))) 0)) y 5 (if pass 'warm 'grey))))))
(if (>= (said) 1) (text 160 200 "time, battle, market, contest" 'centre 'small))
(if (>= (said) 2) (text 160 215 "the failed: out of sight" 'centre 'small 'bold))
```

---

## The planes that came back

A famous case comes from the Second World War. The statistician
Abraham Wald worked on where to add armor to planes.

Returning planes had bullet holes in some places more than others. It
might seem best to armor the places with the most holes.

Wald's point was that these were the planes that came back. Planes hit
in the places with few holes may be the ones that never returned.

```figure
(still
  (line 160 60 160 190 'ink 6)
  (line 60 110 260 110 'ink 5)
  (line 125 180 195 180 'ink 4))
(for-range 0 10
  (lambda (i)
    (circle (+ 80 (* 16 i) (if (> i 4) 20 0)) (+ 108 (* 4 (modulo i 2))) 3 'paper)))
(circle 155 140 3 'paper)
(circle 165 150 3 'paper)
(text 160 40 "planes that came back" 'centre 'small)
(if (>= (said) 1) (text 270 140 "most holes" 'right 'small))
(if (>= (said) 2) (text 160 215 "few holes: those never returned?" 'centre 'small 'bold))
```

```sources
(source "Mangel and Samaniego (1984), Abraham Wald's Work on Aircraft Survivability, JASA")
```

---

## Success stories

A made-up magazine features five people who quit school and became
rich. It says: "Quitting school is the way to success!"

But you do not hear from the many people who quit and did not get
rich. Nobody writes a magazine story about them.

The magazine counts only the survivors. To check, ask: "Out of
everyone who did this, how many did well?"

```figure
(still (text 160 40 "quit school" 'centre 'body 'bold))
(for-range 0 5 (lambda (i) (rect (+ 100 (* 26 i)) 70 18 18 'warm)))
(text 160 108 "5 got rich" 'centre 'small)
(if (>= (said) 1)
  (for-range 0 30
    (lambda (i) (frame (+ 40 (* 24 (modulo i 10))) (+ 125 (* 22 (quotient i 10))) 16 16 'grey 1))))
(if (>= (said) 2) (text 160 210 "out of how many?" 'centre 'small 'bold))
```

---

## Out of how many?

A made-up book profiles ten bands that got famous after playing in a
certain bar. It says the bar makes bands famous.

More about those ten bands would not help. What is missing is all the
bands that played there and never got famous.

If 500 bands played there, ten famous ones is only 2 percent: perhaps
no better than anywhere else.

```figure
(still (text 160 40 "10 famous bands" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 90 "and the ones who were not?" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 140 "10 out of 500" 'centre 'body)
    (text 160 175 "2%" 'centre 'big 'bold)))
```

---

## The gym, slowly

A made-up gym shows photos of 20 members who lost weight. What should
you ask before you join?

First: these are the members who did well. They are the survivors.

Then: how many members joined in all? Say it was 2,000.

Each square here is 20 members. Only one square did well: 1 in 100.
The photos say little about your own chances.

```figure
(still (th-people 80 36 0 'grey))
(if (>= (said) 1) (rect 80 36 14 14 'warm))
(if (>= (said) 2)
  (text 160 212 (if (>= (said) 3) "20 of 2,000: 1 in 100" "2,000 joined") 'centre 'small 'bold))
```

---

## Who was asked?

A made-up ad says: "8 out of 10 of our customers who stayed with us for
5 years say we are the best!"

Who is missing? The unhappy customers who left. They were never asked.

Survivorship bias is a sample problem. The survivors are a biased
sample of everyone who started.

```figure
(still (text 160 40 "stayed 5 years: 8 of 10 happy" 'centre 'small 'bold))
(for-range 0 10 (lambda (i) (rect (+ 60 (* 20 i)) 70 14 14 (if (< i 8) 'warm 'grey))))
(if (>= (said) 1)
  (begin
    (for-range 0 10 (lambda (i) (frame (+ 60 (* 20 i)) 130 14 14 'grey 1)))
    (text 160 170 "left: never asked" 'centre 'small)))
(if (>= (said) 2) (text 160 210 "a biased sample" 'centre 'small 'bold))
```

---

## Looking back: arguments and numbers

This is the last lesson, so look back at your toolkit.

For arguments: find the premises, the conclusion and the hidden
premise, and ask if it is valid and sound. For fallacies: name the weak
step, but judge the claim on its own evidence.

For chance and risk: ask for base rates and absolute risks. For
numbers: points or percent? Mean or median? Who was in the sample?
Correlation or cause? Where does the axis start?

```figure
(still (text 160 40 "your toolkit" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 40 85 "arguments" 'small 'bold)
    (text 40 105 "fallacies" 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 40 140 "chance and risk" 'small 'bold)
    (text 40 160 "numbers: points, median, sample," 'small)
    (text 40 178 "cause, the axis" 'small)))
```

---

## Looking back: sources and biases

For sources and science: ask who is speaking, why, and on what
evidence. Read laterally. Wait for replication.

For biases: look for what would prove you wrong. Make your own estimate
first. Check how often things really happen. And ask about the cases
you cannot see.

```figure
(still (text 160 40 "your toolkit" 'centre 'big 'bold))
(text 40 85 "sources: who, why, evidence?" 'small 'bold)
(text 40 105 "read laterally, replication" 'small)
(if (>= (said) 1)
  (begin
    (text 40 140 "biases: what would prove me wrong?" 'small 'bold)
    (text 40 160 "guess first, check how often," 'small)
    (text 40 178 "who can't I see?" 'small)))
```

---

## In short

The cases you cannot see matter as much as the ones you can. When
someone shows you the winners, ask about everyone who tried.

With the tools of this course, you can weigh claims for yourself.

```figure
(still (text 160 70 "What about the ones" 'centre 'body 'bold))
(still (text 160 92 "I cannot see?" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 170 "weigh claims for yourself" 'centre 'small))
```
