# How science tests ideas

```lesson
(objective "Describe how science moves from observation to hypothesis to a fair test.")
(minutes 20)
(keywords "observation" "hypothesis" "fair test" "control group")
```

You can follow how science checks an idea instead of just believing it.

Science often starts with an **observation**: something noticed, by looking,
measuring or counting. "The tomato plants by the wall grow taller than
the ones by the path."

Then comes a **hypothesis**: a possible explanation that can be tested.
"They grow taller because they get more sun."

A hypothesis must be testable: there must be some result that would
show it is wrong.

```sources
(source "Understanding Science, University of California Museum of Paleontology")
```

```check
(choice
  (ask "Which is a hypothesis that can be tested?")
  (right "\"Bread goes moldy faster in a warm place than a cold one.\"")
  (wrong "\"My bread went moldy.\""
    "That is an observation: something you noticed. A hypothesis is an explanation or prediction you can test.")
  (wrong "\"Mold is disgusting.\""
    "That is a feeling, not something a test could show right or wrong.")
  (hint "Which one could a test show to be wrong?"))
```

---

## A fair test

A **fair test** changes only one thing at a time and keeps everything
else the same. To test the sun idea, grow some plants in sun and some
in shade, with the same soil, seeds and water.

The plants that do not get the thing being tested form the
**control group**. You compare the others with them. Choosing which plant goes
in which group at random helps keep the groups alike.

```check
(choice
  (ask "To test whether a fertilizer helps beans grow, which is the control group?")
  (right "Beans grown the same way but with no fertilizer")
  (wrong "Beans given twice as much fertilizer"
    "Those still get the fertilizer. A control group gets none, so you can compare.")
  (wrong "Beans grown in a different soil with no fertilizer"
    "Changing the soil too means 2 things differ. Only the fertilizer should change.")
  (hint "Which group lacks just the thing being tested?"))
```

---

## Worked example

```example
(example
  (problem "Lin notices her phone battery seems to run down faster outside in the cold. Plan a fair test.")
  (step "Hypothesis: the battery runs down faster in the cold.")
  (step "Use 2 phones of the same model, fully charged, doing the same task.")
  (step "Keep one in the cold and one indoors (the control). Change nothing else.")
  (answer "Compare how much charge each has left after the same time."))
```

---

## Practice

```check
(choice
  (ask "Ty tests whether music helps him study. He studies with music for math and without music for history. What is wrong?")
  (right "He changed 2 things: the music and the subject")
  (wrong "Nothing: he tried both ways"
    "He did, but the subjects differ too. Any difference might come from the subject, not the music.")
  (wrong "He should only test with music"
    "Without a comparison you cannot tell whether music made a difference.")
  (hint "How many things changed between the 2 tries?"))
```

---

```check
(choice
  (ask "\"Plants grow best when you love them.\" Why is this hard to test as stated?")
  (right "It does not say what result would show it wrong")
  (wrong "Plants cannot be tested"
    "Plants are tested all the time. The problem is that \"love\" here is not something you can measure or control.")
  (wrong "It must be true, so no test is needed"
    "Every claim in science must face a test. This one first needs to say what would count against it.")
  (hint "What would you measure?"))
```

So: observe, make a testable hypothesis, and run a fair test against a
control group.

# Lecture

## Tomatoes by the wall

Rosa grows tomatoes. She notices that the plants by the garden wall
grow taller than the ones by the path.

That is an observation: something noticed, by looking, measuring or
counting.

Science often starts here. Noticing is easy. The hard part is finding
out why, without fooling yourself.

```figure
(define (plant x h)
  (line x 180 x (- 180 h) 'plant 2)
  (circle x (- 180 h) 6 'plant))
(still
  (rect 30 60 100 120 'grey)
  (text 80 52 "wall" 'centre 'small)
  (line 20 180 300 180 'ink 1.5)
  (text 240 200 "path" 'centre 'small))
(define g (if (> (seconds) 4) 1 (+ 0.6 (/ (seconds) 10))))
(plant 150 (* g 100))
(plant 180 (* g 95))
(plant 230 (* g 55))
(plant 260 (* g 60))
(if (>= (said) 1) (text 200 40 "observation" 'centre 'small 'bold))
```

