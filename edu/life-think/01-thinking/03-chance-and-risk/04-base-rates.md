# Base rates

```lesson
(objective "Use a base rate and a frequency tree to judge what a positive test means.")
(minutes 25)
(keywords "base rate" "false positive" "natural frequency")
```

You can work out what a "positive" test result really tells you.

The **base rate** is how common something is in the whole group before
you learn anything else. Suppose, in a made-up factory, 10 of every
1000 phones have a fault. The base rate of faults is 10 in 1000, or 1%.

```check
(number
  (ask "Suppose 5 of every 500 bikes in a made-up shop have a flat tire. What is the base rate, as a percent?")
  (answer 1) (unit "%") (from "5/500 * 100")
  (wrong-if 5 "5 is the count, not the rate. 5 out of 500 is 1 out of 100: 1%.")
  (hint "5 out of 500 is how many out of 100?"))
```

---

## Tests make mistakes

The factory tests every phone. The test flags 9 of the 10 faulty
phones. It also flags 50 of the 990 good phones by mistake. A result
that says "yes" when the true answer is "no" is a **false positive**.

The tree shows this with counts of phones, not percents. Counts like
these, "9 out of 59", are called **natural frequencies**, and they are
easier to reason with.

```figure
(line 160 36 80 78 'ink 1)
(line 160 36 240 78 'ink 1)
(line 80 102 40 148 'ink 1)
(line 80 102 120 148 'ink 1)
(line 240 102 200 148 'ink 1)
(line 240 102 280 148 'ink 1)
(th-node 160 24 96 "1000 phones")
(th-node 80 90 80 "10 faulty")
(th-node 240 90 80 "990 good")
(th-node 40 160 76 "9 flagged")
(th-node 120 160 76 "1 missed")
(th-node 200 160 76 "50 flagged")
(th-node 280 160 76 "940 pass")
(text 160 200 "flagged: 9 + 50 = 59 phones" 'centre 'small)
(caption "Made-up numbers.")
```

```sources
(source "Gigerenzer, G. (2002), Calculated Risks: How to Know When Numbers Deceive You")
```

```check
(number
  (ask "How many phones does the test flag in all?")
  (answer 59) (from "9 + 50")
  (wrong-if 9 "9 is only the faulty phones that were flagged. The 50 good phones flagged by mistake count too.")
  (hint "Add the 2 flagged boxes."))
```

---

## What does a flag mean?

Of the 59 flagged phones, only 9 are really faulty. So a flagged phone
is faulty with probability $9/59$: about 15%. Most flagged phones are
fine!

This surprises people, because the test catches 9 of 10 faults. But
faults are rare, and the good phones are so many that even a few
mistakes among them outnumber the real faults. Ignoring the base rate
is a common error.

```sources
(source "Kahneman, D. (2011), Thinking, Fast and Slow")
(source "Gigerenzer, G. (2002), Calculated Risks: How to Know When Numbers Deceive You")
```

```check
(choice
  (ask "A phone is flagged. Which is closest to the probability that it really is faulty?")
  (right "About 15%")
  (wrong "About 90%"
    "90% is how many faulty phones the test catches. But most flagged phones are good phones flagged by mistake: 9 of 59.")
  (wrong "About 1%"
    "1% is the base rate before the test. A flag does raise the chance, from 1% to 9 out of 59.")
  (hint "9 really faulty, out of 59 flagged."))
```

---

## Worked example

```example
(example
  (problem "Suppose, in a made-up school, 20 of 1000 students have a rare allergy. A quick test flags 18 of those 20, and 98 of the other 980. A student is flagged. What is the chance they have the allergy?")
  (step "Flagged with the allergy: 18. Flagged without: 98.")
  (step "Flagged in all: 18 + 98 = 116.")
  (step "Chance: 18/116, about 16%.")
  (answer "About 16%: most flagged students do not have the allergy."))
```

```example
(example
  (problem "Suppose 50 of 1000 apples are bruised. A machine flags 45 of the 50 bruised apples and 95 of the 950 good ones. How many apples are flagged in all?")
  (step "Flagged bruised: 45. Flagged good: 95.")
  (step (number (ask "Flagged in all?") (answer 140) (from "45 + 95")
    (wrong-if 45 "Count the good apples flagged by mistake too: 45 + 95.")))
  (answer "140 flagged, of which only 45 are bruised: about 32%."))
```

---

## Practice

