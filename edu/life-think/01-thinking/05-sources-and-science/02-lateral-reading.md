# Lateral reading

```lesson
(objective "Check a website by reading what others say about it.")
(minutes 15)
(keywords "lateral reading")
```

You can check a website quickly by leaving it.

A website can look professional and still mislead: anyone can make a
neat page with a smart name and an "About us" that praises itself.
Reading only the site itself, top to bottom, tells you what it wants
you to think.

**Lateral reading** means leaving the site early and opening new tabs
to find out what other sources say about it: who runs it, who pays for
it, and whether others trust it. "Lateral" means sideways.

```check
(choice
  (ask "You find a made-up site, \"The Healthy Family Institute\". What is lateral reading?")
  (right "Searching for the site's name elsewhere to see who runs it")
  (wrong "Reading its \"About us\" page carefully"
    "\"About us\" is written by the site itself. Lateral reading means checking what others say.")
  (wrong "Reading every page of the site"
    "Reading more of the site tells you only what it says about itself.")
  (hint "Lateral means sideways: out of the site."))
```

---

## Why it works

Researchers at Stanford watched professional fact-checkers, historians
and students judge websites. The fact-checkers did best. They read
less of each site and left it sooner, to see what others said about
it.

```sources
(source "Wineburg, S. and McGrew, S. (2019), \"Lateral Reading and the Nature of Expertise: Reading Less and Learning More When Evaluating Digital Information\", Teachers College Record 121(11)")
```

```check
(choice
  (ask "What did the fact-checkers do differently?")
  (right "They left a site quickly to see what other sources said about it")
  (wrong "They read every page of the site very carefully"
    "Careful reading of the site alone is what the others did. The fact-checkers read less of it and checked elsewhere.")
  (wrong "They judged by how professional the site looked"
    "A neat design is easy to make. The fact-checkers looked past it.")
  (hint "Which way did they read: down, or sideways?"))
```

---

## Worked example

```example
(example
  (problem "A made-up site, \"Clean Water Facts\", says a water filter removes everything harmful. How do you read laterally?")
  (step "Open a new tab and search for \"Clean Water Facts\".")
  (step "You find that the site is run by the company that sells the filter.")
  (answer "The site has a reason to praise the filter: look for independent tests before you believe it."))
```

---

## Practice

```check
(choice
  (ask "Which is the best first step to check a site you have never heard of?")
  (right "Search its name and read what reliable sources say about it")
  (wrong "Check whether it looks modern"
    "Anyone can make a modern-looking site. Looks tell you little about trust.")
  (wrong "See if it has a lot of pages"
    "A big site is not more reliable. Find out who is behind it.")
  (hint "Leave the site."))
```

---

```check
(choice
  (ask "A site's \"About us\" says it is \"independent and unbiased\". What should you do?")
  (right "Check what others say about who runs and pays for it")
  (wrong "Trust it: it says it is independent"
    "Any site can say that about itself. That is circular: trusting the site because the site says so.")
  (hint "Who is telling you it is independent?"))
```

So: to judge a site, leave it: read laterally to see who is behind it.

# Lecture

## A neat page

Noor is looking up whether children need vitamin pills. She finds a
made-up site called "The Healthy Family Institute".

It looks good. Clean design, a smart name, a logo, pictures of smiling
families, and an "About us" page.

Should she trust it? The look of the page cannot tell her. Anyone can
make a neat page with a smart name.

```figure
(still
  (frame 60 40 200 150 'ink 1.5)
  (rect 60 40 200 20 'grey)
  (text 160 82 "The Healthy Family" 'centre 'small 'bold)
  (text 160 98 "Institute" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (circle 100 135 12 'grey)
    (circle 130 135 12 'grey)
    (frame 170 122 70 26 'ink 1)
    (text 205 140 "About us" 'centre 'small)))
(if (>= (said) 2) (text 160 215 "neat is easy to make" 'centre 'small 'bold))
```

---

## Reading down

Most of us check a site by reading it: from the top, down the page,
then the "About us".

But "About us" is written by the site itself. Of course it praises
itself.

Reading only the site, however carefully, tells you what the site
wants you to think.

```figure
(define y (+ 78 (* 18 (floor (modulo (seconds) 6)))))
(still
  (frame 60 50 200 140 'ink 1.5)
  (rect 60 50 200 20 'grey)
  (for-range 0 6 (lambda (i) (line 80 (+ 84 (* 18 i)) 240 (+ 84 (* 18 i)) 'grey 1))))
(arrow 272 y 272 (+ y 14) 'ink 1.5)
(if (>= (said) 1) (text 160 38 "\"We are trusted experts.\"" 'centre 'small))
(if (>= (said) 2) (text 160 215 "only what it says about itself" 'centre 'small 'bold))
```

---

## Reading sideways

Lateral reading means the opposite. You leave the site early and open
new tabs, to see what other sources say about it.

