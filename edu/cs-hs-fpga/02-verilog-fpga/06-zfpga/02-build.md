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
