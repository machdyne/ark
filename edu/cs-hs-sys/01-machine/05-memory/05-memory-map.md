# The memory map

```lesson
(objective "Read the Zeitlos memory map and name the device at an address.")
(standards "3A-CS-02")
(minutes 25)
(keywords "memory map" "address decoder")
```

Every device on the bus is given a range of addresses. An
**address decoder** looks at the top bits of each address on the bus
and switches on the one device it belongs to. The list of which device
answers at which addresses is the computer's **memory map**.

In Zeitlos, the decoder looks first at the top hex digit, the top 4
bits. That splits the 4 GB address space into 16 regions of 256 MB.

```sources
(source "Timeless Computing (docs/tc.md), The Computer: The Bus and the Address Map")
(source "Zeitlos source, rtl/sysctl.v: the decodes, such as (wbm_adr & 32'hf000_0000) == 32'h4000_0000")
```

```check
(number
  (ask "4 GB split into 16 equal regions: how many MB is each region?")
  (answer 256) (from "4096 / 16")
  (wrong-if 4 "4 GB is 4,096 MB. Divide that by 16.")
  (hint "4 GB is 4,096 MB."))
```

---

## The Zeitlos map

Move the slider to pick a region. Each band is one 256 MB region, so
the bar is to scale. Most devices use only a small part of their
region.

```figure
(define r (slider 'r 0 15 4 "Region" 1))
(define rows '(("0x0000_0000" "BIOS, inside the FPGA") ("0x1000_0000" "flash, read only here")
  ("0x2000_0000" "screen memory: the picture") ("0x3000_0000" "font memory: letter shapes")
  ("0x4000_0000" "main memory (RAM)") ("0x5000_0000" "more RAM, on 512 MB boards")
  ("0x6000_0000" "cable to other computers (some boards)") ("0x7000_0000" "control registers, calendar clock, sound")
  ("0x8000_0000" "the running app's memory") ("0x9000_0000" "settings for region 8")
  ("0xA000_0000" "line drawing circuit") ("0xB000_0000" "SD card")
  ("0xC000_0000" "USB") ("0xD000_0000" "circuit that copies parts of the picture")
  ("0xE000_0000" "LEDs and pins (GPIO)") ("0xF000_0000" "serial ports: the console's text")))
(sy1-memmap 0 4 220 rows r)
```

```sources
(source "docs/zsys.md, the address table")
(source "Timeless Computing (docs/tc.md), The Computer: The Bus and the Address Map")
(source "docs/spiflash.md; docs/game_mode.md; docs/gpu_raster.md; docs/gpu_blitter.md; docs/gpio.md; docs/uart.md")
(source "docs/ddr3.md, Memory map (0x5 is main memory with 512 MB parts; 0x6 holds the Ethernet controllers)")
```

```check
(choice
  (ask "A program stores a word at address 0x2000_0040. Which device gets it?")
  (right "The screen's memory")
  (wrong "Main memory"
    "Main memory starts at 0x4000_0000. The top hex digit here is 2, the screen's region.")
  (wrong "The flash"
    "The flash is region 1, and it is read only there. Region 2 is the screen.")
  (hint "Look at the top hex digit."))
```

---

## The address picks the device

The same store instruction does very different things depending on the
address alone. A store to 0x4000_0000 changes a word of memory; a store
to 0x2000_0000 changes the picture on the screen.

The region at 0x8000_0000 is not a device of its own: it shows the
memory of whichever app is running, and region 9 holds the settings
for it. Part 2 of this course explains both.

```check
(choice
  (ask "Which part of the address does the decoder look at first?")
  (right "The top 4 bits")
  (wrong "The bottom 4 bits"
    "The bottom bits pick a byte inside a device. The top bits pick the device.")
  (wrong "All 32 bits, one device per address"
    "A device answers for a whole range of addresses. Only the top bits decide which device.")
  (hint "Each region starts with a different top hex digit."))
```

---

## Reading the map

```example
(example
  (problem "Which device answers at 0xE000_1000?")
  (step "The top hex digit is E.")
  (step "Region E is the pins, GPIO.")
  (step "The rest, 0x000_1000, picks a place within that device.")
  (answer "The pins (GPIO)."))
```

```check
(text
  (ask "At which address does Zeitlos's main memory start? Answer in hex.")
  (accept "0x40000000") (accept "0x4000_0000") (accept "40000000") (accept "4000_0000")
  (wrong-if "0x00000000" "Address 0 holds the BIOS, inside the FPGA. Main memory is region 4.")
  (hint "Main memory is region 4."))
```

---

## Practice

```check
(choice
  (ask "A program reads from 0x1000_0100. What does it read?")
  (right "A word from the flash")
  (wrong "A word from main memory"
    "Main memory is region 4. Region 1 is a read-only window onto the flash.")
  (wrong "Nothing, because 0x1000_0100 is not in memory"
    "Every region in the map is something. Region 1 is the flash.")
  (hint "Top hex digit 1."))
```

---

```check
(text
  (ask "Which top hex digit do the addresses of the circuit that copies parts of the picture start with?")
  (accept "D") (accept "0xD")
  (wrong-if "2" "Region 2 is the screen's memory, the picture itself. The circuit that copies parts of it is a separate device.")
  (hint "Find \"copies parts of the picture\" in the map."))
```

So: the memory map gives each device a range of addresses, and the
address decoder sends each access to the device whose range it is in.
