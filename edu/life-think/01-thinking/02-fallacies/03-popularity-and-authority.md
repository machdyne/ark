# Popularity and authority

```lesson
(objective "Spot an appeal to popularity, and tell a fair appeal to authority from a fallacious one.")
(minutes 20)
(keywords "appeal to popularity" "appeal to authority")
```

You can tell when "everyone thinks so" or "an expert says so" is a good
reason, and when it is not.

An **appeal to popularity** says a claim is true, or a thing is good,
because many people believe it or do it.

> "This game must be the best ever made. Millions of people bought it."

Many people can be wrong, and sales can come from good advertising or
a low price. Popularity tells you what people chose, not whether it is
true or best.

```sources
(source "Internet Encyclopedia of Philosophy, \"Fallacies\"")
```

```check
(choice
  (ask "\"Everyone in my class says the test is cancelled, so it must be.\" What is wrong?")
  (right "Many people saying it does not make it true; ask the teacher")
  (wrong "Nothing: if everyone says it, it is true"
    "A rumor can spread to everyone and still be false. The person who would know is the teacher.")
  (wrong "Classmates are not clever enough to know"
    "That attacks the people, not the claim. The point is that the number of people is not evidence.")
  (hint "Who would actually know?"))
```

---

## Authority: fair or not

An **appeal to authority** supports a claim by citing someone who is
said to know. It can be fair or a fallacy.

It is **fair** when the person is a real expert *in that field*, speaks
about that field, and other experts mostly agree.

It is a **fallacy** when the "expert" speaks outside their field, or
has a reason to say it (such as being paid), or when experts in the
field disagree and only one is quoted.

```check
(choice
  (ask "Which appeal to authority is FAIR?")
  (right "A dentist explains how often to brush your teeth")
  (wrong "A famous singer says a vitamin pill cures colds"
    "A singer is an expert in music, not medicine. Fame in one field gives no expertise in another.")
  (wrong "The maker of a drink says its drink is the healthiest"
    "The maker gains from you believing it, so it has a reason to say so whether or not it is true.")
  (hint "Is the person an expert in this field, with nothing to gain?"))
```

---

## Worked example

```example
(example
  (problem "\"A top football player says this phone has the best camera, so it does.\" Fair or fallacy?")
  (step "Is a football player an expert in cameras? No: the field is sport.")
  (step "Is the player likely paid to say it? Often, in an advert.")
  (answer "A fallacious appeal to authority: outside the player's field, and maybe paid."))
```

```example
(example
  (problem "\"The bridge engineer says the bridge is safe to cross again.\" Fair or fallacy?")
  (step "Is a bridge engineer an expert on bridges? Yes.")
  (step (choice (ask "So is this a fair appeal to authority?")
    (right "Yes: an expert speaking in her own field")
    (wrong "No: you should never trust an expert" "Trusting a real expert in her field is reasonable. The fallacy is trusting someone outside their field or with a reason to mislead.")))
  (answer "Fair: an expert speaking in her own field."))
```

---

## Practice

```check
(choice
  (ask "\"9 out of 10 people in our street use this washing powder, so it must clean best.\" Name the fallacy.")
  (right "Appeal to popularity")
  (wrong "Appeal to authority"
    "No expert is cited. The argument rests on how many people use it.")
  (wrong "False dilemma"
    "No 2 choices are set against each other. The reason given is that many people use it.")
  (hint "What is the reason given?"))
```

---

```check
(choice
  (ask "A famous actor says a diet will make you live longer. What is the best reply?")
  (right "\"What do doctors and nutrition scientists say about it?\"")
  (wrong "\"The actor is rich, so they must be right.\""
    "Wealth or fame is not expertise in nutrition. Ask the people who study it.")
  (wrong "\"Actors are not clever, so it is false.\""
    "That is an ad hominem. The claim might be true or false; check what the experts in that field say.")
  (hint "Who are the experts on diet?"))
```

---

```check
(choice
  (ask "Which of these help make citing an expert fair, not a fallacy?")
  (several)
  (right "When the expert speaks about their own field")
  (right "When most experts in that field agree")
  (wrong "When the expert is very famous"
    "Fame does not make someone right, least of all outside their field.")
  (hint "Pick 2."))
```

