# Gates with assign

```lesson
(objective "Write a gate as an assign with Verilog's bitwise operators, and say that it holds all the time.")
(minutes 20)
(keywords "continuous assignment" "bitwise operator")
```

Inside a module you build logic. The simplest way is one line per
output, written like a Boolean expression.

```verilog
assign y = a & b;
```

This is a **continuous assignment**: `y` is always `a & b`. It is not
done once, like a step in a program. It is a gate that is always there,
and `y` follows `a` and `b` whenever they change.

```figure
(define a (if (toggle 'a "a") 1 0))
(define b (if (toggle 'b "b") 1 0))
(define y (* a b))
(text 40 70 (string-append "a = " (number->string a)) 'body)
(text 40 100 (string-append "b = " (number->string b)) 'body)
(fp2-box 140 60 80 60 "a & b")
(line 100 75 140 75 'ink 1.5) (line 100 105 140 105 'ink 1.5)
(line 220 90 250 90 'ink 1.5)
(text 260 95 (string-append "y = " (number->string y)) 'body 'bold)
(caption "assign y = a & b;  y follows a and b")
```

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: A Different Kind of Language")
```

```check
(choice
  (ask "A module has assign y = a & b; and a changes from 0 to 1 while b is 1. What happens to y?")
  (right "y becomes 1, after only the gate's tiny delay, because the AND is always there")
  (wrong "Nothing: the assign was done when the module started"
    "A continuous assignment is a gate, not a step done once. Its output follows its inputs all the time.")
  (hint "Is assign a step or a piece of hardware?"))
```

---

## The bitwise operators

A **bitwise operator** works on bits, one position at a time:

- `~a` is NOT a
- `a & b` is a AND b
- `a | b` is a OR b
- `a ^ b` is a XOR b

Brackets group, as in algebra: `~(a & b)` is a NAND.

```sources
(source "IEEE Std 1364-2001, IEEE Standard Verilog Hardware Description Language: operators")
```

```check
(choice
  (ask "Which line makes a NOR gate?")
  (right "assign y = ~(a | b);")
  (wrong "assign y = ~a | b;"
    "Here ~ applies only to a, which is then ORed with b. NOR inverts the whole OR, so it needs brackets.")
  (wrong "assign y = ~(a & b);"
    "That inverts an AND, which is NAND. NOR is NOT of an OR.")
  (hint "NOR is NOT of (a OR b)."))
```

---

## Working out an output

To find an output, put the input values into the expression, just as
in part 1. Work inside the brackets first.

```check
(number
  (ask "assign y = (a & b) | c; What is y when a = 1, b = 0 and c = 0? Type 0 or 1.")
  (answer 0)
  (wrong-if 1 "a & b is 1 & 0, which is 0. Then 0 | c is 0 | 0, which is 0.")
  (hint "First a & b. Then OR that with c."))
```

---

## Worked example

```example
(example
  (problem "Write a module half with inputs a and b, and outputs s (the XOR) and c (the AND).")
  (step "The header: module half (input a, input b, output s, output c);")
  (step "The sum: assign s = a ^ b;")
  (step "The carry: assign c = a & b;")
  (answer "module half (input a, input b, output s, output c); assign s = a ^ b; assign c = a & b; endmodule"))
```

```example
(example
  (problem "assign z = ~a | b; Find z for a = 1 and b = 0.")
  (step "~a is NOT 1, which is 0.")
  (step "Then 0 | b is 0 | 0.")
  (step (number (ask "So z is? Type 0 or 1.") (answer 0)
    (wrong-if 1 "~a is 0 here, and b is 0. 0 OR 0 is 0.")))
  (answer "z = 0."))
```

---

## Order does not matter

Two `assign` lines are two gates. Swapping the lines changes nothing:
both gates exist at the same time.

```verilog
assign n = ~(a & b);
assign x = a ^ b;
```

```check
(choice
  (ask "You swap the two lines above. What changes in the circuit?")
  (right "Nothing: the same two gates exist either way")
  (wrong "x is now worked out before n"
    "Neither is worked out first. Both gates are always there, each following its own inputs.")
  (hint "Is the file a list of steps or a list of parts?"))
