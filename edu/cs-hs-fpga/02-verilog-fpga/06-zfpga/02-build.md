# zfpga build

```lesson
(objective "Build the example blinky with zfpga build ... -b <board>, with a whole path, and know what it writes.")
(minutes 25)
(keywords "constraints file" "board profile (FPGA)")
```

One command runs all four stages. Before you run it, zfpga needs to
know two things about your board.

A **constraints file** says which port goes to which pin of the chip,
and how each pin is set up. For the Lakritz it has lines such as:

```text
LOCATE COMP "CLK_48" SITE "A7";
LOCATE COMP "LED_B"  SITE "A2";
```

So the port `LED_B` of your top module goes to the chip's pin A2,
where the board's LED is. Port names must match the names in the
file.

```sources
(source "docs/zfpga.md, section 5.1; sw/apps/zfpga/synth_map.c (the error for a port with no pin)")
(source "Timeless Computing (docs/tc.md), Describing Hardware: From Description to Bitstream")
```

```check
(choice
  (ask "Your top module calls its LED output led. The Lakritz constraints file names the LED pin LED_B. What happens?")
  (right "zfpga stops with an error: port led has no pin")
  (wrong "zfpga guesses that led means LED_B"
    "Names must match exactly. Verilog even tells capitals apart. Call the port LED_B.")
  (hint "How does zfpga find a port's pin?"))
```

---

## Board profiles

A **board profile** is a 4-line file that names the FPGA chip, its
package, the board's constraints file, and the options for packing.
The profiles are in `/data/zfpga/boards`; the Lakritz's is
`lakritz.brd`. You choose one with `-b` and the board's name:

```text
$ zfpga build /data/zfpga/examples/blink.v -b lakritz
```

Put your own board's name after `-b`. Run it in posix, a shell (a
program where you type commands): open the `term` app and click
**POSIX** on its start panel.

```sources
(source "docs/zfpga-formats.md, section 7; docs/posix.md, the start")
```

```check
(text
  (ask "Which option names the board profile? Type it.")
  (accept "-b")
  (wrong-if "-l" "-l gives a constraints file to synth alone. zfpga build takes a board name with -b.")
  (hint "b for board."))
```

---

## Two rules

- **Give whole paths**, starting with `/`. zfpga gets its words exactly
  as typed, so `blink.v` alone means `/blink.v`, at the top of the
  card.
- **Short names**: at most 8 characters, a dot, and at most 3, such as
  `slow.v`. The card's files cannot have longer names, and
  `zfpga build` refuses a name whose outputs would not fit.

```sources
(source "docs/zfpga-formats.md, section 7")
```

```check
(choice
  (ask "Which name can you give your design?")
  (right "/home/fast.v")
  (wrong "/home/fastblinker.v"
    "fastblinker has 11 characters before the dot. zfpga wants at most 8.")
  (wrong "fast.v"
    "The name is fine, but without a whole path zfpga looks for /fast.v at the top of the card.")
  (hint "A whole path, and at most 8 characters before the dot."))
```

---

## What it writes

Each stage leaves its file beside the input, with the same name:
`blink.zl`, `blink.zn`, `blink.cfg` and `blink.bit`. As it works, zfpga
prints a line for each stage, ending with one that starts
`zfpga: wrote`. Wait for that line before you run anything else.

```sources
(source "docs/zfpga-formats.md, section 7; docs/zfpga-test.md, section 2")
```

```check
(text
  (ask "You build /home/slow.v. What is the full path of the bitstream?")
  (accept "/home/slow.bit")
  (wrong-if "/home/blink.bit" "The outputs take the input's name: slow.v gives slow.bit.")
  (wrong-if "slow.bit" "Give the whole path: it is written beside the input, in /home.")
  (hint "Beside the input, with its name, ending in .bit."))
```

---

```note
(note "posix and zfpga each take about 4 MB of memory, so building needs a board with plenty of RAM. On a board with 2 MB or less, posix does not start.")
```

```sources
(source "docs/posix.md, the start; docs/zfpga.md, section 4.4")
```

