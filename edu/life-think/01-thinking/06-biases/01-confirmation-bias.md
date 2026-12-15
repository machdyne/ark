# Confirmation bias

```lesson
(objective "Notice confirmation bias, and test an idea by looking for what would show it wrong.")
(minutes 20)
(keywords "cognitive bias" "confirmation bias")
```

You can catch yourself looking only for what agrees with you.

A **cognitive bias** is a pattern of thinking that pulls everyone's
judgment the same way, often without our noticing. It is not a lack of
intelligence: clever people have the same biases. This unit covers 4.

**Confirmation bias** is the habit of looking for, noticing and
remembering what fits what we already believe, and passing over what
does not.

```sources
(source "Kahneman, D. (2011), Thinking, Fast and Slow")
```

```check
(choice
  (ask "Kit thinks her new running shoes make her faster. She remembers her fast runs in them and forgets the slow ones. What is this?")
  (right "Confirmation bias")
  (wrong "Post hoc"
    "Post hoc is concluding that A caused B because B came after A. Here the problem is which runs Kit notices and remembers.")
  (wrong "Good evidence that the shoes work"
    "Counting only the fast runs is not evidence. She would need to compare all her runs, with and without the shoes.")
  (hint "Which runs does she pay attention to?"))
```

---

## The 2-4-6 game

In a famous experiment by the psychologist Peter Wason, people were
told that 2, 4, 6 fits a secret rule. They could test other sets of 3
numbers and were told if each fitted.

Many people guessed a rule like "even numbers going up by 2" and
tested only sets that fitted it, such as 8, 10, 12. Every test fitted,
so they felt sure. But the rule was
just "any 3 numbers in increasing order". Their tests could only agree
with their guess, never show it wrong.

```sources
(source "Wason, P. C. (1960), \"On the failure to eliminate hypotheses in a conceptual task\", Quarterly Journal of Experimental Psychology 12")
```

```check
(choice
  (ask "You guess the rule is \"even numbers going up by 2\". Which test would tell you the most?")
  (right "1, 2, 3: if it fits, your guess is wrong")
  (wrong "10, 12, 14"
    "This fits your guess, so a yes tells you nothing new. A test that could show you wrong teaches more.")
  (wrong "100, 102, 104"
    "Bigger numbers, same pattern: it can only agree with your guess.")
  (hint "Try a set your rule says should NOT fit."))
```

---

## The habit: try to prove yourself wrong

Against confirmation bias, ask: "What would I expect to see if I were
wrong?" Then look for it. Look up the best case for the other view.
Count the misses as well as the hits.

```check
(choice
  (ask "Ash believes a made-up cafe always gets his order wrong. What is the best way to check?")
  (right "Write down every order for a month, right and wrong, and count")
  (wrong "Think back to the times it went wrong"
    "Memory picks out the times that fit the belief. Counting every order includes the ones that went right.")
  (wrong "Ask friends who also dislike the cafe"
    "They may share the same bias. A full count is a fairer test.")
  (hint "Count the hits and the misses."))
```

---

## Worked example

```example
(example
  (problem "Bo thinks his team always loses when he watches. How can he test it fairly?")
  (step "List every game this season: watched or not, won or lost.")
  (step "Compare the share of losses in watched games with unwatched ones.")
  (answer "If the shares are about the same, his watching makes no difference."))
```

---

## Practice

```check
(choice
  (ask "Which question best fights confirmation bias?")
  (right "\"What would change my mind?\"")
  (wrong "\"What else supports my view?\""
    "Looking for more support is exactly what confirmation bias does. Ask what would count against you.")
  (wrong "\"Who agrees with me?\""
    "Agreement feels good but can come from shared bias. Seek out the best case against your view.")
  (hint "Which question looks for the other side?"))
```

---

```check
(choice
  (ask "Which is a cognitive bias?")
  (right "Remembering the times you were right and forgetting the times you were wrong")
  (wrong "Not knowing the capital of a country"
    "That is a gap in knowledge, not a pattern that pulls judgment one way.")
  (wrong "Making an adding mistake when tired"
    "A slip from tiredness is not a steady pattern of judgment that everyone shares.")
  (hint "A bias is a pattern that pulls judgment one way."))
```

