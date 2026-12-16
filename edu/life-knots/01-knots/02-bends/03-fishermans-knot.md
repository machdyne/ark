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

# Lecture

## Two thin lines

The fisherman's knot joins two thin lines, like string or thin cord. It
is a bend.

Here is the good news. It is made of two overhand knots, and you
already know how to tie those.

Its name comes from fishing. People have long used it to join two
fishing lines.

Let us tie one together, step by step.

```figure
(define a '(7 87 30 87 58 87 84 87 110 87 130 87 150 87 177 87 199 89 204 107 204 134 206 153 212 172 253 169 271 138 253 107 183 107 177 135 240 136 291 139))
(define b (kn-turn a))
(still (text 160 215 "the fisherman's knot" 'centre 'small 'bold))
(if (< (said) 1)
  (begin (kn-rope '(10 87 250 87) 2) (kn-rope '(310 153 70 153) 2))
  (begin
    (kn-rope a 20) (kn-rope b 20)
    (kn-over a 10) (kn-over a 11) (kn-over a 2) (kn-over b 10)))
```

---

## Side by side

Lay the two lines side by side. Let them overlap by about a hand's
length.

Point the ends opposite ways. The end of line 1 points right. The end
of line 2 points left.

Leave plenty of line at each end, so you have enough to tie with.

```figure
(still
  (kn-rope '(10 87 250 87) 2)
  (kn-rope '(310 153 70 153) 2)
  (text 22 60 "line 1" 'left 'tiny)
  (text 296 174 "line 2" 'right 'tiny)
  (line 70 120 250 120 'ink 1) (line 70 114 70 126 'ink 1) (line 250 114 250 126 'ink 1))
(text 160 114 "overlap" 'centre 'tiny)
(if (>= (said) 1)
  (begin
    (text 205 70 "end" 'centre 'tiny) (arrow 222 70 252 70 'ink 1)
    (text 115 176 "end" 'centre 'tiny) (arrow 98 172 68 172 'ink 1)))
```

---

## The first knot

Now take the end of line 1. Tie an overhand knot with it, round line 2.

Look closely. Line 2 runs right through the middle of the knot. The
knot is round it, not just in line 1.

Pull the end, so the knot is snug round line 2. It can still slide
along line 2.

```figure
(define a '(7 87 30 87 58 87 84 87 110 87 130 87 150 87 177 87 199 89 204 107 204 134 206 153 212 172 253 169 271 138 253 107 183 107 177 135 240 136 291 139))
(still
  (kn-rope a 20)
  (kn-rope '(313 153 30 153) 2)
  (kn-over a 10) (kn-over a 11)
  (text 22 60 "line 1" 'left 'tiny)
  (text 296 210 "line 2" 'right 'tiny))
(if (>= (said) 1)
  (begin
    (text 140 205 "line 2 runs through it" 'centre 'small)
    (arrow 224 194 226 162 'ink 1)))
(if (>= (said) 2) (text 160 40 "it can still slide along line 2" 'centre 'tiny))
```

---

## The second knot

Now do the same with line 2. Tie an overhand knot in its end, round
line 1.

The second knot is the first one, turned half round. Each knot holds
the other line.

Each one is a plain overhand knot, just like the stopper you learned:
a loop, then the end through it.

Now there are two knots, one in each end. Count them: one, two.

```figure
(define a '(7 87 30 87 58 87 84 87 110 87 130 87 150 87 177 87 199 89 204 107 204 134 206 153 212 172 253 169 271 138 253 107 183 107 177 135 240 136 291 139))
(define b (kn-turn a))
(still
  (kn-rope a 20) (kn-rope b 20)
  (kn-over a 10) (kn-over a 11) (kn-over a 2) (kn-over b 10)
  (text 22 60 "line 1" 'left 'tiny)
  (text 296 205 "line 2" 'right 'tiny))
(if (>= (said) 3)
  (begin
    (text 210 202 "knot 1" 'centre 'small 'bold)
    (text 100 46 "knot 2" 'centre 'small 'bold)))
```

---

## Round the other line

Here is the mistake to watch for. Each knot must go round the other
line.

