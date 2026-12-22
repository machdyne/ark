# Writing binary

```lesson
(objective "Write a decimal number in binary.")
(standards "3A-DA-09")
(minutes 20)
(keywords "most significant bit" "least significant bit")
```

To write a decimal number in binary, take away the largest place value
that fits, mark a 1 in that place, and repeat with what is left.

The rightmost bit, worth 1, is the **least significant bit**. The
leftmost is the **most significant bit**: it is worth the most.

```sources
(source "Timeless Computing (docs/tc.md), Information: Counting in Binary")
```

```check
(choice
  (ask "In the 8-bit number 1000 0000, which bit is 1?")
  (right "The most significant bit")
  (wrong "The least significant bit"
    "The least significant bit is the rightmost one, worth 1. Here it is the leftmost bit, worth 128, that is 1.")
  (hint "Is the 1 at the left end or the right end?"))
```

---

## Take away the largest place

```example
(example
  (problem "Write 75 in 8 bits.")
  (step "The places are 128, 64, 32, 16, 8, 4, 2, 1. 128 is too big, so that bit is 0.")
  (step "64 fits: 75 - 64 = 11. Mark a 1 in the 64 place.")
  (step "32 and 16 are too big for 11: 0 and 0.")
  (step "8 fits: 11 - 8 = 3. Mark a 1.")
  (step "4 is too big: 0. 2 fits: 3 - 2 = 1. Then 1 fits: 1 - 1 = 0.")
  (answer "75 is 0100 1011."))
```

Check your answer by reading it back: 64 + 8 + 2 + 1 = 75.

```check
(text
  (ask "Write 13 in 4 bits.")
  (accept "1101")
  (wrong-if "1011" "1011 is 8 + 2 + 1 = 11. For 13, take away 8, then 4 from the 5 that is left, then 1.")
  (wrong-if "13" "That is 13 in decimal. Write it with the place values 8, 4, 2, 1.")
  (hint "13 - 8 = 5, and 5 - 4 = 1. Which places did you use?"))
```

---

## Find the bits with the slider

Move the slider to a number and see which places it uses.

```figure
(define n (slider 'n 0 255 75 "Number" 1))
(sy1-bits 28 70 8 n 32 #t)
(text 160 150 (string-append (fmt n 0) " = " (sy1-bin n 8)) 'centre 'big 'bold)
(text 74 120 "most significant" 'centre 'tiny)
(text 252 120 "least significant" 'centre 'tiny)
(caption "Each number has exactly one pattern of bits.")
```

```check
(text
  (ask "Write 200 in 8 bits.")
  (accept "11001000") (accept "1100 1000")
  (wrong-if "11000100" "That is 128 + 64 + 4 = 196. After 128 and 64 you have 8 left: the 8 place.")
  (wrong-if "10011000" "That is 128 + 16 + 8 = 152. After taking away 128, 72 is left, and 64 fits.")
  (hint "200 - 128 = 72. 72 - 64 = 8. Which place is 8?"))
```

---

## Doubling and halving

Moving every bit one place to the left doubles a number, because each
bit is then worth twice as much. Moving every bit one place to the
right halves it, and the bit that falls off the end is lost.

```check
(text
  (ask "6 is 0000 0110. Move every bit one place left. What is the new pattern, in 8 bits?")
  (accept "00001100") (accept "0000 1100") (accept "1100")
  (wrong-if "00000011" "That moves the bits to the right, which halves 6 to 3. Moving left doubles it to 12.")
  (hint "Doubling 6 gives 12, which is 8 + 4."))
```

---

## Practice

```check
(text
  (ask "Write 100 in 8 bits.")
  (accept "01100100") (accept "0110 0100") (accept "1100100")
  (wrong-if "00100110" "Check by reading back: that is 32 + 4 + 2 = 38. For 100 use 64, then 32, then 4.")
  (hint "100 - 64 = 36. 36 - 32 = 4."))
```

---

```check
(number
  (ask "What is the largest number you can write in 6 bits?")
  (answer 63) (from "32 + 16 + 8 + 4 + 2 + 1")
  (wrong-if 64 "64 needs a seventh bit. With 6 bits all set you get 32 + 16 + 8 + 4 + 2 + 1.")
  (wrong-if 6 "That is the number of bits. Set all of them to 1 and add their places.")
  (hint "Set all 6 bits to 1 and add the places 32 down to 1."))
```

