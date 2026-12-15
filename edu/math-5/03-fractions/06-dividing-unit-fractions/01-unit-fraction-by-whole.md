# A unit fraction shared

```lesson
(objective "Divide a unit fraction by a whole number with a model, such as 1/3 shared by 4 people: (1/3) ÷ 4 = 1/12.")
(standards "5.NF.B.7a")
(minutes 25)
```

You can share a unit fraction among several people. That is dividing a
unit fraction by a whole number.

There is $1/3$ of a pan of cornbread left. 4 friends share it equally.
How much of the whole pan does each get?

Cut the $1/3$ into 4 equal parts. Do the same to the other thirds: the
whole pan is now $3 * 4 = 12$ equal parts. Each friend gets 1 of them.

$$ (1/3) ÷ 4 = 1/12 $$

```figure
(define cut (toggle 'cut "Cut" #f))
(frac-bar 0 3 1 'cool "1/3")
(if cut (frac-bar 1 12 1 'cool "1/12") (frac-bar 1 3 1 'grey))
(if cut (begin (line 152 72 152 110 'ink 3) (line 224 72 224 110 'ink 3)))
(caption (if cut "Each friend's share is 1 of 12 parts of the pan." "The 1/3 left, to share by 4"))
```

```check
(fraction
  (ask "Share" (math "1/2") "of a pizza equally among 3 people. What part of the whole pizza does each get?")
  (answer 1 6) (equivalent) (true "(1/2) ÷ 3 = 1/6")
  (wrong-if (3 2) "Sharing 1/2 makes smaller pieces, not 1 1/2 pizzas. Cut the half into 3: each is 1/6 of the pizza.")
  (wrong-if (1 3) "1/3 is each share of a whole pizza. They share only 1/2 of it, so each gets less. Cut each half into 3: 6 parts, so 1/6.")
  (hint "Cut each half into 3 equal parts.")
  (hint "How many parts in the whole pizza?"))
```

---

## Why the parts are twelfths

The answer names a part of the whole, not of the $1/3$. Each friend
gets $1/4$ of the $1/3$, and that is $1/12$ of the pan.

Cutting every third into 4 makes $3 * 4 = 12$ equal parts. So
$(1/b) ÷ n = 1/(b * n)$.

```check
(choice
  (ask "What is" (math "(1/5) ÷ 2") "?")
  (right "1/10 of the whole" (true "(1/5) ÷ 2 = 1/10"))
  (wrong "1/2"
    "1/2 is the share of the 1/5, not of the whole. Half of a fifth is 1/10 of the whole.")
  (wrong "2/5"
    "2/5 is bigger than 1/5. Sharing 1/5 between 2 gives each less than 1/5.")
  (hint "Cut every fifth into 2. How many parts in the whole?"))
```

---

## On a number line

$(1/4) ÷ 2$: the space from 0 to $1/4$, cut into 2 equal parts. Each
part is $1/8$.

```figure
(m5p3-line 30 290 120 1 8 'frac)
(nl-jump 0 0.125 'cool)
(nl-jump 0.125 0.25 'cool)
(text 30 75 "1/4 cut into 2 equal parts: each 1/8" 'left 'small)
```

```check
(fraction
  (ask "Find" (math "(1/4) ÷ 3") ".")
  (answer 1 12) (equivalent) (true "(1/4) ÷ 3 = 1/12")
  (wrong-if (3 4) "3/4 is bigger than 1/4. Sharing 1/4 by 3 makes smaller parts.")
  (wrong-if (1 7) "That adds 4 and 3. Cutting every fourth into 3 makes 4 x 3 = 12 parts.")
  (hint "Cut each fourth into 3."))
```

---

## Worked example

```example
(example
  (problem "6 children share 1/2 of a melon equally. What part of the melon does each get?")
  (step "Cut the 1/2 into 6 equal parts.")
  (step "Cut the other half the same way: 2 x 6 = 12 parts in the whole melon.")
  (step "Each child gets 1 part: (1/2) ÷ 6 = 1/12.")
  (answer "Each child gets 1/12 of the melon."))
```

```example
(example
  (problem "Find (1/6) ÷ 2.")
  (step "Cut every sixth into 2 equal parts.")
  (step (fraction (ask "How big is each part of the whole?") (answer 1 12) (equivalent) (true "(1/6) ÷ 2 = 1/12")
    (wrong-if (1 3) "1/3 is bigger than 1/6. Half of a sixth is smaller: 6 x 2 = 12 parts.")))
  (answer "(1/6) ÷ 2 = 1/12."))
```

