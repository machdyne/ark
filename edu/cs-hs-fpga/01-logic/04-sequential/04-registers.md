# Registers

```lesson
(objective "Say what a register with enable and reset holds after each clock edge.")
(minutes 20)
(keywords "register" "enable (input)" "reset (input)")
```

One flip-flop stores one bit. To store a 4-bit number, put 4 D
flip-flops side by side, all on the same clock. This is a 4-bit
**register**. At each rising edge, it stores all 4 bits of its input D
at once, and its output Q shows them until the next edge.

Registers hold the numbers a processor works on, and the stored bits
of most sequential circuits.

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 3.2: registers, enabled flip-flops, resettable flip-flops")
```

```check
(number
  (ask "How many D flip-flops make an 8-bit register?")
  (answer 8)
  (wrong-if 1 "One flip-flop holds one bit. 8 bits need 8 of them, sharing one clock.")
  (wrong-if 256 "256 is how many values 8 bits can hold. Each bit needs one flip-flop: 8 in all.")
  (hint "One flip-flop per bit."))
```

---

## Enable

A plain register stores D at every edge. Often you want it to keep its
value instead. An **enable** input, EN, decides:

- EN = 1: at the edge, the register stores D.
- EN = 0: at the edge, it keeps what it has.

Inside, a 2-to-1 mux in front of each flip-flop does this: it passes D
when EN = 1, and feeds Q back in when EN = 0.

```check
(choice
  (ask "A register holds 0110. At the next edge D = 1001 and EN = 0. What does it hold after the edge?")
  (right "0110")
  (wrong "1001"
    "That happens when EN = 1. With EN = 0, the mux feeds Q back in, so the register keeps 0110.")
  (wrong "0000"
    "EN = 0 does not clear the register. It keeps the value it already has.")
  (hint "EN = 0 means keep."))
```

---

## Reset

A **reset** input, RST, puts the register into a known starting value,
usually 0. In the kind used in this course, RST = 1 makes the register
store 0000 at the next rising edge, whatever D and EN are.

Move the slider through 5 edges. The register starts at 0000.

```figure
(define e (slider 'e 1 5 1 "Edge" 1))
(define rows '(("1" "0101" "1" "0" "0101") ("2" "1111" "0" "0" "0101") ("3" "1111" "1" "0" "1111")
               ("4" "0011" "1" "1" "0000") ("5" "0011" "1" "0" "0011")))
(fp1-table 30 40 '("edge" "D" "EN" "RST" "Q after") rows (- e 1))
(text 160 175 (list-ref '("EN = 1: store D" "EN = 0: keep Q" "EN = 1: store D" "RST = 1: store 0000" "EN = 1: store D") (- e 1)) 'centre 'body)
(caption "A 4-bit register with enable and reset")
```

```check
(choice
  (ask "At edge 4, why does the register store 0000 although EN = 1?")
  (right "RST = 1, and reset wins over D and EN")
  (wrong "Because D = 0011 is read backward"
    "The register never reverses bits. RST = 1 makes it store 0000 whatever D is.")
  (wrong "Because EN = 1 clears it"
    "EN = 1 normally stores D. Here RST = 1 overrides it.")
  (hint "Look at the RST column."))
```

---

## A worked example

```example
(example
  (problem "A register holds 1010. Next edges: (D 0001, EN 1, RST 0), (D 0111, EN 0, RST 0), (D 0111, EN 0, RST 1). What does it hold after each?")
  (step "Edge 1: EN = 1, so it stores 0001.")
  (step "Edge 2: EN = 0, so it keeps 0001.")
  (step "Edge 3: RST = 1, so it stores 0000.")
  (answer "0001, 0001, 0000."))
```

```check
(text
  (ask "A register holds 0000. Next edge: D = 1100, EN = 1, RST = 0. What does it hold after the edge?")
  (accept "1100")
  (wrong-if "0000" "EN = 1 and RST = 0, so the register stores D.")
  (hint "EN = 1 means store D."))
```

---

## Practice

```check
(text
  (ask "A register holds 0111. Between two edges, D changes to 1000, with EN = 1. What does Q show before the next edge?")
  (accept "0111")
  (wrong-if "1000" "The register only stores at a rising edge. Until then, Q keeps 0111.")
  (hint "When does a register change?"))
```

```check
(choice
  (ask "Why give a register a reset input?")
  (right "So a circuit can start from a known value")
  (wrong "So it can store numbers larger than its bits allow"
    "Reset does not add any bits. It puts the register at a known value, usually 0.")
  (wrong "So it stores D faster"
    "Reset has nothing to do with speed. It sets a known value, such as when the power comes on.")
  (hint "What is in a register when the power first comes on?"))
```

So: a register is flip-flops side by side on one clock; enable decides
whether it stores D or keeps its value, and reset sets it to 0.