So: write a number in binary by taking away the largest place value
that fits, again and again, until nothing is left.

# Lecture

## The other way round

In the last lesson, you read binary: you added up the places that hold
a 1. Now you go the other way. You start with an ordinary number, like
seventy-five, and you write its bits.

It is a little like paying with coins. Say you had one coin of each
value: 128, 64, 32, 16, 8, 4, 2 and 1. Which coins make exactly 75?

The trick is to start with the biggest coin that fits, and work down.

```figure
(define use '(0 1 0 0 1 0 1 1))
(if (= (said) 0)
  (begin
    (text 160 60 "read: bits to a number" 'centre 'body)
    (text 160 100 "write: a number to bits" 'centre 'body 'bold)
    (text 160 150 "75 = ?" 'centre 'big 'bold)))
(if (>= (said) 1)
  (begin
    (text 160 44 "make 75" 'centre 'big 'bold)
    (for-range 0 8
      (lambda (k)
        (if (and (>= (said) 2) (= 1 (list-ref use k)))
            (circle (+ 41 (* 34 k)) 100 15 'accent))
        (ring (+ 41 (* 34 k)) 100 15 'ink 1.5)
        (text (+ 41 (* 34 k)) 104 (fmt (expt 2 (- 7 k)) 0) 'centre 'tiny)))))
(if (>= (said) 2)
  (begin
    (arrow 40 150 280 150 'ink 1.5)
    (text 160 175 "biggest first" 'centre 'small 'bold)
    (text 160 200 "64 + 8 + 2 + 1 = 75" 'centre 'small)))
```

---

## Seventy-five, slowly

Write 75 in eight bits. The places are 128, 64, 32, 16, 8, 4, 2 and 1.

Is 128 too big? Yes. So the 128 bit is 0.

64 fits. 75 take away 64 leaves 11. Mark a 1 in the 64 place.

32 and 16 are both too big for 11, so they get 0s. Then 8 fits: 11
take away 8 leaves 3.

4 is too big for 3, so it gets a 0. 2 fits, leaving 1. And 1 fits,
leaving nothing.

So 75 is zero one zero zero, one zero one one.

```figure
(define digs '(0 1 0 0 1 0 1 1))
(define (bx k) (+ 28 (* 32 k) (* 6 (floor (/ k 4)))))
(still
  (for-range 0 8
    (lambda (k)
      (frame (bx k) 80 32 32 'ink 1)
      (text (+ (bx k) 16) 72 (fmt (expt 2 (- 7 k)) 0) 'centre 'small))))
(define s (min 5 (said)))
(define shown (list-ref '(0 1 2 5 8 8) s))
(for-range 0 shown
  (lambda (k) (text (+ (bx k) 16) 102 (fmt (list-ref digs k) 0) 'centre 'body 'bold)))
(text 160 40 (list-ref '("eight places" "128 is too big: 0" "75 - 64 = 11" "11 - 8 = 3" "3 - 2 = 1, then 1 - 1 = 0" "nothing left") s) 'centre 'small)
(if (< s 5)
  (text 160 160 (string-append "left: " (fmt (list-ref '(75 75 11 3 0) s) 0)) 'centre 'body 'bold)
  (text 160 165 "75 = 0100 1011" 'centre 'big 'bold))
```

---

## Check by reading back

Always check your answer. Read it back, the way you learned in the
last lesson: add the places that hold a 1.

The 1s are under 64, 8, 2 and 1. 64 plus 8 is 72, plus 2 is 74, plus
1 is 75. It matches.

If it does not match, you skipped a place or used one twice. Reading
back takes a few seconds and catches both.

```figure
(still
  (sy1-bits 28 80 8 75 32 #t)
  (text 160 40 "add the places with a 1" 'centre 'small))
(if (>= (said) 1) (text 160 155 "64 + 8 + 2 + 1 = 75" 'centre 'big 'bold))
(if (>= (said) 2) (text 160 195 "no match? a place skipped or doubled" 'centre 'small))
```

---

## Why biggest first

Why start with the biggest place? Remember a neat fact: each place is
worth one more than all the places to its right put together.

So if 64 fits and you skip it, the smaller places can never make up
the gap. 32, 16, 8, 4, 2 and 1 together make only 63.

That means there is never a choice to make. Each number has exactly
one pattern of bits, and this method finds it.

