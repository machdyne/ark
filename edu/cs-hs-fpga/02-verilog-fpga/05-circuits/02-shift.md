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

# Lecture

## One line

In the lesson on the two arrows, a shift register took three lines,
one for each flip-flop. With a vector and concatenation, a whole shift
register is one line.

Here it is: shift4. q is four bits, declared reg, because it is set in
a clocked block.

At each edge, q takes the value in curly brackets: q bits 2 down to 0,
with in joined on the right.

```figure
(define s (said))
(still
  (text 30 50 "module shift4 (" 'small)
  (text 30 66 "  input clk, input in," 'small)
  (text 30 82 "  output reg [3:0] q);" 'small)
  (text 30 98 "  always @(posedge clk)" 'small)
  (text 30 114 "    q <= {q[2:0], in};" 'small)
  (text 30 130 "endmodule" 'small))
(if (= s 0) (text 160 190 "a whole shift register, one line" 'centre 'small 'bold))
(if (= s 1) (frame 40 70 150 16 'ink 1.5))
(if (>= s 2) (frame 54 102 134 16 'ink 1.5))
(if (>= s 2) (text 160 190 "{q[2:0], in}" 'centre 'big 'bold))
```

---

## Reading the brackets

Read the curly brackets slowly. q, 2 colon 0, is the low three bits of
q: bits 2, 1 and 0.

Then in is joined on the right. Together they make four bits: q2, q1,
q0, then in. With q at 0 1 1 0 and in at 1, that is 1 1 0 1.

Load that into q. Bit 3 gets the old q2, bit 2 the old q1, bit 1 the
old q0, and bit 0 gets in. The old q3 is dropped.

```figure
(define s (said))
(define old '("0" "1" "1" "0"))
(define nw '("1" "1" "0" "1"))
(define (bx k) (+ 70 (* 45 k)))
(still
  (text 62 72 "old" 'right 'small)
  (for-range 0 4
    (lambda (k)
      (frame (bx k) 50 36 36 'ink 1.2)
      (text (+ (bx k) 18) 74 (list-ref old k) 'centre 'body 'bold)
      (text (+ (bx k) 18) 44 (string-append "q[" (number->string (- 3 k)) "]") 'centre 'small))))
(if (= s 0) (frame 111 46 134 44 'ink 2))
(if (>= s 1)
  (begin
    (text 268 104 "in = 1" 'centre 'small 'bold)
    (text 160 205 "{q[2:0], in} = 1101" 'centre 'body 'bold)))
(if (>= s 2)
  (begin
    (text 62 152 "new" 'right 'small)
    (for-range 0 4
      (lambda (k)
        (frame (bx k) 130 36 36 'ink 1.2)
        (text (+ (bx k) 18) 154 (list-ref nw k) 'centre 'body 'bold)))
    (for-range 1 4
      (lambda (k) (arrow (+ (bx k) 18) 88 (+ (bx (- k 1)) 18) 128 'ink 1.2)))
    (arrow 262 110 228 128 'ink 1.2)
    (text 88 104 "dropped" 'centre 'small)))
```

---

## Serial in, parallel out

So every bit moves one place to the left, and in enters at the right.
One new bit arrives at each edge.

The bits come in one at a time, on a single wire: that is serial. But
all four can be read at once on q: that is parallel.

So this one line turns serial data into parallel. A serial link, which
sends bits one after another down one wire, can gather them at the far
end in a shift register like this.

```figure
(define ins '(1 0 1 1 0 0 1 0))
(define e (modulo (floor (/ (seconds) 1.2)) 9))
(define (qv n) (if (= n 0) 0 (modulo (+ (* 2 (qv (- n 1))) (list-ref ins (- n 1))) 16)))
(define v (qv e))
(still
  (for-range 0 4
    (lambda (k) (text (+ 97 (* 34 k)) 84 (string-append "q" (number->string (- 3 k))) 'centre 'small)))
  (arrow 255 107 218 107 'ink 1.5))
(for-range 0 4
  (lambda (k)
    (let ((x (+ 80 (* 34 k))) (b (fp2-bit v (- 3 k))))
      (if (= b 1) (rect x 90 34 34 'cool))
      (frame x 90 34 34 'ink 1.2)
      (text (+ x 17) 113 (number->string b) 'centre 'body 'bold))))
(text 160 45 (string-append "after " (number->string e) " edges") 'centre 'small)
(if (< e 8) (text 268 96 (string-append "in = " (number->string (list-ref ins e))) 'centre 'small))
(if (>= (said) 1)
  (begin
    (for-range 0 4 (lambda (k) (arrow (+ 97 (* 34 k)) 128 (+ 97 (* 34 k)) 150 'ink 1.2)))
    (text 148 168 "parallel out" 'centre 'small 'bold)
    (text 268 130 "serial in" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 205 "serial to parallel" 'centre 'body 'bold))
```

---

## An example, slowly

