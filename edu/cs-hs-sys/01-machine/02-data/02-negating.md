# Negating and subtracting

```lesson
(objective "Negate a number by inverting and adding 1, and subtract by adding.")
(standards "3A-DA-09")
(minutes 20)
(keywords "negate")
```

To **negate** a number is to change its sign: 10 becomes -10, and -10
becomes 10. In two's complement you negate a number in two moves: turn
over every bit (each 0 becomes 1 and each 1 becomes 0), then add 1.

```sources
(source "Timeless Computing (docs/tc.md), Information: Negative Numbers")
```

```example
(example
  (problem "Write -20 in 8 bits.")
  (step "20 is 0001 0100.")
  (step "Turn over every bit: 1110 1011.")
  (step "Add 1: 1110 1100.")
  (step "Check: -128 + 64 + 32 + 8 + 4 = -20.")
  (answer "-20 is 1110 1100."))
```

```check
(text
  (ask "Write -1 in 8-bit two's complement.")
  (accept "11111111") (accept "1111 1111")
  (wrong-if "10000001" "That puts a sign bit in front of 1, but two's complement does not work that way: 1000 0001 is -128 + 1 = -127.")
  (wrong-if "11111110" "That is 0000 0001 turned over, which is -2. You still need to add 1.")
  (hint "1 is 0000 0001. Turn over every bit, then add 1."))
```

---

## It works both ways

Negating twice gives back the number you started with. Turn over the
bits of -20, 1110 1100, and you get 0001 0011. Add 1 and you get 0001
0100, which is 20 again.

```check
(text
  (ask "Write -100 in 8 bits. (100 is 0110 0100.)")
  (accept "10011100") (accept "1001 1100")
  (wrong-if "10011011" "That is 100 turned over, which is -101. Add 1 to finish.")
  (wrong-if "11100100" "That only sets the leftmost bit. That reads as -128 + 100 = -28. Turn over every bit, then add 1.")
  (hint "Turned over: 1001 1011. Now add 1."))
```

---

## Subtracting is adding

The great strength of two's complement: the same adding circuit works
for negative numbers. To work out 9 - 4, the computer adds 9 and -4.

```example
(example
  (problem "Work out 9 - 4 in 8 bits by adding.")
  (step "9 is 0000 1001. -4 is 1111 1100.")
  (step "0000 1001 + 1111 1100 = 1 0000 0101.")
  (step "The ninth bit does not fit in 8 bits and is dropped: 0000 0101.")
  (answer "0000 0101, which is 5."))
```

```sources
(source "Timeless Computing (docs/tc.md), Digital Logic: Combinational Circuits (an adder that subtracts)")
```

```check
(choice
  (ask "Why do computers use two's complement for negative numbers?")
  (right "The same adding circuit works for negative numbers too")
  (wrong "It lets a byte hold larger numbers"
    "A byte still has 256 patterns. Two's complement only moves half of them below zero: -128 to 127.")
  (wrong "It is the only possible way to show a minus sign in bits"
    "There are other ways, such as using one bit only as a sign. Two's complement wins because adding and subtracting need no special case.")
  (hint "Think about what 9 - 4 turned into."))
```

---

## 32 bits

The rule is the same for any number of bits. In a 32-bit word, -1 is
32 ones, which is 0xFFFF_FFFF in hex. Zeitlos's processor works on
32-bit words, so this is how it holds negative numbers.

```check
(text
  (ask "Write -2 as a 32-bit word in hex.")
  (accept "FFFFFFFE") (accept "0xFFFFFFFE") (accept "FFFF_FFFE") (accept "0xFFFF_FFFE")
  (wrong-if "80000002" "That puts a sign bit in front of 2. In two's complement, -2 is one less than -1: all ones except the last bit.")
  (wrong-if "FFFFFFFD" "That is 2 turned over, which is -3. Add 1 to finish.")
  (hint "-1 is 0xFFFF_FFFF. -2 is one less than that."))
```