Say you tie a knot in each end, but only in itself. Now each knot is
just a stopper.

Pull the lines, and they slide apart. Nothing holds them together.

```figure
(define (lump x y) (circle x y 11 'ink) (circle x y 7 'grey))
(define t (modulo (seconds) 4))
(define d (if (>= (said) 2) (* 70 (if (< t 2) (/ t 2) 1)) 0))
(still
  (text 22 90 "line 1" 'left 'tiny)
  (text 296 160 "line 2" 'right 'tiny)
  (text 160 50 "each knot must go round the other line" 'centre 'tiny))
(kn-rope (list 20 105 (- 200 d) 105) 2)
(lump (- 200 d) 105)
(kn-rope (list 300 135 (+ 120 d) 135) 2)
(lump (+ 120 d) 135)
(if (>= (said) 1) (text 160 190 "each knot is only a stopper" 'centre 'small))
(if (>= (said) 2) (text 160 214 "they slide apart" 'centre 'small 'bold))
```

---

## Pull it together

Now the right way. Pull each short end, so its knot is tight.

Then pull the two lines away from each other. Each knot slides along
the other line, toward the middle.

The two knots meet and press together. They cannot slide past each
other, so the join holds.

The harder you pull the lines, the harder the two knots press.

```figure
(define t (modulo (seconds) 4))
(define f (cond ((>= (said) 2) 1) ((>= (said) 1) (if (< t 2.5) (/ t 2.5) 1)) (else 0)))
(define k1 (- 230 (* 58 f)))
(define k2 (+ 90 (* 58 f)))
(still
  (text 22 98 "line 1" 'left 'tiny)
  (text 296 150 "line 2" 'right 'tiny))
(kn-rope (list 20 113 k1 113) 2)
(kn-rope (list 300 127 k2 127) 2)
(circle k1 120 13 'ink) (circle k1 120 9 'grey)
(circle k2 120 13 'ink) (circle k2 120 9 'grey)
(if (>= (said) 1)
  (begin (arrow 60 170 25 170 'ink 1.2) (arrow 260 170 295 170 'ink 1.2)))
(if (>= (said) 2) (text 160 75 "they meet and press together" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 200 "pull harder: they press harder" 'centre 'tiny))
```

---

## When to use it

Use the fisherman's knot for thin lines of about the same thickness.
String, thin cord and fishing line are good.

In thick rope, the two overhand knots make a big lump.

And remember that an overhand knot can jam after a hard pull. So this
knot can be very hard to untie.

To join thick ropes, or a thin line to a thick rope, use a sheet bend
instead.

```figure
(still (text 160 40 "Which bend?" 'centre 'body 'bold))
(text 40 78 "thin lines, the same size:" 'left 'small)
(text 60 96 "fisherman's knot" 'left 'small 'bold)
(if (>= (said) 1) (text 40 128 "thick rope: a big lump" 'left 'small))
(if (>= (said) 2) (text 40 148 "and it can jam" 'left 'small))
(if (>= (said) 3)
  (begin
    (text 40 182 "thick, or thin to thick:" 'left 'small)
    (text 60 200 "sheet bend" 'left 'small 'bold)))
```

---

## The fisherman's knot

So: lay the lines side by side, ends opposite. Tie an overhand knot in
each end, round the other line.

Pull the lines apart, and the two knots slide together and lock.

It is a bend for thin lines. For thick rope, use a sheet bend.

```figure
(define a '(7 87 30 87 58 87 84 87 110 87 130 87 150 87 177 87 199 89 204 107 204 134 206 153 212 172 253 169 271 138 253 107 183 107 177 135 240 136 291 139))
(define b (kn-turn a))
(still
  (kn-rope a 20) (kn-rope b 20)
  (kn-over a 10) (kn-over a 11) (kn-over a 2) (kn-over b 10)
  (text 160 215 "two overhand knots, each round the other line" 'centre 'tiny))
```

```sources
(source "The Ashley Book of Knots, Clifford W. Ashley (Doubleday, 1944): the fisherman's knot, for joining fishing lines")
```