```

---

## Practice

```check
(number
  (ask "assign x = a ^ b; What is x when a = 1 and b = 1? Type 0 or 1.")
  (answer 0)
  (wrong-if 1 "^ is XOR, which is 1 only when the inputs differ. 1 and 1 are the same.")
  (hint "XOR: are the inputs different?"))
```

```check
(choice
  (ask "Which operator is a NOT?")
  (right "~")
  (wrong "^" "^ is XOR in Verilog, not NOT and not a power.")
  (wrong "|" "| is OR.")
  (hint "It is the wavy line."))
```

```check
(number
  (ask "assign n = ~(a & b); What is n when a = 1 and b = 1? Type 0 or 1.")
  (answer 0)
  (wrong-if 1 "a & b is 1, and ~ turns it to 0. This is a NAND: 0 only when both inputs are 1.")
  (hint "Work out a & b, then invert it."))
```

---

So: `assign` makes a gate that always holds, written with `~ & | ^`.

# Lecture

## The inside

Last time you read a module from the outside: its name and its ports.
Now you fill in the inside.

The simplest way is one line for each output, written like a Boolean
expression: assign y equals a and b.

The line has the word assign, then the output, an equals sign, an
expression, and a semicolon.

```figure
(still
  (text 30 50 "module and_gate (input a, input b," 'small)
  (text 30 66 "                 output y);" 'small)
  (text 30 100 "endmodule" 'small))
(if (= (said) 0) (frame 26 71 190 18 'ink 1))
(if (>= (said) 1) (text 30 83 "  assign y = a & b;" 'small 'bold))
(if (>= (said) 2) (text 160 150 "assign  output = expression ;" 'centre 'small))
```

---

## All the time

This line is a continuous assignment. y is a AND b, all the time.

Watch a and b change. Whenever both are 1, y is 1. There is no clock:
y follows them at once, after only the gate's tiny delay.

That is just what an AND gate does. The assign line is the gate.

```figure
(define (take l n) (if (or (= n 0) (null? l)) '() (cons (car l) (take (cdr l) (- n 1)))))
(define av '(0 1 1 0 1 1 1 0 0 1 1 0))
(define bv '(0 0 1 1 1 0 1 1 0 0 1 1))
(define yv '(0 0 1 0 1 0 1 0 0 0 1 0))
(define k (min 12 (+ 1 (modulo (floor (* 1.5 (seconds))) 16))))
(fp2-wave 70 50 18 24 (take av k) "a")
(fp2-wave 70 95 18 24 (take bv k) "b")
(fp2-wave 70 140 18 24 (take yv k) "y")
(define s (said))
(text 160 200
  (cond ((= s 0) "y = a & b, all the time")
        ((= s 1) "no clock: y follows a and b")
        (else "the line is the gate"))
  'centre 'small 'bold)
```

---

## Not a step

Here is the big mix-up. In a programming language, a line like y
equals a and b runs once. It works out y, and moves on.

If a changes later, that y does not change. It keeps the old answer.

An assign is not a step. It is a piece of hardware that is always
there. If a changes, y changes too.

```figure
(define st (modulo (floor (seconds)) 4))
(define s (said))
(still
  (text 85 60 "program" 'centre 'small 'bold)
  (text 235 60 "Verilog" 'centre 'small 'bold)
  (line 160 45 160 185 'grey 1)
  (text 40 90 "a = 1;" 'small)
  (text 40 106 "b = 1;" 'small)
  (text 40 122 "y = a & b;" 'small)
  (text 40 138 "a = 0;" 'small)
  (text 175 90 "assign y = a & b;" 'small))
(text 28 (+ 90 (* 16 st)) ">" 'small 'bold)
(if (>= s 1) (text 85 170 "y is still 1" 'centre 'small 'bold))
(if (>= s 2)
  (begin
    (text 235 130 "a = 0, so y = 0" 'centre 'small)
    (text 235 150 "y follows a" 'centre 'small 'bold)
    (text 160 205 "a gate, always there" 'centre 'body 'bold)))
```

---

## Four operators

Verilog writes gates with bitwise operators, which work on bits, one
position at a time. The tilde, a wavy line, is NOT.

The ampersand is AND. The bar is OR. And the caret, a little hat, is
XOR.

They match part 1's notation. A prime becomes tilde a. A B becomes a
ampersand b. A plus B becomes a bar b.

```figure
(define s (said))
(define (p1 v) (if (>= s 2) v ""))
(fp2-table 40 50 80 '("Verilog" "gate" "part 1")
  (if (>= s 1)
    (list (list "~a" "NOT" (p1 "A'"))
          (list "a & b" "AND" (p1 "AB"))
          (list "a | b" "OR" (p1 "A + B"))
          (list "a ^ b" "XOR" ""))
    (list (list "~a" "NOT" "")))
  -1)
(if (>= s 1) (text 160 160 "~  &  |  ^" 'centre 'big 'bold))
```

---

## Brackets

Brackets group, as in algebra. Tilde, then a and b in brackets, is NOT
of the AND: a NAND gate.

Without brackets, tilde a and b is different. The tilde applies only to
a, and that is then ANDed with b.

Try a equal to 1 and b equal to 0. The NAND gives 1: 1 and 0 is 0,
turned over. But tilde a and b is 0 and 0, which is 0.

So when a NOT should cover more than one letter, put brackets around
all of it.

```figure
(define s (said))
(still
  (line 160 30 160 160 'grey 1)
  (text 90 50 "~(a & b)" 'centre 'big 'bold)
  (text 90 75 "NAND" 'centre 'small))
(text 230 50 "~a & b" 'centre 'big 'bold)
(if (>= s 1) (text 230 75 "(~a) & b" 'centre 'small))
(if (>= s 2)
  (begin
    (text 160 110 "a = 1, b = 0" 'centre 'small)
    (text 90 140 "~(0) = 1" 'centre 'body)
    (text 230 140 "0 & 0 = 0" 'centre 'body)))
(if (>= s 3) (text 160 200 "brackets around all of it" 'centre 'body 'bold))
```

---

## An example, slowly

Take assign y equals, in brackets a or b, and then not c. Find y for a
equal to 0, b equal to 1 and c equal to 0.

Brackets first: a or b is 0 or 1, which is 1.

Then tilde c: not 0 is 1.

Last, the AND: 1 and 1 is 1. So y is 1.

As a circuit, that is an OR gate and a NOT gate, with an AND gate
joining them. One line of Verilog, three gates.

```figure
(define s (said))
(still
  (text 160 40 "assign y = (a | b) & ~c;" 'centre 'body 'bold)
  (text 160 62 "a = 0, b = 1, c = 0" 'centre 'small))
(if (and (>= s 1) (<= s 3)) (text 160 95 "a | b = 0 | 1 = 1" 'centre 'body))
(if (and (>= s 2) (<= s 3)) (text 160 120 "~c = ~0 = 1" 'centre 'body))
(if (= s 3) (text 160 150 "y = 1 & 1 = 1" 'centre 'big 'bold))
(if (>= s 4)
  (begin
    (fp2-box 60 90 70 30 "a | b")
    (fp2-box 60 140 70 30 "~c")
    (fp2-box 190 112 50 36 "&")
    (text 54 109 "a, b" 'right 'small)
    (text 54 159 "c" 'right 'small)
    (path '(130 105 160 105 160 122 190 122) 'ink 1.5)
    (path '(130 155 160 155 160 138 190 138) 'ink 1.5)
    (line 240 130 262 130 'ink 1.5)
    (text 268 134 "y" 'small 'bold)
    (text 160 205 "one line, three gates" 'centre 'small 'bold)))
```

---

## Order does not matter

A module can have many assign lines. Each one is a separate gate.

So the order of the lines does not matter. Swap them, and you have the
same gates, wired the same way.

Neither line is worked out first. Both gates are there at once, each
following its own inputs.

```figure
(define sw (and (>= (said) 1) (= 1 (modulo (floor (/ (seconds) 2)) 2))))
(still
  (fp2-box 200 40 80 36 "n: NAND")
  (fp2-box 200 90 80 36 "x: XOR"))
(text 30 (if sw 80 60) "assign n = ~(a & b);" 'small)
(text 30 (if sw 60 80) "assign x = a ^ b;" 'small)
(if (= (said) 0) (text 160 160 "each line: one gate" 'centre 'body))
(if (>= (said) 1) (text 160 160 "swapped: the same circuit" 'centre 'body))
(if (>= (said) 2) (text 160 190 "both at once" 'centre 'body 'bold))
```

---

## A module from part 1

Now a whole module. In part 1, the turnstile's next state was C plus S
P prime.

In Verilog, that is one assign: next s equals c, or s and not p. The
header lists the three inputs and the output.

Check one row. Unlocked, so s is 1, and someone pushes, so p is 1,
with c at 0. s and not p is 0, and c or 0 is 0: locked again.

```figure
(define s (said))
(still (text 160 40 "part 1: next S = C + SP'" 'centre 'small 'bold))
(if (>= s 1)
  (begin
    (text 40 70 "module turn_next (" 'small)
    (text 40 86 "  input s, input c, input p," 'small)
    (text 40 102 "  output next_s);" 'small)
    (text 40 118 "  assign next_s = c | (s & ~p);" 'small 'bold)
    (text 40 134 "endmodule" 'small)))
(if (>= s 2)
  (begin
    (text 160 170 "s = 1, c = 0, p = 1" 'centre 'small)
    (text 160 192 "next_s = 0 | (1 & 0) = 0" 'centre 'body 'bold)))
```

---

## Into a LUT

What happens to these lines on an FPGA? The tools read each assign and
turn it into LUT settings.

next s has 3 inputs, so one 4-input LUT can hold it, with an input to
spare. Its 8 rows become 8 stored bits.

So you write the logic, and the tools find the gates and fill the
LUTs. You do not have to fill in a LUT by hand.

```figure
(define (nx n)
  (let ((s (fp2-bit n 2)) (c (fp2-bit n 1)) (p (fp2-bit n 0)))
    (max c (* s (- 1 p)))))
(still
  (text 160 50 "assign next_s = c | (s & ~p);" 'centre 'small 'bold)
  (arrow 160 60 160 84 'ink 1.5)
  (text 50 106 "scp" 'right 'small)
  (for-range 0 8
    (lambda (i)
      (frame (+ 56 (* 26 i)) 110 26 22 'ink 1.2)
      (text (+ 69 (* 26 i)) 105 (fp2-bin i 3) 'centre 'small))))
(if (>= (said) 1)
  (begin
    (for-range 0 8
      (lambda (i) (text (+ 69 (* 26 i)) 126 (number->string (nx i)) 'centre 'small 'bold)))
    (text 160 155 "one LUT, 8 rows used" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "the tools fill the LUTs" 'centre 'body 'bold))
```

---

## In short

An assign line is a continuous assignment: a gate that always holds,
its output following its inputs.

The bitwise operators are tilde for NOT, ampersand for AND, bar for OR
and caret for XOR. Brackets group.

Each assign is a gate of its own, so their order does not matter.
Next, the practice.

```figure
(still (text 160 50 "assign y = a & b;" 'centre 'big 'bold))
(text 160 80 "always holds" 'centre 'small)
(if (>= (said) 1) (text 160 125 "~ NOT   & AND   | OR   ^ XOR" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 175 "order of lines: no matter" 'centre 'body))
```
