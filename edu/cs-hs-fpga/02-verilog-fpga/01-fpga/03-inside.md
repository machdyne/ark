# Inside the grid

```lesson
(objective "Name the other parts of an FPGA: flip-flops beside the LUTs, IO pins, block RAM, carry chains.")
(minutes 20)
(keywords "logic cell (FPGA)" "IO pin (FPGA)" "block RAM" "carry chain")
```

An FPGA needs more than LUTs. This lesson names the other parts and
what each is for.

A LUT has no memory: it is combinational. So each LUT is paired with a
flip-flop that can store its output at a clock edge. A LUT and its
flip-flop together are a **logic cell**. A logic block holds several
logic cells.

```figure
(define s (toggle 'ff "Store"))
(fp2-box 40 70 70 60 "LUT")
(fp2-box 160 70 70 60 "flip-flop")
(line 20 85 40 85 'ink 1.5) (line 20 100 40 100 'ink 1.5) (line 20 115 40 115 'ink 1.5)
(line 110 100 160 100 'ink 1.5)
(dot 130 100)
(line 130 100 130 160 (if s 'grey 'ink) 1.5)
(line 130 160 260 160 (if s 'grey 'ink) 1.5)
(line 230 100 260 100 (if s 'ink 'grey) 1.5)
(text 290 104 (if s "out" "") 'centre 'small)
(text 290 164 (if s "" "out") 'centre 'small)
(text 195 145 "clock" 'centre 'tiny)
(frame 28 55 240 120 'grey 1)
(caption (if s "Output stored at the clock edge" "Output straight from the LUT"))
```

```sources
(source "Timeless Computing (docs/tc.md), Inside an FPGA: Flip-Flops and Carry Chains")
```

```check
(choice
  (ask "A design needs a register of 8 bits. What in the FPGA holds those bits?")
  (right "8 flip-flops, one in each of 8 logic cells")
  (wrong "8 LUTs"
    "A LUT's output follows its inputs; it keeps nothing when they change. Storing a bit is the flip-flop's job.")
  (wrong "1 LUT with 8 inputs"
    "A register remembers bits from one clock edge to the next. LUTs are combinational and cannot.")
  (hint "Which part of a logic cell remembers?"))
```

---

## Pins

Each pin of the chip has an **IO pin** block (IO is short for input
and output). Its settings make the pin an input, an output or both,
and choose the voltage it works at. Pins come in groups that share a
supply voltage, which the board's designer picks.

```sources
(source "Timeless Computing (docs/tc.md), Inside an FPGA: I/O Blocks")
```

```check
(choice
  (ask "A design lights an LED on one of the chip's pins. Which part makes that pin an output?")
  (right "The IO pin block of that pin, set by the configuration")
  (wrong "A LUT next to the pin"
    "A LUT computes the bit to show. Driving it out of the chip is the IO pin block's job.")
  (wrong "Nothing: every pin is always an output"
    "Then no pin could read a button. Each pin's IO pin block is set to be an input, an output or both.")
  (hint "Which part joins the inside of the chip to its pins?"))
```

---

## Block RAM

Memory made from flip-flops uses them up fast: 1 flip-flop per bit.
So FPGAs also have **block RAM**: memories of a few thousand bits each,
spread across the chip. A design uses them for its fast memories, such
as a processor's cache or a screen font.

```sources
(source "Timeless Computing (docs/tc.md), Inside an FPGA: Block RAM and DSP Blocks")
```

```check
(choice
  (ask "A design needs 16,384 bits of memory. Where should they go?")
  (right "In block RAM")
  (wrong "In 16,384 flip-flops"
    "That would use 16,384 logic cells just to store bits. Block RAM holds thousands of bits per block.")
  (hint "Which part is built to hold many bits?"))
```

---

## Carry chains

Adders and counters are everywhere. Passing each carry through the
routing would be slow. So logic blocks have a **carry chain**: a fast,
fixed path that carries from one bit's adder to the next. On the ECP5,
the FPGA in most of Machdyne's computers, each carry cell adds 2 bits.

```sources
(source "Timeless Computing (docs/tc.md), Inside an FPGA: Flip-Flops and Carry Chains")
(source "docs/zfpga.md, section 5.1")
```

```check
(number
  (ask "On an ECP5, a 24-bit counter uses carry cells that add 2 bits each. How many carry cells does it use?")
  (answer 12) (from "24 / 2")
  (wrong-if 24 "24 would be one cell per bit. Each ECP5 carry cell adds 2 bits.")
  (wrong-if 48 "Each cell handles 2 bits, so there are fewer cells than bits, not more.")
  (hint "Divide the bits by 2."))
```

---

## Worked example

```example
(example
  (problem "A design has a 4-bit counter and an XOR of 2 inputs going to a pin. Which FPGA parts does it use?")
  (step "The counter's 4 bits are stored: 4 flip-flops.")
  (step "Adding 1 each time uses the carry chain.")
  (step "The XOR is a function of 2 inputs: 1 LUT.")
  (answer "Flip-flops, a carry chain, a LUT, and an IO pin for the output."))
```

```example
(example
  (problem "A design reads a button and stores a table of 8,192 bits. Which parts does it use?")
  (step "The button reaches the chip through a pin: an IO pin block set as an input.")
  (step (choice (ask "Where does the table of 8,192 bits go?") (right "Block RAM")
    (wrong "LUTs" "LUTs hold small truth tables, 16 bits each on a 4-input LUT. A big table goes in block RAM.")))
  (answer "An IO pin block for the button, and block RAM for the table."))
```

---

## Practice

```check
(choice
  (ask "What is in a logic cell?")
  (right "A LUT and a flip-flop")
  (wrong "A block RAM and a pin"
    "Those are separate parts of the chip. A logic cell is a LUT with a flip-flop to store its output.")
  (wrong "An AND gate and an OR gate"
    "There are no fixed gates in the logic. The LUT stands in for any gate.")
  (hint "One part computes, one part remembers."))
```

```check
(choice
  (ask "Why do FPGAs have carry chains, when routing could carry the carries?")
  (right "Adding is common, and a fixed path is faster than the routing")
  (wrong "Routing cannot join two neighboring blocks"
    "It can. The carry chain is there for speed: each bit of a sum waits for the carry below it.")
  (hint "In a ripple-carry adder, what does each bit wait for?"))
```

---

So: logic cells pair a LUT with a flip-flop, IO pin blocks join the
chip to its pins, block RAM holds memories, and carry chains make
adding fast.
