# Post hoc and hasty generalization

```lesson
(objective "Spot post hoc reasoning and a hasty generalization.")
(minutes 20)
(keywords "post hoc" "hasty generalization")
```

You can spot 2 ways people jump to a conclusion from too little.

**Post hoc** (short for the Latin "after this, therefore because of
this") assumes that because B came after A, A caused B.

> "I wore my green socks, and we won the match. The socks bring luck."

Winning came after the socks, but that does not show the socks did
anything. Lots of things happen before every match.

```sources
(source "Internet Encyclopedia of Philosophy, \"Fallacies\"")
```

```check
(choice
  (ask "\"I washed my car, and the next day it rained. Washing my car makes it rain.\" What is the mistake?")
  (right "Rain came after the wash, but nothing shows the wash caused it")
  (wrong "It did not rain the next day"
    "Suppose it did rain. The mistake is assuming that coming after means being caused by.")
  (wrong "There is no mistake: one thing came before the other"
    "Coming before is not causing. The wash and the rain just happened in that order.")
  (hint "Does \"after\" mean \"because of\"?"))
```

---

## Hasty generalization

A **hasty generalization** draws a rule about a whole group from too
few cases, or from cases that are not typical.

> "I met 2 people from Brookvale and both were rude. People from
> Brookvale are rude."

2 people cannot tell you about a whole town. Brookvale is made up for
this lesson.

```check
(choice
  (ask "Why is the claim about Brookvale a hasty generalization?")
  (right "2 people are far too few to judge a whole town")
  (wrong "Rude people do not live in towns"
    "That is not the point. Any rule about a whole town needs far more than 2 cases.")
  (wrong "It attacks the people of Brookvale"
    "It is unkind, but the reasoning error is jumping from 2 cases to a rule about everyone.")
  (hint "How many cases is the rule built on?"))
```

---

## Worked example

```example
(example
  (problem "\"I started drinking green tea, and a week later my cold was gone. Green tea cures colds.\" Name the fallacy.")
  (step "The cold went after the tea.")
  (step "But colds often go away in about a week anyway.")
  (answer "Post hoc: getting better after the tea does not show the tea did it."))
```

```example
(example
  (problem "\"The first 2 songs on this album are slow, so the whole album is slow.\" Name the fallacy.")
  (step "The claim is about the whole album.")
  (step (choice (ask "What is it based on?")
    (right "Only 2 songs")
    (wrong "Every song on the album" "Only the first 2 were heard. The rest might be fast.")))
  (answer "A hasty generalization."))
```

---

## Practice

```check
(choice
  (ask "\"A new coach came, and the team lost the next game. The new coach is making the team worse.\" Name the fallacy.")
  (right "Post hoc")
  (wrong "Hasty generalization"
    "This is about one thing following another, not about a rule for a group. The loss came after the coach; that does not show the coach caused it.")
  (wrong "Appeal to popularity"
    "No one appeals to what many people think. The mistake is assuming that \"after\" means \"because\".")
  (hint "Is the mistake about order in time?"))
```

---

```check
(choice
  (ask "\"My first try at baking bread failed, so I'm just bad at baking.\" Name the fallacy.")
  (right "Hasty generalization")
  (wrong "Post hoc"
    "Nothing here is said to cause something just by coming first. A rule about yourself is built on 1 try.")
  (hint "How many tries is the rule built on?"))
```

---

```check
(choice
  (ask "Which would be the best way to find out whether a lucky charm helps a team win?")
  (right "Compare many games played with the charm and many without")
  (wrong "Remember the games it won with the charm"
    "Remembering only the wins leaves out the losses with the charm and the wins without it. You need both kinds of games.")
  (wrong "Ask the players if they feel luckier"
    "Feeling luckier is not winning more. Count results over many games, with and without.")
  (hint "Think about many games, both ways."))
```

So: "after" is not "because", and a few cases are not a rule.

# Lecture

## Jumping from too little

Our minds love to find patterns. That is useful: it is how we learn
that fire burns and ice is slippery.

But the same habit can make us jump to a conclusion from far too
little.

This lesson is about two such jumps. One is about causes: thinking
that what came first must have done it. The other is about groups:
building a rule from a handful of cases.

```figure
(still (text 160 40 "Two jumps" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 90 100 "A, then B" 'centre 'small)
    (arrow 90 110 90 140 'ink 1.5)
    (text 90 160 "A caused B?" 'centre 'small 'bold)
    (text 230 100 "2 cases" 'centre 'small)
    (arrow 230 110 230 140 'ink 1.5)
    (text 230 160 "a rule for all?" 'centre 'small 'bold)))
```

---

## After, so because

The first jump has a Latin name: post hoc. It is short for "after
this, therefore because of this".

It assumes that because B came after A, A caused B.

"I wore my green socks, and we won the match. The socks bring luck."

The win did come after the socks. But coming after is not the same as
being caused by.

```figure
(still (line 30 120 290 120 'ink 1))
(rect 60 100 40 20 'good)
(text 80 146 "socks" 'centre 'small)
(if (>= (said) 2)
  (begin
    (rect 220 90 40 30 'grey)
    (text 240 146 "the win" 'centre 'small)
    (arrow 100 80 220 80 'ink 1.5)
    (text 160 70 "then" 'centre 'small)))
(if (>= (said) 3) (text 160 200 "after is not because" 'centre 'body 'bold))
```

---

## Why it is tempting

Why do people fall for it? Because something always comes before
everything.

Before that match, you ate breakfast, the bus was late, and a bird sang
outside. The other team's best player had a cold. Any of these came
"before" the win.

The socks stand out only because you were watching them. Picking one
thing out of many, and calling it the cause, is the post hoc jump.

```figure
(still (line 30 150 290 150 'ink 1))
(rect 250 120 40 30 'grey)
(text 270 176 "win" 'centre 'small)
(text 70 140 "socks" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 70 60 "breakfast" 'centre 'small)
    (text 170 60 "late bus" 'centre 'small)
    (text 110 100 "a bird" 'centre 'small)
    (text 190 120 "their cold" 'centre 'small)))
(if (>= (said) 2) (text 160 210 "why pick the socks?" 'centre 'small 'bold))
```

---

## Things that end anyway

Here is a common case. "I started drinking green tea, and a week
later my cold was gone. Green tea cures colds."

But colds often go away in about a week anyway. The cold would likely
have ended with or without the tea.

So whenever something goes away after a remedy, ask: would it have
gone away by itself? Many things do: colds, bad moods, slow weeks at a
shop.

```figure
(graph 50 50 240 120 0 10 0 10)
(graph-axes 2 5 "days" "how ill")
(plot (lambda (d) (* 9 (exp (* -0.3 d)))) 'ink 1.5)
(plot-point 1 (* 9 (exp -0.3)) 'warm "tea")
(if (>= (said) 1) (text 200 80 "goes anyway" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 212 "would it end by itself?" 'centre 'small))
```

---

## How to check a cause

So how would you find out whether a lucky charm helps a team win?

Not by remembering the wins with the charm. That leaves out the losses
with it, and the wins without it.

Instead, count many games both ways. Say the team won 6 of 10 games
with the charm, and 6 of 10 without. Then the charm made no
difference, however lucky it felt.

```figure
(still
  (text 100 44 "with charm" 'centre 'small 'bold)
  (text 230 44 "without" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (for-range 0 10
      (lambda (i)
        (if (< i 6)
          (rect (+ 52 (* 20 (modulo i 5))) (+ 60 (* 20 (quotient i 5))) 14 14 'good)
          (frame (+ 52 (* 20 (modulo i 5))) (+ 60 (* 20 (quotient i 5))) 14 14 'ink 1))
        (if (< i 6)
          (rect (+ 182 (* 20 (modulo i 5))) (+ 60 (* 20 (quotient i 5))) 14 14 'good)
          (frame (+ 182 (* 20 (modulo i 5))) (+ 60 (* 20 (quotient i 5))) 14 14 'ink 1))))
    (text 100 130 "6 wins of 10" 'centre 'small)
    (text 230 130 "6 wins of 10" 'centre 'small)
    (text 160 190 "no difference" 'centre 'body 'bold)))
```

---

## A rule from too few

The second jump is the hasty generalization. It draws a rule about a
whole group from too few cases, or from cases that are not typical.

"I met two people from Brookvale, and both were rude. People from
Brookvale are rude." Brookvale is a made-up town.

Two people cannot tell you about a whole town. Thousands of others
live there, and you met none of them.

```figure
(still (th-people 80 40 0 'grey))
(if (>= (said) 1)
  (begin
    (rect 80 40 14 14 'bad)
    (rect 96 40 14 14 'bad)
    (text 160 214 "2 met, the rest unknown" 'centre 'small 'bold)))
```

---

## Not typical

Too few is one problem. Not typical is the other.

Say you judge a whole album by its first two songs, and both are
slow. The rest might be fast.

Or say you only ever see a town's people at a crowded station at rush
hour. Of course they seem in a hurry. You have met them at their most
rushed, not as they usually are.

A fair rule needs many cases, and cases that look like the whole
group.

```figure
(still (text 160 40 "an album of 10 songs" 'centre 'small))
(for-range 0 10
  (lambda (i)
    (frame (+ 30 (* 27 i)) 60 22 22 'ink 1)))
(if (>= (said) 1)
  (begin
    (rect (+ 30 0) 60 22 22 'grey)
    (rect (+ 30 27) 60 22 22 'grey)
    (text 160 110 "heard: 2, both slow" 'centre 'small)))
(if (>= (said) 2) (text 160 150 "a station at rush hour" 'centre 'small))
(if (>= (said) 3) (text 160 200 "many cases, and typical ones" 'centre 'small 'bold))
```

---

## About yourself

We make this jump about ourselves too. "My first try at baking bread
failed, so I'm just bad at baking."

That rule is built on one try. First tries often fail, for everyone.

Ten tries would tell you far more than one. Be as careful with rules
about yourself as with rules about a town.

```figure
(still (frame 30 70 24 24 'ink 1))
(rect 30 70 24 24 'bad)
(text 160 130 "1 try: a rule?" 'centre 'body 'bold)
(if (>= (said) 2)
  (begin
    (for-range 1 10
      (lambda (i) (frame (+ 30 (* 27 i)) 70 24 24 'ink 1)))
    (text 160 190 "10 tries tell far more" 'centre 'small)))
```

---

## One example, slowly

Let's take one slowly. "A new coach came, and the team lost the next
game. The new coach is making the team worse."

First: is this about order in time, or a rule for a group? It is about
one thing following another.

The loss came after the coach. But teams lose games with every coach.
One loss shows nothing.

So it is post hoc. To judge the coach, you would compare many games
before and after.

```figure
(still (line 30 120 290 120 'ink 1))
(rect 60 96 30 24 'grey)
(text 75 146 "new coach" 'centre 'small)
(rect 220 96 30 24 'bad)
(text 235 146 "a loss" 'centre 'small)
(if (>= (said) 1) (text 160 60 "order in time" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 200 "post hoc: count many games" 'centre 'small 'bold))
```

---

## In short

"After" is not "because". Ask what else came first, and whether it
would have happened anyway.

And a few cases are not a rule. Ask how many cases there are, and
whether they are typical.

Next, you will practise spotting both jumps.

```figure
(still (text 160 60 "after is not because" 'centre 'body 'bold))
(text 160 84 "what else? would it anyway?" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 140 "a few cases are not a rule" 'centre 'body 'bold)
    (text 160 164 "how many? typical?" 'centre 'small)))
```
