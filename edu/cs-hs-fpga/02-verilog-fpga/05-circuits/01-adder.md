# A 4-bit adder

```lesson
(objective "Write a 4-bit adder two ways, as a ripple of full adders and as +, and predict its sum and carry.")
(minutes 25)
```

Part 1 chained 4 full adders into a ripple-carry adder. You can write
that chain in Verilog, or let synthesis build the adder from `+`.

The chain: each full adder's carry out is the next one's carry in.

```verilog
module add4 (input [3:0] a, input [3:0] b,
             output [3:0] sum, output cout);
  wire c1, c2, c3;
  full_adder f0 (.a(a[0]), .b(b[0]),
    .cin(1'b0), .sum(sum[0]), .cout(c1));
  full_adder f1 (.a(a[1]), .b(b[1]),
    .cin(c1), .sum(sum[1]), .cout(c2));
  full_adder f2 (.a(a[2]), .b(b[2]),
    .cin(c2), .sum(sum[2]), .cout(c3));
  full_adder f3 (.a(a[3]), .b(b[3]),
    .cin(c3), .sum(sum[3]), .cout(cout));
endmodule
```

`full_adder` is the module from the lesson on instances. `1'b0` is a
constant 0: the first adder has no carry in.

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: Verilog Modules")
```

```check
(choice
  (ask "In add4, what is joined to the carry in of f2?")
  (right "c2, the carry out of f1")
  (wrong "c3"
    "c3 is f2's own carry out, which goes on to f3. f2's carry in comes from the adder below it, f1.")
  (wrong "The constant 0"
    "Only f0, the lowest bit, gets 1'b0. Every other adder takes the carry from the one below.")
  (hint "Look at .cin( ) on the line for f2."))
```

---

## The same with +

```verilog
module add4b (input [3:0] a,
              input [3:0] b,
              output [3:0] sum,
              output cout);
  assign {cout, sum} = a + b;
endmodule
```

`{cout, sum}` is 5 bits wide, so the sum is kept to 5 bits: the low 4
go to `sum` and the fifth, the carry, to `cout`. A simulation of all
256 pairs of inputs gives the same results from `add4` and `add4b`.
On an FPGA, synthesis usually builds `+` on the carry chain.

```figure
(define a (slider 'a 0 15 9 "a" 1))
(define b (slider 'b 0 15 5 "b" 1))
(define t (+ a b))
(fp2-bits 120 20 4 a 28)
(fp2-bits 120 70 4 b 28)
(text 100 40 "a" 'right 'body) (text 100 90 "b" 'right 'body)
(line 80 110 240 110 'ink 1.5)
(fp2-bits 92 125 5 t 28)
(text 160 180 (string-append (number->string a) " + " (number->string b) " = " (number->string t)) 'centre 'body)
(text 160 205 (string-append "cout = " (number->string (quotient t 16)) ", sum = " (number->string (modulo t 16))) 'centre 'body 'bold)
```

```sources
(source "Timeless Computing (docs/tc.md), Inside an FPGA: Flip-Flops and Carry Chains")
(source "docs/zfpga.md, section 19.2")
```

```check
(text
  (ask "a = 4'd9 and b = 4'd5. What is sum? Type the 4 bits.")
  (accept "1110") (accept "4'b1110")
  (wrong-if "0101" "0101 is b. Add the numbers: 9 + 5 is 14.")
  (wrong-if "01110" "That is {cout, sum}, 5 bits. sum is the low 4 bits.")
  (hint "9 + 5 = 14. Write 14 in 4 bits."))
```

---

## When it carries out

When the total is 16 or more, it does not fit in 4 bits: `cout` is 1,
and `sum` is the total minus 16. That is part 1's overflow.

```check
(number
  (ask "a = 4'd12 and b = 4'd7. What is sum, in decimal?")
  (answer 3) (from "12 + 7 - 16")
  (wrong-if 19 "19 needs 5 bits. sum keeps only the low 4: 19 - 16. The 16 goes to cout.")
  (hint "12 + 7 = 19. Take away 16."))
```

---

## Worked example

```example
(example
  (problem "a = 4'b0110, b = 4'b0011. Find cout and sum.")
  (step "a is 6 and b is 3.")
  (step "6 + 3 = 9, which fits in 4 bits.")
  (step "So cout = 0 and sum = 4'b1001.")
  (answer "cout = 0, sum = 1001."))
```

```example
(example
  (problem "a = 4'b1111, b = 4'b0001. Find cout and sum.")
  (step "a is 15 and b is 1. 15 + 1 = 16.")
  (step "16 does not fit in 4 bits: cout = 1.")
  (step (text (ask "Type sum's 4 bits.") (accept "0000") (accept "4'b0000")
    (wrong-if "1111" "16 - 16 is 0, so all 4 sum bits are 0.")))
  (answer "cout = 1, sum = 0000."))
```

---

## Practice

```check
(number
  (ask "a = 4'd8 and b = 4'd8. What is cout? Type 0 or 1.")
  (answer 1) (true "8 + 8 >= 16")
  (wrong-if 0 "8 + 8 is 16, which needs 5 bits. The fifth bit is cout.")
  (hint "Is 8 + 8 at least 16?"))
```

```check
(number
  (ask "How many full_adder instances would an 8-bit ripple adder written like add4 need?")
  (answer 8)
  (wrong-if 4 "add4 has 4 because it adds 4 bits. One full adder per bit.")
  (hint "One full adder for each bit."))
```

```check
(choice
  (ask "Why write {cout, sum} = a + b; and not just sum = a + b;?")
  (right "So the fifth bit, the carry, is kept in cout")
  (wrong "Because + only works on 5-bit values"
    "+ works on any width. The braces make the result 5 bits wide, so the carry has somewhere to go.")
  (hint "How many bits can a + b need?"))
```

---

So: an adder can be written as a chain of full adders or as `+`; the
carry out is the bit that does not fit.