---

## A hypothesis

Next comes a hypothesis: a possible explanation that can be tested.
Rosa's is: "They grow taller because they get more sun."

But notice: it is only one possible explanation. Maybe the wall keeps
them warmer. Maybe nobody steps on them.

A hypothesis is a guess to be checked, not an answer yet.

```figure
(still (th-node 160 50 200 "by the wall: taller"))
(if (>= (said) 0)
  (begin
    (arrow 160 64 160 96 'ink 1)
    (th-node 160 110 140 "more sun?")))
(if (>= (said) 1)
  (begin
    (th-node 80 160 120 "warmer?")
    (th-node 240 160 120 "not trampled?")))
(if (>= (said) 2) (text 160 210 "a guess to check" 'centre 'small 'bold))
```

---

## It must be testable

A hypothesis must be testable. There must be some result that would
show it is wrong.

"Bread goes moldy faster in a warm place than a cold one." You can
test that: if the cold bread goes moldy just as fast, the idea was
wrong.

"Mold is disgusting" is a feeling. No test could show it wrong. And
"plants grow best when you love them" does not say what to measure.

```figure
(still (text 160 40 "what result would show it wrong?" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 40 90 "moldy faster when warm" 'small)
    (text 280 90 "testable" 'right 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 40 130 "mold is disgusting" 'small)
    (text 280 130 "a feeling" 'right 'small)
    (text 40 170 "grow best if loved" 'small)
    (text 280 170 "measure what?" 'right 'small)))
```

---

## A fair test

Now test it. A fair test changes only one thing and keeps everything
else the same.

To test the sun idea, Rosa grows some plants in sun and some in shade.
Same soil, same seeds, same water.

Then, if the sunny plants grow taller, only one thing was different:
the sun.

```figure
(define (plant x h)
  (line x 180 x (- 180 h) 'plant 2)
  (circle x (- 180 h) 6 'plant))
(define g (if (> (seconds) 4) 1 (+ 0.6 (/ (seconds) 10))))
(still
  (line 20 180 300 180 'ink 1.5)
  (text 90 200 "sun" 'centre 'small)
  (text 230 200 "shade" 'centre 'small)
  (rect 170 50 120 10 'grey))
(for-range 0 3 (lambda (i) (plant (+ 60 (* 30 i)) (* g 100))))
(for-range 0 3 (lambda (i) (plant (+ 200 (* 30 i)) (* g 60))))
(if (>= (said) 1) (text 160 34 "same soil, seeds, water" 'centre 'small))
(if (>= (said) 2) (text 160 215 "one thing different" 'centre 'small 'bold))
```

---

## The control group

The plants that do not get the thing being tested are the control
group. Here, the shade plants. You compare the others with them.

Without a control, you cannot tell. If sunny plants grow tall, would
they have grown tall anyway? The control answers that.

And choosing at random which plant goes in which group helps keep the
groups alike in the ways you did not think of.

```figure
(still
  (frame 30 60 120 100 'ink 1)
  (frame 170 60 120 100 'ink 1)
  (text 90 50 "test: sun" 'centre 'small)
  (text 230 50 "control: shade" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (arrow 150 110 170 110 'ink 1)
    (text 160 182 "compare" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (for-range 0 6
      (lambda (i)
        (let ((x (+ 50 (* 16 (modulo i 3)))) (y (+ 80 (* 30 (quotient i 3)))))
          (rect (+ x (if (< (modulo (* i 5) 6) 3) 0 140)) y 10 10 'plant))))
    (text 160 206 "picked at random" 'centre 'small 'bold)))
```

---

## A ship's surgeon

A famous early fair test was run at sea. In 1747, a ship's surgeon,
James Lind, took twelve sailors who were sick with scurvy.

