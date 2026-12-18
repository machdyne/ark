# What to mix

```lesson
(objective "Choose what to mix: kinds of problems you must learn to tell apart.")
(minutes 15)
```

Mixing seems to help most with kinds of problems that look alike but
need different methods: the ones you have to learn to tell apart.

Most of the evidence for interleaving comes from math problems. Some
comes from learning to tell kinds of things apart, like the styles of
different painters.

```sources
(source "Dunlosky and others, Improving Students' Learning With Effective Learning Techniques, Psychological Science in the Public Interest 14(1), 2013: interleaved practice")
(source "Brown, Roediger and McDaniel, Make It Stick (Harvard University Press, 2014), chapter 3")
```

```check
(choice
  (ask "Which set of problems is most worth mixing?")
  (right "Area and perimeter problems, which both use the sides of a shape")
  (wrong "Spelling words and the dates of wars"
    "These are so different that you never mix them up. Mixing helps most with things you could confuse.")
  (wrong "20 copies of the same kind of problem"
    "That is all one kind, so there is nothing to tell apart. Mixing needs at least 2 kinds.")
  (hint "Which 2 kinds could you easily mix up on a test?"))
```

---

## Learn each kind first

Mixing is for practice, after you know how to do each kind. In the
2007 experiment, students were shown how to solve each kind of shape
before they practiced it, blocked or mixed.

When something is brand new, a few problems of one kind can help you
see how it works. Then start mixing it with the others.

```sources
(source "Rohrer and Taylor, The Shuffling of Mathematics Problems Improves Learning, Instructional Science 35, 2007")
```

```check
(choice
  (ask "Nina has just met long division for the first time today. What should she do?")
  (right "Try a few long division problems first, then mix them with other kinds later")
  (wrong "Mix long division with 5 other kinds right away"
    "She does not know how to do it yet, so mixing is likely to confuse her. Learn it first, then mix.")
  (wrong "Never mix long division with anything"
    "Once she can do it, mixing it with other kinds will help her choose the right method on a test.")
  (hint "Mixing is for practice after you know how to do each kind."))
```

---

## Mixing also spaces

When you mix, the problems of one kind are spread out in the session.
You meet an area problem, then other kinds, then area again. So mixing
also adds some spacing.

```example
(example
  (problem "You have learned 3 kinds of word problems this month: sharing, comparing and rates. Plan a review.")
  (step "Pick 3 problems of each kind from your old homework.")
  (step "Shuffle them, so the kinds are mixed.")
  (step "For each one, first write which kind it is, then solve it.")
  (step "Check each answer. Note which kinds you mixed up.")
  (answer "9 mixed problems, each starting with a choice, and a list of what to practice next."))
```

```check
(choice
  (ask "In a mixed set, why is there spacing too?")
  (right "Problems of one kind are spread out, with other kinds between them")
  (wrong "Because mixed sets always take more days"
    "A mixed set can be done in one sitting. The spacing is inside the set: other problems come between those of one kind.")
  (wrong "There is no spacing in a mixed set"
    "In a mixed set, problems of one kind have others between them. That is a small gap each time.")
  (hint "Look at where the area problems are in a mixed list."))
```

---

## How sure is the evidence?

The 2013 review rated interleaving as **moderately** useful, not as high
as testing yourself and spacing. There are fewer studies, most of them
are about math, and not all of them found a benefit.

So: use it, especially for problems you mix up, and keep testing
yourself and spacing as your main tools.

```sources
(source "Dunlosky and others, Improving Students' Learning With Effective Learning Techniques, Psychological Science in the Public Interest 14(1), 2013: interleaved practice")
```

```check
(choice
  (ask "How did the 2013 review rate interleaving?")
  (right "Moderately useful, with less research than testing and spacing")
  (wrong "The most useful way of all to study"
    "The review rated testing yourself and spacing highest. Interleaving was rated moderate.")
  (wrong "Not useful at all"
    "The review found good results for interleaving, but from fewer studies and fewer subjects, so it rated it moderate.")
  (hint "It was rated between high and low."))
```

---

## Practice

```check
(choice
  (ask "Which of these would gain the most from mixing?")
  (right "Telling apart words that sound alike, like \"their\", \"there\" and \"they're\"")
  (wrong "Learning one poem by heart"
    "One poem is one kind of thing. Mixing helps when you must choose between kinds.")
  (wrong "Typing the same sentence faster and faster"
    "That is one task repeated. There are no kinds to tell apart.")
  (hint "Which one asks you to choose between things that look alike?"))
```

---

## This week

Find 2 kinds of problems or words that you sometimes mix up. Make a
short practice set that mixes them, and say which kind each one is
before you answer.

So: mix kinds you must tell apart, once you know how to do each one.

# Lecture

## Not everything is worth mixing

You know that mixing kinds of problems can teach more than doing them
in blocks. But what should you mix?

Mixing seems to help most with kinds of problems that look alike but
need different methods.

These are the ones you have to learn to tell apart.

```figure
(still (text 160 50 "what to mix?" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 110 "look alike," 'centre 'body)
    (text 160 132 "need different methods" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 186 "learn to tell them apart" 'centre 'small 'bold))
```

---

## Look-alikes

