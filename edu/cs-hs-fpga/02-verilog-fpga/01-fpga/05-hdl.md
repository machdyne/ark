# Describing hardware in words

```lesson
(objective "Say why circuits are described in a hardware description language, and what simulation and synthesis do with the description.")
(minutes 15)
(keywords "hardware description language" "Verilog" "simulation (of a circuit)" "synthesis")
```

Nobody sets a bitstream's bits by hand. You describe the circuit in
words, and tools work out the bits.

Drawing a circuit of thousands of gates takes too long and is hard to
change. So circuits are described in text, in a **hardware description
language** (HDL). This course uses **Verilog**, an HDL created in 1984
and later made an IEEE standard. VHDL is the other common one.

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: A Different Kind of Language")
(source "IEEE Std 1364-2001, IEEE Standard Verilog Hardware Description Language")
```

```check
(choice
  (ask "Why are large circuits written in an HDL instead of drawn gate by gate?")
  (right "Text is quicker to write, read and change for thousands of gates")
  (wrong "An FPGA can only read text, not drawings"
    "An FPGA reads neither: it loads a bitstream. The HDL is for people and tools, before the bitstream exists.")
  (wrong "Drawings cannot show flip-flops"
    "Part 1 drew flip-flops. The trouble with drawings is size: thousands of gates are slow to draw and change.")
  (hint "Think of a circuit with 20,000 LUTs."))
```

---

## Not a program

Verilog looks a little like a programming language, but it is not
one. A program is steps done one after another. A Verilog description
is a list of hardware parts that all exist, and all work, at the same
time. An XOR written in Verilog is a gate that is always there.

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: A Different Kind of Language")
```

```check
(choice
  (ask "A Verilog file describes an AND gate on one line and an OR gate on the next. When does the OR gate work?")
  (right "All the time, at the same time as the AND gate")
  (wrong "Only after the AND gate has finished"
    "That is how a program runs. Hardware parts all work at once; the order of the lines does not matter.")
  (hint "Is a Verilog file a list of steps, or a list of parts?"))
```

---

## Two things tools do

- **Simulation**: a program works out what the described circuit
  would do, step by step in time, so you can check it before building
  it. Every signal can be looked at.
- **Synthesis**: a tool turns the description into the parts the FPGA
  has: LUTs, flip-flops, carry chains. Later tools place those parts on
  the chip and write the bitstream.

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: Simulation; From Description to Bitstream")
```

```figure
(fp2-box 10 40 80 40 "Verilog")
(arrow 90 60 130 60 'ink 2)
(text 110 30 "synthesis" 'centre 'tiny)
(fp2-box 130 40 80 40 "LUTs, FFs")
(arrow 210 60 240 60 'ink 2)
(fp2-box 240 40 70 40 "bitstream")
(arrow 50 80 50 130 'ink 2)
(text 56 108 "simulation" 'left 'tiny)
(fp2-box 10 130 120 40 "what it would do")
(caption "One description, two uses")
```

```check
(choice
  (ask "You want to know whether your counter counts right before you load it into a chip. What do you use?")
  (right "Simulation")
  (wrong "Synthesis"
    "Synthesis turns the description into FPGA parts. It does not show what the circuit does over time.")
  (hint "Which tool works out what the circuit would do?"))
```

---

## Practice

```check
(choice
  (ask "What does synthesis produce from a Verilog description?")
  (right "The LUTs, flip-flops and other FPGA parts the circuit needs, and how they connect")
  (wrong "A picture of the circuit's outputs over time"
    "That is what simulation shows. Synthesis maps the description onto the chip's parts.")
  (wrong "A program for a processor to run"
    "Verilog describes hardware. Synthesis turns it into hardware parts, not into a program.")
  (hint "Synthesis is the first step towards the bitstream."))
```

```check
(choice
  (ask "Why can you look at every signal in a simulation, but not inside a chip?")
  (right "A simulation is a program that computes every signal; a chip's insides cannot be probed directly")
  (wrong "Chips have no signals inside"
    "Chips are full of signals. You just cannot reach most of them with a probe.")
  (hint "Where do the signals live in a simulation?"))
```

---

So: circuits are described in an HDL such as Verilog; simulation checks
the description and synthesis turns it into FPGA parts.
