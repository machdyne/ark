# Electric current

```lesson
(objective "Compute current as charge passing per second, in amperes, and tell the conventional direction from the electrons' direction.")
(standards "HSN-Q.A.1" "HSA-CED.A.4")
(minutes 20)
(keywords "electric current" "ampere" "conventional current")
```

You can work out how much charge flows each second, and say which way
the current points.

When charge flows along a wire, the **electric current** is how much
charge passes a point each second:

$$ I = q / t $$

$q$ is the charge in coulombs and $t$ the time in seconds. Current is
measured in **amperes** (A): 1 ampere is 1 coulomb per second.

```figure
(still
  (frame 20 90 280 40 'ink 1.5)
  (line 160 82 160 138 'ink 1)
  (text 160 76 "count here" 'centre 'small)
  (arrow 130 165 60 165 'ink 1.5) (text 95 180 "electrons" 'centre 'small)
  (arrow 190 165 260 165 'ink 2.5) (text 225 180 "current" 'centre 'small 'bold))
(define t (seconds))
(for-range 0 14
  (lambda (i)
    (let* ((u (- (+ (* i 20) (* 7 (modulo (* i 3) 5))) (* 18 t)))
           (x (+ 26 (- u (* 268 (floor (/ u 268)))))))
      (dot x (+ 100 (* 5 (modulo (* i 7) 5))) 'ink))))
(caption "Electrons drift left, drawn far faster than they really move.")
```

```sources
(source "OpenStax, Physics (2020), chapter 19, Electrical Circuits")
(source "Bureau International des Poids et Mesures, The International System of Units (SI Brochure), 9th edition (2019): the ampere")
```

```check
(number
  (ask "6 C of charge pass a point in a wire in 3 s. What is the current, in amperes?")
  (answer 2) (from "6 / 3") (unit "A")
  (wrong-if 18 "That multiplies. Current is charge per second: divide the coulombs by the seconds.")
  (wrong-if 0.5 "That divides the time by the charge. I = q / t: the charge goes on top.")
  (hint "I = q / t."))
```

---

## How much charge

Turn the formula around to find the charge that a current carries in a
time:

$$ q = I t $$

```check
(number
  (ask "A current of 0.5 A flows for 1 minute. How much charge passes, in coulombs?")
  (answer 30) (from "0.5 * 60") (unit "C")
  (wrong-if 0.5 "That uses 1 for the time. The time must be in seconds: 1 minute is 60 s.")
  (wrong-if 120 "That divides 60 by 0.5. The charge is q = I t: multiply.")
  (hint "Change 1 minute to seconds first.")
  (hint "q = 0.5 x 60."))
```

---

## How many electrons

One coulomb is the charge of a great many electrons:
$1 / (1.60 * 10^-19)$, which is about $6.25 * 10^18$. So a current of
1 A carries about $6.25 * 10^18$ electrons past each point every second.

```check
(choice
  (ask "About how many electrons pass a point each second in a wire carrying 2 A?")
  (right "About 1.25 x 10^19")
  (wrong "About 2"
    "2 A is 2 coulombs a second, not 2 electrons. Each coulomb is about 6.25 x 10^18 electrons.")
  (wrong "About 3.2 x 10^-19"
    "That is the charge of 2 electrons. You need the number of electrons in 2 C: 2 / (1.60 x 10^-19).")
  (hint "Each coulomb is about 6.25 x 10^18 electrons. How many coulombs pass each second?"))
```

---

## Which way?

Long before electrons were known, scientists chose to give a current
the direction a positive charge would flow: from the + end of a battery
to the - end. That direction is **conventional current**, and every
drawing in this course shows current that way.

In a metal wire, the charges that really move are electrons, which are
negative. They drift the opposite way, from - to +. Both describe the
same flow of charge.

```check
(choice
  (ask "In a wire, electrons drift to the left. Which way does the conventional current point?")
  (right "To the right")
  (wrong "To the left"
    "Conventional current is the direction positive charge would move. Electrons are negative, so the current points opposite to their drift.")
  (wrong "There is no current, since electrons are negative"
    "Moving negative charge is a current too. Its conventional direction is opposite to the electrons' motion.")
  (hint "Conventional current is the way a + charge would go."))
```

