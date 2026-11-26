# Fetch, decode, execute

```lesson
(objective "Describe the fetch-decode-execute cycle and count clock cycles per instruction.")
(standards "3A-CS-02")
(minutes 20)
(keywords "fetch" "decode (an instruction)" "execute (an instruction)")
```

A CPU runs a program by doing three steps again and again, as long as
it is switched on:

1. **Fetch**: read the instruction at the address in the program
   counter.
2. **Decode**: work out what the instruction asks for: which operation,
   which registers, which number.
3. **Execute**: do the operation and write the result to a register or
   to memory. Then move the PC on, 4 bytes, unless the instruction
   sends it elsewhere.

```sources
(source "Timeless Computing (docs/tc.md), The Computer: Fetch, Decode, Execute")
```

```check
(choice
  (ask "In which step does the CPU find out which registers an instruction uses?")
  (right "Decode")
  (wrong "Fetch"
    "Fetch only reads the instruction's 32 bits from memory. Working out what they mean is the next step.")
  (wrong "Execute"
    "By the time it executes, the CPU must already know the registers. It finds them out while decoding.")
  (hint "Which step works out what the instruction asks for?"))
```

---

## The cycle

Move the slider through one instruction.

```figure
(define s (slider 's 0 2 0 "Step" 1))
(define names '("fetch" "decode" "execute"))
(define what '("read the instruction at the PC" "find the operation and registers" "do it, then move the PC on"))
(for-range 0 3 (lambda (i)
  (let ((x (+ 20 (* 100 i))))
    (if (= i s) (rect x 60 80 50 'warm))
    (frame x 60 80 50 'ink 1.5)
    (rect (+ x 8) 76 64 16 'paper)
    (text (+ x 40) 89 (list-ref names i) 'centre 'small 'bold)
    (if (< i 2) (arrow (+ x 82) 85 (+ x 98) 85 'ink 1.5)))))
(path '(260 110 260 140 60 140 60 112) 'ink 1.5)
(arrow 60 120 60 112 'ink 1.5)
(text 160 170 (list-ref what s) 'centre 'small)
(caption "Then the cycle starts again with the next instruction.")
```

```check
(choice
  (ask "After the execute step, what does the CPU do next?")
  (right "It fetches the next instruction, at the address now in the PC")
  (wrong "It stops and waits for the next program"
    "The cycle never stops while the CPU is on. It fetches again from wherever the PC now points.")
  (wrong "It decodes the same instruction again"
    "That instruction is done. The PC has moved, and the next fetch reads a new instruction.")
  (hint "The steps repeat."))
```

---

## Clock cycles

Each step takes one or more clock cycles. Zeitlos's experimental core,
zeitlos32, steps through a few states for each instruction:

| State | What happens |
|---|---|
| FETCH, FWAIT | ask memory for the instruction, wait for it |
| RS | read the registers it needs |
| EX | compute; most instructions finish here |

That is 5 clock cycles for an add when memory answers in one cycle,
and 8 for an instruction that reads a word from memory.

```sources
(source "docs/zeitlos32.md, Design (a multicycle state machine; 5 cycles for an ALU instruction, 8 for a load)")
```

```check
(number
  (ask "zeitlos32 runs 10 add instructions, 5 clock cycles each. How many cycles is that?")
  (answer 50) (from "10 * 5")
  (wrong-if 15 "That adds 10 and 5. Each of the 10 instructions takes 5 cycles.")
  (hint "10 instructions x 5 cycles."))
```

---

## How fast?

A simple CPU like this, at 48 MHz and about 5 cycles an instruction,
does about 10 million instructions a second. That is a thousand or more
times slower than a modern desktop computer, which does many
instructions at once in every cycle. It is still enough to edit text,
draw, and play music, if the software is written with care.

```sources
(source "Timeless Computing (docs/tc.md), The Computer: Speed")
```

```check
(number
  (ask "A CPU runs at 48 MHz and takes 4 cycles for each instruction. How many million instructions a second is that?")
  (answer 12) (from "48 / 4")
  (wrong-if 192 "That multiplies. Each instruction uses up 4 cycles, so there are fewer instructions than cycles: divide.")
  (hint "48 million cycles, 4 per instruction."))
```

---

## Practice

```check
(choice
  (ask "Put the steps in order for one instruction. Which order is right?")
  (right "Fetch, decode, execute")
  (wrong "Decode, fetch, execute"
    "The CPU cannot work out what an instruction means before it has read it from memory. Fetch comes first.")
  (wrong "Execute, fetch, decode"
    "The CPU must know what to do before it does it, so execute comes last.")
  (hint "First get it, then understand it, then do it."))
```

So: a CPU fetches an instruction at the PC, decodes it, executes it,
and starts again, each step taking clock cycles.
