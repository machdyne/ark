# The fisherman's knot

```lesson
(objective "Tie a fisherman's knot from two overhand knots to join two thin lines.")
(minutes 20)
(keywords "fisherman's knot")
```

The **fisherman's knot** joins two thin lines, like string or thin
cord. It is made of 2 overhand knots.

1. Lay the 2 lines side by side, the ends pointing opposite ways.
2. Tie an overhand knot in the end of line 1, **round line 2**.
3. Tie an overhand knot in the end of line 2, **round line 1**.

Move the slider to tie it.

```figure
(define s (slider 'step 1 3 1 "Step" 1))
(define a '(7 87 30 87 58 87 84 87 110 87 130 87 150 87 177 87 199 89 204 107 204 134 206 153 212 172 253 169 271 138 253 107 183 107 177 135 240 136 291 139))
(define b (kn-turn a))
(cond ((= s 1) (kn-rope '(10 87 250 87) 2) (kn-rope '(310 153 70 153) 2))
      ((= s 2) (kn-rope a 20) (kn-rope '(313 153 30 153) 2) (kn-over a 10) (kn-over a 11))
      (else (kn-rope a 20) (kn-rope b 20) (kn-over a 10) (kn-over a 11) (kn-over a 2) (kn-over b 10)))
(text 12 76 "line 1" 'left 'tiny)
(text 308 174 "line 2" 'right 'tiny)
(caption (list-ref '("1: the 2 lines side by side, ends opposite" "2: an overhand knot in line 1, round line 2" "3: and one in line 2, round line 1") (- s 1)))
```

```sources
(source "The Ashley Book of Knots, Clifford W. Ashley (Doubleday, 1944): the fisherman's knot")
```

```check
(choice
  (ask "What is a fisherman's knot made of?")
  (right "2 overhand knots, each tied round the other line")
  (wrong "2 figure-eight knots, one in each line"
    "The fisherman's knot uses the simplest knot of all, the overhand knot. Look at step 3 of the figure.")
  (wrong "1 overhand knot tied in both ends together"
    "There are 2 knots, one in each end. Each one is tied round the other line.")
  (hint "Move the slider to step 3 and count the knots."))
```

---

## Round the other line

Each overhand knot must go **round the other line**. Look at step 2:
line 2 passes right through the middle of the knot in line 1.

If each end has a knot only in itself, nothing holds the 2 lines
together.

```check
(choice
  (ask "Kim ties an overhand knot in the end of each line, but not round the other line. What happens when Kim pulls the lines?")
  (right "The lines slide apart: they are not joined")
  (wrong "The 2 knots lock together, as they should"
    "Each knot must go round the other line. Here each knot is only a stopper in its own end, so the lines slide apart.")
  (wrong "The knots jam and cannot be untied"
    "With no line through them, the 2 knots hold nothing. The lines just slide apart.")
  (hint "In the figure, what passes through the middle of each knot?"))
```

---

## Pull it together

Pull each short end to make its knot tight. Then pull the 2 lines
away from each other. Each knot slides along the other line, until the
2 knots meet in the middle and press together.

The 2 knots cannot slide past each other, so the join holds.

```check
(choice
  (ask "You pull the 2 lines apart. Where do the 2 overhand knots end up?")
  (right "Pressed against each other in the middle")
  (wrong "At the far ends of the lines"
    "Each knot slides along the other line toward the middle. They stop when they meet.")
  (wrong "One inside the other, as one knot"
    "The 2 knots stay 2 knots. They press against each other, side by side.")
  (hint "Each knot slides along the other line. Where do they meet?"))
```

---

## When to use it

The fisherman's knot is good for joining 2 thin lines of about the
same thickness, like string and thin cord.

In thick rope its 2 overhand knots make a big lump. And an overhand
knot can **jam** after a hard pull, so this knot can be hard to untie.
To join thick ropes, or a thin line to a thick one, use a sheet bend.

```check
(choice
  (ask "You join 2 thick ropes that you must untie again tomorrow. Is a fisherman's knot a good choice?")
  (right "No: a sheet bend suits thick rope better")
  (wrong "Yes: it is the best bend for every rope"
    "The fisherman's knot suits thin line. In thick rope it is a big lump, and its overhand knots can jam.")
  (wrong "Yes, if you tie the overhand knots very tight"
    "Tight overhand knots jam even more easily. For thick ropes, use a sheet bend.")
  (hint "Which knot from this course can jam after a hard pull?"))
```

---

## Practice

```check
(number
  (ask "How many overhand knots are in one fisherman's knot?")
  (answer 2)
  (wrong-if 1 "There is one knot in each line's end. With 2 lines, that makes 2 knots.")
  (hint "Each line's end has a knot of its own."))
```

```check
(choice
  (ask "What kind of knot is the fisherman's knot?")
  (right "A bend: it joins two lines")
  (wrong "A stopper: it makes a lump in one end"
    "It is made of 2 overhand knots, but each one is tied round the other line. Together they join the lines, so it is a bend.")
  (wrong "A hitch: it ties a line to a thing"
    "There is no post or ring here, only 2 lines tied to each other. That is a bend.")
  (hint "What does the knot do?"))
```

---

```check
(choice
  (ask "You tie the overhand knot in line 1 round line 2. What is the next step?")
  (right "Tie an overhand knot in line 2's end, round line 1")
  (wrong "Tie a second overhand knot in line 1's end"
    "Line 1 has its knot already. Now line 2's end needs one, tied round line 1.")
  (wrong "Pull the lines apart; one knot is enough"
    "With only one knot, line 2's end can slide straight out of it. The second knot, round line 1, makes the join.")
  (hint "Look at step 3 of the figure in the first step."))
```

So: the fisherman's knot is 2 overhand knots, each round the other
line, pulled together to join two thin lines.
