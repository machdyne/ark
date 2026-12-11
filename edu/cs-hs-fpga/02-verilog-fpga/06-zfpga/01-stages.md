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

# Lecture

## From text to chip

You can now write a circuit in Verilog. But an FPGA cannot read
Verilog. It needs its settings: a long string of bits called a
bitstream.

Getting from one to the other takes four stages. Each stage reads the
file the last one wrote, and writes a new one.

In this lecture you will follow a design through all four.

```figure
(fp2-box 30 80 70 50 ".v")
(text 65 150 "Verilog" 'centre 'small)
(fp2-box 220 80 70 50 ".bit")
(text 255 150 "bitstream" 'centre 'small)
(if (>= (said) 1)
  (begin
    (arrow 100 105 220 105 'ink 2)
    (text 160 95 "4 stages" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 210 "follow one design" 'centre 'body))
```

---

## zfpga

On most computers, these stages are done by large programs. On
Zeitlos, one set of tools, called zfpga, runs all four on the machine
itself.

It builds for ECP5 FPGAs, such as the one in the Lakritz that Zeitlos
runs on.

Its own documentation calls it experimental. It builds small designs,
such as a blinking LED, and it has worked on a real board. But it is
not finished.

```figure
(fp2-box-on 100 50 120 50 "zfpga")
(text 160 125 "runs on Zeitlos itself" 'centre 'small)
(if (>= (said) 1) (text 160 160 "builds for ECP5 FPGAs" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 200 "experimental: small designs" 'centre 'body))
```

---

## Synthesis

The first stage is synth, short for synthesis. It reads your Verilog
and works out which parts of the FPGA it needs.

Those parts are LUTs, the small tables inside logic blocks; flip-flops;
and carry cells, for fast adding.

Synth writes a netlist: a list of those parts and the connections
between them. Nothing has a place on the chip yet. Its file ends in dot
z l.

```figure
(define s (said))
(fp2-box 20 40 60 40 ".v")
(if (>= s 0) (arrow 80 60 120 60 'ink 2))
(text 100 52 "synth" 'centre 'tiny)
(if (>= s 1)
  (begin
    (fp2-box 130 30 50 26 "LUT")
    (fp2-box 200 30 50 26 "FF")
    (fp2-box 130 80 50 26 "FF")
    (fp2-box 200 80 50 26 "CARRY")))
(if (>= s 2)
  (begin
    (line 180 43 200 43 'ink 1)
    (line 155 56 155 80 'ink 1)
    (line 180 93 200 93 'ink 1)
    (text 190 140 "netlist: parts + connections" 'centre 'small 'bold)
    (text 190 160 ".zl  (no places yet)" 'centre 'small)))
```

---

## Placement

The second stage is place. It gives every part of the netlist a site:
a real spot on the chip, where one of its blocks sits.

Parts that are joined are best put near each other, so their wires are
short.

Place writes the netlist again, now with a site for every part. Its
file ends in dot z n.

```figure
(define p (clamp (- (* 0.5 (- (seconds) (* 4 (floor (/ (seconds) 4))))) 0.2) 0 1))
(define parts '(("LUT" 20 40 140 70) ("FF" 20 80 180 70) ("FF" 20 120 140 110) ("CARRY" 20 160 180 110)))
(for-range 0 4 (lambda (r) (for-range 0 4 (lambda (c)
  (frame (+ 140 (* 40 c)) (+ 30 (* 40 r)) 34 30 'grey 1)))))
(for-each
  (lambda (q)
    (let ((x (lerp (list-ref q 1) (list-ref q 3) p)) (y (lerp (list-ref q 2) (list-ref q 4) p)))
      (rect x y 34 30 'cool)
      (frame x y 34 30 'ink 1.2)
      (text (+ x 17) (+ y 19) (list-ref q 0) 'centre 'tiny)))
  parts)
(if (>= (said) 1) (text 160 205 "joined parts: near each other" 'centre 'small))
(if (>= (said) 2) (text 160 225 ".zn: every part has a site" 'centre 'small 'bold))
```

---

## Routing

The third stage is p n r, for place and route. Here it does the
routing.

For every connection in the netlist, it finds a path through the
routing wires, and decides which switches to turn on.

Then it writes the chip's settings: what every block does, and every
switch. Its file ends in dot c f g.

```figure
(define t (seconds))
(define n (if (>= (said) 1) (modulo (floor (* 3 t)) 6) 5))
(for-range 0 4 (lambda (r) (for-range 0 4 (lambda (c)
  (frame (+ 60 (* 50 c)) (+ 30 (* 40 r)) 30 24 'grey 1)))))
(fp2-box-on 60 30 30 24 "A")
(fp2-box-on 210 150 30 24 "B")
(define pts '(90 42 100 42 100 102 150 102 200 102 200 162 210 162))
(define (seg i) (line (list-ref pts (* 2 i)) (list-ref pts (+ 1 (* 2 i)))
                      (list-ref pts (+ 2 (* 2 i))) (list-ref pts (+ 3 (* 2 i))) 'ink 2))
(for-range 0 (+ n 1) seg)
(if (>= n 1) (circle 100 42 3 'ink))
(if (>= n 3) (circle 150 102 3 'ink))
(if (>= n 5) (circle 200 162 3 'ink))
(if (>= (said) 2) (text 160 215 ".cfg: blocks and switches" 'centre 'small 'bold))
```

