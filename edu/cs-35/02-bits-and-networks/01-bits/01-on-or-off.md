# On or off

```lesson
(objective "Say what a bit is: one of two states, written 1 or 0.")
(minutes 15)
(keywords "bit")
```

A computer keeps everything as bits, and each bit is on or off.

Think of a light switch. It is on, or it is off. There is nothing in
between.

Inside a computer are millions of tiny switches. Each one holds one
**bit**: a thing that can be in just two states, on or off. We write
on as **1** and off as **0**.

Click the box under the lamp to switch it on and off.

```figure
(define on (toggle 'on "Switch on"))
(cs2-lamp 160 95 40 on)
(text 160 190 (if on "on: the bit is 1" "off: the bit is 0") 'centre 'big 'bold)
```

```sources
(source "Timeless Computing (Zeitlos docs, tc.md), Information: Bits")
```

```check
(number
  (ask "The lamp is on. Which number do we write for this bit?")
  (answer 1)
  (wrong-if 0 "0 is for off. A lamp that is on is written 1.")
  (hint "There are only two numbers: 1 and 0.")
  (hint "On is 1."))
```

---

## Two states

A bit has exactly two states. That is why it is written with just two
digits, 1 and 0.

Lots of things around you have two states, like a bit:

- a door is open or closed;
- a key on the keyboard is pressed or not pressed;
- a coin lands heads or tails.

```check
(choice
  (ask "Which of these has just two states, like a bit?")
  (right "A light switch: on or off")
  (wrong "A volume knob"
    "A knob can be turned a little, a lot or anywhere in between. That is many states, not two.")
  (wrong "A ruler"
    "A ruler has many marks, one for each length. A bit has only two states.")
  (hint "Look for the one with nothing in between."))
```

---

## A bit answers yes or no

One bit can answer one yes-or-no question. We can agree that 1 means
yes and 0 means no.

Is the key pressed? 1 for yes, 0 for no. Is the door open? 1 for yes,
0 for no.

```check
(choice
  (several)
  (ask "Which questions can one bit answer? Choose every one.")
  (right "Is the door open?")
  (right "Is the space key pressed?")
  (wrong "What color is the car?"
    "A car can be many colors: red, blue, white and more. One bit has only two states, so it cannot name them all.")
  (wrong "How many people are in the room?"
    "The answer could be 0, 1, 2, 3 or many more. One bit can only say yes or no.")
  (hint "One bit has two answers. Which questions have only yes or no?"))
```

---

## A row of bits

A computer uses many bits side by side. Each lamp below is one bit.
Under each lamp is its 1 or 0. Read them from left to right.

```figure
(cs2-lamps 90 3 5 80)
(caption "on, off, on")
```

```example
(example
  (problem "Write the bits of the lamps: on, off, on.")
  (step "The first lamp is on: 1.")
  (step "The second lamp is off: 0.")
  (step "The third lamp is on: 1.")
  (answer "The bits are 101."))
```

```example
(example
  (problem "Write the bits of the lamps: off, on, on.")
  (step "The first lamp is off: 0.")
  (step "The second lamp is on: 1.")
  (step (text (ask "Now write all three bits.")
    (accept "011")
    (wrong-if "100" "That swaps on and off. On is 1 and off is 0.")
    (wrong-if "110" "That is the lamps read from right to left. Start with the left lamp, which is off.")))
  (answer "The bits are 011."))
```

---

## Practice

```figure
(cs2-lamps 90 4 12 70)
```

```check
(text
  (ask "Write the bits of these 4 lamps, from left to right.")
  (accept "1100")
  (wrong-if "0011" "That swaps on and off, or reads from the right. The two lamps on the left are on: 1 and 1.")
  (wrong-if "11" "Every lamp is a bit, the ones that are off too. Write a 0 for each lamp that is off.")
  (hint "Write 1 for a lit lamp and 0 for a dark one.")
  (hint "The first two lamps are lit."))
```