---

## Practice

```check
(number
  (ask "In 8 bits, a program adds 0000 0011 and 1111 1011 and keeps the 8-bit result. What signed number is it?")
  (answer -2) (from "3 + (-5)")
  (wrong-if 254 "That is the unsigned reading of 1111 1110. As a signed number it is -2.")
  (wrong-if 8 "1111 1011 is not 5: its leftmost bit is 1, so it is negative. It is -5, and 3 + (-5) = -2.")
  (hint "1111 1011 is -5. What is 3 + (-5)?"))
```

So: to negate, turn over every bit and add 1; to subtract, add the
negated number.

# Lecture

## Changing the sign

To negate a number is to change its sign. Twenty becomes minus twenty,
and minus twenty becomes twenty.

In the last lesson you read negative numbers in two's complement. Now
you will make them, with a recipe of just two moves.

First, turn over every bit: each 0 becomes a 1, and each 1 becomes
a 0. Then add one.

```figure
(still
  (line 40 100 280 100 'ink 1)
  (for-range 0 7
    (lambda (k)
      (line (+ 40 (* 40 k)) 95 (+ 40 (* 40 k)) 105 'ink 1)
      (text (+ 40 (* 40 k)) 124 (fmt (* 10 (- k 3)) 0) 'centre 'small))))
(circle 240 100 5 'ink)
(path (sy1-qb 236 92 160 30 84 92) 'ink 1.5)
(circle 80 100 5 'warm)
(text 160 48 "negate" 'centre 'small 'bold)
(if (>= (said) 2)
  (begin
    (text 160 170 "turn over every bit" 'centre 'body 'bold)
    (text 160 200 "then add 1" 'centre 'body 'bold)))
```

---

## Why it works

Why does this recipe work? Put twenty beside its turned-over copy. In
every place, one of them has a 1 and the other has a 0.

So when you add them, nothing carries. Every place gets a 1, and you
saw in the last lesson that all ones is minus one.

So a number plus its turned-over copy is minus one. The copy is minus
the number, and then one less. Adding one puts that right.

```figure
(define c (modulo (floor (* 2 (seconds))) 8))
(still
  (text 70 60 "0001 0100" 'left 'body)
  (text 190 60 "20" 'left 'small)
  (text 52 88 "+" 'left 'body)
  (text 70 88 "1110 1011" 'left 'body)
  (text 190 88 "turned over" 'left 'small)
  (line 64 98 160 98 'ink 1))
(if (= (said) 0)
  (frame (+ 69 (* 9 (+ c (floor (/ c 4))))) 44 11 50 'warm 2))
(if (>= (said) 1)
  (begin
    (text 70 120 "1111 1111" 'left 'body 'bold)
    (text 190 120 "= -1" 'left 'small 'bold)
    (text 160 150 "no carries" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 178 "turned over = -20 - 1 = -21" 'centre 'small)
    (text 160 205 "add 1: -20" 'centre 'body 'bold)))
```

---

## An example, slowly

Write minus twenty in eight bits. Start with twenty: 0001 0100, which
is sixteen plus four.

Turn over every bit. Each 0 becomes a 1 and each 1 becomes a 0:
that gives 1110 1011.

Add one. The last bit is a 1, so it becomes 0 and carries one place to
the left. That gives 1110 1100.

Check it with the rule from the last lesson: minus 128, plus 64, 32, 8
and 4. That is minus twenty.

```figure
(still
  (text 100 60 "0001 0100" 'left 'body)
  (text 210 60 "20" 'left 'small))
(if (>= (said) 1)
  (begin
    (text 100 95 "1110 1011" 'left 'body)
    (text 210 95 "turned over" 'left 'small)))
(if (>= (said) 2)
  (begin
    (text 80 125 "+" 'left 'body)
    (text 172 125 "1" 'left 'body)
    (line 96 135 190 135 'ink 1)
    (text 100 157 "1110 1100" 'left 'body 'bold)
    (text 210 157 "-20" 'left 'small 'bold)))
(if (>= (said) 3) (text 160 200 "-128 + 64 + 32 + 8 + 4 = -20" 'centre 'small))
```

