# Negative numbers

```lesson
(objective "Read 8-bit signed numbers in two's complement.")
(standards "3A-DA-09")
(minutes 20)
(keywords "two's complement" "signed (number)" "unsigned (number)")
```

A row of bits has no minus sign of its own: it is only a pattern. To
hold negative numbers, nearly every computer uses one rule, called
**two's complement**: the most significant bit counts as negative.

In 8 bits, the leftmost place is worth -128 instead of +128. The other
places are worth what they always were.

```sources
(source "Timeless Computing (docs/tc.md), Information: Negative Numbers")
```

```check
(number
  (ask "In 8-bit two's complement, what is 1000 0000?")
  (answer -128)
  (wrong-if 128 "128 is what these bits mean with every place positive. In two's complement the leftmost place is worth -128.")
  (wrong-if 0 "The leftmost bit is 1, so its place counts: -128, and nothing else is added.")
  (hint "Only the leftmost bit is 1, and it is worth -128."))
```

---

## Signed and unsigned

Read with the leftmost place negative, a number is **signed**. Read
with every place positive, as before, it is **unsigned**. The bits are
the same; only the reading differs.

Move the slider: the same 8 bits, read both ways.

```figure
(define n (slider 'n 0 255 246 "Bits" 1))
(define s (if (>= n 128) (- n 256) n))
(sy1-bits 28 60 8 n 32 '("-128" "64" "32" "16" "8" "4" "2" "1"))
(text 160 130 (string-append "unsigned: " (fmt n 0)) 'centre 'body)
(text 160 165 (string-append "signed: " (fmt s 0)) 'centre 'big 'bold)
(caption "Signed: the leftmost bit is worth -128.")
```

```check
(number
  (ask "What is the largest signed 8-bit number?")
  (answer 127) (from "64 + 32 + 16 + 8 + 4 + 2 + 1")
  (wrong-if 255 "255 is the largest unsigned number. In a signed number a leftmost 1 makes it negative, so the largest is 0111 1111.")
  (wrong-if 128 "128 would need the leftmost bit, which is worth -128 when signed.")
  (hint "Keep the leftmost bit 0 and set all the others."))
```

---

## The range

So 8 bits hold 0 to 255 unsigned, or -128 to 127 signed. Both are 256
numbers. A signed number is negative exactly when its leftmost bit is
1.

```check
(choice
  (ask "Which of these signed 8-bit numbers is negative?")
  (right "1000 1111")
  (wrong "0111 1111"
    "Its leftmost bit is 0, so nothing negative is added: it is 127, the largest signed byte.")
  (wrong "0000 0001"
    "A 1 at the right end is worth +1. Only the leftmost bit carries the -128.")
  (hint "Look only at the leftmost bit."))
```

---

## Reading a negative number

Add the places as usual, with -128 for the leftmost one.

```example
(example
  (problem "Read 1111 0110 as a signed 8-bit number.")
  (step "The leftmost bit is worth -128.")
  (step "The other 1s are worth 64 + 32 + 16 + 4 + 2 = 118.")
  (step "-128 + 118 = -10.")
  (answer "1111 0110 is -10."))
```

```check
(number
  (ask "What is 1001 0000 as a signed 8-bit number?")
  (answer -112) (from "-128 + 16")
  (wrong-if 144 "That is the unsigned reading. Signed, the leftmost bit is worth -128.")
  (wrong-if -16 "That treats the leftmost bit as a minus sign in front of 16. In two's complement it is worth -128, and 16 is added to it.")
  (hint "-128 + 16."))
```

---

## Practice

```check
(number
  (ask "What is 1111 1111 as a signed 8-bit number?")
  (answer -1) (from "-128 + 127")
  (wrong-if 255 "That is the unsigned reading. Signed, the leftmost bit is worth -128, and the rest add up to 127.")
  (wrong-if -127 "That reads the leftmost bit as a minus sign. It is worth -128, and the other bits add 127 to it.")
  (hint "The seven other bits make 127."))
```

---

```check
(number
  (ask "A sensor sends one signed byte: 1110 1100. What number is that?")
  (answer -20) (from "-128 + 64 + 32 + 8 + 4")
  (wrong-if 236 "That is the unsigned reading. The sensor's number is signed.")
  (wrong-if -108 "That reads the leftmost bit as a minus sign. In two's complement it is worth -128.")
  (hint "-128 + 64 + 32 + 8 + 4."))
```

So: in two's complement the leftmost bit is worth minus its usual
value, and 8 bits hold -128 to 127.

# Lecture

## No minus sign

A thermometer outside on a winter night reads minus twenty. A computer
has to store that number somewhere.

But a row of bits has no minus sign. There are only wires, each high
or low. There is no third state for "negative".

