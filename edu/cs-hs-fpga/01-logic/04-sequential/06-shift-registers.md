# Shift registers

```lesson
(objective "Give the contents of a shift register after each clock edge, and use one to turn serial data into parallel.")
(minutes 20)
(keywords "shift register" "serial (data)" "parallel (data)")
```

Chain D flip-flops so that each one's Q feeds the next one's D, all on
one clock. At every rising edge, each flip-flop takes the bit of the one
before it: the bits all move one place along. This is a
**shift register**.

The first flip-flop's D is the input. In this lesson the bits enter at
the left and move right, and the bit at the right end falls out.

Move the slider. The register starts at 0000, and the bits 1, 0, 1, 1
come in, one per edge.

```figure
(define e (slider 'e 0 4 0 "Edges" 1))
(define ins '(1 0 1 1))
(define (val e) (if (= e 0) 0 (+ (* 8 (list-ref ins (- e 1))) (floor (/ (val (- e 1)) 2)))))
(define v (val e))
(for-range 0 4 (lambda (k)
  (let ((x (+ 80 (* k 50))) (b (fp1-bit v (- 3 k))))
    (if (= b 1) (rect (+ x 1) 81 38 38 'ink))
    (frame x 80 40 40 'ink 1.5)
    (text (+ x 20) 107 (fmt b 0) 'centre 'big (if (= b 1) 'paper 'ink))
    (if (< k 3) (arrow (+ x 40) 100 (+ x 50) 100 'ink 1)))))
(arrow 40 100 80 100 'ink 1.5)
(text 30 70 "in" 'small)
(if (< e 4) (text 40 140 (string-append "next: " (fmt (list-ref ins e) 0)) 'small))
(text 160 180 (string-append "after " (fmt e 0) " edges: " (fp1-bin v 4)) 'centre 'body 'bold)
(caption "A 4-bit shift register, the bits moving right")
```

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 5.4.2, shift registers")
```

```check
(text
  (ask "A 4-bit shift register holds 0000. A 1 comes in at the left at the first edge, then 0 at the second. Write what it holds after 2 edges.")
  (accept "0100")
  (wrong-if "1000" "That is after 1 edge. At edge 2 the 1 moves one place right, and the new 0 comes in at the left.")
  (wrong-if "0010" "That moves the 1 twice. It came in at edge 1 and moved only once, at edge 2, so it is second from the left.")
  (hint "Use the slider and stop at 2 edges."))
```

---

## Serial and parallel

Bits sent one after another along one wire are **serial** data. Bits
sent all at once, one wire each, are **parallel** data.

A shift register turns serial into parallel: after 4 edges, the last 4
bits that came in on its one input wire stand side by side on its 4
outputs. Many links between computers and devices, such as USB, send serial
data, since a few wires are cheaper than many.

```check
(choice
  (ask "Bits arrive one per clock cycle on one wire. You need them as one 8-bit number. What do you use?")
  (right "An 8-bit shift register, read after 8 edges")
  (wrong "An 8-bit counter"
    "A counter counts edges; it does not store the bits that arrive. A shift register stores each one as it comes.")
  (wrong "A decoder"
    "A decoder is combinational: it cannot collect bits that arrive at different times.")
  (hint "Which circuit moves each new bit in and keeps the old ones?"))
```

---

## A worked example

```example
(example
  (problem "A shift register holds 1101. The bits 0, 0 come in at the left. What does it hold after each edge?")
  (step "Edge 1: every bit moves right, the right-hand 1 falls out, and 0 comes in: 0110.")
  (step "Edge 2: again: 0011.")
  (answer "0110, then 0011."))
```

```check
(text
  (ask "A shift register holds 1001. A 1 comes in at the left. What does it hold after the edge?")
  (accept "1100")
  (wrong-if "0011" "That shifts to the left. Here bits move right and the new bit comes in on the left.")
  (wrong-if "1001" "At a rising edge every bit moves one place. 1 comes in, and the right-hand 1 falls out.")
  (hint "New bit on the left, everything else one place right."))
```

---

## Practice

```check
(number
  (ask "A 4-bit shift register gets the serial bits 1, 1, 0, 1 in that order. After 4 edges, which bit of that order is at the right end? Type 1 for the first, 4 for the last.")
  (answer 1)
  (wrong-if 4 "The last bit came in most recently, so it is at the left end. The first bit has moved furthest: to the right end.")
  (hint "The bit that came in first has moved the most."))
```

```check
(choice
  (ask "Which sends 8 bits in one clock cycle?")
  (right "Parallel: 8 wires, one bit each")
  (wrong "Serial: 1 wire"
    "Serial sends one bit per cycle on its one wire, so 8 bits take 8 cycles.")
  (hint "How many bits can one wire send in one cycle?"))
```

So: a shift register moves every bit one place at each edge, and turns
serial bits into parallel ones.
