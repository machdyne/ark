# Circular reasoning and red herring

```lesson
(objective "Spot circular reasoning and a red herring.")
(minutes 20)
(keywords "circular reasoning" "red herring")
```

You can spot an argument that goes in a circle, and one that changes
the subject.

**Circular reasoning** uses the conclusion as one of its own premises.
It goes round and round without adding any support.

> "This website is trustworthy because it says it tells the truth."

The only reason to trust the website is the website itself. If you
doubt it, the argument gives you nothing new.

```sources
(source "Internet Encyclopedia of Philosophy, \"Fallacies\"")
```

```check
(choice
  (ask "\"Max is the best player because nobody plays better than Max.\" What is wrong?")
  (right "The reason just says the conclusion again in other words")
  (wrong "Max might not be the best player"
    "Maybe he is. The flaw is that the reason repeats the conclusion instead of supporting it.")
  (wrong "It has no reason at all"
    "There is a reason, but it is the conclusion in other words. That is why it is circular.")
  (hint "Do the reason and the conclusion say the same thing?"))
```

---

## Red herring

A **red herring** brings in a different topic to pull attention away
from the question.

> Nia: Did you finish the dishes?

> Ola: Do you know how hard I worked at school today?

Ola's day may have been hard, but the question was about the dishes.
The name comes from an old story of a strong-smelling fish dragged
across a trail to throw dogs off the scent.

```check
(choice
  (ask "Why is Ola's reply a red herring?")
  (right "It changes the subject instead of answering about the dishes")
  (wrong "Ola is lying about school"
    "Ola may be telling the truth. The flaw is that school is not the question.")
  (wrong "Ola attacks Nia as a person"
    "Ola does not attack Nia. Ola talks about something else.")
  (hint "What was the question?"))
```

---

## Worked example

```example
(example
  (problem "Reporter: \"Will the town pool open this summer?\" Mayor: \"Our town has the best parks in the region.\" Name the fallacy.")
  (step "The question is about the pool.")
  (step "The answer is about parks: a different topic.")
  (answer "A red herring. (The town and its mayor are made up.)"))
```

```example
(example
  (problem "\"You can trust my advice, because I'm someone whose advice can be trusted.\" Name the fallacy.")
  (step "Conclusion: you can trust my advice.")
  (step (choice (ask "What is the reason?")
    (right "The same claim in other words")
    (wrong "A new fact about the speaker" "\"Someone whose advice can be trusted\" adds nothing new: it restates the conclusion.")))
  (answer "Circular reasoning."))
```

---

## Practice

```check
(choice
  (ask "Pat: \"Your dog keeps barking at night.\" Quinn: \"Well, your car is really loud in the morning!\" Name the fallacy.")
  (right "Red herring")
  (wrong "Circular reasoning"
    "Quinn does not repeat a conclusion as a reason. Quinn changes the subject from the dog to the car.")
  (wrong "Straw man"
    "Quinn does not twist Pat's complaint. Quinn steers away from it to a different topic.")
  (hint "Is Quinn answering about the dog?"))
```

---

```check
(choice
  (ask "\"This brand is the most popular because more people choose it than any other.\" Name the fallacy.")
  (right "Circular reasoning")
  (wrong "Appeal to popularity"
    "An appeal to popularity says something is good or true because it is popular. This only says it is popular because it is popular: a circle.")
  (wrong "Red herring"
    "The subject does not change. The reason restates the claim.")
  (hint "Is \"most popular\" the same as \"more people choose it\"?"))
```

So: a circle restates its own conclusion, and a red herring changes the
subject; ask for real support on the real question.

# Lecture

## Going nowhere

Some arguments look busy but go nowhere.

One kind runs in a circle. It ends up exactly where it started, and
you have learned nothing on the way.

The other kind takes a side road. It leads you off to a different
topic, and the question you asked is left behind.

This lesson is about both: circular reasoning, and the red herring.

```figure
(still (text 160 40 "Going nowhere" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (ring 90 120 40 'ink 1.5)
    (arrow 128 112 130 122 'ink 1.5)
    (text 90 196 "a circle" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (line 200 180 200 100 'ink 1.5)
    (arrow 200 130 270 90 'ink 1.5)
    (text 230 196 "a side road" 'centre 'small)))
```

---

## A circle

Circular reasoning uses the conclusion as one of its own premises.

"This website is trustworthy, because it says it tells the truth."

Why trust the website? Because of what the website says. But that is
only worth something if you already trust the website.

So the only support is the conclusion itself. If you doubt the
website, the argument gives you nothing new.

```figure
(still
  (th-node 160 60 180 "trust the website")
  (th-node 160 170 180 "it says it is true"))
(if (>= (said) 1) (arrow 160 157 160 73 'ink 1.5))
(if (>= (said) 2)
  (begin
    (path '(250 60 280 60 280 170 250 170) 'ink 1.5)
    (arrow 280 170 252 170 'ink 1.5)
    (text 218 118 "only if you" 'centre 'small)
    (text 218 132 "trust it" 'centre 'small)))
(if (>= (said) 3) (text 160 212 "nothing new" 'centre 'small 'bold))
```

---

