# Outline: The machine

Part `01-machine` of `cs-hs-sys`, How Computers Work (high school, CSTA 3A): 7 units, 40 lessons. This file has no number, so learn ignores it. Each lesson has exactly the file name, objective and standards below; the keywords are the terms it teaches, each defined in bold in the step where it first appears.

The course has no `needs`: every term is taught here (or in part 2) before it is used.

## Standards

CSTA K-12 Computer Science Standards (2017), level 3A, only these three:

- `3A-DA-09` Translate between different bit representations of real-world phenomena, such as characters, numbers, and images.
- `3A-DA-10` Evaluate the tradeoffs in how data elements are organized and where data is stored.
- `3A-CS-02` Compare levels of abstraction and interactions between application software, system software, and hardware layers.

A lesson with no code that fits closely has none. (`3A-CS-01`, abstractions hiding the details of computing systems in everyday objects, was removed from the logic unit at the fact-check: gates and adders do not teach it, and the word abstraction belongs to part 2.)

## Figures

Own procedures in `lib/sy1.scm` only, every name starting with `sy1-`, under 10 KB. Part 2 uses `lib/sy2.scm` (`sy2-`).

- `sy1-bits` -- a row of bit boxes with place values, gaps between nibbles
- `sy1-hex` -- a number as hex digits, `sy1-bin` as a binary string
- `sy1-regs` -- registers as labelled boxes with their values (for traces with a slider)
- `sy1-fields` -- a 32-bit instruction split into its fields, with names under them
- `sy1-memmap` -- the Zeitlos memory map as a bar (each 256 MB region the same height, so it is to scale)
- `sy1-gate` -- AND, OR, NOT, XOR, NAND (US distinctive shapes) with input and output wires
- `sy1-box` -- a labelled block for block diagrams (CPU, bus, memory)

Built-in procedures that suit this part: `grid` (pixels), `label`, `caption`, `arrow`, `frame`, `text`, `number-line` (wrap-around and signed numbers).

## Words

- Grade 9-10 words: sentences of 25 words or fewer, "you", present tense, numbers as digits, US spelling.
- Zeitlos facts from `/root/zeitlos/docs` only: `tc.md` (Timeless Computing: Information, Digital Logic, The Computer, Memory and Storage, Talking to the World), `zeitlos32.md` (experimental; the default CPU is PicoRV32, both RV32IM), `uart.md`, `zsys.md` and `spiflash.md` (the map), `icache.md`, `game_mode.md`, `gpu_blitter.md`, `zcanvas.md` (a 1 bit is lit).
- **Terms this part teaches that part 2 may use freely:** bit, byte, binary, hexadecimal, word (of bits), two's complement, ASCII, UTF-8, logic gate, register, clock, CPU, instruction, program counter, RISC-V, assembly language, machine code, assembler, address, load, store, memory map, RAM, ROM, flash memory, cache, memory-mapped I/O, UART, interrupt, interrupt handler, IRQ, timer (device), polling, BIOS (the boot program in on-chip memory at address 0), pixel, framebuffer, VRAM, blitter.
- **Words this part does not use, because part 2 teaches them** (its OUTLINE.md keywords, many of them everyday words that terms.py checks across the course): compiler, interpreter, linker, library, header, executable, loader, kernel, driver, firmware, booting, bootloader, operating system, abstraction, process, running, ready, blocked, scheduler, system call, shell, terminal, prompt, argument, stack, heap, fault, privilege, message, mailbox, file, directory, path, root, block, sector, volume, mount, network, packet, protocol, layer, switch, router, port, socket, server, client, bug, debugging. Part 1 teaches "gate (of logic)" before part 2's "gate (into the kernel)", and "frame (of video)" before its "frame (of a network)". Where the running app's window at `0x8000_0000` appears in the memory map, it is "the running app's memory, explained in part 2".

## 01-bits/ -- Bits and numbers

Count, convert and add in binary and hexadecimal, and say how much a group of bits can hold. Standards: 3A-DA-09.

1. `01-bits.md` -- Say what a bit is and how many patterns n bits make.  
   Standards: "3A-DA-09". Keywords: "bit".