"Lateral" means sideways. Instead of reading down, you read across.

You are after three things: who runs the site, who pays for it, and
whether others trust it.

```figure
(define t (seconds))
(define k (if (> (floor t) 3) 3 (floor t)))
(still (frame 24 60 90 110 'ink 1.5) (text 69 190 "the site" 'centre 'small))
(if (>= (said) 0)
  (for-range 0 k
    (lambda (i)
      (frame (+ 130 (* 56 i)) 60 46 110 'ink 1)
      (rect (+ 130 (* 56 i)) 60 46 14 'grey))))
(if (>= (said) 1) (arrow 116 115 296 115 'ink 1.5))
(if (>= (said) 2)
  (text 160 34 "who runs it? who pays? trusted?" 'centre 'small 'bold))
```

---

## What the fact-checkers did

Researchers at Stanford University, Sam Wineburg and Sarah McGrew,
watched three groups judge websites: professional fact-checkers,
historians, and students.

The historians and students were clever readers. Still, the
fact-checkers did best.

What did they do differently? They read less of each site, and left it
sooner, to see what others said about it.

```figure
(still (text 160 36 "judging websites" 'centre 'body 'bold))
(text 50 80 "historians" 'small)
(text 50 110 "students" 'small)
(text 50 140 "fact-checkers" 'small)
(if (>= (said) 1) (text 270 140 "best" 'right 'small 'bold))
(if (>= (said) 2) (text 160 195 "read less, left sooner" 'centre 'body 'bold))
```

```sources
(source "Wineburg and McGrew (2019), Lateral Reading and the Nature of Expertise")
```

---

## Why less can be more

This sounds odd. How can reading less teach you more?

Because the first question is not "What does this page say?" It is
"Who is saying it?"

And a site cannot answer that honestly about itself. The answer is
outside it: in news reports, reference works, and what other
reliable sources say.

```figure
(still (text 160 40 "first question" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 80 "not: what does it say?" 'centre 'small)
    (text 160 110 "but: who is saying it?" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 170 "the answer is outside the site" 'centre 'small 'bold))
```

---

## Clean water, slowly

Here is one slowly. A made-up site, "Clean Water Facts", says a certain
water filter removes everything harmful.

Open a new tab, and search for "Clean Water Facts". Leave the filter
aside for now: you want to know about the site.

You find that the site is run by the company that sells the filter.

That does not prove the claim false. But the site has a reason to
praise the filter. Before you believe it, look for independent tests.

```figure
(still (th-node 90 60 130 "Clean Water Facts"))
(if (>= (said) 1)
  (begin
    (frame 190 44 110 34 'ink 1)
    (text 245 66 "search it" 'centre 'small)
    (arrow 156 60 188 60 'ink 1)))
(if (>= (said) 2)
  (begin
    (th-node 160 130 180 "run by: filter seller")
    (arrow 245 80 200 116 'ink 1)))
(if (>= (said) 3) (text 160 195 "look for independent tests" 'centre 'small 'bold))
```

---

## "Independent and unbiased"

Some sites say about themselves that they are "independent and
unbiased".

Trusting that is going in a circle. You would be trusting the site
because the site says so.

Any site can say it. So check what others say about who runs it and
who pays for it.

```figure
(still (text 160 40 "\"independent and unbiased\"" 'centre 'small 'bold))
(define a (* 60 (seconds)))
(if (>= (said) 1)
  (begin
    (ring 160 115 40 'ink 1)
    (circle (+ 160 (* 40 (cos (deg->rad a)))) (- 115 (* 40 (sin (deg->rad a)))) 4 'warm)
    (text 160 119 "says so" 'centre 'small)))
(if (>= (said) 2) (text 160 195 "ask others, not the site" 'centre 'small 'bold))
```

---

## What it does and does not tell you

Lateral reading does not tell you whether a claim is true. A company's
site can be right, and a charity's site can be wrong.

What it tells you is who is speaking, and what they might want. That
tells you how much checking a claim still needs.

```figure
(still (text 160 50 "lateral reading tells you:" 'centre 'small))
(if (>= (said) 0) (text 160 90 "not: true or false" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 130 "who is speaking," 'centre 'body 'bold)
    (text 160 152 "and what they might want" 'centre 'body 'bold)))
```

---

## In short

To judge a site you have never heard of, do not start by reading it
from top to bottom, and do not judge it by its looks.

Leave it. Search its name, and read what reliable sources say about
who is behind it.

Next, you will practise choosing the first step.

```figure
(still (frame 40 70 70 90 'ink 1.5))
(define x (+ 130 (* 30 (modulo (seconds) 5))))
(if (>= (said) 1)
  (begin
    (arrow 112 115 x 115 'ink 1.5)
    (text 200 60 "leave it" 'centre 'body 'bold)
    (text 200 190 "search its name" 'centre 'small)))
```