## Other words, same claim

Often the circle hides behind new words.

"Max is the best player, because nobody plays better than Max." Being
the best player and nobody playing better are the same claim, said two
ways.

"This brand is the most popular, because more people choose it than
any other." Again, most popular just means more people choose it.

Different words can sound like a new reason. Check whether they say
anything new.

```figure
(still (text 160 40 "the same claim, two ways" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 90 80 "the best player" 'centre 'small)
    (text 230 80 "none plays better" 'centre 'small)
    (text 160 100 "=" 'centre 'big)))
(if (>= (said) 2)
  (begin
    (text 90 140 "most popular" 'centre 'small)
    (text 230 140 "more choose it" 'centre 'small)
    (text 160 160 "=" 'centre 'big)))
(if (>= (said) 3) (text 160 205 "anything new?" 'centre 'body 'bold))
```

---

## A test for circles

Here is a test. Imagine someone who doubts the conclusion. Would the
reason give them anything new to go on?

Take "you can trust my advice, because I'm someone whose advice can be
trusted". If you doubted the advice, you would doubt that just as
much.

Compare: "You can trust my advice on bikes, because I have fixed bikes
for ten years." Someone who doubts the advice can check the ten years.
That reason adds something.

```figure
(still (text 160 40 "If I doubt it, does the reason help?" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 160 86 "trust me: I can be trusted" 'centre 'small)
    (text 160 106 "no help" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 150 "trust me: I fixed bikes 10 years" 'centre 'small)
    (text 160 170 "something to check" 'centre 'small 'bold)))
```

---

## Red herring

The second way to go nowhere is the red herring. It brings in a
different topic to pull attention away from the question.

Nia asks: "Did you finish the dishes?" Ola answers: "Do you know how
hard I worked at school today?"

Ola's day may really have been hard. But the question was about the
dishes, and it has not been answered.

```figure
(still (text 30 60 "Nia: Did you finish the dishes?" 'small))
(if (>= (said) 1)
  (begin
    (text 30 100 "Ola: Do you know how hard I" 'small)
    (text 30 118 "worked at school today?" 'small)))
(if (>= (said) 2)
  (begin
    (text 160 170 "the dishes?" 'centre 'body 'bold)
    (text 160 192 "still not answered" 'centre 'small)))
```

---

## The name

The name comes from an old story. A strong-smelling fish was dragged
across a trail to throw dogs off the scent.

The dogs follow the new smell and forget the old one. A red herring in
an argument works the same way.

You follow the new topic, because it is interesting, or because it
seems unfair to ignore. And the first question quietly slips away.

```figure
(still (path '(30 160 120 140 210 120 290 100) 'grey 2))
(if (>= (said) 0) (text 60 186 "the trail" 'centre 'small))
(if (>= (said) 1)
  (begin
    (path '(160 60 170 100 180 130 190 200) 'warm 2)
    (text 230 60 "a new smell" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 214 "the first question slips away" 'centre 'small))
```

---

## Both may be fair

A red herring can be true. That is what makes it work.

Pat says: "Your dog keeps barking at night." Quinn says: "Well, your
car is really loud in the morning!"

Maybe both complaints are fair. But they are two separate questions.
Quinn's answer does not show the dog is quiet. It only steers away
from it.

Each question deserves its own answer.

```figure
(still
  (th-node 90 80 120 "the dog barks")
  (th-node 230 80 120 "the car is loud"))
(if (>= (said) 2)
  (begin
    (text 90 120 "question 1" 'centre 'small)
    (text 230 120 "question 2" 'centre 'small)
    (line 160 60 160 140 'ink 1)))
(if (>= (said) 3) (text 160 190 "one answer each" 'centre 'body 'bold))
```

---

## One example, slowly

Let's take one slowly. A reporter asks: "Will the town pool open this
summer?" The mayor says: "Our town has the best parks in the region."
The town and its mayor are made up.

First, what was the question? It was about the pool.

Then, what was the answer about? Parks: a different topic.

So it is a red herring. The parks may be lovely. But nobody yet knows
whether the pool will open.

```figure
(still (text 160 44 "Q: Will the pool open?" 'centre 'small))
(if (>= (said) 0) (text 160 70 "A: Our parks are the best." 'centre 'small))
(if (>= (said) 1) (th-node 90 130 110 "the pool"))
(if (>= (said) 2) (th-node 230 130 110 "parks"))
(if (>= (said) 3) (text 160 196 "a red herring" 'centre 'body 'bold))
```

---

## Steer back

What can you do when someone hands you a red herring? Steer back,
calmly.

"That may be so. But will the pool open?"

And when someone gives you a circle, ask for support that does not
already assume the answer: "Why should I believe that, apart from your
saying so?"

Next, you will practise spotting both.

```figure
(still (text 160 50 "a red herring:" 'centre 'small))
(text 160 74 "That may be so. But...?" 'centre 'body 'bold)
(if (>= (said) 2)
  (begin
    (text 160 130 "a circle:" 'centre 'small)
    (text 160 154 "Why, apart from" 'centre 'body 'bold)
    (text 160 174 "your saying so?" 'centre 'body 'bold)))
```