```check
(number
  (ask "Suppose 10 of 1000 people have a made-up condition. A test flags all 10, and also 90 of the 990 others. How many of the flagged people have the condition, out of each 100 flagged?")
  (answer 10) (from "10 / (10 + 90) * 100")
  (wrong-if 100 "The test catches everyone with the condition, but it also flags 90 people without it. Only 10 of the 100 flagged have it.")
  (hint "Flagged in all: 10 + 90.")
  (hint "10 out of 100 flagged."))
```

---

```check
(choice
  (ask "Why does a rare condition give many false positives compared with true ones?")
  (right "There are so many people without it that even a small error rate flags many of them")
  (wrong "Tests for rare conditions are always badly made"
    "The test can be good. The number of people without the condition is so large that small mistakes add up.")
  (wrong "People with rare conditions are hard to find"
    "The test may find nearly all of them. The trouble is the many others it flags.")
  (hint "Compare the size of the 2 groups."))
```

So: start from the base rate, draw the tree in counts, and ask "out of
all the positives, how many are real?"

# Lecture

## A flagged phone

A factory tests every phone it makes. The test is good: it catches 9
out of every 10 faulty phones. All the numbers here are made up.

Your phone comes off the line, and the test flags it. How likely is it
that your phone is really faulty?

Many people guess about 90 percent. The true answer, as you will see, is
about 15 percent. Most flagged phones are fine. This lesson shows you
how that can be.

```figure
(still (frame 110 50 100 120 'ink 2))
(text 160 116 "FLAGGED" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 200 "really faulty?" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 60 110 "90%?" 'centre 'big)
    (text 260 110 "15%" 'centre 'big 'bold)))
```

---

## The base rate

Start with how common faults are. The base rate is how common
something is in the whole group, before you learn anything else.

Say 10 of every 1,000 phones have a fault. The base rate is 10 in
1,000, or 1 percent.

That is rare. Almost all the phones, 990 of every 1,000, are good. Keep
that in mind: it is the key to the whole puzzle.

```figure
(still (th-node 160 50 100 "1000 phones"))
(if (>= (said) 1)
  (begin
    (line 160 62 90 97 'ink 1) (line 160 62 230 97 'ink 1)
    (th-node 90 110 84 "10 faulty")
    (text 90 146 "1%" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (th-node 230 110 84 "990 good")
    (text 230 146 "99%" 'centre 'small 'bold)))
```

---

## The test's two mistakes

Now run the test on all 1,000 phones.

Of the 10 faulty phones, the test flags 9. It misses 1.

Of the 990 good phones, it wrongly flags 50. The other 940 pass. A
result that says "yes" when the true answer is "no" is called a false
positive.

So the test makes two kinds of mistake: it misses a real fault, or it
flags a good phone.

```figure
(define (tree st)
  (th-node 160 50 100 "1000 phones")
  (line 160 62 90 97 'ink 1) (line 160 62 230 97 'ink 1)
  (th-node 90 110 84 "10 faulty")
  (th-node 230 110 84 "990 good")
  (if (>= st 1)
    (begin
      (line 90 122 55 157 'ink 1) (line 90 122 125 157 'ink 1)
      (th-node 55 170 64 "9 flag") (th-node 125 170 64 "1 miss")))
  (if (>= st 2)
    (begin
      (line 230 122 195 157 'ink 1) (line 230 122 265 157 'ink 1)
      (th-node 195 170 64 "50 flag") (th-node 265 170 64 "940 pass"))))
(tree (said))
(if (>= (said) 2) (text 195 205 "false positives" 'centre 'small 'bold))
```

---

## Count the flags

Now look only at the flagged phones. There are 9 faulty ones that were
caught, and 50 good ones flagged by mistake. That is 59 flagged phones
in all.

Of those 59, only 9 are really faulty.

So a flagged phone is faulty with a chance of 9 in 59. That is about
15 percent. Most flagged phones, about 85 percent of them, are fine.

```figure
(still
  (th-node 160 50 100 "1000 phones")
  (line 160 62 90 97 'ink 1) (line 160 62 230 97 'ink 1)
  (th-node 90 110 84 "10 faulty")
  (th-node 230 110 84 "990 good")
  (line 90 122 55 157 'ink 1) (line 90 122 125 157 'ink 1)
  (line 230 122 195 157 'ink 1) (line 230 122 265 157 'ink 1)
  (th-node 125 170 64 "1 miss")
  (th-node 265 170 64 "940 pass"))
(th-node 55 170 64 "9 flag")
(th-node 195 170 64 "50 flag")
(frame 21 155 68 28 'warm 2)
(frame 161 155 68 28 'warm 2)
(text 160 200 "flagged: 9 + 50 = 59" 'centre 'small)
(if (>= (said) 2) (text 160 214 "9 in 59: about 15%" 'centre 'small 'bold))
```