---

## Packing

The last stage is pack. It does the packing: it turns the settings
into the bitstream, in exactly the form the chip expects.

The bitstream is just a long run of ones and zeros. Its file ends in
dot bit.

Load it into the FPGA, and the chip becomes your circuit.

```figure
(define n (floor (* 6 (seconds))))
(fp2-box 20 70 70 50 ".cfg")
(arrow 90 95 130 95 'ink 2)
(text 110 87 "pack" 'centre 'tiny)
(for-range 0 6 (lambda (r)
  (text 140 (+ 50 (* 16 r)) (fp2-bin (modulo (* (+ n r 3) 40503) 65536) 16) 'small)))
(if (>= (said) 1) (text 210 165 ".bit" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 210 "load it: the chip is your circuit" 'centre 'small))
```

---

## A common mix-up

People often mix up the stages. Here is a way to keep them apart: ask
what each one decides.

Synth decides which parts are needed, but not where they go. Place
decides where each part goes, but joins nothing. P n r decides how the
parts are joined.

So to see how a design was wired through the switches, look at the dot
c f g file, from p n r. The Verilog says what the circuit does, not how
it is routed.

```figure
(define s (said))
(text 40 50 "synth" 'body 'bold) (text 120 50 "which parts" 'small)
(if (>= s 1)
  (begin
    (text 40 80 "place" 'body 'bold) (text 120 80 "where they go" 'small)
    (text 40 110 "pnr" 'body 'bold) (text 120 110 "how they are joined" 'small)
    (text 40 140 "pack" 'body 'bold) (text 120 140 "the bits to load" 'small)))
(if (>= s 2) (text 160 200 "wiring? look in the .cfg" 'centre 'body 'bold))
```

---

## One design, slowly

Take a blinking LED. You write it in Verilog: a counter, and the LED
on one of its bits. That is the dot v file.

Synth turns it into parts: flip-flops to hold the count, and LUTs and
carry cells to add one. That is the netlist.

Place puts each part on a site of the chip.

P n r joins them through the routing, and writes the settings.

Pack turns the settings into the bitstream. Load it, and the LED
blinks.

```figure
(define k (said))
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
(if (= k 4) (fp2-led 285 205 (< (- (seconds) (floor (seconds))) 0.5) ""))
```

---

## Checked against bigger tools

How do you know a new tool is right? You compare it with one that is
known to work.

Each zfpga stage does the job of a well-known open tool that runs on
bigger computers, and is tested against it. Synth is checked against
yosys. Place and p n r are checked against nextpnr. Pack is checked
against ecppack.

Pack's bitstream matches ecppack's byte for byte. Splitting the work
into stages, each with its own file, helps: each stage can be checked
on its own.

```figure
(define s (said))
(text 80 40 "zfpga" 'centre 'body 'bold)
(text 230 40 "checked against" 'centre 'small)
(if (>= s 1)
  (begin
    (text 80 80 "synth" 'centre 'body) (text 230 80 "yosys" 'centre 'body)
    (text 80 110 "place, pnr" 'centre 'body) (text 230 110 "nextpnr" 'centre 'body)
    (text 80 140 "pack" 'centre 'body) (text 230 140 "ecppack" 'centre 'body)))
(if (>= s 2) (text 160 195 "pack: the same, byte for byte" 'centre 'small 'bold))
```

---

## In short

Four stages turn Verilog into a bitstream.

Synth writes a netlist, the dot z l. Place gives each part a site, the
dot z n. P n r routes it and writes the settings, the dot c f g. Pack
writes the bitstream, the dot bit.

On Zeitlos, zfpga runs all four, on the machine itself. Next, the
practice.

```figure
(define files '(".v" ".zl" ".zn" ".cfg" ".bit"))
(for-range 0 5 (lambda (i)
  (fp2-box (+ 8 (* 63 i)) 60 48 34 (list-ref files i))))
(for-range 0 4 (lambda (i)
  (arrow (+ 56 (* 63 i)) 77 (+ 71 (* 63 i)) 77 'ink 2)))
(if (>= (said) 1) (text 160 140 "synth, place, pnr, pack" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 190 "zfpga: on Zeitlos itself" 'centre 'small))
```

```sources
(source "docs/zfpga.md, the status at the top and section 3")
(source "docs/zfpga-formats.md, section 1")
(source "Timeless Computing (docs/tc.md), Describing Hardware: From Description to Bitstream")
```