So the minus has to live inside the pattern itself. This lecture is
about the rule nearly every computer uses for that.

```figure
(still
  (frame 40 40 24 130 'ink 1.5)
  (ring 52 186 14 'ink 1.5)
  (circle 52 186 11 'ink)
  (line 64 110 74 110 'ink 1)
  (text 78 114 "0" 'left 'tiny))
(define lv (+ 150 (* 4 (sin (seconds)))))
(rect 47 lv 10 (- 180 lv) 'ink)
(text 52 225 "-20" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (sy1-bits 120 90 8 0 22 #f)
    (text 210 140 "no place for a minus" 'centre 'small)))
(if (>= (said) 2) (text 210 60 "the pattern must carry it" 'centre 'small 'bold))
```

---

## Places, as usual

First, the ordinary way. Eight bits, and each place is worth twice the
one to its right: 1, 2, 4, and so on, up to 128 on the left.

To read a pattern, add up the places that hold a 1. 0000 1010 has a 1
in the 8 place and a 1 in the 2 place. That is ten.

Read this way, every place is positive. The smallest number is 0, and
the largest, all ones, is 255. This is called unsigned.

```figure
(define n (if (>= (said) 1) 10 (floor (modulo (* 9 (seconds)) 256))))
(sy1-bits 28 60 8 (if (>= (said) 2) 255 n) 32 #t)
(if (>= (said) 1)
  (if (< (said) 2) (text 160 140 "8 + 2 = 10" 'centre 'big 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 140 "all ones: 255" 'centre 'big 'bold)
    (text 160 175 "unsigned: 0 to 255" 'centre 'body)))
```

---

## One change

Two's complement makes one change. The leftmost place is worth minus
128, instead of plus 128. Every other place stays the same.

Now a 1 on the left pulls the total down by 128. The seven places to
its right can add back up to 127.

So 1000 0000 is minus 128, and nothing more.

And 1111 1111 is minus 128 plus 127: minus one.

```figure
(define labels '("-128" "64" "32" "16" "8" "4" "2" "1"))
(sy1-bits 28 70 8 (if (>= (said) 3) 255 128) 32 labels)
(frame 24 44 40 62 'warm 2)
(if (>= (said) 1) (text 160 150 "the other seven: up to 127" 'centre 'small))
(if (>= (said) 2)
  (text 160 190 (if (>= (said) 3) "-128 + 127 = -1" "1000 0000 = -128") 'centre 'big 'bold))
```

---

## Signed and unsigned

So the same 8 bits can be read two ways. With every place positive, a
number is unsigned. With the leftmost place negative, it is signed.

The bits do not change. Only the reading does. Watch the pattern count
upwards.

Up to 127, the two readings agree. Then the leftmost bit turns on, and
the signed reading jumps to minus 128 and climbs back toward zero.

```figure
(define n (if (>= (said) 1) (modulo (floor (* 12 (seconds))) 256) 246))
(define s (if (>= n 128) (- n 256) n))
(sy1-bits 28 50 8 n 32 '("-128" "64" "32" "16" "8" "4" "2" "1"))
(text 160 125 (string-append "unsigned: " (fmt n 0)) 'centre 'body)
(text 160 160 (string-append "signed: " (fmt s 0)) 'centre 'big 'bold)
(if (>= (said) 2)
  (text 160 210 (if (>= n 128) "leftmost bit on: negative" "leftmost bit off: they agree") 'centre 'small))
```

---

## The range

So 8 bits hold 0 to 255 unsigned, or minus 128 to 127 signed.

Both ranges have 256 numbers: the same 256 patterns, each given a
different meaning.

And there is a quick test. A signed number is negative exactly when its
leftmost bit is 1.

```figure
(still
  (line 30 80 290 80 'ink 1)
  (line 30 160 290 160 'ink 1))
(text 160 40 "unsigned" 'centre 'small 'bold)
(rect 160 74 130 12 'grey)
(rect 30 74 130 12 'grey)
(text 30 104 "0" 'centre 'tiny)
(text 160 104 "128" 'centre 'tiny)
(text 290 104 "255" 'centre 'tiny)
(if (>= (said) 0)
  (begin
    (text 160 135 "signed" 'centre 'small 'bold)
    (rect 30 154 130 12 'warm)
    (rect 160 154 130 12 'grey)
    (text 30 184 "-128" 'centre 'tiny)
    (text 160 184 "0" 'centre 'tiny)
    (text 290 184 "127" 'centre 'tiny)))
(if (>= (said) 1) (text 160 210 "256 patterns either way" 'centre 'small))
(if (>= (said) 2) (text 160 232 "leftmost 1: negative" 'centre 'small 'bold))
```

---

## Why this rule?