---

## Why so low?

This surprises people, because the test catches 9 of 10 faults. How
can a flag mean so little?

The answer is the base rate. Faults are rare, and good phones are
everywhere. There are 99 good phones for every faulty one.

So even a small share of mistakes among the good phones adds up to a
big number. Fifty false flags easily outnumber nine real ones.

```figure
(still (text 160 40 "flagged phones" 'centre 'small))
(for-range 0 59
  (lambda (i)
    (let ((x (+ 44 (* 16 (modulo i 15))))
          (y (+ 60 (* 16 (quotient i 15)))))
      (if (< i 9)
        (rect x y 12 12 'bad)
        (frame x y 12 12 'ink 1)))))
(if (>= (said) 1) (text 160 150 "99 good for each faulty" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 180 "9 real, 50 false" 'centre 'body 'bold)))
```

---

## The base rate changes everything

To see the power of the base rate, change it. Keep a test that catches
9 in 10 faults and wrongly flags 5 in 100 good phones.

But now say half the phones are faulty: 500 of 1,000. The test flags
450 of them, and 25 of the 500 good ones.

Now a flag is faulty 450 times out of 475. That is about 95 percent.

The test is the same. Only the base rate changed, and the meaning of a
flag swung from about 15 percent to about 95.

```figure
(still (text 160 40 "the same test" 'centre 'small))
(if (>= (said) 1)
  (begin
    (th-node 90 90 100 "500 faulty")
    (th-node 230 90 100 "500 good")
    (text 90 126 "450 flagged" 'centre 'small)
    (text 230 126 "25 flagged" 'centre 'small)))
(if (>= (said) 2) (text 160 170 "450 in 475: about 95%" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 205 "base rate 1%: about 15%" 'centre 'small))
```

---

## One example, slowly

Let's take one slowly. In a made-up school, 20 of 1,000 students have a
rare allergy. A quick test flags 18 of those 20. It also flags 98 of
the other 980.

A student is flagged. First, count the flags: 18 with the allergy,
and 98 without. That is 116 in all.

Then take the real ones out of all the flags: 18 out of 116. That is
about 16 percent.

So most flagged students do not have the allergy.

```figure
(still (th-node 160 50 110 "1000 students"))
(line 160 62 90 97 'ink 1) (line 160 62 230 97 'ink 1)
(th-node 90 110 100 "20 allergy")
(th-node 230 110 100 "980 not")
(if (>= (said) 1)
  (begin
    (text 90 150 "18 flagged" 'centre 'small 'bold)
    (text 230 150 "98 flagged" 'centre 'small 'bold)
    (text 160 178 "116 flagged in all" 'centre 'small)))
(if (>= (said) 2) (text 160 205 "18 in 116: about 16%" 'centre 'body 'bold))
```

---

## Counts, not percents

Notice how we worked: in counts of things, not in percents. Counts
like "9 out of 59" are called natural frequencies.

The psychologist Gerd Gigerenzer has shown that people reason far
better with them.

Forgetting the base rate is a well-known error, called base-rate
neglect. Daniel Kahneman wrote about it.

```figure
(still (text 160 60 "9 out of 59" 'centre 'big 'bold))
(text 160 86 "natural frequencies" 'centre 'small)
(if (>= (said) 1) (text 160 130 "easier to reason with" 'centre 'small))
(if (>= (said) 2) (text 160 180 "base-rate neglect" 'centre 'body 'bold))
```

```sources
(source "Gigerenzer, Calculated Risks (2002)")
(source "Kahneman, Thinking, Fast and Slow (2011)")
```

---

## Out of all the positives

So when a test says "yes", do three things.

Start from the base rate: how common is it at all?

Draw the tree in counts: how many real cases are flagged, and how many
false ones?

Then ask: out of all the positives, how many are real?

Next, you will practise with trees of your own.

```figure
(still (text 160 40 "When a test says yes" 'centre 'small))
(if (>= (said) 1) (text 160 70 "1. the base rate" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 100 "2. a tree in counts" 'centre 'body 'bold))
(if (>= (said) 3)
  (begin
    (text 160 150 "3. real flags out of" 'centre 'body 'bold)
    (text 160 172 "all the flags" 'centre 'body 'bold)))
```