They were kept in the same place, on the same basic food. Pairs got
different extra treatments.

The pair given oranges and lemons got better fastest.

```figure
(still (text 160 40 "Lind, 1747: 12 sailors" 'centre 'body 'bold))
(for-range 0 6
  (lambda (i)
    (let ((x (+ 50 (* 40 i))))
      (rect x 90 12 30 (if (and (>= (said) 2) (= i 4)) 'warm 'grey))
      (rect (+ x 16) 90 12 30 (if (and (>= (said) 2) (= i 4)) 'warm 'grey)))))
(if (>= (said) 1) (text 160 160 "same place, same food" 'centre 'small))
(if (>= (said) 2) (text 160 195 "oranges and lemons: best" 'centre 'small 'bold))
```

```sources
(source "Lind, J. (1753), A Treatise of the Scurvy")
```

---

## One change at a time

Here is a test that goes wrong. Ty wants to know if music helps him
study. He studies math with music, and history without.

He changed two things: the music and the subject. If he does better in
one, he cannot tell which change did it.

A fair test would keep the subject the same, and change only the music.

```figure
(still (text 160 40 "Ty's test" 'centre 'body 'bold))
(text 80 90 "music" 'centre 'small)
(text 240 90 "no music" 'centre 'small)
(text 80 115 "math" 'centre 'small)
(text 240 115 "history" 'centre 'small)
(if (>= (said) 1) (text 160 165 "2 things changed" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 200 "keep the subject the same" 'centre 'small))
```

---

## Lin's battery, slowly

Lin notices her phone battery seems to run down faster in the cold.
Her hypothesis: the cold makes it run down faster.

She uses two phones of the same model, both fully charged, doing the
same task.

One goes outside in the cold. The other stays indoors: the control.
Nothing else is different.

After the same time, she compares how much charge each has left.

```figure
(define (phone x lvl lab)
  (frame x 70 50 90 'ink 1.5)
  (rect (+ x 6) (- 154 (* 78 lvl)) 38 (* 78 lvl) 'grey)
  (text (+ x 25) 180 lab 'centre 'small))
(still (text 160 40 "same model, same task" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (phone 70 (if (>= (said) 3) 0.4 1) "cold")
    (phone 200 (if (>= (said) 3) 0.8 1) "indoors")))
(if (>= (said) 3) (text 160 120 "later" 'centre 'small))
(if (>= (said) 2) (text 225 200 "control" 'centre 'small 'bold))
```

---

## What a test can tell you

If the result goes against the hypothesis, it is dropped or changed.
That is the test doing its job.

If the result agrees, the hypothesis has survived a test. That makes it
stronger, but not proved forever. Others may test it again, in other
ways.

That is why science checks ideas instead of just believing them.

```figure
(still (th-node 160 50 130 "hypothesis"))
(arrow 160 64 160 90 'ink 1)
(th-node 160 104 100 "test")
(if (>= (said) 0)
  (begin
    (arrow 130 118 80 150 'ink 1)
    (text 80 170 "drop or change" 'centre 'small)))
(if (>= (said) 1)
  (begin
    (arrow 190 118 240 150 'ink 1)
    (text 240 170 "test again" 'centre 'small)))
(if (>= (said) 2) (text 160 210 "check, don't just believe" 'centre 'small 'bold))
```

---

## In short

Observe. Make a hypothesis that could be shown wrong. Then run a fair
test: change one thing, keep the rest the same, and compare with a
control group.

Next, you will practise spotting tests that are not fair.

```figure
(still
  (text 160 50 "observe" 'centre 'body 'bold)
  (arrow 160 58 160 76 'ink 1)
  (text 160 92 "hypothesis" 'centre 'body 'bold)
  (arrow 160 100 160 118 'ink 1)
  (text 160 134 "fair test" 'centre 'body 'bold)
  (arrow 160 142 160 160 'ink 1)
  (text 160 176 "compare with a control" 'centre 'body 'bold))
```