---

```check
(choice
  (ask "A bit is 0. What does that tell you?")
  (right "It is off")
  (wrong "It is broken"
    "0 is not a mistake. It is one of the two states a bit can be in: off.")
  (wrong "It is half on"
    "A bit has nothing in between. It is on or off, so 0 means off.")
  (hint "1 is on. What is 0?"))
```

```check
(number
  (ask "How many states can one bit be in?")
  (answer 2)
  (wrong-if 1 "A bit is always in one state at a time, but it can be in either of 2: on or off.")
  (wrong-if 10 "We write numbers with 10 digits, but a bit uses only two of them: 1 and 0.")
  (hint "On, off ... anything else?"))
```

So: a bit is on or off, and we write it as 1 or 0.

# Lecture

## A light switch

Think of a light switch. You flip it, and the lamp is on. Flip it again, and the lamp is off.

There is nothing in between. The switch is never a little bit on.

```figure
(define on (= 0 (modulo (floor (/ (seconds) 1.5)) 2)))
(cs2-lamp 160 90 36 on)
(text 160 180 (if on "on" "off") 'centre 'big 'bold)
(if (>= (said) 1) (text 160 220 "nothing in between" 'centre 'body))
```

---

## Tiny switches

A computer is full of switches too. They are tiny, and there are millions of them.

Each tiny switch holds one bit. A bit is a thing that can be in just two states: on or off.

We write on as 1, and off as 0. So every bit is a 1 or a 0.

```figure
(for-range 0 48
  (lambda (k)
    (let ((i (modulo k 12)) (j (floor (/ k 12))))
      (if (= 1 (modulo (+ (* 3 i) (* 5 j) (floor (seconds))) 2))
          (rect (+ 46 (* 20 i)) (+ 30 (* 20 j)) 14 14 'ink)
          (frame (+ 46 (* 20 i)) (+ 30 (* 20 j)) 14 14 'ink 1)))))
(if (>= (said) 1) (text 160 140 "each one: one bit" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (rect 90 170 14 14 'ink)
    (text 112 183 "on = 1" 'body)
    (frame 190 170 14 14 'ink 1)
    (text 212 183 "off = 0" 'body)))
```

---

## Two states

A bit has exactly two states. That is why we need just two digits for it, 1 and 0.

Lots of things around you have two states, like a bit. A door is open or closed.

A key on the keyboard is pressed or not pressed. A coin lands heads or tails.

```figure
(still (text 160 30 "two states" 'centre 'big 'bold))
(if (>= (said) 1)
  (begin
    (text 40 80 "door" 'body 'bold)
    (text 140 80 "open" 'body)
    (text 230 80 "closed" 'body)))
(if (>= (said) 2)
  (begin
    (text 40 120 "key" 'body 'bold)
    (text 140 120 "pressed" 'body)
    (text 230 120 "not" 'body)
    (text 40 160 "coin" 'body 'bold)
    (text 140 160 "heads" 'body)
    (text 230 160 "tails" 'body)))
```

---

## Not like a knob

Not everything has two states. A volume knob can be turned a little, or a lot, or anywhere in between.

That is many states, not two. A switch is like a bit. A knob is not.

```figure
(define a (* 270 (/ (modulo (seconds) 4) 4)))
(ring 90 90 34 'ink 2)
(line 90 90 (+ 90 (* 30 (cos (deg->rad (- 225 a))))) (- 90 (* 30 (sin (deg->rad (- 225 a))))) 'ink 3)
(text 90 150 "knob" 'centre 'body 'bold)
(text 90 170 "many states" 'centre 'small)
(if (>= (said) 1)
  (begin
    (cs2-lamp 230 90 24 (= 0 (modulo (floor (/ (seconds) 1.5)) 2)))
    (text 230 150 "switch" 'centre 'body 'bold)
    (text 230 170 "two states: a bit" 'centre 'small)))
```

---

## Yes or no

