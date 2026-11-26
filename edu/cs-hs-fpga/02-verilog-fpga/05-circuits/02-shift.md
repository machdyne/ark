# Shift registers and patterns

```lesson
(objective "Write a shift register and a pattern in it, and predict its contents after some clock edges.")
(minutes 20)
```

With a vector and concatenation, a whole shift register is one line.

```verilog
module shift4 (input clk, input in,
               output reg [3:0] q);
  always @(posedge clk)
    q <= {q[2:0], in};
endmodule
```

`{q[2:0], in}` is the low 3 bits of `q` with `in` joined on the right.
Loading it into `q` moves every bit one place left, drops the old
`q[3]`, and puts `in` into `q[0]`: serial in, parallel out.

```figure
(define e (slider 'e 0 5 0 "Edges" 1))
(define ins '(1 1 0 1 0))
(define vals '(0 1 3 6 13 10))
(fp2-bits 100 60 4 (list-ref vals e) 30)
(text 160 130 (string-append "q = " (fp2-bin (list-ref vals e) 4)) 'centre 'body 'bold)
(text 160 160 "in at edges 1 to 5: 1, 1, 0, 1, 0" 'centre 'small)
(caption "Each edge: shift left, in enters at bit 0")
```

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: Numbers and Vectors")
```

```check
(text
  (ask "q is 4'b0011 and in is 0. What is q after the next edge? Type 4 bits.")
  (accept "0110") (accept "4'b0110")
  (wrong-if "0001" "That shifts right. {q[2:0], in} moves the bits left and puts in at the right.")
  (wrong-if "0111" "in is 0, so the new bit 0 is 0, not 1.")
  (hint "Drop the leftmost bit, shift the rest left, and put in at the right."))
```

---

## A running light

Feed the top bit back into the bottom and the pattern goes round and
round. After a reset to `4'b0001`, one lit bit runs along 4 LEDs:

```verilog
always @(posedge clk) begin
  if (rst)
    q <= 4'b0001;
  else
    q <= {q[2:0], q[3]};
end
```

```figure
(define t (seconds))
(define k (modulo (floor t) 4))
(for-range 0 4 (lambda (i)
  (fp2-led (+ 70 (* 60 (- 3 i))) 100 (= i k) (string-append "q[" (number->string i) "]"))))
(caption "One step a second here; the real one steps at each edge")
```

```check
(text
  (ask "q is 4'b1000 in the running light. What is it after the next edge? Type 4 bits.")
  (accept "0001") (accept "4'b0001")
  (wrong-if "0000" "The top bit is not dropped here: {q[2:0], q[3]} puts it back in at the bottom.")
  (hint "The bit leaving the top comes back in at bit 0."))
```

---

## Worked example

```example
(example
  (problem "shift4 starts at 0000. in is 1, 0, 1 at edges 1, 2, 3. Find q after edge 3.")
  (step "Edge 1: 0000 shifts, 1 enters: 0001.")
  (step "Edge 2: 0001 shifts, 0 enters: 0010.")
  (step "Edge 3: 0010 shifts, 1 enters: 0101.")
  (answer "q = 4'b0101."))
```

```example
(example
  (problem "The running light is reset to 0001. Find q after 6 edges.")
  (step "Every 4 edges the lit bit comes back to bit 0.")
  (step "6 edges is 4 edges, back to 0001, then 2 more.")
  (step (text (ask "Type q's 4 bits.") (accept "0100") (accept "4'b0100")
    (wrong-if "0010" "That is after 1 more edge. After 4 it is 0001, then 2 more steps: 0010, 0100.")))
  (answer "q = 4'b0100."))
```

---

## Practice

```check
(text
  (ask "shift4 holds 4'b1011 and in is 1. What is q after one edge? Type 4 bits.")
  (accept "0111") (accept "4'b0111")
  (wrong-if "1101" "That moves bits right. Shifting left drops bit 3 and adds in at bit 0.")
  (hint "Take the low 3 bits, 011, and put in after them."))
```

```check
(number
  (ask "After how many edges does the 4-bit running light first come back to 0001?")
  (answer 4)
  (wrong-if 3 "After 3 edges it is 1000. One more edge brings the bit round to 0001.")
  (hint "The lit bit moves one place each edge, round 4 places."))
```

---

So: `q <= {q[2:0], in}` shifts in a new bit, and `q <= {q[2:0], q[3]}`
sends the pattern round.
