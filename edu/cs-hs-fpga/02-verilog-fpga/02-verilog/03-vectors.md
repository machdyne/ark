# Vectors

```lesson
(objective "Use vectors, bit selects, sized constants and concatenation.")
(minutes 20)
(keywords "vector (Verilog)" "bit select" "sized constant" "hexadecimal" "concatenation")
```

A 4-bit number needs 4 wires. Verilog lets you name them together.

A **vector** is a group of bits under one name. `input [3:0] n`
declares a 4-bit vector: bits 3, 2, 1 and 0. Bit 3 is the MSB and
bit 0 the LSB, as in part 1's binary numbers.

```verilog
module vec (input [3:0] n, output top,
            output [1:0] high);
  assign top  = n[3];
  assign high = n[3:2];
endmodule
```

`n[3]` is a **bit select**: one bit of a vector. `n[3:2]` selects a
range, here the top 2 bits.

```figure
(define v (slider 'n 0 15 11 "n" 1))
(fp2-bits 80 70 4 v 40)
(frame 78 68 84 44 'ink 2.5)
(text 120 140 (string-append "n[3:2] = " (fp2-bin (quotient v 4) 2)) 'centre 'body)
(text 120 165 (string-append "n[3] = " (number->string (fp2-bit v 3))) 'centre 'body)
(caption (string-append "n = 4'b" (fp2-bin v 4) " = " (number->string v)))
```

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: Numbers and Vectors")
```

```check
(text
  (ask "n is 4'b0110. What is n[3:2]? Type the 2 bits.")
  (accept "01") (accept "2'b01")
  (wrong-if "10" "That is n[1:0], the low bits. n[3:2] is the left pair: bit 3, then bit 2.")
  (wrong-if "11" "That is n[2:1], the middle bits. Start at bit 3, the leftmost.")
  (hint "Number the bits 3, 2, 1, 0 from the left."))
```

---

## Sized constants

A **sized constant** gives its width, a base letter and its digits:
`4'b1010` is 4 bits written in binary, `8'hFF` is 8 bits in
**hexadecimal** (hex: base 16, with A to F for 10 to 15), and `8'd200`
is 8 bits in decimal. Writing the width says exactly how many
wires the number needs.

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: Numbers and Vectors")
(source "IEEE Std 1364-2001, IEEE Standard Verilog Hardware Description Language: numbers")
```

```check
(number
  (ask "What number, in decimal, is 4'b1010?")
  (answer 10) (from "8 + 2")
  (wrong-if 4 "4 is the width: the number of bits. The value is the binary 1010.")
  (wrong-if 1010 "1010 is written in binary here, b for binary: 8 + 2.")
  (hint "b means binary. 1010 in binary is 8 + 0 + 2 + 0."))
```

---

## Joining bits

**Concatenation** joins vectors side by side with braces: `{a, b}`.
The first one listed becomes the high bits. If `n` is `4'b1011`, then
`{n, 4'b0000}` is the 8-bit `8'b10110000`.

```check
(text
  (ask "a is 2'b11 and b is 2'b00. What is {b, a}? Type the 4 bits.")
  (accept "0011") (accept "4'b0011")
  (wrong-if "1100" "That is {a, b}. In {b, a} the first one listed, b, is the high bits.")
  (hint "The first one in the braces is on the left."))
```

---

## Worked example

```example
(example
  (problem "d is 8'b11010010. Find d[7:4] and d[0].")
  (step "Number the bits from 7 on the left to 0 on the right.")
  (step "d[7:4] is the left 4 bits: 1101.")
  (step "d[0] is the rightmost bit: 0.")
  (answer "d[7:4] = 4'b1101 and d[0] = 0."))
```

```example
(example
  (problem "d is 8'b11010010. Find {d[3:0], d[7:4]}.")
  (step "d[3:0] is the right 4 bits: 0010.")
  (step "d[7:4] is the left 4 bits: 1101.")
  (step (text (ask "Join them, d[3:0] first. Type the 8 bits.") (accept "00101101") (accept "8'b00101101")
    (wrong-if "11010010" "That is d unchanged. Here the low half comes first, so the halves swap.")))
  (answer "8'b00101101: the two halves swapped."))
```

---

## Practice

```check
(number
  (ask "A port is declared input [7:0] data. How many bits wide is it?")
  (answer 8) (from "7 - 0 + 1")
  (wrong-if 7 "The bits are numbered 7 down to 0. Counting 0 too, that is 8 bits.")
  (hint "Count 7, 6, 5, 4, 3, 2, 1, 0."))
```

```check
(number
  (ask "What number, in decimal, is 8'hFF?")
  (answer 255) (from "15 * 16 + 15")
  (wrong-if 8 "8 is the width. h means the digits are hex: F is 15.")
  (hint "h is hex. FF is 15 sixteens and 15."))
```

```check
(choice
  (ask "Which constant is 3 bits wide?")
  (right "3'b101")
  (wrong "4'd3" "4'd3 is the number 3 in 4 bits. The number before ' is the width.")
  (wrong "8'h3" "This is 8 bits wide, holding the number 3.")
  (hint "The width is the number before the '."))
```

---

So: a vector names a group of bits; select them with `[ ]`, write
numbers with a width and base, and join vectors with `{ }`.