Area and perimeter problems are a good pair. Both use the sides of a
shape, so they are easy to confuse.

Words that sound alike, like their, there and they're, are another.

Now think of spelling words and the dates of wars. You would never mix
those up, so mixing them gives you little to practice.

```figure
(still
  (text 90 46 "worth mixing" 'centre 'small 'bold)
  (text 230 46 "little to gain" 'centre 'small 'bold)
  (line 160 34 160 170 'grey 1)
  (text 90 84 "area, perimeter" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 90 116 "their, there," 'centre 'small)
    (text 90 132 "they're" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 230 84 "spelling" 'centre 'small)
    (text 230 104 "and war dates" 'centre 'small)
    (text 160 200 "mix what you could confuse" 'centre 'small 'bold)))
```

---

## Painters, too

Most of the evidence for mixing comes from math problems.

Some comes from learning to tell kinds of things apart, like the styles
of different painters. In one study, people looked at paintings by
many artists. Some artists' paintings came one artist at a time.
Others came mixed.

Later, people were better at naming the artist of new paintings,
never seen before, for the artists they had seen mixed.

Yet most of them thought the blocks had helped as much, or more. How
practice feels fooled them again.

```figure
(define (pic x y) (frame x y 44 34 'ink 1.5))
(still (text 160 40 "whose painting is this?" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (pic 40 60) (pic 98 60) (pic 156 60) (pic 214 60)
    (text 62 82 "A" 'centre 'small) (text 120 82 "B" 'centre 'small)
    (text 178 82 "A" 'centre 'small) (text 236 82 "C" 'centre 'small)
    (text 160 118 "mixed artists" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (pic 138 136)
    (text 160 158 "?" 'centre 'body 'bold)
    (text 160 192 "mixed: named new ones better" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 212 "but blocks felt better" 'centre 'small))
```

---

## Learn each kind first

Mixing is for practice, after you know how to do each kind.

In the 2007 experiment with the solid shapes, students were shown how
to solve each kind first. Only then did they practice, blocked or
mixed.

So when something is brand new, a few problems of one kind can help
you see how it works. Then start mixing it with the others.

```figure
(still (text 160 50 "first learn it, then mix it" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 100 "shown how first, then practice" 'centre 'small))
(if (>= (said) 2)
  (begin
    (st-seq 30 140 "DDD" "new: a few")
    (arrow 112 152 140 152 'ink 1.5)
    (st-seq 150 140 "ADBD" "then mixed")))
```

---

## Mixing also spaces

Here is a bonus. When you mix, the problems of one kind are spread out
in the session.

You meet an area problem, then other kinds, then area again.

So mixing also adds some spacing: a small gap each time. You get two
helps for the price of one.

```figure
(define xs '(0 3 5 6 9))
(still
  (st-seq 30 80 "APPAPAAPPA" "A = area     P = perimeter"))
(if (>= (said) 1)
  (for-range 0 4 (lambda (k)
    (let ((a (+ 42 (* 26 (list-ref xs k)))) (b (+ 42 (* 26 (list-ref xs (+ k 1))))))
      (path (list a 110 a 122 b 122 b 110) 'warm 2)))))
(if (>= (said) 2) (text 160 166 "a small gap each time" 'centre 'small 'bold))
```

---

## An example, slowly

Here is an example. This month you learned three kinds of word
problems: sharing, comparing, and rates.

Pick three problems of each kind from your old homework. Then shuffle
them, so the kinds are mixed.

For each one, first write which kind it is. Then solve it.

Check each answer, and note which kinds you mixed up.

You end with nine mixed problems, each starting with a choice, and a
list of what to practice next.

```figure
(still (text 160 36 "S sharing   C comparing   R rates" 'centre 'small))
(if (>= (said) 1) (st-seq 43 80 "SRCCSRRSC" "9 problems, shuffled"))
(if (>= (said) 2) (text 160 136 "first: which kind?" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 160 "then: check, note mix-ups" 'centre 'small))
(if (>= (said) 4) (text 160 200 "a list of what to practice" 'centre 'small 'bold))
```

---

## How sure is the evidence?

How sure can we be? The 2013 review of ten ways of studying rated
mixing as moderately useful.

That is not as high as testing yourself and spacing. There are fewer
studies, most of them are about math, and not all of them found a
benefit.

So use it, especially for problems you mix up. And keep testing
yourself and spacing as your main tools.

```figure
(still
  (text 160 40 "the 2013 review" 'centre 'body 'bold)
  (text 40 80 "moderate: mixing" 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 40 110 "high: testing, spacing" 'small)
    (text 40 140 "fewer studies, mostly math" 'small)))
(if (>= (said) 2) (text 160 196 "main tools: test and space" 'centre 'small 'bold))
```

---

## This week

So: mix kinds you must tell apart, once you know how to do each one.

This week, mix two kinds you sometimes confuse. Before each one, say
which kind it is.

```figure
(still (text 160 60 "mix the look-alikes" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 160 116 "two kinds you mix up" 'centre 'body)
    (text 160 170 "say the kind, then answer" 'centre 'small 'bold)))
```

```sources
(source "Kornell and Bjork, Learning Concepts and Categories, Psych. Science (2008)")
(source "Dunlosky and others, Improving Students' Learning... (2013)")
```