So: we all notice what agrees with us; ask what would show you wrong,
and look for it.

# Lecture

## Kit's lucky shoes

Kit has new running shoes, and she is sure they make her faster. She
can tell you about three great runs in them.

What she cannot tell you about are her slow runs in them. She had some.
She just did not notice them much, and now she has forgotten them.

Kit is not lying, and she is not foolish. She is doing what everyone
does. This lesson is about that habit, and how to get round it.

```figure
(still (text 160 30 "Kit's runs in the new shoes" 'centre 'small 'bold))
(for-range 0 7
  (lambda (i)
    (if (or (= i 1) (= i 3) (= i 5))
      (rect (+ 46 (* 34 i)) 60 26 26 'ink)
      (if (= (said) 0)
        (frame (+ 46 (* 34 i)) 60 26 26 'ink 1)
        (frame (+ 46 (* 34 i)) 60 26 26 'grey 1)))))
(text 160 120 "fast runs: she remembers" 'centre 'small)
(if (>= (said) 1) (text 160 145 "slow runs: forgotten" 'centre 'small))
(if (>= (said) 2) (text 160 195 "everyone does this" 'centre 'small 'bold))
```

---

## A bias, not a fault

A cognitive bias is a pattern of thinking that pulls everyone's
judgment the same way, often without our noticing.

It is not a lack of intelligence. Clever people have the same biases.
Being clever does not switch them off.

A bias is also different from a plain mistake. Forgetting a capital
city is a gap in knowledge. A bias is a steady lean, in one direction,
that we all share.

```figure
(still
  (line 60 130 260 110 'ink 1.5)
  (poly '(160 120 150 140 170 140) 'ink))
(if (>= (said) 0) (text 160 40 "a steady lean, one way" 'centre 'small 'bold))
(if (>= (said) 1) (text 160 75 "clever people too" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 60 180 "a gap: one-off" 'small)
    (text 60 200 "a bias: always the same way" 'small)))
```

---

## Confirmation bias

Confirmation bias is the habit of looking for, noticing and remembering
what fits what we already believe, and passing over what does not.

It works at every step. We look where we expect to be proved right. We
notice what agrees. And afterwards, we remember the hits better than
the misses.

The result feels like evidence. It is not. It is a collection with half
the cases left out.

```figure
(still (th-node 160 40 160 "what I believe"))
(if (>= (said) 1)
  (begin
    (text 60 100 "look" 'centre 'small 'bold)
    (text 160 100 "notice" 'centre 'small 'bold)
    (text 260 100 "remember" 'centre 'small 'bold)
    (arrow 84 96 130 96 'ink 1)
    (arrow 190 96 226 96 'ink 1)
    (text 160 130 "the hits, not the misses" 'centre 'small)))
(if (>= (said) 2) (text 160 190 "half the cases left out" 'centre 'small 'bold))
```

---

## The two, four, six game

The psychologist Peter Wason tested this with a simple game, in a study
published in 1960.

People were told that the numbers two, four, six fit a secret rule.
They could try other sets of three numbers, and were told whether each
set fitted.

Many guessed a rule like "even numbers going up by two". Then they
tried sets such as eight, ten, twelve. Yes, it fits. Twenty, twenty-two,
twenty-four. Yes, it fits.

Every test said yes, so they felt sure.

```figure
(still (text 160 40 "2, 4, 6" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 70 "fits a secret rule" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 105 "guess: even, up by 2" 'centre 'small)
    (text 90 140 "8, 10, 12" 'centre 'small)
    (text 230 140 "yes" 'centre 'small 'bold)
    (text 90 165 "20, 22, 24" 'centre 'small)
    (text 230 165 "yes" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 205 "so they felt sure" 'centre 'small))
```

---

## Tests that could not fail

The rule was simpler: any three numbers in increasing order.

The guess was wrong, but every test agreed with it anyway. That is
because each test was chosen to fit the guess. Tests like that can
never show you are wrong.