---

## Slow drift, fast effect

The electrons drift very slowly, usually well under a millimeter per
second. Yet a lamp lights the moment it is switched on. The wire is
already full of free electrons, and when the push starts they all start
moving at nearly the same time, like water in a full hose.

```sources
(source "OpenStax, Physics (2020), chapter 19, Electrical Circuits")
```

```check
(choice
  (ask "Why does a lamp at the end of a long wire light almost at once, although electrons drift slowly?")
  (right "Electrons all along the wire start moving at nearly the same time")
  (wrong "The electrons rush from the switch to the lamp very fast"
    "The electrons themselves drift at well under a millimeter per second. The ones already in the lamp start moving almost at once.")
  (wrong "The lamp stores electrons until the switch closes"
    "The lamp does not store electrons. The wire is full of free electrons everywhere, and they all start moving together.")
  (hint "Think of a hose already full of water."))
```

---

## A phone charger

```example
(example
  (problem "A charger supplies 2 A for 1 hour. How much charge does it deliver?")
  (step "Change the time to seconds: 1 hour = 60 x 60 = 3,600 s.")
  (step "q = I t = 2 x 3,600.")
  (answer "7,200 C."))
```

```example
(example
  (problem "A current of 1.5 A flows for 10 minutes. How much charge flows?")
  (step "Change the time to seconds: 10 x 60 = 600 s.")
  (step (number (ask "q = I t. How many coulombs?") (answer 900) (from "1.5 * 600")
          (wrong-if 15 "That uses 10 for the time. Use seconds: 600 s.")))
  (answer "900 C."))
```

---

## Practice

```check
(number
  (ask "A charge of 240 C flows through a heater in 20 s. What is the current, in amperes?")
  (answer 12) (from "240 / 20") (unit "A")
  (wrong-if 4800 "That multiplies. Current is charge per second: 240 / 20.")
  (hint "I = q / t."))
```

```check
(number
  (ask "A current of 0.2 A flows for 5 minutes. How much charge passes, in coulombs?")
  (answer 60) (from "0.2 * 5 * 60") (unit "C")
  (wrong-if 1 "That uses 5 for the time. 5 minutes is 300 s.")
  (hint "5 minutes = 300 s. Then q = I t."))
```

---

Current is charge per second, $I = q / t$, in amperes, and conventional
current points from + to -, opposite to the electrons' drift in a wire.

# Lecture

## Counting charge

Picture a wire with charge flowing along it. Stand at one point, and
count the charge going past.

The electric current is how much charge passes that point each second.

In symbols, $I = q / t$. q is the charge in coulombs, and t is the time
in seconds.

```say
(say "In symbols, I equals q over t. q is the charge in coulombs, and t is the time in seconds.")
```

```figure
(still
  (frame 20 90 280 40 'ink 1.5)
  (line 160 82 160 138 'ink 1)
  (text 160 76 "count here" 'centre 'small)
  (arrow 130 150 60 150 'ink 1.5)
  (text 95 165 "electrons" 'centre 'small))
(define t (seconds))
(for-range 0 14
  (lambda (i)
    (let* ((u (- (+ (* i 20) (* 7 (modulo (* i 3) 5))) (* 18 t)))
           (x (+ 26 (- u (* 268 (floor (/ u 268)))))))
      (dot x (+ 100 (* 5 (modulo (* i 7) 5))) 'ink))))
(if (>= (said) 1)
  (begin
    (arrow 190 150 260 150 'ink 2.5)
    (text 225 165 "current" 'centre 'small 'bold)
    (text 160 192 "current: charge per second" 'centre 'body 'bold)))
(if (>= (said) 2) (math 160 222 "I = q / t" 22))
```

---

## The ampere

Current is measured in amperes. One ampere is one coulomb passing each
second.

Say six coulombs pass in three seconds. Six over three is two amperes.

Two slips are easy. Multiplying gives eighteen. Turning the fraction
over gives one half. The charge goes on top.

