# Peer review and one study

```lesson
(objective "Explain peer review, and why one study is not the last word.")
(minutes 20)
(keywords "peer review" "replication")
```

You can explain how science checks its own work, and why you should
wait for more than one study.

Before most scientific journals publish a study, they send it to other
experts in the field. They read it and look for mistakes, weak
methods or claims that go beyond the results. This is **peer review**
("peers" are equals).

Peer review catches many problems, but not all. Reviewers usually do
not repeat the experiment themselves.

```sources
(source "Understanding Science, University of California Museum of Paleontology")
```

```check
(choice
  (ask "What does peer review do?")
  (right "Other experts check a study for problems before it is published")
  (wrong "It proves the study is right"
    "Reviewers can miss mistakes, and they rarely redo the work. Peer review lowers the risk of error; it does not remove it.")
  (wrong "The public votes on the study"
    "Peer review is done by experts in the field, not by a vote.")
  (hint "Who are a scientist's peers?"))
```

---

## Replication

**Replication** means doing a study again, often by a different team,
to see if the same result comes out. A result that is replicated many
times is much more trustworthy than one that has been found once.

One study can be wrong by chance, from a small sample, or from a
mistake. That is why scientists talk about the weight of evidence
from many studies.

```check
(choice
  (ask "A single new study reports a surprising result. What is the most reasonable view?")
  (right "Interesting, but wait to see if other studies find the same")
  (wrong "It is published, so it must be true"
    "Even peer-reviewed studies can be wrong. A surprising result needs replication.")
  (wrong "It goes against what was known, so it must be false"
    "Science does change with new evidence. The right response is to wait for more studies, not to reject it outright.")
  (hint "What makes a result trustworthy?"))
```

---

## Science changes its mind

When new evidence is strong and replicated, scientists change their
view. That is a strength, not a weakness: science is a way of finding
and fixing mistakes. When most experts in a field agree after many
studies, that agreement is the best guide available.

```check
(choice
  (ask "\"Scientists changed their advice, so science can't be trusted.\" What is wrong with this?")
  (right "Changing a view when new evidence comes in is how science corrects itself")
  (wrong "Nothing: if advice changes, it was never worth anything"
    "That would mean any view that ever improves was worthless. Science's ability to correct itself is why it is reliable over time.")
  (hint "Is changing your mind on new evidence a flaw?"))
```

---

## Worked example

```example
(example
  (problem "A made-up headline: \"New study: chewing gum makes you smarter!\" How should you think about it?")
  (step "One study: has it been replicated?")
  (step "Was it peer-reviewed? Read laterally: what do other experts say?")
  (step "Is the headline secondary? Check what the study itself measured.")
  (answer "Treat it as a possible finding, not a fact, until more studies agree."))
```

---

## Practice

```check
(choice
  (ask "Which result is most trustworthy?")
  (right "One found by many teams in many studies")
  (wrong "One from a single large study reported widely in the news"
    "Size and fame help less than repetition. A result found again and again by different teams is stronger.")
  (wrong "One a famous scientist believes strongly"
    "Belief is not evidence. That is an appeal to authority if the studies do not back it.")
  (hint "Think replication."))
```

So: peer review checks a study, replication tests it again, and many
studies outweigh one.

# Lecture

## A big headline

Dev sees a made-up headline: "New study: chewing gum makes you
smarter!"

A study sounds like science, so it sounds like a fact. But one study is
where science starts checking, not where it stops.

This lesson is about how science checks its own work: before a study
is published, and after.

```figure
(still
  (frame 40 50 240 60 'ink 1.5)
  (text 160 76 "New study: chewing gum" 'centre 'body 'bold)
  (text 160 96 "makes you smarter!" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 150 "one study: a start, not the end" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 90 195 "before" 'centre 'small 'bold)
    (text 230 195 "after" 'centre 'small 'bold)))
```

---

## Peer review

Before most scientific journals publish a study, they send it to other
experts in the same field. These are the author's peers, which means
equals.

The reviewers read it and look for problems: mistakes, weak methods,
or claims that go further than the results.

The journal may then turn the study down, or ask for changes first.

```figure
(still (th-node 60 110 80 "study"))
(if (>= (said) 0)
  (begin
    (th-node 230 60 100 "expert 1")
    (th-node 230 110 100 "expert 2")
    (th-node 230 160 100 "expert 3")
    (arrow 102 110 178 62 'ink 1)
    (arrow 102 110 178 110 'ink 1)
    (arrow 102 110 178 158 'ink 1)))
(if (>= (said) 1) (text 160 205 "mistakes? weak methods? too big?" 'centre 'small))
(if (>= (said) 2) (text 160 36 "reject, or change first" 'centre 'small 'bold))
```

---

## What it cannot do

Peer review catches many problems, but not all.

Reviewers usually do not repeat the experiment themselves. They read
what the authors say they did and found. If the data had an error
nobody could see, it can get through.

So peer review lowers the risk of error. It does not remove it. "Peer
reviewed" does not mean "proved".

```figure
(still (text 160 40 "peer review" 'centre 'body 'bold))
(define y (+ 70 (* 25 (modulo (floor (* 2 (seconds))) 5))))
(line 60 70 60 170 'grey 1)
(line 260 70 260 170 'grey 1)
(for-range 0 5 (lambda (i) (circle (+ 80 (* 40 i)) 120 6 (if (= i 2) 'paper 'ink))))
(if (>= (said) 1)
  (begin
    (circle 160 y 4 'warm)
    (text 160 195 "most caught, not all" 'centre 'small)))
(if (>= (said) 2) (text 160 215 "lowers the risk, does not remove it" 'centre 'small 'bold))
```

