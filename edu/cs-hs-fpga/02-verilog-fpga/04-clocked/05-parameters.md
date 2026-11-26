# Parameters

```lesson
(objective "Give a module a parameter for its width and override it per instance.")
(minutes 20)
(keywords "parameter (Verilog)" "localparam")
```

A 4-bit counter and an 8-bit counter differ only in one number. Write
the module once, and let each instance choose the number.

A **parameter** is a named constant of a module that each instance can
set differently. Here `WIDTH` sets the counter's width; if an instance
says nothing, it is 4.

```verilog
module counterp #(parameter WIDTH = 4) (
  input clk, input rst,
  output reg [WIDTH-1:0] count);
  always @(posedge clk) begin
    if (rst)
      count <= 0;
    else
      count <= count + 1'b1;
  end
endmodule
```

`[WIDTH-1:0]` is `[3:0]` when `WIDTH` is 4.

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: Registers and Clocks")
(source "IEEE Std 1364-2001, IEEE Standard Verilog Hardware Description Language: parameters")
```

```check
(text
  (ask "WIDTH is 6. What range is [WIDTH-1:0]? Type it like 3:0.")
  (accept "5:0") (accept "[5:0]")
  (wrong-if "6:0" "6:0 is 7 bits. WIDTH-1 is 5, so the bits are 5 down to 0: 6 bits.")
  (hint "Work out WIDTH - 1."))
```

---

## Overriding per instance

`#(.WIDTH(8))` sets the parameter for one instance:

```verilog
counterp c4 (.clk(clk), .rst(rst), .count(n4));
counterp #(.WIDTH(8)) c8 (.clk(clk), .rst(rst),
                          .count(n8));
```

`c4` keeps the default and counts in 4 bits. `c8` counts in 8 bits.
Both come from one module.

```check
(number
  (ask "After 20 edges from reset, what does c8 show?")
  (answer 20)
  (wrong-if 4 "4 is what c4 shows: it wraps at 16. c8 has 8 bits and holds up to 255.")
  (hint "c8 has 8 bits. Does it wrap before 20?"))
```

---

## localparam

A **localparam** is a named constant that instances cannot change. It
gives a number a name inside the module. This counter counts 0 to 9
and starts again:

```verilog
localparam LAST = 9;
always @(posedge clk) begin
  if (rst || count == LAST)
    count <= 0;
  else
    count <= count + 1'b1;
end
```

`||` is logical OR: the condition is true if either side is.

```sources
(source "IEEE Std 1364-2001, IEEE Standard Verilog Hardware Description Language: parameters")
```

```check
(number
  (ask "This counter is reset to 0. What does it show after 10 edges?")
  (answer 0)
  (wrong-if 10 "When count is 9, count == LAST is true, so the next edge loads 0. It never reaches 10.")
  (wrong-if 9 "After 9 edges it shows 9. The 10th edge sees count == 9 and goes back to 0.")
  (hint "What happens at the edge when count is 9?"))
```

---

## Worked example

```example
(example
  (problem "An instance says counterp #(.WIDTH(3)) c3 (...). It is reset, then gets 11 edges. What does it show?")
  (step "WIDTH is 3, so count holds 0 to 7 and wraps every 8 edges.")
  (step "11 edges: 8 to wrap back to 0, then 3 more.")
  (step "So it shows 3.")
  (answer "3"))
```

```example
(example
  (problem "How many flip-flops do c4 and c8 make together?")
  (step "c4 has WIDTH 4: 4 flip-flops.")
  (step "c8 has WIDTH 8: 8 flip-flops.")
  (step (number (ask "How many in all?") (answer 12) (from "4 + 8")
    (wrong-if 8 "c4 is a separate instance with its own 4 flip-flops.")))
  (answer "12 flip-flops."))
```

---

## Practice

```check
(choice
  (ask "What is the difference between a parameter and a localparam?")
  (right "An instance can override a parameter, but not a localparam")
  (wrong "A parameter is a number, a localparam is a wire"
    "Both are constants, not wires. Only a parameter can be set per instance.")
  (hint "Which one can #( ) change?"))
```

```check
(number
  (ask "counterp #(.WIDTH(10)) holds values up to what?")
  (answer 1023) (from "2^10 - 1")
  (wrong-if 1024 "1024 values fit in 10 bits, from 0 to 1023. The largest is 1023.")
  (wrong-if 10 "10 is the width in bits, not the largest value.")
  (hint "The largest value of n bits is 2^n - 1."))
```

---

So: a parameter is a constant that each instance can override with
`#( )`, and a localparam names a constant inside a module.