---

## Minus one

Now minus one. One is 0000 0001.

Turn it over: 1111 1110. Stop here and you make a common slip, because
this pattern is minus two, not minus one.

Add the one: 1111 1111. All ones is minus one, just as the last lesson
found.

```figure
(still
  (text 100 60 "0000 0001" 'left 'body)
  (text 210 60 "1" 'left 'small))
(if (>= (said) 1)
  (begin
    (text 100 100 "1111 1110" 'left 'body)
    (text 210 100 "-2: not yet!" 'left 'small)))
(if (>= (said) 2)
  (begin
    (text 80 130 "+" 'left 'body)
    (text 172 130 "1" 'left 'body)
    (line 96 140 190 140 'ink 1)
    (text 100 162 "1111 1111" 'left 'body 'bold)
    (text 210 162 "-1" 'left 'small 'bold)))
```

---

## There and back

Negate twice and you are back where you started. Take minus twenty:
that is 1110 1100.

Turn it over: 0001 0011. Add one: 0001 0100. That is twenty again.

So the same two moves work in both directions. There is no separate
recipe for making a negative number positive.

```figure
(still
  (text 100 60 "1110 1100" 'left 'body)
  (text 210 60 "-20" 'left 'small))
(if (>= (said) 1)
  (begin
    (text 100 95 "0001 0011" 'left 'body)
    (text 210 95 "turned over" 'left 'small)
    (text 100 130 "0001 0100" 'left 'body 'bold)
    (text 210 130 "add 1: 20" 'left 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 160 185 (if (= 0 (modulo (floor (/ (seconds) 1.5)) 2)) "20  ->  -20" "-20  ->  20") 'centre 'big 'bold)
    (text 160 210 "the same two moves" 'centre 'small)))
```

---

## Two odd cases

Try zero. Turned over, 0000 0000 is all ones. Adding one carries all
the way along and out of the eighth place: a one, then eight zeros.

That ninth bit does not fit in eight bits, so it is dropped. Minus zero
is zero, as it should be.

Now try minus 128, which is 1000 0000. Turned over, it is 0111 1111.
Add one, and you get 1000 0000 again.

Eight bits have no plus 128, so minus 128 has no partner. It is the one
number the recipe cannot negate.

```figure
(if (< (said) 2)
  (begin
    (text 110 60 "0000 0000" 'left 'body)
    (text 110 90 "1111 1111" 'left 'body)
    (text 84 120 "+" 'left 'body)
    (text 182 120 "1" 'left 'body)
    (line 90 130 200 130 'ink 1)
    (text 92 152 "1 0000 0000" 'left 'body 'bold)))
(if (= (said) 1)
  (begin
    (line 88 147 104 147 'bad 2)
    (text 160 190 "the ninth bit is dropped: 0" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 110 60 "1000 0000" 'left 'body)
    (text 220 60 "-128" 'left 'small)
    (text 110 90 "0111 1111" 'left 'body)
    (text 220 90 "127" 'left 'small)
    (text 84 120 "+" 'left 'body)
    (text 182 120 "1" 'left 'body)
    (line 90 130 200 130 'ink 1)
    (text 110 152 "1000 0000" 'left 'body 'bold)
    (text 220 152 "-128" 'left 'small 'bold)))
(if (>= (said) 3) (text 160 195 "no +128 in eight bits" 'centre 'small 'bold))
```

---

## Subtracting is adding

Here is the real prize. To work out nine minus four, the computer adds
nine and minus four.

Nine is 0000 1001. Minus four is 1111 1100.

Add them, column by column. The carries run all the way out to a ninth
bit: 1 0000 0101.

Drop the ninth bit, as before. What is left, 0000 0101, is five.

So one adding circuit does both jobs. Subtracting is adding the
negated number.

