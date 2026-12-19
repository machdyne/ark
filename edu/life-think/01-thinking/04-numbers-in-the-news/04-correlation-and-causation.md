# Correlation and causation

```lesson
(objective "Tell correlation from causation, and find a possible third cause.")
(minutes 20)
(keywords "correlation" "causation" "confounding factor")
```

You can tell when 2 things go together, and whether one causes the
other.

A **correlation** is when 2 things tend to change together. On hot
days, a beach cafe sells more ice cream; on hot days, more people get
sunburned. So ice cream sales and sunburns are correlated: on days
with more of one, there tends to be more of the other.

The graph shows made-up days: each point is 1 day.

```figure
(graph 50 20 250 170 0 10 0 10)
(graph-axes 2 2)
(plot-point 1 2 'ink)
(plot-point 2 1.5 'ink)
(plot-point 3 3 'ink)
(plot-point 4 4.5 'ink)
(plot-point 5 4 'ink)
(plot-point 6 6 'ink)
(plot-point 7 6.5 'ink)
(plot-point 8 8 'ink)
(plot-point 9 8.5 'ink)
(text 175 226 "ice creams sold (hundreds)" 'centre 'small)
(text 14 14 "sunburns (made-up numbers)" 'left 'small)
```

```check
(choice
  (ask "In the graph, what happens to sunburns on days with more ice cream sold?")
  (right "They tend to be higher")
  (wrong "They tend to be lower"
    "Look at the points: as you go right, to more ice cream, they go up.")
  (wrong "There is no pattern"
    "The points rise from left to right fairly steadily. That pattern is a correlation.")
  (hint "Follow the points from left to right."))
```

---

## Correlation is not causation

**Causation** means one thing makes the other happen. Ice cream does
not cause sunburn. Both are caused by a third thing: hot, sunny days.

A hidden third thing that drives both is a **confounding factor**.
When 2 things are correlated, there are several possible stories:

- A causes B.
- B causes A.
- A third thing causes both.
- It is chance.

```sources
(source "Freedman, D., Pisani, R. and Purves, R., Statistics (4th ed., 2007)")
```

```check
(choice
  (ask "What is the confounding factor for ice cream sales and sunburns?")
  (right "Hot, sunny weather")
  (wrong "Ice cream"
    "Ice cream is one of the 2 correlated things. The confounding factor is a third thing that drives both.")
  (wrong "Sunscreen"
    "Sunscreen would lower sunburns, not raise ice cream sales. Look for what raises both.")
  (hint "What makes people buy ice cream and also get sunburned?"))
```

---

## Worked example

```example
(example
  (problem "In a made-up city, areas with more fire engines at a fire have more damage. Do fire engines cause damage?")
  (step "Bigger fires get more fire engines sent to them.")
  (step "Bigger fires also do more damage.")
  (answer "No: the size of the fire is a confounding factor that drives both."))
```

```example
(example
  (problem "Suppose children with bigger feet are better at reading. Do big feet cause good reading?")
  (step "Think about what makes feet bigger and reading better.")
  (step (choice (ask "What is the confounding factor?")
    (right "Age: older children have bigger feet and read better")
    (wrong "Shoe size" "Shoe size is just foot size. You need a third thing that drives both feet and reading.")))
  (answer "Age drives both: no causation from feet to reading."))
```

---

## Practice

```check
(choice
  (ask "Suppose towns with more libraries have more crime. What is the most likely explanation?")
  (right "Bigger towns have more of both libraries and crime")
  (wrong "Libraries cause crime"
    "A correlation alone cannot show causation. Town size is a likely third factor behind both.")
  (wrong "Crime causes libraries to be built"
    "Possible in a story, but there is a simpler explanation: bigger towns have more of everything.")
  (hint "What do towns with many libraries also have more of?"))
```

---

```check
(choice
  (ask "Which kind of test could best show that a new fertilizer makes plants grow taller?")
  (right "Give it to some plants picked at random and not to others, keeping everything else the same")
  (wrong "Find gardens that already use it and see if their plants are tall"
    "Gardeners who use it may also water more or have better soil. A correlation there cannot tell you the fertilizer is the cause.")
  (hint "How do you rule out third factors?"))
```

So: a correlation shows 2 things go together; to claim causation, rule
out a third cause and chance.

