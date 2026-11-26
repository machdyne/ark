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