```try
(try (app "term")
  (task "In term, click POSIX, then at the $ prompt run: zfpga build /data/zfpga/examples/blink.v -b NAME, with your board's name for NAME (lakritz on a Lakritz). It takes a while. Wait for the line starting zfpga: wrote, then come back to learn.")
  (check (number
    (ask "On the line that starts zfpga: synthesised, how many flip-flops are there?")
    (answer 24)
    (wrong-if 12 "12 is the number of carry cells, at the end of that line. The flip-flops come before.")
    (hint "The counter in blink.v has 24 bits."))))
```

---

## Practice

```check
(choice
  (ask "What does a board profile hold?")
  (right "The FPGA chip and package, the constraints file, and the packing options")
  (wrong "Your design's Verilog"
    "The design is the file you name on the command. The same blink.v builds for another board whose constraints file has the same pin names.")
  (wrong "The bitstream for the board"
    "The bitstream is what zfpga writes. The profile tells it how to build for the board.")
  (hint "4 lines about the board."))
```

```check
(choice
  (ask "zfpga build /home/top.v -b lakritz. Which files appear in /home?")
  (right "top.zl, top.zn, top.cfg and top.bit")
  (wrong "Only top.bit" "Every stage leaves its file, so you can read each one.")
  (wrong "lakritz.bit" "The outputs are named after the input, top.v, not after the board.")
  (hint "One file per stage, named after the input."))
```

---

So: `zfpga build /whole/path.v -b board` uses the board's profile and
constraints file, and writes a `.zl`, `.zn`, `.cfg` and `.bit` beside
the design.

# Lecture

## One command

Last time you met the four stages: synth, place, pnr and pack. One
command, zfpga build, runs all four, one after another. Like the rest
of zfpga, it is still experimental.

But first, zfpga must know about your board. Which FPGA chip is on it?
And which pin of the chip goes to the LED, and which to the clock?

Two small files answer those questions: a constraints file and a board
profile.

```figure
(define files '(".v" ".zl" ".zn" ".cfg" ".bit"))
(define k (modulo (floor (seconds)) 5))
(still
  (for-range 0 5 (lambda (i) (fp2-box (+ 22 (* 58 i)) 60 46 34 (list-ref files i))))
  (for-range 0 4 (lambda (i) (arrow (+ 68 (* 58 i)) 77 (+ 80 (* 58 i)) 77 'ink 1.5)))
  (text 160 40 "zfpga build: all four stages" 'centre 'small 'bold))
(fp2-box-on (+ 22 (* 58 k)) 60 46 34 (list-ref files k))
(if (>= (said) 1) (text 160 140 "which chip? which pins?" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 175 "a constraints file" 'centre 'small 'bold)
    (text 160 195 "a board profile" 'centre 'small 'bold)))
```

---

## The constraints file

A constraints file says which port of your top module goes to which
pin of the chip, and how each pin is set up.

The Lakritz's file joins the port CLK_48 to the chip's pin A7, where
the clock comes in.

And it joins LED_B to pin A2, where the board's LED is. So a port
called LED_B in your design drives that LED.

```figure
(define s (said))
(still (fp2-module 110 110 90 50 "top" '("CLK_48") '("LED_B")))
(fp2-table 70 40 90 '("port" "pin") '(("CLK_48" "A7") ("LED_B" "A2"))
  (cond ((= s 1) 0) ((= s 2) 1) (else -1)))
(if (>= s 1) (text 62 165 "pin A7" 'centre 'small 'bold))
(if (>= s 2) (text 245 165 "pin A2: LED" 'centre 'small 'bold))
```

---

## Names must match

Here is the mistake to avoid. zfpga finds a port's pin by its name,
and by nothing else.

Call your LED port led, in small letters, and the file has no such
name. zfpga stops with an error: that port has no pin.

It does not guess. Verilog tells capitals apart, and so does the
file. Call the port LED_B.

```figure
(define s (said))
(still (fp2-table 70 40 90 '("port" "pin") '(("CLK_48" "A7") ("LED_B" "A2")) -1))
(if (= s 0) (text 160 130 "matched by name only" 'centre 'body))
(if (>= s 1)
  (begin
    (text 160 115 "output led" 'centre 'body 'bold)
    (text 160 140 "led: no such name" 'centre 'small)
    (text 160 165 "error: the port has no pin" 'centre 'small 'bold)))
(if (>= s 2) (text 160 200 "call it LED_B" 'centre 'body 'bold))
```