An example, slowly. q starts at 0 0 0 0. The input is 1, then 0, then
0, then 1, one bit per edge.

Edge 1: shift left, and 1 enters: 0 0 0 1.

Edge 2: shift, and 0 enters: 0 0 1 0. Edge 3: shift, and 0
enters: 0 1 0 0.

Edge 4: shift, and 1 enters: 1 0 0 1. The first bit to arrive is now at
the left end, in q3.

```figure
(define s (said))
(still (text 60 45 "start:" 'body) (text 220 45 "0000" 'body 'bold))
(if (>= s 1) (begin (text 60 75 "edge 1, in 1:" 'body) (text 220 75 "0001" 'body 'bold)))
(if (>= s 2)
  (begin
    (text 60 102 "edge 2, in 0:" 'body) (text 220 102 "0010" 'body 'bold)
    (text 60 129 "edge 3, in 0:" 'body) (text 220 129 "0100" 'body 'bold)))
(if (>= s 3)
  (begin
    (text 60 156 "edge 4, in 1:" 'body) (text 220 156 "1001" 'body 'bold)
    (text 160 200 "the first bit in is now q[3]" 'centre 'small)))
```

---

## Which way?

The common slip is to shift the wrong way. In shift4, in joins on the
right, so the bits move left.

Put in on the left instead, in, then q 3 colon 1, and the bits move
right. in enters at q3, and q0 is dropped.

Both are shift registers. Read where in is joined, and the direction
follows.

```figure
(define s (said))
(still
  (text 160 35 "q = 0011, in = 0" 'centre 'small)
  (text 40 70 "{q[2:0], in}" 'body 'bold)
  (arrow 240 66 200 66 'ink 2)
  (text 40 92 "0011 becomes 0110" 'small))
(if (>= s 1)
  (begin
    (text 40 140 "{in, q[3:1]}" 'body 'bold)
    (arrow 200 136 240 136 'ink 2)
    (text 40 162 "0011 becomes 0001" 'small)))
(if (>= s 2) (text 160 205 "where in joins sets the way" 'centre 'small 'bold))
```

---

## A running light

Now feed the top bit back into the bottom: q takes q 2 colon 0, joined
with q3. Nothing is dropped, and the pattern goes round and round.

With one bit set, that is a running light: a single lit LED stepping
along four LEDs.

But it needs a start. A reset input, rst, loads 0 0 0 1. If q started
at 0 0 0 0, the ring would have nothing to move, and would stay dark
forever.

```figure
(define s (said))
(define k (modulo (floor (seconds)) 4))
(still
  (text 30 35 "always @(posedge clk) begin" 'small)
  (text 30 51 "  if (rst)" 'small)
  (text 30 67 "    q <= 4'b0001;" 'small)
  (text 30 83 "  else" 'small)
  (text 30 99 "    q <= {q[2:0], q[3]};" 'small)
  (text 30 115 "end" 'small))
(if (= s 0) (frame 54 87 170 16 'ink 1.5))
(if (>= s 1)
  (for-range 0 4
    (lambda (i)
      (fp2-led (+ 70 (* 60 (- 3 i))) 160 (= i k) (string-append "q[" (number->string i) "]")))))
(if (>= s 2)
  (begin
    (frame 40 39 120 32 'ink 1.5)
    (text 240 60 "0000 stays dark" 'centre 'small 'bold)))
```

---

## After many edges

Where is the light after many edges? The lit bit moves one place per
edge, and comes back to q0 every 4 edges.

So after 9 edges, take away whole rounds of 4. 9 is 2 rounds of 4,
plus 1. After 1 more step, q is 0 0 1 0.

Only the remainder after dividing by 4 matters.

```figure
(define (row e)
  (let ((x (if (< e 5) 70 190)) (y (+ 50 (* 20 (modulo e 5)))))
    (text x y (string-append (number->string e) ":  " (fp2-bin (expt 2 (modulo e 4)) 4)) 'small)))
(still (for-range 0 10 row))
(if (>= (said) 1)
  (begin
    (frame 186 118 76 17 'ink 1.5)
    (text 160 165 "9 = 2 x 4 + 1" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 200 "only the remainder counts" 'centre 'small))
```

---

## In short

One line, q arrow q 2 colon 0 joined with in, is a whole shift
register. At each edge the bits move left, the top one drops out, and
in enters at bit 0.

Feed the top bit back in instead, and the pattern goes round. Reset it
to a starting pattern first.

Next, the practice.

```figure
(define s (said))
(still (text 160 50 "q <= {q[2:0], in};" 'centre 'body 'bold))
(text 160 75 "shift left, in at bit 0" 'centre 'small)
(if (>= s 1)
  (begin
    (text 160 125 "q <= {q[2:0], q[3]};" 'centre 'body 'bold)
    (text 160 150 "round and round, after a reset" 'centre 'small)))
(if (>= s 2) (text 160 200 "next: practice" 'centre 'body))
```
