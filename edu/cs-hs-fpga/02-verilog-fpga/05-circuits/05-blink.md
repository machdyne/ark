# Blinking an LED

```lesson
(objective "Blink an LED with a clock divider and work out the blink rate from the clock frequency and the counter's width.")
(minutes 25)
(keywords "clock divider")
```

The first design on any new FPGA board blinks an LED. The clock is far
too fast to see, so the design has to slow it down.

The Lakritz, one of the boards Zeitlos runs on, has a 48 MHz clock on
a pin named `CLK_48` and an LED on a pin named `LED_B`. A clock of
48 MHz (megahertz: millions of hertz) has 48,000,000 rising edges a
second.

```verilog
module top (input CLK_48, output LED_B);
  reg [23:0] ctr = 0;
  always @(posedge CLK_48)
    ctr <= ctr + 1;
  assign LED_B = ctr[23];
endmodule
```

`reg [23:0] ctr = 0;` gives the register a starting value of 0.

```sources
(source "docs/zfpga.md, sections 5.1 and 23; sw/apps/zfpga/examples/blink.v")
```

```check
(choice
  (ask "Why not drive LED_B straight from CLK_48?")
  (right "It would blink 48 million times a second, far too fast to see")
  (wrong "A clock pin cannot drive an output"
    "A signal can be passed to a pin. The trouble is speed: 48 MHz looks like a steady glow.")
  (hint "How fast is 48 MHz?"))
```

---

## Dividing the clock

Each bit of a counter changes half as often as the bit below it. Bit 0
changes at every edge, bit 1 every 2 edges, and bit n every $2^n$
edges. A counter used like this, to make a slow signal from a fast
clock, is a **clock divider**.

```figure
(define n (slider 'n 0 3 1 "bit" 1))
(define (lv k) (modulo (quotient k (expt 2 n)) 2))
(fp2-wave 60 40 7 24 (fp2-clock 16) "clk")
(fp2-edges 60 7 16 35 140)
(fp2-wave 67 110 14 24 (map lv '(1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16)) (string-append "ctr[" (number->string n) "]"))
(text 160 180 (string-append "changes every " (number->string (expt 2 n)) (if (= n 0) " edge" " edges")) 'centre 'body)
(caption "16 rising edges of clk")
```

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: Registers and Clocks")
```

```check
(number
  (ask "A counter runs on a clock. Every how many edges does its bit 4 change?")
  (answer 16) (from "2^4")
  (wrong-if 4 "Bit 4 does not change every 4 edges. Each bit halves the rate again: 1, 2, 4, 8, 16.")
  (wrong-if 8 "8 is bit 3. Bit 4 changes half as often again.")
  (hint "Bit n changes every 2^n edges."))
```

---

## How fast it blinks

`ctr[23]` stays high for $2^23$ edges, then low as long. One blink, on
and off, is $2^24$ edges: 16,777,216. At 48,000,000 edges a second that
takes about 0.35 s, so the LED blinks about 3 times a second.

```sources
(source "docs/zfpga.md, section 5.1")
```

```check
(number
  (ask "How long, in seconds, is the LED on in each blink? It is on for 2^23 edges at 48,000,000 edges a second. Round to the nearest hundredth.")
  (answer 0.17) (within 0.005) (from "2^23 / 48000000")
  (wrong-if 0.35 "0.35 s is the whole blink, on and off. The LED is on for half of it.")
  (hint "Divide 2^23 = 8,388,608 by 48,000,000."))
```

---

## Not a new clock

Use `ctr[23]` to drive the LED, or as an enable, but not as the clock
of another `always @(posedge ...)` block. A clock made by logic causes
timing problems; designs keep one fast clock and slow things down with
enables.

```sources
(source "Timeless Computing (docs/tc.md), Describing Hardware: Classic Mistakes")
```

```check
(choice
  (ask "You want a second counter that counts once every 2^20 edges. What is the safe way?")
  (right "Clock it from CLK_48 and count only when an enable from the divider is 1")
  (wrong "Write always @(posedge ctr[19]) for it"
    "That makes ctr[19] a clock made by logic, which causes timing problems. Keep CLK_48 and use an enable.")
  (hint "One clock for the whole design."))
```

---

## Worked example

```example
(example
  (problem "A board has a 12 MHz clock. The same 24-bit blinker runs on it. How long is one blink?")
  (step "One blink is 2^24 = 16,777,216 edges.")
  (step "At 12,000,000 edges a second: 16,777,216 / 12,000,000.")
  (step "That is about 1.4 seconds.")
  (answer "About 1.4 s: slower clock, slower blink."))
```

```example
(example
  (problem "On the 48 MHz Lakritz, the LED is driven from ctr[22] instead. How long is one blink?")
  (step "Bit 22 changes every 2^22 edges, so one blink is 2^23 edges.")
  (step "2^23 = 8,388,608 edges, at 48,000,000 a second.")
  (step (number (ask "How many seconds is one blink? Round to the nearest hundredth.") (answer 0.17) (within 0.005)
    (from "2^23 / 48000000")
    (wrong-if 0.35 "0.35 s is the blink of ctr[23]. One bit lower blinks twice as fast.")))
  (answer "About 0.17 s: twice as fast as ctr[23]."))
```

---

## Practice

```check
(number
  (ask "A blinker uses ctr[24] of a 25-bit counter on the 48 MHz clock. How many edges is one blink, on and off?")
  (answer 33554432) (from "2^25")
  (wrong-if 16777216 "That is 2^24 edges: the time ctr[24] stays high. A whole blink is twice that.")
  (hint "Bit 24 changes every 2^24 edges. A blink is two changes."))
```

```check
(choice
  (ask "To make the Lakritz LED blink about half as fast, what do you change?")
  (right "Make ctr 25 bits and drive LED_B from ctr[24]")
  (wrong "Drive LED_B from ctr[22]"
    "A lower bit changes more often, so the LED blinks faster, not slower.")
  (wrong "Change the clock in the Verilog to 24 MHz"
    "The clock comes from the board; Verilog cannot change it by saying so. Use a higher bit of a longer counter.")
  (hint "Each higher bit is half as fast."))
```

---

So: a counter divides the clock, bit n changing every $2^n$ edges, and
its top bit can blink an LED at a rate you can work out.
