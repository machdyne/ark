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
