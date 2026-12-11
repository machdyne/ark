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

# Lecture

## Writing hardware

Drawing gates works for a small circuit. But a whole computer has
many thousands of gates, often millions. Nobody could draw them all by hand.

So designers write hardware as text, in a hardware description
language. The one in this course is Verilog. It was first made in the
1980s, and became an IEEE standard in 1995.

Tools read the text, work out the gates, and turn them into the
settings for an FPGA. The text describes a circuit. It is not a list of
steps for a processor.

```figure
(fp1-gate 'and 30 30)
(text 100 54 "drawn" 'small)
(if (>= (said) 1)
  (begin
    (text 30 110 "module and_gate (...);" 'small)
    (text 30 126 "  assign y = a & b;" 'small)
    (text 30 142 "endmodule" 'small)
    (text 210 126 "written" 'small)))
(if (>= (said) 2)
  (begin
    (arrow 160 160 160 185 'ink 1.5)
    (text 160 205 "tools: text to FPGA settings" 'centre 'small 'bold)))
```

---

## A module

Every Verilog design is made of modules. A module is one block of
hardware, with a name.

Think of it as a chip in a box. Its ports are its pins: the wires that
go in and out of it.

Here is a whole module: an AND gate called and_gate. It has two inputs,
a and b, and one output, y.

```figure
(text 20 30 "module and_gate (input a, input b," 'small)
(text 20 46 "                 output y);" 'small)
(text 20 62 "  assign y = a & b;" 'small)
(text 20 78 "endmodule" 'small)
(if (>= (said) 1) (fp2-module 120 110 80 80 "and_gate" '("a" "b") '("y")))
(if (>= (said) 1) (text 160 222 "ports are its pins" 'centre 'small))
```

---

## The header

The first lines of a module are its header. They tell you what the
module looks like from outside. First comes the word module.

Then the name, chosen by the designer: here, and_gate.

Then the ports, in brackets, each with the word input or output before
its name.

And a semicolon ends the header.

```figure
(define s (said))
(text 40 60 "module and_gate (" 'small)
(text 40 80 "  input a, input b, output y);" 'small)
(if (= s 0) (line 40 65 82 65 'ink 2))
(if (= s 1) (line 89 65 145 65 'ink 2))
(if (= s 2) (line 54 85 236 85 'ink 2))
(if (= s 3) (frame 240 68 10 16 'ink 1.5))
(text 60 130 "1. the word module" 'small)
(if (>= s 1) (text 60 150 "2. the name" 'small))
(if (>= s 2) (text 60 170 "3. the ports, in brackets" 'small))
(if (>= s 3) (text 60 190 "4. a semicolon" 'small))
```

---

## Ports

A port marked input brings a signal in. A port marked output sends a
signal out.

This module, mixer, has five ports. Three are marked input: a, b and c.
Two are marked output: y and z.

The order in the brackets does not change what the module does. But
every port needs a name of its own.

```figure
(text 20 30 "module mixer (input a, input b, input c," 'small)
(text 20 46 "              output y, output z);" 'small)
(if (>= (said) 1) (fp2-module 120 80 80 100 "mixer" '("a" "b" "c") '("y" "z")))
(if (>= (said) 1) (text 160 205 "3 inputs, 2 outputs" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 225 "order free, names unique" 'centre 'small))
```

---

## Inside, and the end

After the header comes the inside: what the module does. In and_gate,
one line says that y is a AND b. The next lessons are about the inside.

The word endmodule closes the module. Everything between the header and
endmodule belongs to it.

A common slip is to close it with the word end alone. That word closes
other blocks, not a module. A module ends with its own word:
endmodule.

```figure
(text 40 50 "module and_gate (input a, input b," 'small)
(text 40 66 "                 output y);" 'small)
(text 40 92 "  assign y = a & b;" 'small)
(text 40 118 "endmodule" 'small)
(if (= (said) 0) (frame 34 78 150 20 'ink 1.5))
(if (>= (said) 1) (frame 34 104 72 20 'ink 1.5))
(if (= (said) 0) (text 200 92 "the inside" 'small 'bold))
(if (>= (said) 1) (text 120 118 "closes it" 'small 'bold))
(if (>= (said) 2) (text 160 180 "not end: endmodule" 'centre 'body 'bold))
```