2. `02-binary.md` -- Read a binary number using place values.  
   Standards: "3A-DA-09". Keywords: "binary", "decimal", "base (of numbers)".
3. `03-to-binary.md` -- Write a decimal number in binary.  
   Standards: "3A-DA-09". Keywords: "most significant bit", "least significant bit".
4. `04-bytes.md` -- Say what a byte, a nibble and a word hold, and read sizes in KB and MB.  
   Standards: "3A-DA-09". Keywords: "byte", "nibble", "word (of bits)", "kilobyte", "megabyte".
5. `05-hex.md` -- Convert between binary and hexadecimal, and read 32-bit values in hex.  
   Standards: "3A-DA-09". Keywords: "hexadecimal".
6. `06-adding.md` -- Add binary numbers with carries, and explain overflow in a fixed number of bits.  
   Standards: "3A-DA-09". Keywords: "carry (in adding)", "overflow".

## 02-data/ -- Negative numbers and text

Read signed numbers in two's complement and text as character codes, and explain that bits mean what a program reads them as. Standards: 3A-DA-09.

1. `01-twos-complement.md` -- Read 8-bit signed numbers in two's complement.  
   Standards: "3A-DA-09". Keywords: "two's complement", "signed (number)", "unsigned (number)".
2. `02-negating.md` -- Negate a number by inverting and adding 1, and subtract by adding.  
   Standards: "3A-DA-09". Keywords: "negate".
3. `03-ascii.md` -- Read and write text as ASCII codes.  
   Standards: "3A-DA-09". Keywords: "character (of text)", "ASCII".
4. `04-text-numbers.md` -- Tell the text "42" from the number 42, and name the control codes for a new line.  
   Standards: "3A-DA-09". Keywords: "control code", "line feed".
5. `05-utf8.md` -- Explain Unicode and UTF-8 in outline, and what happens when text is read with the wrong encoding.  
   Standards: "3A-DA-09". Keywords: "Unicode", "UTF-8", "encoding (of text)".

## 03-logic/ -- Logic in brief

Build an adder from gates and store bits in flip-flops, in brief (cs-hs-fpga goes deeper). Standards: none.

1. `01-gates.md` -- Give the output of AND, OR and NOT gates from their truth tables.  
   Standards: none. Keywords: "logic gate", "gate (of logic)", "truth table", "AND (gate)", "OR (gate)", "NOT (gate)".
2. `02-more-gates.md` -- Give the output of XOR, NAND and NOR, and build NOT and AND from NAND.  
   Standards: none. Keywords: "XOR", "NAND", "NOR".
3. `03-half-adder.md` -- Add two bits with a half adder.  
   Standards: none. Keywords: "half adder".
4. `04-full-adder.md` -- Add two 4-bit numbers with a chain of full adders.  
   Standards: none. Keywords: "full adder", "ripple-carry adder", "propagation delay".
5. `05-alu.md` -- Say how a multiplexer chooses a result and what an ALU does.  
   Standards: none. Keywords: "multiplexer", "ALU".
6. `06-flip-flops.md` -- Explain how a clock and flip-flops store bits in a register.  
   Standards: none. Keywords: "clock (signal)", "rising edge", "flip-flop", "register (of bits)".

## 04-cpu/ -- The CPU and its instructions

Follow a RISC-V processor through fetch, decode and execute, and trace a short program by hand. Standards: 3A-CS-02.

1. `01-parts.md` -- Name the parts of a computer and what each does.  
   Standards: "3A-CS-02". Keywords: "CPU", "instruction (of a CPU)", "stored program", "bus (of a computer)", "I/O".
2. `02-isa.md` -- Explain what an instruction set architecture is, and name the one Zeitlos runs.  
   Standards: "3A-CS-02". Keywords: "instruction set architecture", "RISC-V", "RV32I", "extension (of RISC-V)".
3. `03-registers.md` -- Say what the 32 registers and the program counter of a RISC-V CPU hold.  
   Standards: "3A-CS-02". Keywords: "register file", "address (in memory)", "program counter".
4. `04-cycle.md` -- Describe the fetch-decode-execute cycle and count clock cycles per instruction.  
   Standards: "3A-CS-02". Keywords: "fetch", "decode (an instruction)", "execute (an instruction)".