---

## Replication

After a study is published, the next check begins. Replication means
doing the study again, often by a different team, to see if the same
result comes out.

A result found once might be luck. A result found again and again, by
different teams in different places, is much harder to explain away.

```figure
(still (th-node 64 60 80 "study 1"))
(define n (if (>= (said) 0) (+ 1 (modulo (floor (seconds)) 3)) 0))
(for-range 0 n
  (lambda (i) (th-node (+ 64 (* 70 (+ i 1))) 60 50 "again")))
(if (>= (said) 1) (text 160 150 "different teams, same result?" 'centre 'small 'bold))
```

---

## Why one study can be wrong

One study can be wrong for plain reasons. It might have been chance.
The sample might have been small, so chance had a bigger effect. Or
someone made a mistake.

Remember the surveys whose answers wiggled around the truth. Studies
wiggle too. A single one might land far from the truth. Many together
bunch around it.

```figure
(define (nth l k) (if (= k 0) (car l) (nth (cdr l) (- k 1))))
(define vals '(70 230 140 180 150 120 175 155 165 145 160 135))
(still
  (line 40 160 280 160 'ink 1.5)
  (line 160 100 160 160 'grey 1)
  (text 160 50 "the truth" 'centre 'small)
  (arrow 160 56 160 96 'grey 1))
(text 160 215 "chance, small sample, mistake" 'centre 'small)
(if (>= (said) 1)
  (for-range 0 12
    (lambda (i) (circle (nth vals i) (- 152 (* 6 (modulo i 4))) 4 (if (< i 2) 'warm 'ink)))))
(if (>= (said) 1) (text 160 195 "one can land far; many bunch" 'centre 'small 'bold))
```

---

## A claim that failed

A famous case came in 1989. Two chemists, Martin Fleischmann and
Stanley Pons, announced nuclear fusion at room temperature, in a jar on
a lab bench.

Labs around the world tried to repeat it. Most could not.

The claim was not accepted. Replication did its job.

```figure
(still (text 160 40 "\"cold fusion\", 1989" 'centre 'body 'bold))
(rect 140 80 40 50 'grey)
(frame 140 80 40 50 'ink 1)
(if (>= (said) 1)
  (begin
    (text 60 170 "lab 1: no" 'centre 'small)
    (text 160 170 "lab 2: no" 'centre 'small)
    (text 260 170 "lab 3: no" 'centre 'small)))
(if (>= (said) 2) (text 160 210 "not accepted" 'centre 'small 'bold))
```

```sources
(source "Close, F. (1991), Too Hot to Handle: The Race for Cold Fusion")
```

---

## The weight of evidence

So scientists talk about the weight of evidence: what many studies
show together.

Which result should you trust most? Not one big study in the news. Not
what a famous scientist believes strongly. Belief is not evidence.

The strongest is a result found by many teams, in many studies. And
when most experts in a field agree after many studies, that agreement
is the best guide we have.

```figure
(still (line 160 150 160 185 'ink 2) (line 135 185 185 185 'ink 2))
(define tilt (if (>= (said) 2) 25 0))
(define yl (- 150 tilt))
(define yr (+ 150 tilt))
(line 70 yl 250 yr 'ink 2)
(rect 80 (- yl 20) 20 20 'grey)
(if (>= (said) 1) (text 90 (- yl 28) "one study" 'centre 'small))
(if (>= (said) 2)
  (begin
    (for-range 0 4 (lambda (i) (rect 210 (- yr 12 (* 12 i)) 30 10 'ink)))
    (text 225 60 "many studies" 'centre 'small 'bold)))
```

---

## Changing its mind

Sometimes strong new evidence comes in, is replicated, and scientists
change their view.

Some people ask: if the advice changed once, why trust today's advice?
It is a fair question. The answer is that changing your view when the
evidence changes is how mistakes get fixed.

Science is a way of finding and fixing its own mistakes. That is why it
grows more reliable over time.

```figure
(still (text 160 50 "new evidence, replicated" 'centre 'small))
(if (>= (said) 0) (arrow 160 60 160 100 'ink 1.5))
(if (>= (said) 0) (text 160 120 "view changes" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 165 "a flaw?" 'centre 'small))
(if (>= (said) 2) (text 160 200 "no: how mistakes get fixed" 'centre 'small 'bold))
```

---

## The gum headline, slowly

Back to Dev's headline. He asks three questions.

First: is it one study? Has anyone replicated it?

Second: was it peer reviewed? And reading laterally, what do other
experts say about it?

Third: the headline is a secondary source. What did the study itself
measure? Until more studies agree, it is a possible finding, not a fact.

```figure
(still (text 160 36 "chewing gum: smarter?" 'centre 'body 'bold))
(if (>= (said) 1) (text 40 80 "replicated?" 'small))
(if (>= (said) 2) (text 40 115 "peer reviewed? experts?" 'small))
(if (>= (said) 3)
  (begin
    (text 40 150 "what did it measure?" 'small)
    (text 160 200 "a possible finding, not a fact" 'centre 'small 'bold)))
```

---

## In short

Peer review checks a study before it is published. Replication tests it
again afterwards. And many studies outweigh one.

Next, you will practise judging a new study.

```figure
(still
  (text 160 60 "peer review: checked" 'centre 'body)
  (text 160 100 "replication: done again" 'centre 'body))
(if (>= (said) 0) (text 160 150 "many outweigh one" 'centre 'body 'bold))
```
