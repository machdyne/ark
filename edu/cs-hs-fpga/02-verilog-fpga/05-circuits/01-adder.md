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

# Lecture

## Two ways to add

In part 1, you added binary numbers by hand, column by column, carrying
as you went. Then you built that from gates.

Now you will write a 4-bit adder in Verilog, in two ways. The first
spells out every part: a chain of full adders.

The second is one short line with a plus sign. The tools build the
adder for you. Both give the same answers.

```figure
(text 160 40 "a + b, 4 bits each" 'centre 'body 'bold)
(if (>= (said) 1)
  (for-range 0 4 (lambda (i) (fp2-box (+ 30 (* 70 i)) 80 50 40 "FA"))))
(if (>= (said) 2) (text 160 180 "assign {cout, sum} = a + b;" 'centre 'small 'bold))
```

---

## A full adder

Remember the full adder. It adds one column: a bit of a, a bit of b,
and a carry coming in.

Three bits in can add up to 0, 1, 2 or 3. So it gives two bits out:
the sum bit for this column, and a carry out to the next.

For example, 1 plus 1 plus a carry of 1 is three: 1 1 in binary. The
sum bit is 1, and the carry out is 1.

```figure
(fp2-module 120 60 80 90 "full_adder" '("a" "b" "cin") '("sum" "cout"))
(if (>= (said) 1) (text 160 185 "3 bits in: 0 to 3, so 2 bits out" 'centre 'small))
(if (>= (said) 2) (text 160 215 "1 + 1 + 1 = 11: sum 1, cout 1" 'centre 'small 'bold))
```

---

## The chain

To add four bits, chain four full adders, one per column. Each one's
carry out is the next one's carry in.

The lowest column has no carry coming in, so its carry in is a constant
0.

Watch the carry ripple along, from the lowest bit to the highest. That
is why this is called a ripple-carry adder.

```figure
(define k (if (>= (said) 2) (modulo (floor (* 1.5 (seconds))) 5) -1))
(for-range 0 4
  (lambda (j)
    (let ((x (- 240 (* 70 j))) (nm (string-append "f" (number->string j))))
      (if (= k j) (fp2-box-on x 90 50 50 nm) (fp2-box x 90 50 50 nm))
      (text (+ x 25) 70 (string-append "a" (number->string j) " b" (number->string j)) 'centre 'tiny)
      (line (+ x 25) 74 (+ x 25) 90 'ink 1)
      (line (+ x 25) 140 (+ x 25) 158 'ink 1)
      (text (+ x 25) 170 (string-append "sum" (number->string j)) 'centre 'tiny)
      (if (< j 3) (arrow x 115 (- x 20) 115 'ink 1.5)))))
(arrow 30 115 10 115 'ink 1.5)
(text 14 135 "cout" 'centre 'tiny)
(if (>= (said) 1)
  (begin
    (text 308 119 "0" 'centre 'body 'bold)
    (arrow 302 115 290 115 'ink 1.5)))
(if (>= (said) 2) (text 160 215 "the carry ripples along" 'centre 'small 'bold))
```

---

## Writing the chain

In Verilog, the chain is four instances of the full adder module. Three
wires, c1, c2 and c3, carry the carries between them.

The first, f0, takes bit 0 of a and b. Its carry in is 1 tick b 0: a
constant, one bit wide, of value 0. Its carry out goes on c1.

f1 takes c1 as its carry in, and sends c2 out. f2 takes c2, and so on.
The last carry out leaves the module as cout.

```figure
(define s (said))
(text 14 40 "wire c1, c2, c3;" 'small)
(text 14 70 "f0: .cin(1'b0)  .cout(c1)" 'small)
(text 14 95 "f1: .cin(c1)    .cout(c2)" 'small)
(text 14 120 "f2: .cin(c2)    .cout(c3)" 'small)
(text 14 145 "f3: .cin(c3)    .cout(cout)" 'small)
(if (= s 0) (frame 10 28 120 16 'ink 1.5))
(if (= s 1) (frame 10 58 190 16 'ink 1.5))
(if (= s 2) (frame 10 83 190 66 'ink 1.5))
(if (>= s 1) (text 160 200 "1'b0: one bit, value 0" 'centre 'small))
```

---

## The same with plus

Now the short way: assign, cout and sum in curly brackets, equals a
plus b.

The curly brackets join cout and sum into one value, five bits wide.
The low four bits go to sum. The fifth, the carry, goes to cout.

A simulation of all 256 pairs of inputs gives the same results from
both adders.

```figure
(define a 9)
(define b 5)
(define t (+ a b))
(text 160 30 "assign {cout, sum} = a + b;" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (fp2-bits 120 60 4 a 28)
    (fp2-bits 120 110 4 b 28)
    (text 100 80 "a" 'right 'body) (text 100 130 "b" 'right 'body)
    (line 80 148 240 148 'ink 1.5)
    (fp2-bits 92 165 5 t 28)
    (text 106 214 "cout" 'centre 'tiny)
    (text 176 214 "sum" 'centre 'tiny)))
(if (>= (said) 2) (text 160 232 "9 + 5 = 14: same from both" 'centre 'small))
```