The useful test is one your guess says should not fit. Try one, two,
three. Your rule says no. If the answer comes back yes, your rule is
wrong, and you have learned something.

```figure
(still (text 160 36 "the rule: going up" 'centre 'small 'bold))
(text 90 80 "8, 10, 12" 'centre 'small)
(text 230 80 "yes" 'centre 'small)
(if (>= (said) 1) (text 160 115 "chosen to fit: cannot fail" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 90 160 "1, 2, 3" 'centre 'small 'bold)
    (text 230 160 "yes!" 'centre 'small 'bold)
    (text 160 195 "the guess was wrong" 'centre 'small)))
```

---

## Try to prove yourself wrong

That gives the habit. When you believe something, ask: "What would I
expect to see if I were wrong?" Then go and look for it.

Look up the best case for the other view, made by someone who holds
it, not a weak version.

And count the misses as well as the hits. A belief that survives a
fair count is worth much more than one that was never tested.

```figure
(still (text 160 50 "What would I see" 'centre 'body 'bold))
(still (text 160 72 "if I were wrong?" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 130 "the best case against" 'centre 'small))
(if (>= (said) 2) (text 160 170 "count misses and hits" 'centre 'small 'bold))
```

---

## Bo's team, slowly

Bo thinks his team always loses when he watches. How could he test it
fairly?

First, list every game this season, not just the ones he remembers.
For each game, write down two things: did he watch, and did they win?

Say, with made-up numbers, he watched six games and they lost three.
He missed fourteen games and they lost seven.

That is half lost when he watched, and half lost when he did not. The
shares are the same, so his watching made no difference.

```figure
(still
  (text 130 50 "watched" 'centre 'small 'bold)
  (text 240 50 "not" 'centre 'small 'bold)
  (text 30 90 "lost" 'small)
  (text 30 130 "won" 'small)
  (frame 80 64 210 84 'ink 1)
  (line 185 64 185 148 'ink 1)
  (line 80 106 290 106 'ink 1))
(if (>= (said) 2)
  (begin
    (text 130 90 "3" 'centre 'body)
    (text 130 132 "3" 'centre 'body)
    (text 240 90 "7" 'centre 'body)
    (text 240 132 "7" 'centre 'body)))
(if (>= (said) 3)
  (begin
    (text 130 180 "3 of 6: half" 'centre 'small)
    (text 240 180 "7 of 14: half" 'centre 'small)
    (text 160 210 "no difference" 'centre 'small 'bold)))
```

---

## Counting, not remembering

Here is one more. Ash believes a cafe always gets his order wrong.

He could think back to the times it went wrong. But memory picks out
the cases that fit the belief.

He could ask friends who also dislike the cafe. They may share the
same lean.

Or he could write down every order for a month, right and wrong, and
count. Only the count includes the orders that went fine.

```figure
(still (text 160 36 "\"always wrong\"" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 40 80 "remember" 'small)
    (text 280 80 "picks hits" 'right 'small)))
(if (>= (said) 2)
  (begin
    (text 40 115 "ask friends" 'small)
    (text 280 115 "same lean" 'right 'small)))
(if (>= (said) 3)
  (begin
    (text 40 150 "count a month" 'small 'bold)
    (text 280 150 "fair" 'right 'small 'bold)
    (text 160 195 "right: __   wrong: __" 'centre 'small)))
```

---

## What would change my mind?

So the best question against confirmation bias is not "What else
supports my view?" That is the bias at work.

It is not "Who agrees with me?" either. Agreement feels good, but it
can come from a shared lean.

The best question is: "What would change my mind?" If you cannot
answer it, you are not testing your belief, only defending it.

Next, you will practise spotting the bias and choosing fair tests.

```figure
(still (text 160 50 "\"What else supports me?\"" 'centre 'small))
(if (>= (said) 1) (text 160 90 "\"Who agrees with me?\"" 'centre 'small))
(if (>= (said) 2) (text 160 150 "What would change my mind?" 'centre 'body 'bold))
```

```sources
(source "Wason, P. C. (1960), \"On the failure to eliminate hypotheses in a conceptual task\", Quarterly Journal of Experimental Psychology 12")
```
