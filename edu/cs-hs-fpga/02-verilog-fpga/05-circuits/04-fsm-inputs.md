# A machine that takes coins

```lesson
(objective "Write a state machine that reacts to an input (a vending machine) and trace it through a sequence of inputs.")
(minutes 25)
```

The traffic light had one input. A vending machine reacts to which
coin comes in, so its next state depends on the input as well as the
state.

This machine takes coins worth 1 and 2 (`c1`, `c2`, one at a time,
each 1 for one clock edge). An item costs 3. Each state is the money
so far, plus SELL, which lasts one edge, then goes back to ZERO. It
gives no change.

```verilog
localparam ZERO = 2'd0, ONE = 2'd1,
           TWO = 2'd2, SELL = 2'd3;
reg [1:0] state;
always @(posedge clk) begin
  if (rst)
    state <= ZERO;
  else
    case (state)
      ZERO:
        if (c2) state <= TWO;
        else if (c1) state <= ONE;
      ONE:
        if (c2) state <= SELL;
        else if (c1) state <= TWO;
      TWO:
        if (c1 || c2) state <= SELL;
      default:
        state <= ZERO;
    endcase
end
assign sell = (state == SELL);
```

```check
(text
  (ask "The machine is in ONE and a coin of 2 comes in. What is the next state?")
  (accept "SELL")
  (wrong-if "TWO" "c2 adds 2 to the 1 already in: 3, enough to sell. The line is if (c2) state <= SELL.")
  (wrong-if "ZERO" "The machine sells first: ONE plus 2 is 3, so it goes to SELL.")
  (hint "Find the ONE: lines, then the line for c2."))
```

---

## No coin, no change

In ZERO, ONE and TWO, an edge with no coin sets nothing, so the state
register keeps its value. That is right here: the money waits. It is a
clocked block, so it is not a latch.

```figure
(define s (choice 'st '("ZERO" "ONE" "TWO" "SELL") "state"))
(fp2-state 50 70 28 "ZERO" (= s 0))
(fp2-state 160 70 28 "ONE" (= s 1))
(fp2-state 270 70 28 "TWO" (= s 2))
(fp2-state 160 170 28 "SELL" (= s 3))
(arrow 78 70 130 70 'ink 1.5) (text 104 64 "c1" 'centre 'tiny)
(arrow 188 70 240 70 'ink 1.5) (text 214 64 "c1" 'centre 'tiny)
(path '(50 42 50 26 270 26) 'ink 1.5) (arrow 270 26 270 41 'ink 1.5) (text 160 22 "c2" 'centre 'tiny)
(arrow 160 98 160 140 'ink 1.5) (text 166 122 "c2" 'left 'tiny)
(arrow 254 94 184 152 'ink 1.5) (text 232 132 "c1 or c2" 'left 'tiny)
(arrow 132 172 62 98 'ink 1.5) (text 82 146 "always" 'right 'tiny)
(caption (if (= s 3) "sell = 1 in this state" "sell = 0; no coin: stay"))
```

```check
(choice
  (ask "The machine is in TWO. 3 edges pass with no coin. What state is it in?")
  (right "TWO")
  (wrong "ZERO" "Nothing resets the money. With no coin, no line sets state, and it holds TWO.")
  (wrong "SELL" "SELL needs a coin from TWO. With none, it waits.")
  (hint "Which line runs in TWO when c1 and c2 are 0?"))
```

---

## Worked example

```example
(example
  (problem "After reset, coins come at edges 1, 2 and 3: c1, c1, c1. Trace it.")
  (step "Reset: ZERO.")
  (step "Edge 1, c1: ONE. Edge 2, c1: TWO.")
  (step "Edge 3, c1: SELL, and sell is 1.")
  (answer "SELL after edge 3; ZERO again after edge 4."))
```

```example
(example
  (problem "After reset: edge 1 c1, edge 2 no coin, edge 3 c2. Trace it.")
  (step "Edge 1, c1: ONE.")
  (step "Edge 2, no coin: still ONE.")
  (step (text (ask "Edge 3, c2: type the state.") (accept "SELL")
    (wrong-if "THREE" "There is no state THREE. 1 + 2 = 3 is enough, so it goes to SELL.")))
  (answer "SELL."))
```

---

## Practice

```check
(text
  (ask "After reset: edge 1 c2, edge 2 c2. What state is it in after edge 2?")
  (accept "SELL")
  (wrong-if "ZERO" "After edge 2 it is in SELL. It goes to ZERO only at the edge after.")
  (hint "ZERO with c2 goes to TWO. Then TWO with any coin..."))
```

```check
(number
  (ask "In SELL, what is the output sell? Type 0 or 1.")
  (answer 1)
  (hint "sell is (state == SELL)."))
```

```check
(choice
  (ask "Why does this machine need the input to choose its next state, when the traffic light did not?")
  (right "The next state depends on which coin came, not only on the present state")
  (wrong "Because it has 4 states instead of 3"
    "The number of states is not the reason. From ONE it can go to TWO or SELL, depending on the coin.")
  (hint "From ONE, how many different next states are there?"))
```

---

So: a state machine with inputs tests them inside each state's line of
the `case`, and keeps its state when no input asks it to change.