```figure
(still
  (frame 20 90 280 40 'ink 1.5)
  (line 160 82 160 138 'ink 1))
(define t (seconds))
(define tt (min 3 (mc-mod t 5)))
(for-range 0 14
  (lambda (i)
    (let* ((u (+ (* i 20) (* 7 (modulo (* i 3) 5)) (* 18 t)))
           (x (+ 26 (- u (* 268 (floor (/ u 268)))))))
      (dot x (+ 100 (* 5 (modulo (* i 7) 5))) 'ink))))
(text 160 40 "1 A = 1 C each second" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 160 170 (string-append "t = " (fmt tt 1) " s     q = " (fmt (* 2 tt) 1) " C") 'centre 'body)
    (if (>= tt 3) (text 160 196 "I = 6 C / 3 s = 2 A" 'centre 'body 'bold))))
(if (>= (said) 2) (text 160 226 "not 6 x 3, not 3 / 6" 'centre 'small))
```

---

## A rate, like a river

Current is a rate, like the flow of a river. A river's flow says how
many liters pass a bridge each second.

So a big current is not the same as a lot of charge. A small current
for a long time can move more charge than a big one for a moment.

Half an ampere for one minute moves thirty coulombs. Ten amperes for
one second moves only ten.

```figure
(define t (seconds))
(if (= (said) 0)
  (begin
    (line 20 80 300 80 'ink 2)
    (line 20 160 300 160 'ink 2)
    (rect 150 60 20 120 'grey)
    (frame 150 60 20 120 'ink 1)
    (text 160 50 "bridge" 'centre 'small)
    (for-range 0 12
      (lambda (i)
        (let ((x (+ 20 (mc-mod (+ (* 40 t) (* 47 i)) 270))))
          (line x (+ 96 (* 11 (modulo i 5))) (+ x 10) (+ 96 (* 11 (modulo i 5))) 'cool 2))))
    (text 160 210 "liters per second" 'centre 'body 'bold)))
(if (>= (said) 1)
  (begin
    (text 160 50 "rate x time = amount" 'centre 'body 'bold)
    (text 20 100 "0.5 A for 60 s" 'small)
    (text 20 160 "10 A for 1 s" 'small)))
(if (>= (said) 2)
  (begin
    (rect 130 88 180 16 'warm)
    (frame 130 88 180 16 'ink 1)
    (text 300 124 "30 C" 'right 'small 'bold)
    (rect 130 148 60 16 'warm)
    (frame 130 148 60 16 'ink 1)
    (text 190 184 "10 C" 'right 'small 'bold)))
```

---

## A charger, slowly

Turn the formula around to find the charge: $q = I t$.

```say
(say "Turn the formula around to find the charge: q equals I times t.")
```

A phone charger supplies two amperes for one hour. First, change the
hour into seconds: sixty times sixty is three thousand six hundred.

Then two times three thousand six hundred is seven thousand two
hundred coulombs.

The time must be in seconds. Using one, for one hour, would give just
two coulombs, far too little.

```figure
(still
  (frame 240 90 44 80 'ink 2)
  (rect 252 98 20 56 'grey)
  (line 262 170 262 200 'ink 1.5)
  (rect 255 200 14 14 'ink))
(define f (mc-mod (* 0.25 (seconds)) 1))
(rect 254 (- 152 (* 52 f)) 16 (* 52 f) 'warm)
(math 110 40 "q = I t" 26)
(if (>= (said) 1) (text 16 90 "1 h = 60 x 60 = 3,600 s" 'small))
(if (>= (said) 2) (text 16 120 "q = 2 x 3,600 = 7,200 C" 'body 'bold))
(if (>= (said) 3) (text 16 154 "not 2 x 1 = 2 C" 'small))
```

---

## How many electrons

One coulomb is the charge of a great many electrons: one, divided by
one point six oh times ten to the minus nineteen.

That is about six point two five times ten to the eighteen. Roughly six
million million million.

So one ampere carries that many electrons past each point, every
second. Two amperes carry twice as many.