---

## Practice

```check
(fraction
  (ask "Find" (math "(1/3) ÷ 2") ".")
  (answer 1 6) (equivalent) (true "(1/3) ÷ 2 = 1/6")
  (wrong-if (2 3) "2/3 is bigger than 1/3. Half of a third is smaller.")
  (hint "Cut each third into 2."))
```

```check
(fraction
  (ask "5 friends share" (math "1/4") "of a cake equally. What part of the whole cake does each get?")
  (answer 1 20) (equivalent) (true "(1/4) ÷ 5 = 1/20")
  (wrong-if (1 5) "1/5 is the part of the 1/4, not of the whole cake. 4 x 5 = 20 parts in the cake.")
  (wrong-if (5 4) "5/4 is more than a whole cake. They share only 1/4.")
  (hint "Cut every fourth into 5."))
```

---

```check
(fraction
  (ask "Find" (math "(1/8) ÷ 2") ".")
  (answer 1 16) (equivalent) (true "(1/8) ÷ 2 = 1/16")
  (wrong-if (1 4) "1/4 is bigger than 1/8. Half of an eighth is a sixteenth.")
  (hint "8 x 2 = ?"))
```

```check
(choice
  (ask "Which is greater:" (math "1/3") "or" (math "(1/3) ÷ 4") "?")
  (right "1/3" (true "1/3 > (1/3) ÷ 4"))
  (wrong "(1/3) ÷ 4"
    "Sharing 1/3 among 4 gives each a part of the 1/3. Each part is less than 1/3.")
  (wrong "They are equal"
    "Cutting 1/3 into 4 parts makes each part smaller than 1/3.")
  (hint "Is a share of 1/3 bigger or smaller than 1/3?"))
```

To divide a unit fraction by a whole number, cut each part into that
many equal parts: $(1/b) ÷ n = 1/(b * n)$.

# Lecture

## What is left

There is one third of a pan of cornbread left. The rest was eaten
yesterday.

Four friends want to share the third that is left. They want it to be
fair.

How much of the whole pan does each friend get?

```figure
(still
  (rect 120 50 160 100 'grey)
  (rect 40 50 80 100 'cool)
  (m5p3-cuts 40 50 240 100 3 'v 2)
  (frame 40 50 240 100 'ink 2)
  (text 80 170 "left: 1/3" 'centre 'small 'bold)
  (text 200 170 "eaten" 'centre 'small))
(if (>= (said) 1) (text 160 206 "4 friends share the 1/3" 'centre 'body))
(if (>= (said) 2) (text 160 230 "each gets what part of the pan?" 'centre 'small))
```

---

## Cut the third

Cut the third into four equal pieces, one for each friend.

Each friend gets one piece. Watch the pieces go to each friend in turn.

But how big is one piece? You need to name it as a part of the whole
pan.

```figure
(still
  (rect 120 50 160 100 'grey)
  (rect 40 50 80 100 'cool)
  (m5p3-cuts 40 50 240 100 3 'v 2)
  (m5p3-cuts 40 50 80 100 4 'h 1)
  (frame 40 50 240 100 'ink 2))
(define k (if (>= (said) 1) (modulo (floor (seconds)) 4) 0))
(rect 42 (+ 51 (* 25 k)) 76 23 'warm)
(if (>= (said) 1) (text 160 180 (string-append "friend " (fmt (+ k 1) 0)) 'centre 'body))
(if (>= (said) 2) (text 160 210 "1 piece is what part of the pan?" 'centre 'small 'bold))
```

---

## Twelve pieces

To name the piece, cut the other two thirds the same way.

Now the whole pan has twelve equal pieces.

Each friend's piece is one of the twelve. So each friend gets one
twelfth of the pan.

We write it like this: $(1/3) ÷ 4 = 1/12$.

```say
(say "We write it like this: one third divided by four equals one twelfth.")
```

```figure
(still
  (rect 40 50 80 100 'cool)
  (m5p3-cuts 40 50 240 100 3 'v 2)
  (frame 40 50 240 100 'ink 2))
(rect 42 51 76 23 'warm)
(if (>= (said) 0) (m5p3-cuts 40 50 240 100 4 'h 1))
(if (>= (said) 1)
  (for-range 0 12
    (lambda (n)
      (text (+ 80 (* 80 (floor (/ n 4)))) (+ 66 (* 25 (modulo n 4))) (fmt (+ n 1) 0) 'centre 'tiny))))
(if (>= (said) 2) (text 160 180 "each friend: 1/12 of the pan" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 212 "1/3 shared by 4 = 1/12" 'centre 'body))
```

