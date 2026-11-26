# Modules inside modules

```lesson
(objective "Build a full adder from two half-adder instances, connecting ports by name.")
(minutes 25)
(keywords "instance (Verilog)" "hierarchy (of modules)" "top module")
```

Part 1 built a full adder from two half adders and an OR gate. Verilog
can do the same: write the half adder once, then use it twice.

```verilog
module half_adder (input a, input b, output s, output c);
  assign s = a ^ b;
  assign c = a & b;
endmodule
```

An **instance** is one copy of a module placed inside another, like
one chip on a board. Each instance has a name of its own, so a module
can hold many copies of the same block.

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: Verilog Modules")
```

```check
(choice
  (ask "A design has 2 instances of half_adder. How many half adders are built in the hardware?")
  (right "2, one for each instance")
  (wrong "1, shared by both"
    "An instance is a separate copy, like a second chip on a board. Each has its own gates.")
  (hint "An instance is one copy."))
```

---

## Connecting by name

Inside `full_adder`, each line below places one half adder. `h1` is the
instance's name. `.a(a)` joins the instance's port `a` to the signal
`a` of `full_adder`; `.s(s1)` joins its port `s` to the wire `s1`.

```verilog
module full_adder (
  input a, input b, input cin,
  output sum, output cout);
  wire s1, c1, c2;
  half_adder h1 (.a(a), .b(b),
                 .s(s1), .c(c1));
  half_adder h2 (.a(s1), .b(cin),
                 .s(sum), .c(c2));
  assign cout = c1 | c2;
endmodule
```

`wire s1, c1, c2;` declares 3 inside wires: they join the parts but
are not ports.

```figure
(fp2-box 70 40 70 60 "h1")
(fp2-box 190 100 70 60 "h2")
(text 30 59 "a" 'small) (line 40 55 70 55 'ink 1.5)
(text 30 89 "b" 'small) (line 40 85 70 85 'ink 1.5)
(line 140 55 165 55 'ink 1.5) (line 165 55 165 115 'ink 1.5) (line 165 115 190 115 'ink 1.5)
(text 150 50 "s1" 'tiny)
(text 30 149 "cin" 'small) (line 50 145 190 145 'ink 1.5)
(line 260 115 300 115 'ink 1.5) (text 280 108 "sum" 'small 'centre)
(line 140 85 150 85 'ink 1.5) (line 150 85 150 200 'ink 1.5) (text 128 98 "c1" 'tiny)
(line 260 145 275 145 'ink 1.5) (line 275 145 275 190 'ink 1.5) (text 280 160 "c2" 'tiny)
(fp2-box 200 180 50 30 "OR")
(line 150 200 200 200 'ink 1.5) (line 275 190 250 190 'ink 1.5)
(line 225 210 225 225 'ink 1.5) (text 234 228 "cout" 'small)
(text 20 228 "No dot: not joined" 'tiny)
```

```check
(choice
  (ask "In half_adder h2 (.a(s1), .b(cin), .s(sum), .c(c2)); what is joined to h2's input a?")
  (right "The wire s1, the sum from h1")
  (wrong "full_adder's input a"
    "Inside the brackets, the name after the dot is h2's port and the name in brackets is what it joins. Port a of h2 is joined to s1.")
  (hint "In .a(s1), a is the port, s1 is the signal joined to it."))
```

---

## Hierarchy

Modules inside modules make a **hierarchy**: the full adder is built
from half adders, a 4-bit adder could be built from full adders, and a
whole computer from thousands of instances of hundreds of modules. The
module at the top, which no other module uses, is the **top module**.

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: Verilog Modules")
```

```check
(number
  (ask "A 4-bit ripple-carry adder uses 4 full_adder instances, and each full_adder uses 2 half_adder instances. How many half adders are there in all?")
  (answer 8) (from "4 * 2")
  (wrong-if 6 "Each of the 4 full adders holds its own 2 half adders: 4 groups of 2.")
  (wrong-if 2 "2 is in one full adder. There are 4 full adders, each with 2.")
  (hint "4 full adders, 2 half adders in each."))
```

---

## Worked example

```example
(example
  (problem "full_adder gets a = 1, b = 1, cin = 0. Trace it.")
  (step "h1 adds a and b: s1 = 1 ^ 1 = 0, c1 = 1 & 1 = 1.")
  (step "h2 adds s1 and cin: sum = 0 ^ 0 = 0, c2 = 0 & 0 = 0.")
  (step "cout = c1 | c2 = 1 | 0 = 1.")
  (answer "sum = 0, cout = 1: 1 + 1 + 0 = 2, binary 10."))
```

```example
(example
  (problem "full_adder gets a = 1, b = 0, cin = 1. Trace it.")
  (step "h1: s1 = 1 ^ 0 = 1, c1 = 1 & 0 = 0.")
  (step "h2: sum = 1 ^ 1 = 0, c2 = 1 & 1 = 1.")
  (step (number (ask "cout = c1 | c2. What is cout? Type 0 or 1.") (answer 1)
    (wrong-if 0 "c2 is 1, and 0 OR 1 is 1.")))
  (answer "sum = 0, cout = 1: 1 + 0 + 1 = 2, binary 10."))
```

---

## Practice

```check
(number
  (ask "full_adder gets a = 1, b = 1, cin = 1. What is sum? Type 0 or 1.")
  (answer 1)
  (wrong-if 0 "1 + 1 + 1 is 3, binary 11: the sum bit is 1 and the carry out is 1.")
  (hint "Add the three bits: 1 + 1 + 1. Write it in binary."))
```

```check
(choice
  (ask "Why is s1 declared with wire and not as a port?")
  (right "It only joins h1 to h2 inside full_adder")
  (wrong "Wires are faster than ports"
    "Speed has nothing to do with it. s1 is not seen outside the module, so it is not a port.")
  (wrong "Outputs of instances must always be called s1"
    "s1 is a name the designer chose. Any name not used for something else would do.")
  (hint "Does anything outside full_adder need s1?"))
```

---

So: an instance places a copy of a module, `.port(signal)` joins it,
and modules inside modules make a hierarchy.