```figure
(still
  (text 62 84 "64" 'right 'small)
  (rect 70 70 192 18 'grey)
  (frame 70 70 192 18 'ink 1)
  (text 160 40 "bars drawn to scale" 'centre 'tiny))
(if (>= (said) 1)
  (begin
    (text 62 120 "rest" 'right 'small)
    (for-each
      (lambda (s)
        (rect (car s) 106 (cadr s) 18 'accent)
        (frame (car s) 106 (cadr s) 18 'ink 1))
      '((70 96) (166 48) (214 24) (238 12) (250 6) (256 3)))
    (text 160 150 "32 + 16 + 8 + 4 + 2 + 1 = 63" 'centre 'small)
    (text 160 170 "one short of 64" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 205 "each number: exactly one pattern" 'centre 'small 'bold))
```

---

## The two ends

The two ends of a binary number have names. The rightmost bit, worth
1, is the least significant bit.

The leftmost bit is the most significant bit. In eight bits it is
worth 128: more than all the others together.

Change the least significant bit, and the number moves by just one.
Change the most significant bit, and it jumps by 128.

People often shorten these names to LSB and MSB.

```figure
(define f (= 1 (modulo (floor (/ (seconds) 1.2)) 2)))
(if (< (said) 2)
  (begin
    (sy1-bits 28 80 8 75 32 #f)
    (text 160 50 "75" 'centre 'big 'bold)
    (arrow 274 132 274 116 'ink 1.5)
    (text 252 148 "least significant" 'centre 'tiny)
    (if (>= (said) 1)
      (begin
        (arrow 44 132 44 116 'ink 1.5)
        (text 74 148 "most significant" 'centre 'tiny)))))
(if (>= (said) 2)
  (begin
    (sy1-bits 28 40 8 (if f 74 75) 32 #f)
    (text 160 94 (if f "LSB flipped: 74" "75") 'centre 'body 'bold)
    (sy1-bits 28 112 8 (if f 203 75) 32 #f)
    (text 160 166 (if f "MSB flipped: 203" "75") 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 205 "LSB: worth 1    MSB: worth 128" 'centre 'small))
```

---

## Doubling and halving

Now slide every bit one place to the left, and put a 0 in the empty
place on the right. Each 1 is now worth twice as much, so the number
doubles.

Six is zero zero zero zero, zero one one zero. Slide it left and you
get zero zero zero zero, one one zero zero: twelve.

Slide every bit to the right instead, and the number halves. The bit
that falls off the right end is lost. Thirteen slides to six: the
lost 1 was the half that did not fit.

Processors have instructions that slide bits just like this. It is a
quick way to double or halve.

```figure
(define r (>= (said) 2))
(sy1-bits 30 44 8 (if r 13 6) 28 #f)
(text 145 92 (if r "13" "6") 'centre 'body 'bold)
(sy1-bits 30 120 8 (if r 6 12) 28 #f)
(text 145 168 (if r "6" "12") 'centre 'body 'bold)
(if r
  (begin
    (arrow 162 76 190 116 'ink 1.5)
    (arrow 190 76 218 116 'ink 1.5)
    (arrow 246 76 266 110 'bad 1.5)
    (text 272 124 "lost" 'centre 'tiny))
  (begin
    (arrow 190 76 162 116 'ink 1.5)
    (arrow 218 76 190 116 'ink 1.5)))
(text 160 200
  (cond ((>= (said) 3) "a quick way to double or halve")
        (r "slide right: half")
        (else "slide left: double"))
  'centre 'small 'bold)
```

---

## Halve and keep the remainder

Here is a second method, built on halving. Divide the number by 2 and
write down the remainder, 0 or 1. Then halve what is left, again and
again, until you reach 0.

For 75: half of 75 is 37, remainder 1. Half of 37 is 18, remainder 1.
Half of 18 is 9, remainder 0.

Half of 9 is 4, remainder 1. Then 2, remainder 0. Then 1,
remainder 0. Last, half of 1 is 0, remainder 1.

Read the remainders from the bottom up: one zero zero one zero one
one. Put a 0 in front to fill eight bits, and it is the same answer as
before.

Why does it work? Each remainder says whether the number is odd, and
that is its rightmost bit. Halving then slides the next bit into that
place.