So: popularity is not proof, and an expert counts only in their own
field, with nothing to gain, and in step with other experts.

# Lecture

## Leaning on others

Nobody can check everything alone. You cannot test every medicine,
inspect every bridge or taste every film before you choose one.

So we all lean on other people. Sometimes we go by what most people
think. Sometimes we go by what an expert says.

Both are shortcuts. This lesson is about when each shortcut is a good
reason, and when it is not.

```figure
(still (text 160 40 "Leaning on others" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (for-range 0 12
      (lambda (i)
        (circle (+ 50 (* 30 (modulo i 4))) (+ 100 (* 30 (quotient i 4))) 9 'grey)))
    (text 95 196 "most people" 'centre 'small)
    (rect 220 120 40 50 'grey)
    (circle 240 104 14 'grey)
    (text 240 196 "an expert" 'centre 'small)))
(if (>= (said) 2) (text 160 214 "good reason, or not?" 'centre 'small 'bold))
```

---

## Everyone says so

An appeal to popularity says a claim is true, or a thing is good,
because many people believe it or do it.

"This game must be the best ever made. Millions of people bought it."

But many people can be wrong. And sales can come from things other
than quality: clever advertising, a low price, or a famous name on the
box.

```figure
(still (th-node 160 56 200 "the best game ever"))
(if (>= (said) 1)
  (begin
    (th-node 160 140 200 "millions bought it")
    (arrow 160 127 160 69 'ink 1.5)))
(if (>= (said) 2)
  (begin
    (text 70 190 "ads?" 'centre 'small)
    (text 160 190 "price?" 'centre 'small)
    (text 250 190 "a name?" 'centre 'small)))
```

---

## A rumour spreads

Popularity is especially weak for facts. Say everyone in your class
says the test is cancelled. That only tells you the rumour has spread.

A rumour can reach every single person and still be false. Each one
heard it from someone else, so a hundred voices may all go back to
one guess.

The better question is: who would actually know? Here, that is the
teacher. One answer from the teacher beats the whole class repeating a
rumour.

```figure
(still (text 160 36 "\"the test is cancelled\"" 'centre 'small))
(define n (if (>= (said) 1) 9 3))
(for-range 0 n
  (lambda (i)
    (circle (+ 40 (* 30 i)) 80 8 'grey)))
(if (>= (said) 1)
  (begin
    (circle 160 130 10 'warm)
    (text 160 158 "one guess" 'centre 'small 'bold)
    (for-range 0 9
      (lambda (i) (line (+ 40 (* 30 i)) 89 160 120 'grey 1)))))
(if (>= (said) 2) (text 160 205 "Who would actually know?" 'centre 'body 'bold))
```

---

## What popularity does tell you

That does not make popularity worthless. It tells you something true:
what people chose.

If you want to know which game many people enjoy, sales are a fair
clue. If you want to know whether the game is the best ever made, they
are not proof.

So keep the two apart. Popularity tells you what people chose. It does
not tell you whether a claim is true.

```figure
(still
  (text 160 44 "popularity tells you:" 'centre 'small))
(text 160 70 "what people chose" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 110 "many enjoy it: a fair clue" 'centre 'small))
(if (>= (said) 1) (text 160 132 "the best ever: not proof" 'centre 'small))
(if (>= (said) 2) (text 160 190 "not whether it is true" 'centre 'body 'bold))
```

---

## An expert says so

An appeal to authority supports a claim by citing someone who is said
to know. This can be perfectly fair.

You trust a dentist on how often to brush. You trust the bridge
engineer who says the bridge is safe to cross. That is not lazy: they
know far more about it than you do.

So the question is not "should I ever trust an expert?" It is "should
I trust this person, on this claim?"

```figure
(still (text 160 40 "An expert says so" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (th-node 90 110 120 "a dentist")
    (text 90 140 "on brushing" 'centre 'small)
    (th-node 230 110 120 "an engineer")
    (text 230 140 "on the bridge" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "this person, on this claim?" 'centre 'small 'bold))
```

---

## Three checks

Three checks make an appeal to authority fair.

First: is the person a real expert in that field, and speaking about
that field?