```figure
(text 160 30 "electrons in 1 C:" 'centre 'small)
(math 160 60 "1 / (1.60 * 10^-19)" 20)
(if (>= (said) 1) (text 160 110 "about 6.25 x 10^18" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 160 150 "1 A: 6.25 x 10^18 each second" 'centre 'small)
    (text 160 172 "2 A: 1.25 x 10^19 each second" 'centre 'small)))
(define t (seconds))
(for-range 0 20
  (lambda (i)
    (dot (+ 20 (mc-mod (+ (* 60 t) (* 29 i)) 280)) (+ 204 (* 4 (modulo (* 3 i) 5))) 'ink)))
```

---

## Which way?

Which way does a current point? Long before electrons were known,
scientists chose a direction: the way a positive charge would flow.

That is out of the plus end of a battery, round the circuit, and back
into the minus end. It is called conventional current.

But in a metal wire, the charges that really move are electrons, and
they are negative. They drift the other way, from minus to plus.

Both describe the same flow of charge. Negative charge moving one way
does what positive charge moving the other way would do.

```figure
(still
  (line 60 60 260 60 'ink 1.5)
  (line 260 60 260 108 'ink 1.5)
  (line 260 132 260 180 'ink 1.5)
  (line 260 180 60 180 'ink 1.5)
  (line 60 180 60 150 'ink 1.5)
  (line 60 60 60 90 'ink 1.5)
  (el-cell 60 90 150 "")
  (el-lamp 260 120 0.7))
(define t (seconds))
(if (>= (said) 1)
  (begin
    (for-range 0 4
      (lambda (k)
        (let* ((s (mc-mod (+ (* 30 t) (* 160 k)) 640))
               (a (el-loop-pt 60 60 200 120 s))
               (b (el-loop-pt 60 60 200 120 (+ s 14))))
          (arrow (car a) (cadr a) (car b) (cadr b) 'warm 3))))
    (text 160 112 "current: + to -" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (for-range 0 16
      (lambda (k)
        (let ((p (el-loop-pt 60 60 200 120 (- 640 (mc-mod (+ (* 8 t) (* 40 k)) 640)))))
          (dot (car p) (cadr p) 'ink))))
    (text 160 132 "electrons: - to +" 'centre 'small)))
(if (>= (said) 3) (text 160 220 "the same flow of charge" 'centre 'body 'bold))
```

---

## Slow drift, fast light

Here is a surprise. The electrons in a wire drift very slowly, usually
well under a millimeter per second.

Yet a lamp lights the moment you close the switch, even at the end of a
long wire.

The wire is already full of free electrons. When the push starts, they
all start moving at nearly the same time.

Think of a hose that is already full of water. Open the tap, and water
comes out of the far end at once, though no drop has crossed the whole
hose.

```figure
(still (frame 20 108 240 24 'ink 1.5))
(define t (seconds))
(define on (>= (said) 1))
(define drift (if on (* 2 t) 0))
(for-range 0 24
  (lambda (i)
    (dot (+ 26 (mc-mod (+ (* 10 i) drift) 230)) (+ 114 (* 4 (modulo (* 5 i) 4))) 'ink)))
(el-lamp 285 120 (if on 1 0))
(text 160 60 (if on "switch on: all move at once" "switch off") 'centre 'body 'bold)
(if (= (said) 0) (text 160 170 "drift: under 1 mm each second" 'centre 'small))
(if (>= (said) 3) (text 160 200 "like water in a full hose" 'centre 'small 'bold))
(caption "the electrons' drift is drawn far faster than it really is")
```

---

## In short

Current is charge per second: I equals q over t, in amperes.

One ampere is one coulomb each second, about six point two five times
ten to the eighteen electrons.

Conventional current points from plus to minus, opposite to the
electrons' drift in a wire. Now practice.

```figure
(math 160 50 "I = q / t" 28)
(if (>= (said) 1) (text 160 100 "1 A = 1 C/s = 6.25 x 10^18 e/s" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (frame 40 140 240 30 'ink 1.5)
    (arrow 120 186 200 186 'warm 3)
    (text 160 206 "current" 'centre 'small)
    (arrow 200 126 120 126 'ink 1.5)
    (text 160 118 "electrons" 'centre 'tiny)))
```

```sources
(source "Bureau International des Poids et Mesures, The International System of Units (SI Brochure), 9th edition (2019): the ampere")
```
