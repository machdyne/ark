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

# Lecture

## A second way

You have seen assign: one line that gives a wire the value of one
expression. That is fine for a single gate, or a short formula.

But logic often has choices in it, and several steps. For that,
Verilog has a second way: a block of statements, called an always
block.

In this lecture you will read one, see when it is worked out, and
meet a word in it that fools almost everyone.

```figure
(text 30 50 "assign y = a & b;" 'body)
(text 30 70 "one expression" 'tiny)
(if (>= (said) 1)
  (begin
    (text 30 110 "always @(*) begin" 'body)
    (text 30 130 "  y = ...;" 'body)
    (text 30 150 "end" 'body)
    (text 220 130 "a block" 'small 'bold)))
```

---

## Majority

Here is a circuit to build. It has three inputs, a, b and c. Its
output y is 1 when at least two of the three inputs are 1.

It is a vote. Think of three judges, each saying yes or no. The
majority decides.

Watch it go through all eight patterns of its inputs. Whenever two or
three inputs are 1, y is 1.

```figure
(define k (if (>= (said) 2) (modulo (floor (/ (seconds) 1.2)) 8) 5))
(define a (fp2-bit k 2))
(define b (fp2-bit k 1))
(define c (fp2-bit k 0))
(define y (if (>= (+ a b c) 2) 1 0))
(fp2-module 110 40 100 110 "maj"
  (list (string-append "a=" (number->string a)) (string-append "b=" (number->string b))
        (string-append "c=" (number->string c)))
  (list (string-append "y=" (number->string y))))
(if (>= (said) 1) (text 160 190 "at least 2 of 3: y is 1" 'centre 'small 'bold))
(text 160 215 (string-append (number->string (+ a b c)) " of 3 are 1, so y = " (number->string y)) 'centre 'small)
```

---

## Reading the block

Here is the whole module. The header is as before, except for one
word: the output is declared output reg y. We will come back to that
word.

Then comes always, at sign, star in brackets, and begin.

Inside is one statement: y is a and b, or a and c, or b and c.

The word end closes the block. Begin and end group its statements,
like brackets.

```figure
(define s (said))
(text 20 40 "module maj (input a, input b, input c," 'small)
(text 20 56 "            output reg y);" 'small)
(text 20 80 "  always @(*) begin" 'small)
(text 20 100 "    y = (a & b) | (a & c) | (b & c);" 'small)
(text 20 120 "  end" 'small)
(text 20 140 "endmodule" 'small)
(if (= s 0) (line 146 60 174 60 'ink 2))
(if (= s 1) (frame 30 67 130 18 'ink 1.5))
(if (= s 2) (frame 44 87 250 18 'ink 1.5))
(if (= s 3) (begin (frame 30 107 30 18 'ink 1.5) (frame 114 67 42 18 'ink 1.5)))
(text 160 190
  (list-ref '("output reg y" "always @(*) begin" "ab or ac or bc" "begin ... end: a group") s)
  'centre 'body 'bold)
```

---

## The statement

Read the statement piece by piece. a and b is 1 when a and b are
both 1. The same goes for a and c, and for b and c.

The bars mean OR. So y is 1 if any pair of inputs is both 1. That is
exactly "at least two of three".

Take a equals 1, b equals 0, c equals 1. a and b is 0. a and c is 1. b
and c is 0. One of the three is 1, so y is 1.

```figure
(define s (said))
(text 160 40 "y = (a & b) | (a & c) | (b & c)" 'centre 'small 'bold)
(if (>= s 1) (text 160 70 "any pair both 1: y = 1" 'centre 'small))
(if (>= s 2)
  (begin
    (text 160 105 "a = 1, b = 0, c = 1" 'centre 'body)
    (text 60 140 "a & b" 'centre 'small) (text 60 160 "0" 'centre 'big)
    (text 160 140 "a & c" 'centre 'small) (text 160 160 "1" 'centre 'big 'bold)
    (text 260 140 "b & c" 'centre 'small) (text 260 160 "0" 'centre 'big)
    (text 160 205 "0 | 1 | 0 = 1" 'centre 'big 'bold)))
```

---

## The at sign and the star

The part after the at sign is the sensitivity list. It says when the
block is worked out again.

The star means: whenever any value the block reads changes. Here, that
is a, b or c.

So the output always follows the inputs, at once, just as gates do. An
always block with a star is combinational logic.

```figure
(define k (modulo (floor (/ (seconds) 1.0)) 8))
(define a (fp2-bit k 2))
(define b (fp2-bit k 1))
(define c (fp2-bit k 0))
(define y (if (>= (+ a b c) 2) 1 0))
(text 160 36 "always @(*)" 'centre 'big 'bold)
(if (>= (said) 1) (text 160 60 "* : everything the block reads" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 105 (string-append "a = " (number->string a) "   b = " (number->string b)
                                 "   c = " (number->string c)) 'centre 'body)
    (text 160 140 (string-append "y = " (number->string y)) 'centre 'big 'bold)
    (text 160 175 "y follows its inputs at once" 'centre 'small)))
```

