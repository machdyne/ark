# Your own design

```lesson
(objective "Change the blinky into your own design, build it, and choose a safe way to try it.")
(minutes 30)
```

Now change the blinky into a design of your own, build it, and see
what trying it on the board involves.

Keep the examples as they are, and change a copy. In posix:

```text
$ cp /data/zfpga/examples/blink.v /home/flash.v
```

Then open `/home/flash.v` in the `text` app (Ctrl+O to open, Ctrl+S to
save), or in `vi` if you know it.

```sources
(source "docs/zfpga-formats.md, section 7")
```

```check
(choice
  (ask "Why copy blink.v to /home/flash.v instead of editing it where it is?")
  (right "So the example stays as it was, and your build's files go in /home")
  (wrong "Because zfpga can only build files in /home"
    "zfpga builds any file you give a whole path to. Copying keeps the example safe and your files together.")
  (hint "Where does a build write its files?"))
```

---

## A short flash

Instead of on half the time, make the LED flash briefly: on only while
the top 3 bits of the counter are all 0.

```verilog
module top (input CLK_48,
            output LED_B);
  reg [23:0] ctr = 0;
  always @(posedge CLK_48)
    ctr <= ctr + 1;
  assign LED_B =
    (ctr[23:21] == 3'b000);
endmodule
```

The 3 top bits go through 8 values, so `LED_B` is 1 for 1 eighth of
each 0.35 s round: a flash of about 0.04 s. (If the LED lights when
its pin is 0, you see the opposite, a short dark blink: the zfpga docs
have not yet confirmed which way the Lakritz LED works.)

```figure
(define t (seconds))
(define ph (- (/ t 0.35) (floor (/ t 0.35))))
(define on (< ph 0.125))
(still
  (rect 40 150 240 20 'paper) (frame 40 150 240 20 'ink 1)
  (rect 40 150 30 20 'cool)
  (text 160 195 "one round: 8 parts, on for 1" 'centre 'small))
(fp2-led 160 80 on "LED_B")
(line (+ 40 (* 240 ph)) 144 (+ 40 (* 240 ph)) 176 'ink 2)
```

```sources
(source "docs/zfpga.md, section 5.1")
```

```check
(number
  (ask "For how many clock edges in each round of 2^24 is LED_B on?")
  (answer 2097152) (from "2^24 / 8")
  (wrong-if 8388608 "That is half the round, the old blinky's on time. Here only 1 of the 8 values of ctr[23:21] lights it.")
  (hint "ctr[23:21] is 000 for 1 eighth of the round.")
  (hint "2^24 / 8 = 2^21."))
```

---

## Build it

```text
$ zfpga build /home/flash.v -b lakritz
```

with your own board's name. The counter is unchanged, so the report
should still show 24 flip-flops.

```try
(try (app "term")
  (task "Copy and change the design as above, then run zfpga build /home/flash.v -b NAME with your board's name. Wait for the line starting zfpga: wrote, then come back to learn.")
  (check (choice
    (ask "Which file holds the bitstream of your design?")
    (right "/home/flash.bit")
    (wrong "/data/zfpga/examples/blink.bit" "That is the example's. Your build writes beside your design, with its name.")
    (wrong "/home/flash.cfg" "The .cfg is the routed settings. pack turns it into the .bit.")
    (hint "Beside the design, with its name, ending in .bit."))))
```

---

```warn
(warn "Never write over Zeitlos's own flash module" "A bitstream replaces Zeitlos completely while it runs. Write your own designs only to a spare flash module, or load them with a cable from another computer, as docs/zfpga-test.md describes. Written over Zeitlos's own module, your design leaves a machine that starts only your design, until it is written again from another computer.")
```

## Trying it

Building writes files and changes nothing else. Loading it is
different: the FPGA becomes your design, and Zeitlos is not running at
all until it is loaded again. The safe ways, step by step, are in
[the zfpga test page](docs:zfpga-test).

```sources
(source "docs/zfpga.md, section 1.1; docs/zfpga-test.md")
```

```check
(choice
  (ask "Your flash design is loaded and running. How do you get Zeitlos back?")
  (right "Load Zeitlos's bitstream again, such as by powering on with its own flash module in place")
  (wrong "Switch to the desktop and close the design"
    "There is no desktop while your design runs: the whole FPGA is your design.")
  (hint "What is the FPGA while your design runs?"))
```

---

## Practice

```check
(number
  (ask "You change the flash to ctr[23:22] == 2'b00. For what part of each round is the LED on? Give the fraction as a decimal.")
  (answer 0.25) (from "1/4")
  (wrong-if 0.125 "That was 3 bits: 1 of 8. With 2 bits there are 4 values, and 1 of them lights it.")
  (hint "2 bits have 4 values. One of them is 00."))
```

```check
(choice
  (ask "You rename the port LED_B to led in flash.v and build. What happens?")
  (right "zfpga stops: port led has no pin in the Lakritz constraints file")
  (wrong "It builds, and the LED flashes as before"
    "The constraints file joins LED_B to the LED's pin. A port called led has no pin there.")
  (hint "How does zfpga know where a port goes?"))
```

---

So: copy an example, change it, build it with `zfpga build`, and try it
only in a way that keeps Zeitlos safe.
