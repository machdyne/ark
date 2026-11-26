# The bitstream

```lesson
(objective "Say what a bitstream is, where it is kept, and why the FPGA loads it at power-on.")
(minutes 15)
(keywords "configuration memory" "bitstream" "configuration flash" "gateware")
```

Every LUT's bits, every routing switch and every pin's setting is one
bit somewhere in the chip. This lesson follows those bits from a file
to a running circuit.

The bits that set an FPGA are its **configuration memory**, spread
all through the chip. In the FPGAs of Machdyne's computers it is
static RAM: it forgets everything when the power goes off.

```sources
(source "Timeless Computing (docs/tc.md), Inside an FPGA: The Big Picture")
```

```check
(choice
  (ask "You switch an FPGA board off and on again. What is in its configuration memory just after power-on?")
  (right "Nothing useful: it lost its settings and must load them again")
  (wrong "The design it was running before"
    "Its configuration memory is static RAM, which forgets when the power goes. The design must be loaded again.")
  (hint "Does static RAM keep its contents without power?"))
```

---

## The file

The file that holds every setting is a **bitstream**. Loading a
bitstream into the configuration memory turns the blank chip into the
circuit. A bitstream is typically a few tens of kilobytes to a few
megabytes.

The bitstream is kept in a small flash chip beside the FPGA, the
**configuration flash**. Flash keeps its contents without power. At
every power-on the FPGA reads the bitstream from it, in a fraction of a
second, and only then does the circuit start to run.

```figure
(define t (slider 't 0 2 0 "Step" 1))
(if (= t 0) (fp2-box-on 20 80 90 60 "flash") (fp2-box 20 80 90 60 "flash"))
(if (= t 1) (fp2-box-on 210 80 90 60 "FPGA") (fp2-box 210 80 90 60 "FPGA"))
(arrow 112 110 206 110 (if (>= t 1) 'ink 'grey) 2)
(text 160 100 "bitstream" 'centre 'small)
(text 160 190 (list-ref '("Power on: the bitstream waits in flash" "The FPGA loads it into configuration memory" "The circuit runs") t) 'centre 'small)
(if (= t 2) (fp2-led 255 40 #t "running"))
```

```sources
(source "Timeless Computing (docs/tc.md), Inside an FPGA: Configuration")
```

```check
(choice
  (ask "Why does the bitstream live in flash and not only in the FPGA?")
  (right "Flash keeps it without power, so the FPGA can load it at every start")
  (wrong "The FPGA runs the circuit from the flash"
    "The circuit runs from the configuration memory inside the FPGA. Flash only keeps the bitstream between power-ons.")
  (wrong "Flash is faster than the FPGA's own memory"
    "Speed is not the reason. The FPGA's configuration memory forgets without power; flash does not.")
  (hint "What happens to configuration memory at power-off?"))
```

---

## Gateware

A design loaded into an FPGA is often called **gateware**, by analogy
with software. Zeitlos's gateware is a whole computer: a processor,
graphics, sound and more. While a different
bitstream is loaded, that computer is not there at all.

```sources
(source "Timeless Computing (docs/tc.md), Systems on a Chip")
(source "docs/zfpga.md, section 1.1")
```

```check
(choice
  (ask "A Zeitlos board loads a bitstream that only blinks an LED. What happens to Zeitlos's processor?")
  (right "It is gone until Zeitlos's bitstream is loaded again")
  (wrong "It keeps running beside the blinking LED"
    "The processor is itself gateware. A new bitstream sets the whole chip, so the processor is no longer there.")
  (hint "Is the processor a separate chip, or part of the FPGA's design?"))
```

---

## Practice

```check
(choice (several)
  (ask "Which of these are set by bits in the bitstream? Choose all that are.")
  (right "The bits stored in each LUT")
  (right "Which routing switches are on")
  (right "Whether a pin is an input or an output")
  (wrong "The size of the chip"
    "The chip's size is fixed when it is made. The bitstream sets how the parts it has are used.")
  (hint "The bitstream sets everything that can be set."))
```

```check
(choice
  (ask "Some boards keep the configuration flash on a small plug-in board. What does swapping that board do?")
  (right "It changes the whole design the board becomes at power-on")
  (wrong "Nothing, until a program is run"
    "At power-on the FPGA loads whatever bitstream the flash holds. A different board means a different circuit.")
  (hint "Where does the FPGA read its bitstream from?"))
```

---

So: a bitstream sets every bit of an FPGA's configuration memory, and
the FPGA loads it from flash at every power-on.