---

## Comments

Two slashes start a comment: words for people, up to the end of the
line.

The tools skip comments completely. A comment adds nothing to the
hardware. It only helps the next person who reads the design, who may
well be you, a month later.

```figure
(text 20 50 "// an AND gate, for practice" 'small)
(text 20 70 "module and_gate (input a, input b," 'small)
(text 20 86 "                 output y);" 'small)
(text 20 102 "  assign y = a & b;  // both 1" 'small)
(text 20 118 "endmodule" 'small)
(if (>= (said) 1)
  (begin
    (line 20 46 216 46 'grey 1)
    (line 160 98 230 98 'grey 1)
    (text 160 170 "the tools skip comments" 'centre 'body 'bold)
    (text 160 192 "they are for people" 'centre 'small)))
```

---

## Names

Names in Verilog may use letters, digits and the underscore. But a name
must not start with a digit.

So blink underscore 2 is a good name. 2 blink is not, because it starts
with a digit. And my blink, with a space, is not either. Use an
underscore to join the words.

Verilog also tells capitals apart. l e d in small letters and LED in
capitals are two different names.

```figure
(text 60 50 "blink_2" 'body 'bold)
(text 200 50 "good" 'small)
(if (>= (said) 1)
  (begin
    (text 60 80 "2blink" 'body 'bold)
    (text 200 80 "no: starts with 2" 'small)
    (text 60 110 "my blink" 'body 'bold)
    (text 200 110 "no: a space" 'small)))
(if (>= (said) 2)
  (begin
    (text 60 160 "led" 'body 'bold)
    (text 110 160 "and" 'small)
    (text 150 160 "LED" 'body 'bold)
    (text 200 160 "two names" 'small)))
```

---

## A header, slowly

Here is a new header. Read it from the outside in.

After the word module comes the name: bell.

The ports marked input are press and clk. So bell has two inputs.

The one port marked output is ring.

So bell is a box with two pins in, press and clk, and one pin out,
ring. You know how to wire it up without reading its inside at all.

```figure
(define s (said))
(text 30 40 "module bell (input press, input clk," 'small)
(text 30 56 "             output ring);" 'small)
(if (>= s 1) (text 30 90 "name: bell" 'body))
(if (>= s 2) (text 30 112 "inputs: press, clk" 'body))
(if (>= s 3) (text 30 134 "output: ring" 'body))
(if (>= s 4) (fp2-module 130 150 70 60 "bell" '("press" "clk") '("ring")))
```

---

## Modules in modules

A big design is many modules, one inside another. A module can hold
other modules, joined by wires, just as a board holds chips.

A whole computer can be designed this way. The computer is one
module. Inside it are modules for parts such as the processor, the
memory and the video.

Each one can be read from its header first, the way you just did.

```figure
(frame 30 40 260 150 'ink 2)
(text 160 58 "computer" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (fp2-box 50 75 100 40 "processor")
    (fp2-box 170 75 100 40 "memory")
    (fp2-box 50 130 100 40 "video")
    (fp2-box 170 130 100 40 "...")
    (line 150 95 170 95 'ink 1.5)
    (line 100 115 100 130 'ink 1.5)))
(if (>= (said) 2) (text 160 220 "read each header first" 'centre 'small 'bold))
```

---

## In short

A module is one named block of hardware. Its header gives the word
module, the name, and the ports in brackets.

Each port is an input or an output. endmodule closes the module.

Two slashes start a comment, and names may not start with a digit.
Next, the practice.

```figure
(fp2-module 110 40 100 80 "name" '("input") '("output"))
(if (>= (said) 1) (text 160 160 "module ... endmodule" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 195 "// a comment for people" 'centre 'small))
```

```sources
(source "IEEE Std 1364-1995, IEEE Standard Hardware Description Language Based on the Verilog Hardware Description Language")
(source "IEEE Std 1364-2001, IEEE Standard Verilog Hardware Description Language: modules")
(source "Timeless Computing (docs/tc.md), Describing Hardware: Verilog Modules")
```