---

## Why twelfths?

There were three thirds. Each third was cut into four. Three times four
is twelve pieces.

So the bottom numbers multiply. Three times four gives twelfths.

It works the same way every time. One fifth shared by two gives tenths.
One half shared by three gives sixths.

```figure
(still
  (frac-bar-at 40 30 240 28 12 1 'warm)
  (line 120 26 120 62 'ink 3)
  (line 200 26 200 62 'ink 3))
(if (>= (said) 0) (text 160 92 "3 thirds x 4 pieces = 12" 'centre 'body))
(if (>= (said) 1) (text 160 128 "3 x 4 = 12: twelfths" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 160 170 "1/5 shared by 2 = 1/10" 'centre 'body)
    (text 160 198 "1/2 shared by 3 = 1/6" 'centre 'body)))
```

---

## Two traps

Some people answer one fourth. But one fourth is a friend's part of the
third. It is not a part of the whole pan.

Others get a bigger number, like four thirds. But sharing makes each
piece smaller. Each share must be less than one third.

Look at the bars. One twelfth is much smaller than one third.

```figure
(still
  (frac-bar 0 3 1 'cool "1/3"))
(text 160 80 "1/4 is of the third, not the pan" 'centre 'small)
(if (>= (said) 1) (text 160 112 "sharing makes it smaller" 'centre 'small 'bold))
(if (>= (said) 2) (frac-bar 2 12 1 'warm "1/12"))
```

---

## On a number line

You can see it on a number line, too. Here is one fourth divided by two.

Find the space from zero to one fourth. Cut it into two equal hops.

Each hop is one eighth. So one fourth divided by two is one eighth.

```figure
(m5p3-line 30 290 120 1 8 'none)
(math 30 144 "0" 14)
(math (nl-x 0.25) 144 "1/4" 14)
(math (nl-x 0.5) 144 "1/2" 14)
(math 290 144 "1" 14)
(nl-mark 0.25 'warm)
(text (nl-x 0.25) 86 "1/4" 'centre 'small 'bold)
(if (>= (said) 1) (m5p3-hops 2 8 'cool))
(if (>= (said) 2) (text 160 200 "each hop: 1/8" 'centre 'body 'bold))
```

---

## One more, slowly

Six children share half a melon. What part of the melon does each child
get?

Cut the half into six equal pieces.

Cut the other half the same way. Two times six is twelve pieces in the
whole melon.

Each child gets one piece. That is one twelfth of the melon.

Check it. One twelfth is less than one half. Sharing made it smaller,
as it should.

```figure
(if (>= (said) 2)
  (frac-circle 160 100 70 12 6 'cool)
  (frac-circle 160 100 70 2 1 'cool))
(if (= (said) 1)
  (for-range 1 6
    (lambda (i)
      (let ((d (deg->rad (- 90 (* 30 i)))))
        (line 160 100 (+ 160 (* 70 (cos d))) (- 100 (* 70 (sin d))) 'ink 1)))))
(if (>= (said) 3)
  (begin
    (wedge 160 100 70 90 60 'warm)
    (ring 160 100 70 'ink 1.5)
    (text 160 196 "each child: 1/12" 'centre 'body 'bold)))
(if (>= (said) 4) (text 160 222 "1/12 is less than 1/2" 'centre 'small))
```

---

## Another way to see it

Here is another way to think about it. Sharing by four is the same as
taking one fourth.

So one third shared by four is one fourth of one third. And one fourth
of a third is one twelfth.

```figure
(still (text 160 70 "share by 4 = take 1/4" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 120 "1/3 shared by 4" 'centre 'body)
    (text 160 146 "= 1/4 of 1/3" 'centre 'body)
    (text 160 172 "= 1/12" 'centre 'body 'bold)))
```

---

## In short

When you share a unit fraction, cut each part into as many pieces as
there are people.

Name each share as a part of the whole. Multiply the bottom number by
the number of people.

Sharing makes the parts smaller. Next, you will try some yourself.

```figure
(still
  (rect 40 30 80 80 'cool)
  (m5p3-cuts 40 30 240 80 3 'v 2)
  (m5p3-cuts 40 30 240 80 4 'h 1)
  (frame 40 30 240 80 'ink 2))
(rect 42 31 76 18 'warm)
(if (>= (said) 1) (text 160 150 "1/3 shared by 4: 3 x 4 = 12" 'centre 'body))
(if (>= (said) 2) (text 160 186 "1/12: smaller than 1/3" 'centre 'body 'bold))
```