---

## The board profile

The second file is the board profile. It is just four lines.

They name the FPGA chip, its package, the board's constraints file,
and the options for the pack stage. A profile looks like this.

The profiles live in slash data, slash zfpga, slash boards. The
Lakritz's is lakritz dot b r d. You pick one with minus b and the
board's name: minus b lakritz.

```figure
(define s (said))
(still (frame 40 30 240 90 'ink 1.2))
(if (= s 0) (text 160 82 "4 lines" 'centre 'big 'bold))
(if (>= s 1)
  (begin
    (text 50 52 "device  LFE5U-25F" 'small)
    (text 50 72 "package CABGA256" 'small)
    (text 50 92 "lpf     lakritz.lpf" 'small)
    (text 50 112 "pack    -c" 'small)))
(if (>= s 2)
  (begin
    (text 160 150 "/data/zfpga/boards/lakritz.brd" 'centre 'small)
    (text 160 180 "-b lakritz" 'centre 'body 'bold)))
```

---

## The command, slowly

Now the command, slowly. First zfpga build, then the design, then minus
b and the board.

The design here is the example blinky, blink dot v, in slash data,
slash zfpga, slash examples. The board is lakritz. On another board,
put its own name after minus b.

You type it in posix, a shell: open the term app and click POSIX on
its start panel. Then wait. Building takes a while, and it needs a
board with plenty of memory.

```figure
(define s (said))
(still
  (text 40 50 "zfpga build" 'body 'bold)
  (text 190 50 "the command" 'small))
(if (>= s 1)
  (begin
    (text 40 80 "/data/zfpga/examples/blink.v" 'small)
    (text 40 108 "-b lakritz" 'body 'bold)
    (text 190 108 "the board" 'small)))
(if (>= s 2)
  (begin
    (fp2-box 90 135 140 30 "term, then POSIX")
    (text 160 195 "then wait: it takes a while" 'centre 'small)))
```

---

## Whole paths

Two rules keep you out of trouble. First, give whole paths, starting
with a slash.

posix hands zfpga its words exactly as you typed them. So blink dot v
on its own means slash blink dot v, at the top of the card, even if you
are working in slash home.

Write slash home slash blink dot v, and there is no doubt.

```figure
(define s (said))
(still (text 160 45 "whole paths: start with /" 'centre 'body 'bold))
(if (>= s 1)
  (begin
    (text 70 90 "blink.v" 'body)
    (arrow 140 86 180 86 'ink 1.5)
    (text 190 90 "/blink.v" 'body 'bold)
    (text 160 115 "the top of the card" 'centre 'small)))
(if (>= s 2)
  (begin
    (text 160 160 "/home/blink.v" 'centre 'big 'bold)
    (text 160 185 "no doubt" 'centre 'small)))
```

---

## Short names

Second, short names. Zeitlos's file system is built without long
names, so a name has at most 8 characters, a dot, and at most 3.

fast dot v is fine. fastblinker dot v is not: it has 11 characters
before the dot.

zfpga build checks this before it does any work, and refuses a name
whose output files would not fit. That is also why the routed file
ends in dot c f g.

```figure
(define s (said))
(define (letters y word)
  (for-range 0 (string-length word)
    (lambda (i)
      (let ((x (+ 40 (* 18 i))))
        (if (>= i 8) (rect x y 16 18 'grey))
        (frame x y 16 18 'ink 1)
        (text (+ x 8) (+ y 14) (substring word i (+ i 1)) 'centre 'small)))))
(still
  (text 160 38 "8 . 3" 'centre 'small 'bold)
  (for-range 0 8 (lambda (i) (frame (+ 40 (* 18 i)) 50 16 18 'grey 1)))
  (text 199 64 "." 'centre 'body 'bold)
  (for-range 0 3 (lambda (j) (frame (+ 208 (* 18 j)) 50 16 18 'grey 1))))
(if (>= s 1)
  (begin
    (letters 95 "fast")
    (text 199 109 "." 'centre 'body 'bold)
    (frame 208 95 16 18 'ink 1)
    (text 216 109 "v" 'centre 'small)
    (text 160 135 "fast.v: fine" 'centre 'small)
    (letters 150 "fastblinker")
    (text 160 190 "fastblinker.v: too long" 'centre 'small 'bold)))
(if (>= s 2) (text 160 212 "checked before any work" 'centre 'small))
```