# Lecture

## Ice cream and sunburn

Mira runs a beach cafe. She notices that on days when she sells a lot
of ice cream, the lifeguards report a lot of sunburns.

Each point on this graph is one made-up day. Going right means more ice
cream sold. Going up means more sunburns.

The points rise from left to right. More of one tends to come with more
of the other.

```figure
(graph 60 44 230 140 0 10 0 10)
(graph-axes 2 2)
(text 24 32 "sunburns" 'small)
(text 170 212 "ice creams sold (hundreds)" 'centre 'small)
(if (>= (said) 1)
  (begin
    (plot-point 1 2 'ink)
    (plot-point 2 1.5 'ink)
    (plot-point 3 3 'ink)
    (plot-point 4 4.5 'ink)
    (plot-point 5 4 'ink)
    (plot-point 6 6 'ink)
    (plot-point 7 6.5 'ink)
    (plot-point 8 8 'ink)
    (plot-point 9 8.5 'ink)))
(if (>= (said) 2) (line (gx 1) (gy 1.5) (gx 9) (gy 8.7) 'grey 1))
```

---

## A correlation

When two things tend to change together, that is a correlation.

Notice the word "tend". Not every day fits. Day five sold more ice
cream than day four, but had a few fewer sunburns. A correlation is a
pattern across many cases, not a rule for each one.

Things can also go opposite ways: more of one, less of the other. That
is a correlation too.

```figure
(still (text 160 34 "they tend to move together" 'centre 'small 'bold))
(graph 50 50 240 130 0 10 0 10)
(graph-axes 2 2)
(plot-point 1 2 'ink)
(plot-point 2 1.5 'ink)
(plot-point 3 3 'ink)
(plot-point 6 6 'ink)
(plot-point 7 6.5 'ink)
(plot-point 8 8 'ink)
(plot-point 9 8.5 'ink)
(plot-point 4 4.5 (if (>= (said) 1) 'warm 'ink))
(plot-point 5 4 (if (>= (said) 1) 'warm 'ink))
(if (>= (said) 1)
  (text 160 210 (if (>= (said) 2) "or: more of one, less of the other" "not every day fits") 'centre 'small))
```

---

## A third thing

Causation means one thing makes the other happen. Does ice cream cause
sunburn? Of course not.

Both are caused by a third thing: hot, sunny days. Heat sends people to
buy ice cream. Sun burns their skin.

A hidden third thing that drives both is called a confounding factor.

```figure
(still
  (th-node 80 160 110 "ice cream")
  (th-node 240 160 110 "sunburn"))
(line 136 160 184 160 'grey 1)
(text 160 190 "not a cause" 'centre 'small)
(if (>= (said) 1)
  (begin
    (th-node 160 70 150 "hot, sunny day")
    (arrow 130 84 90 144 'ink 1.5)
    (arrow 190 84 230 144 'ink 1.5)))
(if (>= (said) 2) (text 160 36 "the confounding factor" 'centre 'small 'bold))
```

---

## Four stories

When two things, A and B, are correlated, there are four possible
stories.

A causes B. Or the other way round: B causes A.

A third thing causes both.

Or it is chance: with only a few cases, things can line up by luck.

The correlation alone cannot tell you which story is true.

```figure
(still (text 160 36 "A and B go together. Why?" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 80 80 "A causes B" 'small)
    (text 80 108 "B causes A" 'small)))
(if (>= (said) 2) (text 80 136 "a third thing causes both" 'small))
(if (>= (said) 3) (text 80 164 "chance" 'small))
(if (>= (said) 4) (text 160 205 "the pattern alone can't say" 'centre 'small 'bold))
```

---

## Fire engines, slowly

In a made-up city, fires with more fire engines at them do more damage.
Do fire engines cause damage?

Think about which fires get many engines. Big ones.

And which fires do the most damage? Big ones too.

So the size of the fire is the confounding factor. Sending fewer engines
would not mean less damage. It would mean more.

```figure
(still
  (th-node 80 160 120 "fire engines")
  (th-node 240 160 120 "damage"))
(if (>= (said) 1)
  (begin
    (th-node 160 70 130 "size of fire")
    (arrow 130 84 90 144 'ink 1.5)))
(if (>= (said) 2) (arrow 190 84 230 144 'ink 1.5))
(if (>= (said) 3) (text 160 205 "fewer engines: more damage" 'centre 'small 'bold))
```

