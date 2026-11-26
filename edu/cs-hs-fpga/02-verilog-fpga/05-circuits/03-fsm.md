# A traffic light

```lesson
(objective "Write a traffic-light state machine with a state register, localparam state codes and a case for the next state.")
(minutes 25)
```

Part 1 drew a traffic light as a state diagram. Here it is in Verilog,
with the same three states.

```verilog
module traffic (input clk, input reset,
  input done, output green,
  output yellow, output red);
  localparam GREEN = 2'd0, YELLOW = 2'd1,
             RED = 2'd2;
  reg [1:0] state;
  always @(posedge clk) begin
    if (reset)
      state <= RED;
    else if (done)
      case (state)
        GREEN:   state <= YELLOW;
        YELLOW:  state <= RED;
        default: state <= GREEN;
      endcase
  end
  assign green  = (state == GREEN);
  assign yellow = (state == YELLOW);
  assign red    = (state == RED);
endmodule
```

`done` is 1 when a timer, not shown, has run out.

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: State Machines in Verilog")
```

```check
(choice
  (ask "What do the localparam names GREEN, YELLOW and RED stand for?")
  (right "The state codes 0, 1 and 2, given names")
  (wrong "Three output ports"
    "The outputs are green, yellow and red, in lower case. The capital names are constants for the codes.")
  (wrong "Three separate registers"
    "There is one register, state, of 2 bits. The names are just its possible values.")
  (hint "What does localparam make?"))
```

---

## The parts

- The state register, as in part 1, is `state`: 2 flip-flops
  holding the present state's code.
- The next-state logic is the `case`: from the present state, it
  picks the state to load at the next edge.
- The outputs are combinational: each light is 1 in its own state
  only. That makes it a Moore machine, as in part 1.

```figure
(define s (choice 'st '("GREEN" "YELLOW" "RED") "state"))
(fp2-state 70 110 34 "GREEN" (= s 0))
(fp2-state 160 50 34 "YELLOW" (= s 1))
(fp2-state 250 110 34 "RED" (= s 2))
(arrow 98 92 128 68 'ink 1.5)
(arrow 194 64 224 88 'ink 1.5)
(arrow 216 120 104 120 'ink 1.5)
(text 160 140 "done" 'centre 'tiny)
(text 100 70 "done" 'right 'tiny)
(text 222 70 "done" 'left 'tiny)
(text 160 190 (string-append "lit: " (list-ref '("green" "yellow" "red") s)) 'centre 'body 'bold)
(caption "Without done, each state stays")
```

```check
(choice
  (ask "state is YELLOW and done is 0 at an edge. What is state after the edge?")
  (right "YELLOW: without done, the case does not run, so state keeps its value")
  (wrong "RED"
    "The case is inside else if (done). With done = 0 no line sets state, so the register holds.")
  (hint "When does the case run?"))
```

---

## Reset

`reset` puts the machine in RED, a known state to start from. Every
state machine needs one: a simulator shows unknown values until
something sets them.

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: State Machines in Verilog")
```

```check
(text
  (ask "After reset, done is 1 at the next edge. What state is the light in? Type GREEN, YELLOW or RED.")
  (accept "GREEN")
  (wrong-if "YELLOW" "From RED, the default line runs: state <= GREEN.")
  (wrong-if "RED" "done is 1, so the state moves on from RED.")
  (hint "Reset gives RED. Which line runs for RED?"))
```

---

## Worked example

```example
(example
  (problem "After reset, done is 1 at 4 edges in a row. Trace the state.")
  (step "Reset: RED.")
  (step "Edges 1, 2, 3: GREEN, YELLOW, RED.")
  (step "Edge 4: GREEN again.")
  (answer "GREEN, and green is the only light on."))
```

```example
(example
  (problem "After reset, done at edges 1 to 5 is 1, 0, 1, 0, 1. Trace it.")
  (step "Edge 1, done: RED to GREEN.")
  (step "Edge 2, no done: stays GREEN. Edge 3, done: YELLOW.")
  (step (text (ask "Edge 4 has no done; edge 5 has done. Type the state after edge 5.") (accept "RED")
    (wrong-if "GREEN" "From YELLOW, done leads to RED. GREEN comes after RED.")))
  (answer "RED."))
```

---

## Practice

```check
(number
  (ask "state is GREEN. What is the value of the output yellow? Type 0 or 1.")
  (answer 0)
  (wrong-if 1 "yellow is (state == YELLOW). In GREEN that comparison is 0.")
  (hint "yellow is 1 only in the state YELLOW."))
```

```check
(number
  (ask "How many flip-flops does the state register of traffic use?")
  (answer 2)
  (wrong-if 3 "There are 3 states, but 2 bits are enough to number them 0 to 2.")
  (wrong-if 1 "1 bit gives only 2 codes; 3 states need 2 bits.")
  (hint "state is declared reg [1:0]."))
```

---

So: a state machine in Verilog is a state register, a `case` for the
next state, and outputs worked out from the state.
