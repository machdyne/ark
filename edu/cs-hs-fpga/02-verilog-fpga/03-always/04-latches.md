# Two classic mistakes

```lesson
(objective "Spot an output not set on every path, say why it makes a latch, and keep to one driver per signal.")
(minutes 20)
(keywords "latch" "driver (of a signal)" "multiple drivers")
```

Two mistakes in always blocks are so common that every Verilog
designer learns to look for them. Here is the first.

```verilog
module oops (input en, input d,
             output reg y);
  always @(*) begin
    if (en)
      y = d;
  end
endmodule
```

When `en` is 0, nothing gives `y` a value. Verilog's rule is that `y`
then keeps its old value. To keep a value, the hardware needs memory,
so the tools build a **latch**: a storage element that follows its
input while enabled and holds its value while not.

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: Classic Mistakes")
```

```check
(choice
  (ask "In oops, y is 1 and en becomes 0. Then d becomes 0. What is y?")
  (right "Still 1: with en = 0 nothing sets y, so it keeps its value")
  (wrong "0, because y follows d"
    "y follows d only while en is 1. With en = 0 the if does not run, so y holds what it had.")
  (wrong "0, because nothing sets it"
    "A value that nothing sets is kept, not cleared. That keeping is what makes the latch.")
  (hint "Which line sets y when en is 0?"))
```

---

## Why it is a mistake

The designer wanted gates, and got memory. A latch in combinational
logic is usually unintended, makes timing hard to check, and some tools
refuse it. The fix: give the output a value on **every** path. The
simplest way is a first line that sets a value before any `if`:

```verilog
module fixed (input en, input d,
              output reg y);
  always @(*) begin
    y = 1'b0;
    if (en)
      y = d;
  end
endmodule
```

Now `y` is `d` when `en` is 1 and 0 when `en` is 0: an AND gate.

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: Classic Mistakes")
(source "docs/zfpga-formats.md, section 8.2")
```

```check
(choice
  (ask "Which change also removes the latch from oops?")
  (right "Add else y = 1'b0; after the if")
  (wrong "Change @(*) to @(en)"
    "That changes when the block is worked out, not whether y has a value on every path. With en = 0, y is still not set.")
  (wrong "Declare y as output wire"
    "A value set in an always block must be reg. The latch comes from the path where y is not set.")
  (hint "The problem is a path where y gets no value."))
```

---

## One driver

The second mistake: giving one signal its value in two places, such as
two always blocks, or an always block and an `assign`. Each place is a
**driver**: a circuit pushing a value onto the wire. With **multiple
drivers**, two circuits fight over one wire whenever they disagree. A
simulator may run it anyway, but it cannot be built as you meant:
synthesis tools refuse it or warn about it.

The rule: **every signal is set in exactly one place**. If two
conditions can change it, put both in the same always block.

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: Classic Mistakes")
(source "docs/zfpga.md, section 4.2")
```

```check
(choice
  (ask "A design sets led in one always block when a button is pressed, and in another when a timer ends. What is wrong?")
  (right "led has 2 drivers; both conditions belong in one always block")
  (wrong "Nothing, as long as the simulator runs it"
    "A simulator may accept it, but in hardware two circuits would drive one wire. Synthesis tools refuse it or warn about it.")
  (wrong "led must be declared wire"
    "The kind of declaration is not the problem. Setting one signal in two places is.")
  (hint "How many places set led?"))
```

---

## Worked example

```example
(example
  (problem "Does this make a latch? always @(*) begin if (a) y = 1'b1; else y = b; end")
  (step "When a is 1, y is set to 1.")
  (step "When a is 0, the else sets y to b.")
  (step "Every path sets y.")
  (answer "No latch: it is combinational, y = a | b."))
```

```example
(example
  (problem "Does this make a latch? always @(*) begin if (a) y = b; else if (c) y = 1'b0; end")
  (step "When a is 1, y = b.")
  (step "When a is 0 and c is 1, y = 0.")
  (step (choice (ask "When a is 0 and c is 0?") (right "Nothing sets y, so it is a latch")
    (wrong "y becomes 0" "No line runs, so y keeps its old value. That is a latch.")))
  (answer "A latch: the path with a = 0 and c = 0 sets nothing."))
```

---

## Practice

```check
(choice
  (ask "always @(*) begin case (s) 2'd0: y = a; 2'd1: y = b; endcase end. Is there a latch?")
  (right "Yes: for s = 2 or 3 nothing sets y")
  (wrong "No: case always covers every value"
    "case runs only the lines that match. With no default, s = 2 and s = 3 set nothing.")
  (hint "Which values of s have a line?"))
```

```check
(choice
  (ask "assign y = a & b; is in a module, and an always block also sets y. What does it break?")
  (right "The one-driver rule: y is set in two places")
  (wrong "Nothing, since one is assign and one is always"
    "Any two places count. y must be set in exactly one.")
  (hint "Count the places that set y."))
```

---

So: set every output on every path of an `always @(*)` block, and set
every signal in one place only.
