# From Verilog to bitstream

```lesson
(objective "Say what synthesis, placing, routing and packing do, and which file each writes.")
(minutes 20)
(keywords "zfpga" "netlist" "placement (FPGA)" "packing (FPGA)")
```

A Verilog file becomes a bitstream in four stages. On Zeitlos, one
tool runs all four on the machine itself.

**zfpga** is a set of FPGA tools that runs on Zeitlos and builds for
ECP5 FPGAs, such as the one in the Lakritz that Zeitlos runs on. Its
own documentation calls it
experimental: it builds small designs, such as a blinking LED, and
has worked on a real board, but it is not finished.

```sources
(source "docs/zfpga.md, the status at the top")
```

```check
(choice
  (ask "What does zfpga's documentation say about how ready it is?")
  (right "It is experimental: it builds small designs and has worked on a board")
  (wrong "It is finished and builds any design"
    "The docs call it experimental. Its own non-goals rule out large designs, such as Zeitlos's own gateware.")
  (hint "Read the status line again."))
```

---

## Four stages

1. **synth** (synthesis) reads the Verilog and writes a **netlist**:
   a list of LUTs, flip-flops and carry cells and the connections
   between them, with no place on the chip yet. File: `.zl`.
2. **place** does the **placement**: it gives every part of the
   netlist a site on the chip. File: `.zn`.
3. **pnr** does the routing: it finds a path through the routing
   switches for every connection, and writes the chip's settings.
   File: `.cfg`.
4. **pack** does the **packing**: it turns the settings into the
   bitstream. File: `.bit`.

```figure
(define k (slider 'k 0 4 0 "Stage" 1))
(define files '(".v" ".zl" ".zn" ".cfg" ".bit"))
(define stages '("synth" "place" "pnr" "pack"))
(for-range 0 5 (lambda (i)
  (let ((x (+ 8 (* 63 i))))
    (if (= i k) (fp2-box-on x 60 48 34 (list-ref files i)) (fp2-box x 60 48 34 (list-ref files i))))))
(for-range 0 4 (lambda (i)
  (let ((x (+ 56 (* 63 i))))
    (arrow x 77 (+ x 15) 77 'ink 2)
    (text (+ x 7) (+ 125 (* 18 (modulo i 2))) (list-ref stages i) 'centre 'small 'bold))))
(text 160 185 (list-ref '("the Verilog you write" "netlist: parts and connections" "every part placed" "routed: the chip's settings" "the bitstream") k) 'centre 'body)
```

```sources
(source "docs/zfpga-formats.md, section 1")
(source "Timeless Computing (docs/tc.md), Describing Hardware: From Description to Bitstream")
```

```check
(choice
  (ask "Which stage decides where on the chip each LUT goes?")
  (right "place")
  (wrong "synth" "synth decides which LUTs and flip-flops are needed, but gives them no place.")
  (wrong "pnr" "pnr routes the connections between parts that are already placed.")
  (hint "Its name says it."))
```

---

## Checked against bigger tools

Each stage does the job of a well-known open tool that runs on bigger
computers, and is tested against it: synth against yosys, place and
pnr against nextpnr, pack against ecppack. zfpga's pack makes the same
bitstream as ecppack, byte for byte.

```sources
(source "docs/zfpga.md, the status at the top and section 3")
```

```check
(choice
  (ask "zfpga pack and ecppack get the same .cfg. What do they write?")
  (right "The same bitstream, byte for byte")
  (wrong "Bitstreams that work the same but differ in their bytes"
    "pack is checked for exact sameness with ecppack: every byte must match.")
  (hint "How is pack checked?"))
```

---

## Practice

```check
(text
  (ask "Which stage reads a .zl file? Type its name.")
  (accept "place") (accept "zfpga place")
  (wrong-if "synth" "synth writes the .zl. The next stage reads it.")
  (wrong-if "pnr" "pnr reads the .zn, after placing.")
  (hint "The .zl is the netlist, before anything is placed."))
```

```check
(choice
  (ask "What is in a netlist?")
  (right "The design's LUTs, flip-flops and carry cells, and how they connect")
  (wrong "The bitstream's bits"
    "The bitstream comes last, from pack. A netlist is the parts list, before placing.")
  (wrong "The Verilog source, tidied up"
    "Synthesis has already turned the Verilog into FPGA parts. The netlist lists those parts.")
  (hint "What does synthesis produce?"))
```

```check
(choice
  (ask "Which file would you look at to see how a design was wired through the routing switches?")
  (right "The .cfg, written by pnr")
  (wrong "The .zl" "The .zl is from before placing; no routes exist yet.")
  (wrong "The .v" "The Verilog says what the circuit does, not how it is routed.")
  (hint "Which stage routes?"))
```

---

So: synth makes a netlist (`.zl`), place puts it on the chip (`.zn`),
pnr routes it (`.cfg`) and pack writes the bitstream (`.bit`).