Second: do they have nothing to gain? Someone paid to say a thing has a
reason to say it, true or not.

Third: do other experts in the field mostly agree? If experts disagree,
quoting just one hides the rest.

```figure
(still
  (frame 40 56 16 16 'ink 1)
  (frame 40 106 16 16 'ink 1)
  (frame 40 156 16 16 'ink 1))
(if (>= (said) 1)
  (begin
    (path '(43 64 48 69 54 59) 'ink 2)
    (text 70 69 "expert in this field" 'small)))
(if (>= (said) 2)
  (begin
    (path '(43 114 48 119 54 109) 'ink 2)
    (text 70 119 "nothing to gain" 'small)))
(if (>= (said) 3)
  (begin
    (path '(43 164 48 169 54 159) 'ink 2)
    (text 70 169 "other experts agree" 'small)))
```

---

## When it fails

Now see each check fail.

A famous singer says a vitamin pill cures colds. The singer knows
music, not medicine. Fame in one field gives no expertise in another.

The maker of a drink says its drink is the healthiest. The maker gains
if you believe it.

And one doctor is quoted against what most doctors say. That one may
be right, but you are not being shown the whole field.

```figure
(still
  (frame 40 56 16 16 'ink 1)
  (frame 40 106 16 16 'ink 1)
  (frame 40 156 16 16 'ink 1)
  (text 70 69 "expert in this field" 'small)
  (text 70 119 "nothing to gain" 'small)
  (text 70 169 "other experts agree" 'small))
(if (>= (said) 1)
  (begin
    (line 42 58 54 70 'bad 2) (line 54 58 42 70 'bad 2)
    (text 70 86 "a singer on pills" 'small 'bold)))
(if (>= (said) 2)
  (begin
    (line 42 108 54 120 'bad 2) (line 54 108 42 120 'bad 2)
    (text 70 136 "the maker on its drink" 'small 'bold)))
(if (>= (said) 3)
  (begin
    (line 42 158 54 170 'bad 2) (line 54 158 42 170 'bad 2)
    (text 70 186 "one doctor against most" 'small 'bold)))
```

---

## One example, slowly

Let's take one slowly. An advert says: "A top football player says
this phone has the best camera, so it does."

First check: is a football player an expert in cameras? No. The field
is sport.

Second check: does the player have something to gain? In an advert,
the player is very likely paid.

That is two checks failed. So this is a fallacious appeal to
authority. The camera might still be good, but this is no reason to
think so.

```figure
(still (th-node 160 50 200 "the best camera"))
(th-node 160 110 200 "a football star says")
(arrow 160 97 160 63 'ink 1.5)
(if (>= (said) 1) (text 160 158 "an expert in cameras? no" 'centre 'small))
(if (>= (said) 2) (text 160 180 "nothing to gain? paid" 'centre 'small))
(if (>= (said) 3) (text 160 212 "a fallacy" 'centre 'body 'bold))
```

---

## The other slip

There is a slip in the other direction too. Some people decide never
to trust any expert. That is not careful thinking. It just throws away
the best information there is.

Another slip is to attack the person: "Actors are not clever, so the
diet is nonsense." That is no better than "the actor is famous, so
it works".

When a famous person makes a claim, the best reply is calm: "What do
the experts in that field say?"

```figure
(still (text 160 40 "Two more slips" 'centre 'body 'bold))
(text 160 80 "trust no expert ever" 'centre 'small)
(if (>= (said) 1) (text 160 120 "attack the person" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 168 "What do the experts" 'centre 'body 'bold)
    (text 160 190 "in that field say?" 'centre 'body 'bold)))
```

---

## In short

Popularity tells you what people chose, not whether something is
true.

An expert counts when they speak in their own field, have nothing to
gain, and are in step with other experts.

Next, you will practise sorting fair appeals from fallacies.

```figure
(still (text 160 60 "many people: what they chose" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 110 "an expert counts if:" 'centre 'small)
    (text 160 134 "own field" 'centre 'small 'bold)
    (text 160 154 "nothing to gain" 'centre 'small 'bold)
    (text 160 174 "others agree" 'centre 'small 'bold)))
```
