# The gambler's fallacy

```lesson
(objective "Explain why past results of independent events do not change the next one.")
(minutes 15)
(keywords "independent (events)" "gambler's fallacy")
```

You can see why a coin has no memory.

2 events are **independent** when one happening does not change the
probability of the other. Tosses of a fair coin are independent: the
coin does not know what it did before. Each toss, heads has a
probability of $1/2$.

```check
(fraction
  (ask "A fair coin has landed heads 4 times in a row. What is the probability of heads on the next toss?")
  (answer 1 2) (equivalent)
  (wrong-if (1 5) "The 4 heads before do not change the coin. The next toss is still 1 of 2 equally likely outcomes.")
  (hint "Does the coin remember?"))
```

---

## The fallacy

The **gambler's fallacy** is believing that after a run of one result,
the other result is "due": that chance will even things out soon.

> "Red has come up 6 times on this roulette wheel. Black must be next!"

On a fair wheel, each spin is independent. Black is no more likely
after 6 reds than at any other time.

```sources
(source "Tversky, A. and Kahneman, D. (1974), \"Judgment under Uncertainty: Heuristics and Biases\", Science 185, section on misconceptions of chance")
(source "Kahneman, D. (2011), Thinking, Fast and Slow")
```

```check
(choice
  (ask "Why is \"black must be next\" wrong on a fair wheel?")
  (right "Each spin is independent: past spins do not change the next one")
  (wrong "Because red is lucky on that wheel"
    "On a fair wheel no color is lucky. Each spin has the same chances as every other spin.")
  (wrong "It is right: things must even out"
    "Over very many spins the share of reds and blacks settles close to what is expected, but not by the wheel making up for a run. The next spin has the same chances as ever.")
  (hint "Does the wheel know what came before?"))
```

---

## When the past does matter

Not every event is independent. If you take cards from a pack and do
not put them back, the pack changes. After 3 aces are drawn, an ace is
less likely next, because only 1 is left.

```check
(choice
  (ask "Which of these are independent of what happened before?")
  (several)
  (right "Rolling a fair die again")
  (right "Tossing a fair coin again")
  (wrong "Drawing another card from a pack without putting the first back"
    "The first card is gone, so the pack is different. The chances for the next card have changed.")
  (hint "Pick 2. Which ones change nothing between tries?"))
```

---

## Worked example

```example
(example
  (problem "A family has 3 children, all girls. Ari says the next baby is very likely to be a boy. Is that right?")
  (step "Whether a baby is a boy or girl does not depend on the older children: it is close to independent.")
  (step "So 3 girls before does not make a boy \"due\".")
  (answer "No: that is the gambler's fallacy. The chance is about the same as for any baby."))
```

---

## Practice

```check
(choice
  (ask "Ben has lost 5 games of a fair dice game in a row. He says: \"I'm due a win.\" What is the best reply?")
  (right "\"The dice don't remember: your chance next game is the same as ever.\"")
  (wrong "\"Yes, after 5 losses a win is more likely.\""
    "That is the gambler's fallacy. If the game is fair and each roll independent, past losses change nothing.")
  (wrong "\"No, after 5 losses you are more likely to lose again.\""
    "That is the same mistake the other way round. The dice do not keep a streak going either.")
  (hint "Are the games independent?"))
```

---

```check
(fraction
  (ask "A fair 6-sided die has not shown a 6 in 10 rolls. What is the probability of a 6 on the next roll?")
  (answer 1 6) (equivalent)
  (wrong-if (1 2) "A 6 is not \"due\". The die is fair, so a 6 is 1 of 6 equally likely outcomes, as always.")
  (hint "The die is fair and has no memory."))
```

So: for independent events like fair coins and dice, a run of one
result does not make the other more likely.

# Lecture

## Four heads

You toss a fair coin. Heads. Again: heads. Again: heads. And again:
heads. Four in a row.

Now you toss it once more. Does tails feel more likely? For most
people, it does. Surely the coin owes us a tails by now.

It does not. The chance of heads is still one in two, exactly as it
was on the first toss. This lesson is about why.

```figure
(still (text 160 40 "a fair coin" 'centre 'small))
(for-range 0 4
  (lambda (i)
    (ring (+ 60 (* 50 i)) 100 18 'ink 1.5)
    (text (+ 60 (* 50 i)) 105 "H" 'centre 'body 'bold)))
(if (>= (said) 1)
  (begin
    (ring 160 160 18 'ink 1.5)
    (text 160 165 "?" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 212 "heads: still 1 in 2" 'centre 'body 'bold))
```

---

## No memory

Two events are independent when one happening does not change the
probability of the other.

Tosses of a fair coin are independent. The coin is a disc of metal. It
does not know what it did before, and it has nothing inside that could
keep count.

So each toss starts fresh. Heads has a one in two chance, every time,
whatever came before.

```figure
(still (text 160 40 "independent" 'centre 'body 'bold))
(ring 160 110 34 'ink 2)
(text 160 116 "coin" 'centre 'small)
(if (>= (said) 1) (text 160 172 "no memory, no counter" 'centre 'small))
(if (>= (said) 2) (text 160 205 "each toss: 1 in 2" 'centre 'body 'bold))
```

---

## "Due"

The gambler's fallacy is believing that after a run of one result, the
other result is "due": that chance will even things out soon.

"Red has come up six times on this roulette wheel. Black must be
next!"

On a fair wheel, each spin is independent. Black is no more likely
after six reds than at any other time. The wheel does not know it has
been showing red.