---

## Losing the carry

Here is the common mistake: writing just sum equals a plus b.

sum is only four bits wide. So the result is cut to four bits, and the
carry is thrown away without a word.

Add 9 and 8. The answer, 17, needs five bits. Without cout, all you
keep is the low four bits: 1. The 16 is gone.

```figure
(text 160 40 "assign sum = a + b;" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 70 "4 bits: the carry is dropped" 'centre 'small))
(if (>= (said) 2)
  (begin
    (fp2-bits 92 110 5 17 28)
    (frame 89 107 34 34 'ink 2)
    (text 106 165 "lost" 'centre 'small 'bold)
    (text 190 165 "sum = 0001" 'centre 'small)
    (text 160 205 "9 + 8 = 17, but sum is 1" 'centre 'body 'bold)))
```

---

## Carrying out

So when does cout become 1? When the total is 16 or more, because four
bits only reach 15.

Then sum holds the total minus 16, and cout stands for the 16. This is
the overflow you met in part 1.

```figure
(define a (+ 5 (modulo (floor (seconds)) 9)))
(define t (+ a 7))
(text 160 30 (string-append (number->string a) " + 7 = " (number->string t)) 'centre 'big 'bold)
(fp2-bits 92 60 5 t 28)
(text 106 110 "cout" 'centre 'tiny)
(text 176 110 "sum" 'centre 'tiny)
(text 160 150 (if (>= t 16) "16 or more: cout = 1" "fits in 4 bits: cout = 0") 'centre 'body)
(if (>= (said) 1)
  (text 160 185
    (if (>= t 16)
      (string-append "sum = " (number->string t) " - 16 = " (number->string (- t 16)))
      (string-append "sum = " (number->string t)))
    'centre 'small))
```

---

## An example, slowly

Take a equals 12 and b equals 7.

In bits, a is 1 1 0 0, and b is 0 1 1 1.

The total is 19. That is 16 or more, so cout is 1.

And sum is 19 minus 16, which is 3: 0 0 1 1. Five bits together read
1 0 0 1 1, which is 16 plus 2 plus 1: nineteen.

```figure
(define s (said))
(text 160 30 "12 + 7" 'centre 'big 'bold)
(if (>= s 1)
  (begin
    (fp2-bits 120 60 4 12 28)
    (fp2-bits 120 110 4 7 28)
    (text 100 80 "a" 'right 'body) (text 100 130 "b" 'right 'body)
    (line 80 148 240 148 'ink 1.5)))
(if (= s 2) (text 160 190 "19 is 16 or more: cout = 1" 'centre 'body 'bold))
(if (>= s 3)
  (begin
    (fp2-bits 92 165 5 19 28)
    (text 106 214 "cout = 1" 'centre 'tiny)
    (text 176 214 "sum = 3" 'centre 'tiny)
    (text 270 190 "= 19" 'centre 'body 'bold)))
```

---

## Which one to write?

Both describe the same adder. Which is better?

The ripple chain has a weakness: each carry must wait for the one
before it. In a 32-bit adder, the carry may have to pass through all 32
columns.

So FPGAs have a carry chain: fast wiring built in just for carries. On
an FPGA, synthesis usually builds a plus sign on that chain. The plus
sign is shorter to write, and often faster too.

```figure
(define k (modulo (floor (* 4 (seconds))) 9))
(for-range 0 8 (lambda (j)
  (let ((x (- 260 (* 32 j))))
    (if (= k j) (rect x 60 24 24 'cool))
    (frame x 60 24 24 'ink 1))))
(text 160 110 "each carry waits for the last" 'centre 'small)
(if (>= (said) 2)
  (begin
    (line 30 150 290 150 'ink 3)
    (text 160 140 "carry chain: fast wiring" 'centre 'small 'bold)
    (text 160 185 "a + b: short, often faster" 'centre 'body 'bold)))
```

---

## In short

A 4-bit adder can be written as a chain of four full adders, each
carry out feeding the next carry in.

Or as one line: cout and sum, in curly brackets, equals a plus b.

Keep the fifth bit. cout is 1 when the total is 16 or more, and sum is
what is left. Next, the practice.

```figure
(for-range 0 4 (lambda (i) (fp2-box (+ 30 (* 70 i)) 40 50 36 "FA")))
(for-range 0 3 (lambda (i) (arrow (+ 100 (* 70 i)) 58 (+ 80 (* 70 i)) 58 'ink 1.5)))
(if (>= (said) 1) (text 160 130 "assign {cout, sum} = a + b;" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 180 "total 16 or more: cout = 1" 'centre 'body))
```

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: Verilog Modules")
(source "Timeless Computing (docs/tc.md), Inside an FPGA: Flip-Flops and Carry Chains")
```