```figure
(still
  (text 220 50 "9 - 4" 'left 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 110 70 "0000 1001" 'left 'body)
    (text 220 70 "9" 'left 'small)
    (text 90 98 "+" 'left 'body)
    (text 110 98 "1111 1100" 'left 'body)
    (text 220 98 "-4" 'left 'small)
    (line 88 108 200 108 'ink 1)))
(if (>= (said) 2) (text 92 132 "1 0000 0101" 'left 'body 'bold))
(if (>= (said) 3)
  (begin
    (line 90 127 103 127 'bad 2)
    (text 220 132 "5" 'left 'small 'bold)))
(if (>= (said) 4) (text 160 190 "9 - 4 = 9 + (-4) = 5" 'centre 'body 'bold))
```

---

## The usual slip

A common slip is to treat the leftmost bit as a minus sign. To make
minus twenty, people set the leftmost bit of twenty and stop. That
gives 1001 0100.

But the leftmost place is worth minus 128. So that pattern is minus 128
plus twenty: minus 108.

The other slip you have met already: turning over without adding one,
which gives minus twenty-one. Always do both moves, then check by
adding up the places.

```figure
(still
  (text 160 50 "making -20" 'centre 'small 'bold))
(text 110 85 "1001 0100" 'left 'body)
(line 106 80 194 80 'bad 2)
(text 210 85 "sign bit?" 'left 'small)
(if (>= (said) 1) (text 160 120 "-128 + 16 + 4 = -108" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 110 155 "1110 1011" 'left 'body)
    (line 106 150 194 150 'bad 2)
    (text 210 155 "-21" 'left 'small)
    (text 110 195 "1110 1100" 'left 'body 'bold)
    (text 210 195 "-20" 'left 'small 'bold)))
```

---

## Thirty-two bits

The recipe works for any number of bits. Zeitlos's processor works on
32-bit words, and this is how it holds negative numbers.

In 32 bits, minus one is thirty-two ones. In hex, that is eight Fs:
0xFFFF_FFFF. Each F stands for four ones.

And minus twenty is 0xFFFF_FFEC. Its last two hex digits, E and C, are
the same 1110 1100 you made before.

An adder can subtract this way. It turns over the bits of the second
number, and feeds an extra 1 into its lowest place as a carry.

```figure
(still (text 160 40 "32 bits" 'centre 'small 'bold))
(if (>= (said) 1) (text 160 70 "-1 = 0xFFFF_FFFF" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 160 98 "-20 = 0xFFFF_FFEC" 'centre 'body 'bold)
    (text 160 120 "EC = 1110 1100" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (sy1-box 120 140 80 44 "adder" 'grey)
    (arrow 70 152 118 152 'ink 1.5)
    (text 64 156 "a" 'right 'small)
    (arrow 70 172 118 172 'ink 1.5)
    (text 64 176 "b over" 'right 'small)
    (arrow 160 210 160 186 'ink 1.5)
    (text 172 212 "carry in: 1" 'left 'small)
    (arrow 202 162 236 162 'ink 1.5)
    (text 242 166 "a - b" 'left 'small 'bold)))
```

---

## In short

To negate, turn over every bit, then add one.

It works because a number plus its turned-over copy is minus one.

To subtract, add the negated number, and drop any bit that does not
fit.

Next, the practice: negating and subtracting yourself.

```figure
(define n (+ 1 (modulo (* 23 (floor (/ (seconds) 2))) 127)))
(define m (modulo (- 256 n) 256))
(sy1-bits 28 50 8 n 32 #f)
(text 160 105 (string-append (fmt n 0) "  ->  -" (fmt n 0)) 'centre 'body 'bold)
(sy1-bits 28 120 8 m 32 #f)
(if (>= (said) 1) (text 160 180 "n + turned over = -1" 'centre 'small))
(if (>= (said) 2) (text 160 205 "a - b = a + (-b)" 'centre 'body 'bold))
```