5. `05-add-addi.md` -- Read and write add and addi in assembly language.  
   Standards: "3A-CS-02". Keywords: "assembly language", "immediate (value)", "destination register", "source register".
6. `06-machine-code.md` -- Split an instruction's 32 bits into its fields.  
   Standards: "3A-CS-02". Keywords: "machine code", "assembler", "opcode", "field (of an instruction)".
7. `07-branches.md` -- Follow beq, bne and jal as they change the program counter.  
   Standards: "3A-CS-02". Keywords: "branch (instruction)", "label (in assembly)", "jump (instruction)", "return address".
8. `08-tracing.md` -- Trace a loop step by step and give the registers' values.  
   Standards: "3A-CS-02". Keywords: "trace (a program)".

## 05-memory/ -- Memory

Load and store words at addresses, read the Zeitlos memory map, and explain RAM, ROM, flash and caches. Standards: 3A-DA-10, 3A-CS-02.

1. `01-addresses.md` -- Say what an address is and how many bytes 32-bit addresses can name.  
   Standards: "3A-CS-02". Keywords: "address space".
2. `02-load-store.md` -- Follow lw and sw as they move words between registers and memory.  
   Standards: "3A-CS-02". Keywords: "load instruction", "store instruction", "load-store architecture".
3. `03-endian.md` -- Place the 4 bytes of a word in memory, little-endian.  
   Standards: "3A-DA-10". Keywords: "little-endian", "big-endian".
4. `04-ram-rom-flash.md` -- Compare RAM, ROM and flash, and say what each holds in a Zeitlos computer.  
   Standards: "3A-DA-10". Keywords: "RAM", "volatile (memory)", "non-volatile (memory)", "ROM", "flash memory", "BIOS".
5. `05-memory-map.md` -- Read the Zeitlos memory map and name the device at an address.  
   Standards: "3A-CS-02". Keywords: "memory map", "address decoder".
6. `06-caches.md` -- Explain the memory hierarchy, cache hits and misses, and why caches work.  
   Standards: "3A-DA-10". Keywords: "memory hierarchy", "cache", "cache hit", "cache miss".

## 06-io/ -- Input and output

Send a character out of the UART at 0xf000_0000 with stores and loads, and explain polling and interrupts. Standards: 3A-CS-02.

1. `01-mmio.md` -- Explain memory-mapped I/O and build a device's address with lui.  
   Standards: "3A-CS-02". Keywords: "memory-mapped I/O", "device register", "lui".
2. `02-uart.md` -- Follow a byte along a UART wire: start bit, 8 data bits, stop bit.  
   Standards: "3A-CS-02". Keywords: "UART", "serial (connection)", "baud rate", "start bit", "stop bit".
3. `03-polling.md` -- Send a character by polling the UART's status register, as the Zeitlos BIOS does.  
   Standards: "3A-CS-02". Keywords: "status register", "polling".
4. `04-interrupts.md` -- Explain interrupts and name Zeitlos's interrupt lines for the timer and the UART.  
   Standards: "3A-CS-02". Keywords: "interrupt", "interrupt handler", "IRQ", "timer (device)".

## 07-screen/ -- The screen

Find a pixel's bit in the framebuffer and explain how the picture reaches the screen. Standards: 3A-DA-09, 3A-CS-02.

1. `01-pixels.md` -- Work out how many bytes a picture needs from its size and bits per pixel.  
   Standards: "3A-DA-09". Keywords: "pixel", "resolution (of a screen)", "bits per pixel".
2. `02-framebuffer.md` -- Say where the Zeitlos framebuffer is and how its rows are laid out.  
   Standards: "3A-DA-09". Keywords: "framebuffer", "VRAM".
3. `03-pixel-address.md` -- Find the byte and the bit of a pixel in the framebuffer.  
   Standards: "3A-DA-09". Keywords: (none new).
4. `04-raster.md` -- Explain how a video circuit reads the framebuffer in step with the raster.  
   Standards: "3A-CS-02". Keywords: "raster", "frame (of video)", "pixel clock", "blitter".
5. `05-key-to-screen.md` -- Follow a key press through the whole machine to a letter on the screen.  
   Standards: "3A-CS-02". Keywords: "scan code".