---

## Why the star helps

Before the 2001 version of Verilog, designers wrote the list by hand,
naming each input: a or b or c.

Forget one, and the simulation would no longer match the real circuit.
The tools would build gates that follow every input, but the simulator
would ignore changes to the one left out.

The star, added in 2001, lists every input for you. For combinational
logic, always use it.

```figure
(text 160 50 "always @(a or b)" 'centre 'body)
(if (>= (said) 1)
  (begin
    (line 90 46 230 46 'ink 1.5)
    (text 160 80 "c forgotten: the simulation is wrong" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 140 "always @(*)" 'centre 'big 'bold)
    (text 160 170 "every input, listed for you" 'centre 'small)))
```

---

## Why reg?

Now the word that fools almost everyone. Anything given a value inside
an always block must be declared reg. So the port is output reg y.

reg sounds like register, a row of flip-flops that waits for a clock.
But here it does not mean that at all.

maj has no flip-flop. It is just gates. reg is only Verilog's rule for
anything set in an always block, clocked or not.

```figure
(text 160 40 "output reg y" 'centre 'big 'bold)
(if (>= (said) 1)
  (begin
    (text 160 80 "register? flip-flops?" 'centre 'body)
    (line 75 76 245 76 'ink 2)))
(if (>= (said) 2)
  (begin
    (text 160 130 "no flip-flop: just gates" 'centre 'body 'bold)
    (text 160 160 "reg: set in an always block" 'centre 'small)))
```

---

## An example, slowly

Write a block that makes y equal to a and not b: 1 only when a is 1
and b is 0.

The output must follow its inputs, so the block starts: always, at
sign, star.

Inside, give y its value: y equals a and tilde b. The tilde means NOT.

Group it with begin and end. And because y is set in an always block,
declare it output reg y.

Check it: a equals 1, b equals 0. Tilde b is 1, and 1 and 1 is 1. So y
is 1.

```figure
(define s (said))
(text 30 40 "y = a AND NOT b" 'body 'bold)
(if (>= s 1) (text 30 80 (if (>= s 3) "always @(*) begin" "always @(*)") 'small))
(if (>= s 2) (text 30 100 "    y = a & ~b;" 'small))
(if (>= s 3)
  (begin
    (text 30 120 "end" 'small)
    (text 30 150 "output reg y" 'small 'bold)))
(if (>= s 4) (text 160 205 "a = 1, b = 0:  1 & 1 = 1" 'centre 'body 'bold))
```

---

## Statements become gates

Although the block is written as statements, it is not a program that
runs step by step. The tools turn it into gates.

For maj, that is three AND gates, one for each pair, and an OR gate
that joins them.

assign and an always block with a star can describe the very same
circuit. Choose whichever is clearer to read.

```figure
(define s (said))
(fp1-gate 'and 60 20) (fp1-gate 'and 60 80) (fp1-gate 'and 60 140)
(text 40 44 "ab" 'right 'small) (text 40 104 "ac" 'right 'small) (text 40 164 "bc" 'right 'small)
(line 44 30 60 30 'ink 1) (line 44 50 60 50 'ink 1)
(line 44 90 60 90 'ink 1) (line 44 110 60 110 'ink 1)
(line 44 150 60 150 'ink 1) (line 44 170 60 170 'ink 1)
(if (>= s 1)
  (begin
    (line 110 40 160 40 'ink 1.5) (line 160 40 160 90 'ink 1.5) (line 160 90 197 90 'ink 1.5)
    (line 110 100 198 100 'ink 1.5)
    (line 110 160 170 160 'ink 1.5) (line 170 160 170 110 'ink 1.5) (line 170 110 197 110 'ink 1.5)
    (fp1-gate 'or 190 80)
    (line 240 100 270 100 'ink 1.5)
    (text 278 104 "y" 'body 'bold)))
(if (>= s 2) (text 160 225 "assign or always: the same gates" 'centre 'small))
```

---

## In short

An always block with a star holds statements that describe
combinational logic. The star means: work it out whenever anything it
reads changes.

begin and end group the statements.

Anything set inside it is declared reg. But reg here makes no
register: just gates. Next, the practice.

```figure
(text 160 50 "always @(*) begin ... end" 'centre 'body 'bold)
(text 160 75 "combinational logic" 'centre 'small)
(if (>= (said) 1) (text 160 120 "begin, end: a group" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 165 "output reg y" 'centre 'body 'bold)
    (text 160 185 "reg: no register here" 'centre 'small)))
```

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: Two Kinds of Assignment")
(source "IEEE Std 1364-2001, IEEE Standard Verilog Hardware Description Language: procedural timing controls, implicit event expression @*")
```