```figure
(still (text 160 40 "6 reds in a row" 'centre 'small))
(for-range 0 6
  (lambda (i)
    (circle (+ 60 (* 40 i)) 80 14 'bad)))
(if (>= (said) 1) (text 160 140 "\"black must be next!\"" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 190 "the wheel does not know" 'centre 'small))
```

---

## The other way round

There is a mirror image of this mistake. After five losses, Ben might
think: "I'm on a losing streak. I'll lose again."

That is the same error, turned around. A fair die does not keep a
streak going any more than it breaks one.

If the game is fair and each roll is independent, five losses change
nothing. Ben's chance next game is the same as ever: not better, and
not worse.

```figure
(still (text 160 40 "5 losses" 'centre 'small))
(for-range 0 5
  (lambda (i) (frame (+ 70 (* 38 i)) 60 26 26 'ink 1.5)))
(if (>= (said) 1)
  (begin
    (text 90 140 "due a win?" 'centre 'small)
    (text 230 140 "on a streak?" 'centre 'small)))
(if (>= (said) 2) (text 160 196 "neither: the same as ever" 'centre 'body 'bold))
```

---

## But it evens out?

You may have heard that chance evens out in the long run. That is
true, but not in the way the fallacy thinks.

Say a coin starts with six heads in a row. Then the next hundred
tosses come up fifty heads and fifty tails, as fair as can be.

Now you have 56 heads out of 106 tosses: about 53 percent. After a
thousand more fair tosses, it is 506 out of 1,006: about 50.3 percent.

The run was never made up for. It was simply drowned out by many more
tosses.

```figure
(graph 50 40 240 120 0 1106 40 100)
(graph-axes 500 20 "tosses" "% heads")
(line (gx 0) (gy 50) (gx 1106) (gy 50) 'grey 1)
(if (>= (said) 1) (plot-point 6 100 'warm))
(if (>= (said) 1) (text 70 56 "6 heads: 100%" 'small))
(if (>= (said) 2)
  (begin
    (plot-point 106 52.8 'ink)
    (text 82 126 "53%" 'small 'bold)
    (plot-point 1006 50.3 'ink)
    (text 290 126 "50.3%" 'right 'small 'bold)))
(if (>= (said) 3) (text 160 214 "drowned out, not made up" 'centre 'small 'bold))
```

---

## When the past does matter

Not every event is independent. Sometimes the past really does change
the next result.

Take cards from a pack of 52 and do not put them back. At the start, 4
cards are aces: a chance of one in 13.

Now say the first three cards you draw are all aces. Only one ace is
left among the 49 cards still in the pack. The next card is an ace
with a chance of just one in 49.

The pack changed. A coin never does.

```figure
(still (text 160 40 "a pack, no putting back" 'centre 'small))
(define k (if (>= (said) 2) 3 0))
(for-range 0 4
  (lambda (i)
    (if (< i k)
      (frame (+ 70 (* 46 i)) 70 34 48 'grey 1)
      (begin (rect (+ 70 (* 46 i)) 70 34 48 'paper) (frame (+ 70 (* 46 i)) 70 34 48 'ink 1.5)
             (text (+ 87 (* 46 i)) 100 "A" 'centre 'body 'bold)))))
(if (>= (said) 1) (text 160 150 "4 aces in 52: 1 in 13" 'centre 'small))
(if (>= (said) 2) (text 160 176 "1 ace in 49: 1 in 49" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 210 "the pack changed" 'centre 'body 'bold))
```

---

## One example, slowly

Let's take one slowly. A family has three children, all girls. Ari
says the next baby is very likely to be a boy.

First, ask: does one birth change the next? Whether a baby is a boy or
a girl does not depend on the older children. It is close to
independent.

So three girls before do not make a boy "due".

Ari has fallen for the gambler's fallacy. The chance of a boy is about
the same as for any baby.

```figure
(still (text 160 40 "three girls, then?" 'centre 'small))
(for-range 0 3
  (lambda (i)
    (circle (+ 70 (* 50 i)) 90 10 'grey)
    (rect (+ 60 (* 50 i)) 102 20 28 'grey)))
(if (>= (said) 1) (text 160 160 "close to independent" 'centre 'small))
(if (>= (said) 2) (text 160 186 "a boy is not \"due\"" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 210 "the gambler's fallacy" 'centre 'body 'bold))
```

---

## Why we fall for it

Psychologists Amos Tversky and Daniel Kahneman showed that we expect
even short runs of chance to look balanced.

But short runs are often lopsided. Nothing needs fixing.

```figure
(still
  (text 160 50 "we expect short runs" 'centre 'small)
  (text 160 72 "to look balanced" 'centre 'small)
  (text 160 120 "H T H T H T" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 160 "H H H H T H" 'centre 'body 'bold)
    (text 160 190 "chance: often lopsided" 'centre 'small)))
```

```sources
(source "Tversky and Kahneman, Judgment under Uncertainty, Science (1974)")
(source "Kahneman, Thinking, Fast and Slow (2011)")
```

---

## In short

For independent events, like fair coins and dice, a run of one result
does not make the other more likely. Nor does it make the same result
more likely.

The coin has no memory. Chance evens out only by being drowned out,
never by catching up.

When the past does change things, as with cards not put back, you can
see what changed.

Next, you will practise telling the two kinds apart.

```figure
(still (ring 160 80 30 'ink 2))
(text 160 86 "no memory" 'centre 'small)
(if (>= (said) 1) (text 160 146 "drowned out, not caught up" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 186 "cards: the pack changes" 'centre 'small))
```
