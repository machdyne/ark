# Anchoring

```lesson
(objective "Notice how a first number pulls later guesses toward it.")
(minutes 15)
(keywords "anchoring")
```

You can notice when a number you just saw is steering your judgment.

**Anchoring** is the pull of a first number on an estimate or a
decision that follows it. Even when the first number has nothing to do
with the question, people's guesses end up closer to it.

In a well-known experiment by Tversky and Kahneman, people first saw a
number from a spinning wheel, then estimated an unrelated quantity.
Those who saw a higher number typically gave higher estimates.

```sources
(source "Tversky, A. and Kahneman, D. (1974), \"Judgment under Uncertainty: Heuristics and Biases\", Science 185, section on anchoring")
(source "Kahneman, D. (2011), Thinking, Fast and Slow")
```

```check
(choice
  (ask "Why is the spinning wheel part so striking?")
  (right "The wheel's number had nothing to do with the question, yet it still pulled the guesses")
  (wrong "The wheel gave people a useful hint"
    "The wheel's number told people nothing about the question. That it moved estimates at all shows how strong anchoring is.")
  (wrong "People who saw high numbers were better at guessing"
    "The high-number group gave higher estimates, not better ones. Their guesses were pulled, not improved.")
  (hint "Was the wheel's number related to the question?"))
```

---

## Anchors in daily life

- A made-up jacket is marked "was \$200, now \$90". The \$200 makes
  \$90 feel cheap, whatever the jacket is worth.
- In a negotiation, the first price named often shapes the deal.
- A question like "Is it more or less than 1000?" pulls your answer
  toward 1000.

```check
(choice
  (ask "A made-up shop shows a phone case \"was 40 dollars, now 15\". What should you ask?")
  (right "\"Is 15 dollars a good price for this case compared with others?\"")
  (wrong "\"How much did I save?\""
    "The \"was\" price is the anchor. The saving only feels real because of it. Compare with other shops instead.")
  (wrong "\"Will the price go back up?\""
    "That question still starts from the anchor. Judge the case by what similar cases cost.")
  (hint "Ignore the \"was\" price."))
```

---

## The habit: make your own estimate first

Against anchoring: before you see someone else's number, think of your
own. Then compare with other sources, not with the first number you
were shown.

---

## Worked example

```example
(example
  (problem "A made-up seller asks 500 dollars for a used bike. Similar bikes sell for about 250. How does anchoring work here, and what can you do?")
  (step "The 500 is the anchor: an offer of 400 might feel like a bargain.")
  (step "Look at what similar bikes sell for: about 250.")
  (answer "Start from the 250, not from the 500."))
```

---

## Practice

```check
(choice
  (ask "Before guessing the number of sweets in a jar, a friend says \"I bet it's over 900.\" What is the risk?")
  (right "Your guess may be pulled toward 900")
  (wrong "None: you can just ignore it"
    "The spinning wheel showed that even a plainly random number pulls guesses. It helps to guess before you hear any number.")
  (wrong "Your guess will be more accurate"
    "The friend's number is a guess too. It moves your estimate, but not toward the truth.")
  (hint "What does a first number do to the next guess?"))
```

---

```check
(choice
  (ask "Which is the best defense against anchoring?")
  (right "Make your own estimate before you see anyone else's number")
  (wrong "Always pick a number far from the anchor"
    "That is still steered by the anchor, just the other way. Start from your own reasoning.")
  (wrong "Take the average of the anchor and your guess"
    "That builds the anchor right into your answer.")
  (hint "When should you think of your own number?"))
```

So: a first number pulls the next; make your own estimate before you
hear one.

# Lecture

## The sweet jar

At a school fair, there is a jar of sweets. Guess how many, and win
the jar.

Just before Ava guesses, a friend says: "I bet it's over 900."

Ava knows her friend is only guessing too. Still, her own guess comes
out higher than it would have. The friend's number has pulled it.

```figure
(define (jx v) (+ 40 (* 0.24 v)))
(still
  (frame 130 40 60 70 'ink 1.5)
  (rect 136 30 48 10 'grey)
  (line 40 170 280 170 'ink 1.5)
  (text (jx 0) 190 "0" 'centre 'small)
  (text (jx 1000) 190 "1,000" 'centre 'small))
(define g (+ 400 (* 250 (if (> (seconds) 3) 1 (/ (seconds) 3)))))
(for-range 0 20
  (lambda (i) (circle (+ 142 (* 12 (modulo i 4))) (+ 54 (* 11 (quotient i 4))) 4 'grey)))
(if (>= (said) 1)
  (begin
    (line (jx 900) 160 (jx 900) 180 'ink 2)
    (text (jx 900) 150 "900" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (circle (jx 400) 170 4 'grey)
    (circle (jx g) 170 5 'warm)
    (text 120 215 "pulled toward 900" 'centre 'small 'bold)))
```

---

## Anchoring

This is anchoring: the pull of a first number on an estimate or a
decision that follows it.

The first number is the anchor. Like a ship's anchor on a rope, it
does not stop your guess moving, but it keeps it from moving far.

And the strange part: it works even when the first number has nothing
to do with the question.

```figure
(define a (* 20 (sin (* 1.5 (seconds)))))
(still
  (text 160 40 "anchoring" 'centre 'big 'bold)
  (line 40 190 280 190 'earth 2))
(define sx (+ 200 a))
(path (list 100 180 (- sx 30) 120 sx 100) 'ink 1)
(poly (list 92 180 108 180 100 170) 'ink)
(rect (- sx 20) 90 40 12 'grey)
(if (>= (said) 1) (text 100 205 "the anchor" 'centre 'small))
(if (>= (said) 2) (text 230 75 "even if unrelated" 'centre 'small 'bold))
```