---

## Big feet, good reading

Here is a stranger one. Suppose children with bigger feet read better.
Do big feet help you read?

Look for a third thing that drives both. It is age. Older children have
bigger feet, and older children have had more years of reading.

Once you compare children of the same age, the link between feet and
reading goes away.

```figure
(still
  (th-node 80 160 110 "foot size")
  (th-node 240 160 110 "reading"))
(if (>= (said) 1)
  (begin
    (th-node 160 70 80 "age")
    (arrow 140 84 90 144 'ink 1.5)
    (arrow 180 84 230 144 'ink 1.5)))
(if (>= (said) 2) (text 160 205 "same age: no link" 'centre 'small 'bold))
```

---

## The wrong way round, and luck

Sometimes the cause runs backwards. Pupils who visit the school nurse
most are ill most often. The nurse does not make them ill. Being ill
sends them to the nurse.

And sometimes it is luck. Say a made-up town's rainfall and a band's
sales both rose for five years in a row. With so few years, that can
happen by chance alone.

```figure
(still
  (th-node 80 70 100 "nurse visits")
  (th-node 240 70 100 "being ill"))
(arrow 188 70 132 70 'ink 1.5)
(text 160 110 "B causes A" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (th-node 80 160 100 "rainfall")
    (th-node 240 160 100 "band sales")
    (line 132 160 188 160 'grey 1)
    (text 160 200 "5 years: could be luck" 'centre 'small 'bold)))
```

---

## Libraries and crime

Suppose towns with more libraries have more crime. Before blaming the
libraries, ask the question: what do towns with many libraries also
have more of?

People. Bigger towns have more of nearly everything: libraries, crime,
schools, shops.

When you meet a surprising correlation, look first for the boring third
thing behind it.

```figure
(still
  (th-node 80 160 100 "libraries")
  (th-node 240 160 100 "crime"))
(if (>= (said) 1)
  (begin
    (th-node 160 70 110 "town size")
    (arrow 130 84 90 144 'ink 1.5)
    (arrow 190 84 230 144 'ink 1.5)))
(if (>= (said) 2) (text 160 36 "look for the boring cause" 'centre 'small 'bold))
```

---

## A fair test

So how can you ever show a cause? Take a new fertilizer. Looking at
gardens that already use it will not do. Those gardeners may also water
more, or have better soil.

Instead, take a set of plants and pick at random which ones get the
fertilizer. Keep everything else the same.

Random picking spreads the sunny spots and the good soil fairly evenly
between the two groups. So if the fed plants grow taller, those third
things cannot explain it.

And with enough plants, chance becomes too small to explain it.

```figure
(still (text 160 30 "pick at random" 'centre 'body 'bold))
(for-range 0 20
  (lambda (i)
    (let ((x (+ 44 (* 24 (modulo i 10))))
          (y (+ 70 (* 40 (quotient i 10)))))
      (if (and (>= (said) 1) (< (modulo (* i 7) 20) 10))
        (rect x y 16 16 'warm)
        (frame x y 16 16 'ink 1)))))
(if (>= (said) 1)
  (begin
    (rect 70 150 12 12 'warm)
    (text 90 161 "fertilizer" 'small)
    (frame 180 150 12 12 'ink 1)
    (text 200 161 "none" 'small)))
(if (>= (said) 2) (text 160 196 "third things: spread evenly" 'centre 'small))
(if (>= (said) 3) (text 160 214 "enough plants: chance is small" 'centre 'small 'bold))
```

---

## In short

A correlation means two things go together.

Causation means one makes the other happen. To get from the first to
the second, rule out the other stories: a cause running the wrong way,
a third thing, and chance.

The best way to do that is a fair test with random groups. Next, you
will practise finding the third thing.

```figure
(still (text 160 50 "go together" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (arrow 160 66 160 106 'ink 1.5)
    (text 160 130 "rule out: backwards," 'centre 'small)
    (text 160 148 "a third thing, chance" 'centre 'small)))
(if (>= (said) 2) (text 160 196 "a fair test, random groups" 'centre 'body 'bold))
```

```sources
(source "Freedman, Pisani and Purves, Statistics, 4th ed. (2007)")
```