One bit can answer one yes-or-no question. We just agree that 1 means yes, and 0 means no.

Is the door open? 1 for yes, 0 for no. Is the space key pressed? 1 for yes, 0 for no.

```figure
(still (text 160 40 "1 = yes     0 = no" 'centre 'big 'bold))
(define yes (= 0 (modulo (floor (/ (seconds) 2)) 2)))
(if (>= (said) 1)
  (begin
    (text 40 110 "Is the door open?" 'body)
    (text 280 110 (if yes "1" "0") 'right 'big 'bold)
    (text 40 160 "Is the key pressed?" 'body)
    (text 280 160 (if yes "0" "1") 'right 'big 'bold)))
```

---

## Too many answers

Some questions have more than two answers. What color is the car? It could be red, blue, white, or many more.

How many people are in the room? It could be 0, 1, 2, 3, or more.

One bit cannot answer these. It only has two states. Later you will see that many bits together can.

```figure
(still (cs2-lamp 160 60 20 #t))
(if (>= (said) 0) (text 160 120 "What color is the car?" 'centre 'body))
(if (>= (said) 1) (text 160 150 "How many people?" 'centre 'body))
(if (>= (said) 2) (text 160 200 "one bit: not enough" 'centre 'body 'bold))
```

---

## A row of bits

A computer uses many bits side by side. Here are three lamps. Each lamp is one bit.

Read them from left to right. The first is on: 1. The second is off: 0. The third is on: 1.

So the bits are 1, 0, 1.

```figure
(cs2-lamps 80 3 5 80)
(if (>= (said) 1) (arrow 80 160 240 160 'ink 1.5))
(if (>= (said) 2) (text 160 205 "1 0 1" 'centre 'big 'bold))
```

---

## Every lamp counts

Two mistakes are common here. The first is reading from the right. Always start with the left lamp.

The second is leaving out the lamps that are off. Every lamp is a bit. An off lamp is a 0, and you must write it.

These four lamps are 1, 1, 0, 0. Not just 1, 1.

```figure
(cs2-lamps 80 4 12 70)
(if (>= (said) 0) (text 55 30 "start here" 'centre 'small 'bold))
(if (>= (said) 1) (text 230 30 "these count too" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 210 "1 1 0 0" 'centre 'big 'bold))
```

---

## An example, slowly

Let's read some lamps together. They are: on, on, off, on.

The first lamp is on. That is 1. The second is on too. That is 1.

The third is off. That is 0. Do not skip it!

The fourth is on. That is 1. So the bits are 1, 1, 0, 1.

```figure
(define n (if (>= (said) 3) 4 (if (>= (said) 2) 3 (if (>= (said) 1) 2 0))))
(still
  (cs2-lamp 55 80 13 #t)
  (cs2-lamp 125 80 13 #t)
  (cs2-lamp 195 80 13 #f)
  (cs2-lamp 265 80 13 #t))
(if (>= n 1) (text 55 160 "1" 'centre 'big 'bold))
(if (>= n 2) (text 125 160 "1" 'centre 'big 'bold))
(if (>= n 3) (text 195 160 "0" 'centre 'big 'bold))
(if (>= n 4)
  (begin
    (text 265 160 "1" 'centre 'big 'bold)
    (text 160 214 "the bits: 1101" 'centre 'body 'bold)))
```

---

## In short

A bit is a thing with just two states: on or off.

We write on as 1, and off as 0. One bit can answer one yes-or-no question.

A computer keeps everything as bits, millions of them, side by side.

```figure
(define on (= 0 (modulo (floor (/ (seconds) 1.5)) 2)))
(cs2-lamp 160 70 26 on)
(text 160 140 (if on "on: 1" "off: 0") 'centre 'big 'bold)
(if (>= (said) 1) (text 160 180 "one bit: yes or no" 'centre 'body))
(if (>= (said) 2) (text 160 214 "everything is bits" 'centre 'body 'bold))
```
