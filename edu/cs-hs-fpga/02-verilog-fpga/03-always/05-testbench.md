# A testbench

```lesson
(objective "Read a short testbench that sets inputs, waits and prints outputs, and predict what it prints.")
(minutes 25)
(keywords "testbench" "initial block" "delay (Verilog)" "design under test")
```

Before a design goes into a chip, you simulate it. To simulate it, you
need something to drive its inputs and look at its outputs.

A **testbench** is a Verilog module that describes no hardware. It
holds an instance of the design, gives the inputs values, waits, and
prints or checks the outputs. The design being tested is the **design
under test**, often named `dut`.

```verilog
module tb_and;
  reg a, b;
  wire y;

  and_gate dut (.a(a), .b(b), .y(y));

  initial begin
    a = 0; b = 0;
    #10 $display("a=%b b=%b y=%b", a, b, y);
    a = 1;
    #10 $display("a=%b b=%b y=%b", a, b, y);
    b = 1;
    #10 $display("a=%b b=%b y=%b", a, b, y);
  end
endmodule
```

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: Simulation")
```

```check
(choice
  (ask "What does the testbench tb_and have that a design module has not?")
  (right "No ports: it drives the design's inputs itself")
  (wrong "It has more output ports"
    "tb_and has no ports at all. It is the whole world around the design, so nothing comes in or goes out.")
  (hint "Look at the line module tb_and;"))
```

---

## initial and #

An **initial block** runs its statements once, from the start of the
simulation, one after another like a program. `#10` is a **delay**:
wait 10 units of time before going on. `$display` prints a line, with
`%b` replaced by each value in binary.

The inputs `a` and `b` are `reg`, because the initial block sets them.
`y` is a `wire`, because the instance drives it.

```sources
(source "IEEE Std 1364-2001, IEEE Standard Verilog Hardware Description Language: procedural blocks; delay control; display tasks")
```

```check
(choice
  (ask "Why must the testbench wait with #10 before printing y?")
  (right "So that time passes and y has followed the new inputs")
  (wrong "Because the AND gate takes exactly 10 units in the chip"
    "The 10 is just a wait chosen for the simulation. It is not the speed of a real gate.")
  (wrong "#10 prints the value 10 times"
    "# means a delay. $display prints once each time it runs.")
  (hint "What does # do?"))
```

---

## Only for the simulator

Delays such as `#10`, `$display`, and the scripted steps of an
`initial` block cannot become hardware. A testbench runs only in a
simulator; synthesis takes the design, not the testbench.

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: Classic Mistakes")
```

```check
(choice
  (ask "Could tb_and be loaded into an FPGA?")
  (right "No: waits and printing exist only in simulation")
  (wrong "Yes, it would print to the screen"
    "An FPGA has no screen to print to unless a design makes one. $display and #10 are only for the simulator.")
  (hint "What does a testbench describe?"))
```

---

## Worked example

```example
(example
  (problem "What is the first line tb_and prints?")
  (step "At the start, a = 0 and b = 0.")
  (step "After #10, it prints a, b and y. y is 0 AND 0.")
  (step "So y is 0.")
  (answer "a=0 b=0 y=0"))
```

```example
(example
  (problem "What is the third line tb_and prints?")
  (step "a became 1 after the first print, and b became 1 after the second.")
  (step "After the last #10, a = 1 and b = 1.")
  (step (number (ask "What is y then? Type 0 or 1.") (answer 1)
    (wrong-if 0 "Both inputs are 1 by the third print, and 1 AND 1 is 1.")))
  (answer "a=1 b=1 y=1"))
```

---

## Practice

```check
(text
  (ask "What does the second line tb_and prints show for y? Type 0 or 1.")
  (accept "0")
  (wrong-if "1" "At the second print a = 1 but b is still 0. 1 AND 0 is 0.")
  (hint "After a = 1, what is b?"))
```

```check
(number
  (ask "Each print in tb_and waits #10. At what time is the third line printed?")
  (answer 30) (from "3 * 10")
  (wrong-if 10 "10 is the first print. Each #10 adds another 10.")
  (hint "Three waits of 10."))
```

```check
(choice
  (ask "In tb_and, why is y declared wire and not reg?")
  (right "The instance dut drives it, not the initial block")
  (wrong "Outputs are always wire"
    "An output set in an always block is reg. y is wire here because an instance drives it.")
  (hint "Who sets y?"))
```

---

So: a testbench places the design, drives its inputs from an `initial`
block with delays, and prints its outputs; it runs only in a
simulator.