---

## The spinning wheel

Amos Tversky and Daniel Kahneman showed how strong this is. People
watched a wheel of fortune spin and stop, at 10 or at 65.

Then they were asked: what percentage of African countries are in the
United Nations?

The group who saw 10 gave a middle guess of 25 percent. The group who
saw 65 gave a middle guess of 45.

```figure
(define a (* 200 (seconds)))
(define st (if (>= (said) 1) #t #f))
(still (ring 80 100 40 'ink 1.5))
(define ang (deg->rad (if st 30 a)))
(line 80 100 (+ 80 (* 36 (cos ang))) (- 100 (* 36 (sin ang))) 'ink 2)
(text 80 166 "10 or 65" 'centre 'small 'bold)
(if (>= (said) 1) (text 220 70 "African countries" 'centre 'small))
(if (>= (said) 1) (text 220 88 "in the UN: what %?" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 220 130 "saw 10: guessed 25%" 'centre 'small 'bold)
    (text 220 155 "saw 65: guessed 45%" 'centre 'small 'bold)))
```

```sources
(source "Tversky and Kahneman (1974), Judgment under Uncertainty, Science 185")
```

---

## Why it is so striking

The wheel's number told people nothing about Africa or the United
Nations. Everyone could see it came from a wheel.

Yet it still moved their answers by twenty points.

The high group's guesses were not better. They were just pulled. If a
plainly random number can do that, a number someone chose to show you
can do even more.

```figure
(define (vx v) (+ 40 (* 2.4 v)))
(still
  (line 40 150 280 150 'ink 1.5)
  (text (vx 0) 170 "0%" 'centre 'small)
  (text (vx 100) 170 "100%" 'centre 'small))
(circle (vx 25) 150 5 'grey)
(circle (vx 45) 150 5 'warm)
(text (vx 25) 130 "25" 'centre 'small)
(text (vx 45) 130 "45" 'centre 'small)
(if (>= (said) 1) (text 160 60 "20 points, from a wheel" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 205 "pulled, not improved" 'centre 'small 'bold))
```

---

## Start and adjust

Tversky and Kahneman's explanation was this. People start from the
number they were given, and adjust away from it.

But they tend to stop adjusting too soon. So the answer ends up
closer to the start than it should be.

That is why a high anchor gives high answers, and a low anchor gives
low ones.

```figure
(define t (if (> (seconds) 3) 3 (seconds)))
(define (vx v) (+ 40 (* 2.4 v)))
(still
  (line 40 150 280 150 'ink 1.5)
  (line (vx 60) 80 (vx 60) 160 'grey 1)
  (text (vx 60) 72 "with no anchor" 'centre 'small))
(text (vx 10) 120 "start" 'centre 'small)
(if (>= (said) 1)
  (begin
    (arrow (vx 10) 150 (vx (+ 16 (* 8 t))) 150 'warm 2)
    (text 160 205 "stops too soon" 'centre 'small 'bold)))
```

---

## Anchors in shops

Anchors are everywhere money is. A made-up jacket is marked: "was 200
dollars, now 90".

The 200 makes 90 feel cheap. But is 90 a good price for this jacket?
The label does not say.

In a negotiation, the first price named often shapes the whole deal.
And a question like "Is it more or less than a thousand?" pulls your
answer toward a thousand.

```figure
(still
  (frame 90 50 140 90 'ink 1.5)
  (text 160 80 "was 200" 'centre 'body)
  (line 120 76 200 76 'ink 1.5)
  (text 160 115 "now 90" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 170 "feels cheap. Is it?" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 205 "first price, more or less than..." 'centre 'small))
```

---

## The bike, slowly

A made-up seller asks 500 dollars for a used bike. Similar bikes sell
for about 250.

The 500 is the anchor. Next to it, an offer of 400 might feel like a
bargain.

So leave the 500 aside. Look at what similar bikes sell for, about
250 dollars, and start from there.

```figure
(define (vx v) (+ 40 (* 0.4 v)))
(still
  (line 40 150 280 150 'ink 1.5)
  (text (vx 0) 170 "0" 'centre 'small)
  (text (vx 600) 170 "600" 'centre 'small))
(line (vx 500) 140 (vx 500) 160 'ink 2)
(text (vx 500) 130 "asks 500" 'centre 'small)
(if (>= (said) 1)
  (begin
    (circle (vx 400) 150 5 'grey)
    (text (vx 400) 100 "400: bargain?" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (circle (vx 250) 150 6 'warm)
    (text (vx 250) 200 "others: about 250" 'centre 'small 'bold)))
```

---

## Your own number first

The best defense is to make your own estimate before you see anyone
else's number. Then compare it with other sources, not with the first
number you were shown.

Two fixes do not work. Picking a number far from the anchor is still
being steered by it, just the other way. And averaging your guess with
the anchor builds the anchor into your answer.

```figure
(still (text 160 50 "your own estimate first" 'centre 'body 'bold))
(if (>= (said) 0) (text 160 85 "then compare with others" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 140 "not: far from the anchor" 'centre 'small)
    (text 160 165 "not: average with it" 'centre 'small)))
```

---

## In short

A first number pulls the estimate that follows it, even when it is
random.

So when a number is in the air, a price, a guess, a "was", notice it.
Make your own estimate before you hear one, and check against other
sources.

```figure
(still (text 160 60 "a first number pulls" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 120 "notice it" 'centre 'small)
    (text 160 145 "guess first" 'centre 'small)
    (text 160 170 "check other sources" 'centre 'small)))
```

```sources
(source "Kahneman, D. (2011), Thinking, Fast and Slow")
```