```figure
(define rows '((75 37 1) (37 18 1) (18 9 0) (9 4 1) (4 2 0) (2 1 0) (1 0 1)))
(text 160 34 (if (>= (said) 4) "remainder: odd or even = rightmost bit" "halve, keep the remainder") 'centre 'small 'bold)
(define n (cond ((>= (said) 2) 7) ((>= (said) 1) 3) (else 0)))
(for-range 0 n
  (lambda (k)
    (let ((r (list-ref rows k)) (y (+ 58 (* 18 k))))
      (text 70 y (string-append (fmt (car r) 0) " / 2 = " (fmt (cadr r) 0)) 'left 'small)
      (text 200 y "r" 'right 'small)
      (text 220 y (fmt (list-ref r 2) 0) 'centre 'body 'bold))))
(if (>= (said) 3)
  (begin
    (arrow 245 166 245 46 'ink 1.5)
    (text 160 200 "75 = 0100 1011" 'centre 'big 'bold)))
```

---

## The usual slips

The commonest slip is to skip a place. Write 13 in four bits. Some
people write one zero one one. Read it back: 8 plus 2 plus 1 is 11,
not 13.

Go in order instead. 13 take away 8 leaves 5. Then 4 fits, leaving
just 1. Then 2 does not fit, and 1 fits. So 13 is one one zero one.

The other slip is to stop too early. For 200, after 128 and 64 you
still have 8 left. So 200 is one one zero zero, one zero zero zero.

```figure
(still (text 160 40 "13 in 4 bits" 'centre 'body 'bold))
(text 160 74 "1011 = 8 + 2 + 1 = 11" 'centre 'small)
(line 80 70 240 70 'bad 2)
(if (>= (said) 1)
  (begin
    (text 160 108 "13 - 8 = 5,  5 - 4 = 1,  1 - 1 = 0" 'centre 'small)
    (text 160 132 "13 = 1101" 'centre 'body 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 172 "200 - 128 - 64 = 8: keep going" 'centre 'small)
    (text 160 198 "200 = 1100 1000" 'centre 'body 'bold)))
```

---

## When it does not fit

Sometimes the number does not fit. Try 300 in eight bits. Even all
eight 1s make only 255.

You need a ninth place, worth 256. 300 take away 256 leaves 44, which
is 32 plus 8 plus 4. So 300 is one, then zero zero one zero, then one
one zero zero.

Six bits stop at 63, and eight stop at 255. Before you write, check
that the number fits.

```figure
(define (b9 k) (+ 30 (* 28 k) (if (>= k 1) 6 0) (if (>= k 5) 6 0)))
(if (= (said) 0)
  (begin
    (sy1-bits 28 80 8 255 32 #t)
    (text 160 150 "1111 1111 = 255" 'centre 'big 'bold)
    (text 160 175 "300 does not fit" 'centre 'small)))
(if (>= (said) 1)
  (begin
    (for-range 0 9
      (lambda (k)
        (let ((one (= 1 (sy1-bit 300 (- 8 k)))))
          (if one (rect (+ (b9 k) 1) 81 26 26 'ink))
          (frame (b9 k) 80 28 28 'ink 1)
          (text (+ (b9 k) 14) 100 (if one "1" "0") 'centre 'body (if one 'paper 'ink))
          (text (+ (b9 k) 14) 74 (fmt (expt 2 (- 8 k)) 0) 'centre 'tiny))))
    (text 160 140 "256 + 32 + 8 + 4 = 300" 'centre 'small)
    (text 160 165 "300 = 1 0010 1100" 'centre 'big 'bold)))
(if (>= (said) 2) (text 160 205 "6 bits: up to 63    8 bits: up to 255" 'centre 'small))
```

---

## In short

To write a number in binary, take away the largest place that fits,
mark a 1, and repeat with what is left.

Or halve again and again, and read the remainders from the bottom up.

Check by reading back. The leftmost bit is the most significant, and
the rightmost is the least significant.

Next, the practice: writing numbers in binary yourself.

```figure
(define n (list-ref '(75 13 200 100) (modulo (floor (/ (seconds) 2.5)) 4)))
(sy1-bits 28 60 8 n 32 #t)
(text 160 130 (string-append (fmt n 0) " = " (sy1-bin n 8)) 'centre 'big 'bold)
(if (>= (said) 1) (text 160 165 "or: halve, read remainders upward" 'centre 'small))
(if (>= (said) 2) (text 160 195 "read it back to check" 'centre 'small 'bold))
```
