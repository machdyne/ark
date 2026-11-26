# Always blocks

```lesson
(objective "Write combinational logic in an always @(*) block and say why its output is declared reg.")
(minutes 20)
(keywords "always block" "sensitivity list")
```

`assign` is fine for one expression. For logic with choices in it,
Verilog has a second way: a block of statements.

An **always block** holds statements that work out values. The block
below is a majority circuit: `y` is 1 when at least 2 of the 3 inputs
are 1.

```verilog
module maj (input a, input b, input c,
            output reg y);
  always @(*) begin
    y = (a & b) | (a & c) | (b & c);
  end
endmodule
```

`begin` and `end` group the statements of the block, like brackets.

```figure
(define a (if (toggle 'a "a") 1 0))
(define b (if (toggle 'b "b") 1 0))
(define c (if (toggle 'c "c") 1 0))
(define y (if (>= (+ a b c) 2) 1 0))
(fp2-module 110 50 100 110 "maj" (list (string-append "a=" (number->string a)) (string-append "b=" (number->string b)) (string-append "c=" (number->string c))) (list (string-append "y=" (number->string y))))
(caption (string-append (number->string (+ a b c)) " of 3 inputs are 1, so y = " (number->string y)))
```

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: Two Kinds of Assignment")
```

```check
(number
  (ask "In maj, a = 1, b = 0 and c = 1. What is y? Type 0 or 1.")
  (answer 1)
  (wrong-if 0 "a & c is 1 & 1, which is 1, so the OR of the three terms is 1. 2 of the 3 inputs are 1.")
  (hint "Is at least one of a & b, a & c, b & c equal to 1?"))
```

---

## @(*)

The part after `@` is the **sensitivity list**: when the block is
worked out again. `@(*)` means "whenever any value the block reads
changes". So the block acts like gates, its output always following
its inputs: it is combinational logic.

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: Two Kinds of Assignment")
(source "IEEE Std 1364-2001, IEEE Standard Verilog Hardware Description Language: procedural timing controls")
```

```check
(choice
  (ask "In always @(*), what does the * stand for?")
  (right "Every value the block reads, so it updates whenever any of them changes")
  (wrong "Multiplication"
    "In @( ), the * is not a multiply. It means all the signals the block reads.")
  (wrong "The clock"
    "@(*) has no clock. Clocked blocks name their clock edge; @(*) is for combinational logic.")
  (hint "When must a combinational output change?"))
```

---

## Why reg?

Anything given a value inside an always block must be declared `reg`,
so the port is `output reg y`. The name misleads: `reg` does **not**
mean a register here. `maj` has no flip-flop at all, just gates.

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: Registers and Clocks")
```

```check
(choice
  (ask "maj declares output reg y. How many flip-flops does maj need?")
  (right "None: @(*) makes combinational logic, and reg is only Verilog's rule for always blocks")
  (wrong "One, because y is a reg"
    "reg does not make a flip-flop. Verilog needs reg for anything set in an always block, clocked or not.")
  (hint "Does the output of maj ever wait for a clock?"))
```

---

## Worked example

```example
(example
  (problem "Write an always block that makes y the XOR of a and b, with y declared as output reg y.")
  (step "The block must follow its inputs: always @(*).")
  (step "Inside, give y its value: y = a ^ b;")
  (step "Group it: always @(*) begin y = a ^ b; end")
  (answer "always @(*) begin y = a ^ b; end"))
```

```example
(example
  (problem "always @(*) begin z = ~(a | b); end Find z for a = 0 and b = 0.")
  (step "a | b is 0 | 0, which is 0.")
  (step "~ turns 0 into 1.")
  (step (number (ask "So z is? Type 0 or 1.") (answer 1)
    (wrong-if 0 "a | b is 0, and ~0 is 1. This is a NOR.")))
  (answer "z = 1."))
```

---

## Practice

```check
(choice
  (ask "A port is set in an always @(*) block. How must it be declared?")
  (right "output reg")
  (wrong "output wire"
    "A wire is set by assign or by an instance. Values given inside an always block need reg.")
  (hint "Verilog's rule for anything set in an always block."))
```

```check
(number
  (ask "In maj, a = 0, b = 1 and c = 0. What is y? Type 0 or 1.")
  (answer 0)
  (wrong-if 1 "Only 1 of the 3 inputs is 1. Each AND term needs two 1s, so all three are 0.")
  (hint "Count the inputs that are 1. Are there at least 2?"))
```

---

So: an `always @(*)` block is combinational logic, and what it sets is
declared `reg` even though it makes no register.