Why this rule, and not something simpler? Count down and see.

Start at 0000 0000, and take away one. Like a car's mileage counter
rolling backwards, every digit rolls over: 1111 1111. And that is
exactly minus one.

Take away one again: 1111 1110, minus two. Counting down past zero just
works.

That is the main reason. The same adding circuit works for signed and
unsigned numbers, so the computer does not need a second adder just for
negatives.

```figure
(define k (modulo (floor (/ (seconds) 1.2)) 7))
(define v (- 3 k))
(define p (if (< v 0) (+ v 256) v))
(sy1-bits 28 60 8 p 32 '("-128" "64" "32" "16" "8" "4" "2" "1"))
(if (>= (said) 1)
  (text 160 150 (string-append "signed: " (fmt v 0)) 'centre 'big 'bold))
(if (>= (said) 3) (text 160 205 "one adder for both readings" 'centre 'small 'bold))
```

---

## The usual slip

Here is the mistake people make. They read the leftmost bit as a minus
sign in front of the rest.

Take 1000 0001. Read with a minus sign in front, it looks like minus
one. But the leftmost place is worth minus 128, and the 1 at the right
adds 1. It is minus 127.

So never read the leftmost bit as a sign. Always add it as minus 128.

```figure
(sy1-bits 28 50 8 129 32 '("-128" "64" "32" "16" "8" "4" "2" "1"))
(if (>= (said) 1)
  (begin
    (text 160 130 "minus sign, then 1: -1" 'centre 'body)
    (line 70 126 250 126 'bad 2)
    (text 160 170 "-128 + 1 = -127" 'centre 'big 'bold)))
(if (>= (said) 2) (text 160 215 "leftmost: add -128" 'centre 'small 'bold))
```

---

## An example, slowly

Read 1100 1000 as a signed number.

The leftmost bit is 1, so first, minus 128.

The other ones are in the 64 place and the 8 place. Together, 72.

Minus 128 plus 72 is minus 56.

Does it make sense? The leftmost bit is 1, so it must be negative. And
it is between minus 128 and minus 1. Good.

```figure
(sy1-bits 28 50 8 200 32 '("-128" "64" "32" "16" "8" "4" "2" "1"))
(if (>= (said) 1) (text 160 120 "-128" 'centre 'body))
(if (>= (said) 2) (text 160 145 "64 + 8 = 72" 'centre 'body))
(if (>= (said) 3) (text 160 180 "-128 + 72 = -56" 'centre 'big 'bold))
(if (>= (said) 4) (text 160 220 "leftmost 1: negative. Good." 'centre 'small))
```

---

## Off the end

This rule shows up in every program. A sensor may send a temperature as
one signed byte. A game may store a speed that can be backwards.

And there is a trap. Add one to 127, the largest signed byte, and you
get 1000 0000: minus 128. The number has wrapped round to the most
negative one.

Programs that forget this can show strange results, such as a score
that suddenly turns negative. Programmers choose enough bits to stay
clear of the edge.

```figure
(text 70 50 "0111 1111" 'left 'body)
(text 200 50 "127" 'left 'body)
(text 50 75 "+" 'left 'body)
(text 70 75 "0000 0001" 'left 'body)
(text 200 75 "1" 'left 'body)
(line 60 85 240 85 'ink 1)
(if (>= (said) 1)
  (begin
    (text 70 108 "1000 0000" 'left 'body 'bold)
    (text 200 108 "-128" 'left 'body 'bold)))
(define a (* 2 pi (/ (modulo (seconds) 4) 4)))
(if (>= (said) 1)
  (begin
    (ring 160 175 40 'ink 1)
    (circle (+ 160 (* 40 (sin a))) (- 175 (* 40 (cos a))) 4 'warm)
    (text 160 130 "0" 'centre 'tiny)
    (text 154 230 "127" 'right 'tiny)
    (text 166 230 "-128" 'left 'tiny)))
(if (>= (said) 2) (text 240 180 "wraps" 'left 'small))
```

---

## In short

A row of bits has no minus sign, so negative numbers use a rule: two's
complement.

The leftmost place is worth minus its usual value. In 8 bits, that is
minus 128.

So 8 bits hold minus 128 to 127 signed, or 0 to 255 unsigned. The bits
are the same; only the reading differs.

Next, the practice: reading signed bytes yourself.

```figure
(define n (modulo (floor (* 5 (seconds))) 256))
(sy1-bits 28 60 8 n 32 '("-128" "64" "32" "16" "8" "4" "2" "1"))
(if (>= (said) 1) (text 160 140 "leftmost place: -128" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 160 175 "signed: -128 to 127" 'centre 'body)
    (text 160 198 "unsigned: 0 to 255" 'centre 'body)))
```
