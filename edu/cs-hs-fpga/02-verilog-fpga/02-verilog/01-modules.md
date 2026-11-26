# Modules

```lesson
(objective "Read a module's header: its name and its input and output ports.")
(minutes 15)
(keywords "module (Verilog)" "port (Verilog)" "comment (Verilog)")
```

Every Verilog design is made of modules. You can read a module's
outside before you read what is inside it.

A **module** is one block of hardware with a name. Its **ports** are
the wires that go in and out of it, each marked `input` or `output`.
Here is a whole module: an AND gate.

```verilog
module and_gate (input a, input b,
                 output y);
  assign y = a & b;
endmodule
```

The first two lines are the header: the word `module`, the name, then
the ports in brackets, and a semicolon. `endmodule` closes it.

```figure
(fp2-module 110 60 100 100 "and_gate" '("a" "b") '("y"))
(caption "The module as a box: its ports are its pins")
```

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: Verilog Modules")
(source "IEEE Std 1364-2001, IEEE Standard Verilog Hardware Description Language: modules")
```

```check
(choice
  (ask "In the header module and_gate (input a, input b, output y); what is and_gate?")
  (right "The module's name")
  (wrong "An input port"
    "The ports are in the brackets, each with input or output before it. The name comes just after the word module.")
  (wrong "A gate that Verilog already has"
    "and_gate is a name the designer chose. It could be called anything that is not a Verilog word.")
  (hint "What comes straight after the word module?"))
```

---

## Ports

A port marked `input` brings a signal in; one marked `output` sends a
signal out. The order in the brackets does not change what the module
does, but every port needs a name of its own.

```verilog
module mixer (input a, input b, input c, output y, output z);
  // ... the inside ...
endmodule
```

```check
(number
  (ask "How many input ports does the module mixer have?")
  (answer 3)
  (wrong-if 5 "5 counts every port. Only a, b and c are marked input.")
  (wrong-if 2 "y and z are the outputs. Count the ports marked input.")
  (hint "Count the word input in the brackets."))
```

---

## Comments and names

`//` starts a **comment**: words for people, which the tools skip, up
to the end of the line. Names may use letters, digits and `_`, and
must not start with a digit. Verilog tells capitals apart: `led` and
`LED` are different names.

```sources
(source "IEEE Std 1364-2001, IEEE Standard Verilog Hardware Description Language: lexical conventions")
```

```check
(choice
  (ask "Which of these can be a module's name?")
  (right "blink_2")
  (wrong "2blink" "A name must not start with a digit. blink_2 puts the digit later.")
  (wrong "my blink" "A name cannot hold a space. Use _ to join words: my_blink.")
  (hint "Letters, digits and _, but not a digit first."))
```

---

## Worked example

```example
(example
  (problem "Read the header: module led_ctl (input clk, input btn, output led_r, output led_g);")
  (step "The name comes after module: led_ctl.")
  (step "The inputs are the ports marked input: clk and btn.")
  (step "The outputs are the ports marked output: led_r and led_g.")
  (answer "A module led_ctl with 2 inputs, clk and btn, and 2 outputs, led_r and led_g."))
```

```example
(example
  (problem "Read the header: module beeper (input go, input fast, input clk, output buzz);")
  (step "The name comes after module: beeper.")
  (step "The inputs are go, fast and clk.")
  (step (text (ask "Which port is its output?") (accept "buzz")
    (wrong-if "clk" "clk is marked input. Look for the word output.")))
  (answer "beeper has 3 inputs and 1 output, buzz."))
```

---

## Practice

```check
(text
  (ask "Which word closes a module?")
  (accept "endmodule")
  (wrong-if "end" "end closes other blocks. A module ends with its own word: endmodule.")
  (hint "It is the word module with something in front."))
```

```check
(choice
  (ask "What does the line // count the presses do in a module?")
  (right "Nothing in the hardware: it is a comment for people")
  (wrong "It makes a counter of presses"
    "// starts a comment. The tools skip everything after it on that line.")
  (hint "What does // start?"))
```

---

So: a module has a name and ports, each an input or an output, and
`endmodule` closes it.