---

## What it writes

As it works, zfpga prints a line for each stage. The last one starts
with zfpga, colon, wrote. Wait for it before you run anything else.

Each stage leaves its file beside the input, with the input's name.
Build slash home slash slow dot v, and you get slow dot z l, z n, c f
g and bit, all in slash home.

The outputs are named after your design, not after the board. And
every file stays, so you can open each one and see what that stage
did.

```figure
(define s (said))
(define n (if (>= s 1) (min 4 (floor (seconds))) 0))
(define outs '("/home/slow.zl" "/home/slow.zn" "/home/slow.cfg" "/home/slow.bit"))
(still
  (frame 24 30 272 66 'ink 1.2)
  (text 28 50 "$ zfpga build /home/slow.v -b lakritz" 'small)
  (text 28 68 "  ... a line for each stage ..." 'small)
  (text 28 86 "zfpga: wrote ..." 'small 'bold))
(if (>= s 1)
  (begin
    (text 60 120 "/home/slow.v" 'small)
    (for-range 0 n (lambda (i) (text 60 (+ 138 (* 17 i)) (list-ref outs i) 'small 'bold)))))
(if (>= s 2)
  (begin
    (text 250 150 "named after" 'centre 'small)
    (text 250 168 "slow.v" 'centre 'small 'bold)))
```

---

## Starting later

Here is a useful detail. zfpga build starts at the stage that your
file's ending names.

Give it a dot v, and it runs all four. Give it a dot z l, and it starts
at place. A dot z n starts at pnr, and a dot c f g only packs.

So you can open a stage's file, change it by hand, and build on from
there. The later stages run again. The earlier ones do not.

```figure
(define files '(".v" ".zl" ".zn" ".cfg" ".bit"))
(define st (if (>= (said) 1) (modulo (floor (/ (seconds) 2)) 4) 0))
(for-range 0 5
  (lambda (i)
    (let ((x (+ 22 (* 58 i))))
      (cond ((= i st) (fp2-box-on x 70 46 34 (list-ref files i)))
            ((> i st) (fp2-box x 70 46 34 (list-ref files i)))
            (else (frame x 70 46 34 'grey 1))))))
(for-range st 4 (lambda (i) (arrow (+ 68 (* 58 i)) 87 (+ 80 (* 58 i)) 87 'ink 1.5)))
(text 160 140
  (list-ref '("a .v: all four stages" "a .zl: starts at place" "a .zn: starts at pnr" "a .cfg: only packs") st)
  'centre 'body 'bold)
(if (>= (said) 2) (text 160 190 "edit a file, build on from it" 'centre 'small))
```

---

## In short

zfpga build runs synth, place, pnr and pack in one go. A board
profile names the chip, the package, the constraints file and the pack
options. You pick it with minus b.

Port names must match the constraints file exactly. Use whole paths,
and names of at most 8 characters, a dot and 3.

The outputs land beside your design, named after it. Next, the
practice, and a build of your own.

```figure
(define s (said))
(still (text 160 45 "zfpga build /whole/path.v -b board" 'centre 'small 'bold))
(text 160 75 "synth, place, pnr, pack" 'centre 'small)
(if (>= s 1)
  (begin
    (text 160 115 "port names = constraints names" 'centre 'small)
    (text 160 135 "whole paths, 8.3 names" 'centre 'small)))
(if (>= s 2) (text 160 180 ".zl .zn .cfg .bit beside the .v" 'centre 'small 'bold))
```

```sources
(source "docs/zfpga-formats.md, section 7")
(source "docs/zfpga.md, section 5.1")
```
