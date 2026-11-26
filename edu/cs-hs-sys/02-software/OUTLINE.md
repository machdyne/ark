# Outline: The software

Part `02-software` of `cs-hs-sys`, How Computers Work (high school, CSTA 3A): 7 units, 40 lessons. This file has no number, so learn ignores it. Each lesson has exactly the file name, objective and standards below; the keywords are the terms the lesson teaches, each defined in bold in the step where it first appears. (Updated after writing: the keywords are the ones the lessons list.)

Zeitlos is the example throughout. Every fact about it comes from the Zeitlos docs (`docs/kernel.md`, `zcc.md`, `executables.md`, `messaging.md`, `mpu.md`, `filesystem.md`, `fs_driver.md`, `layout.md`, `networking.md`, `responsive.md`, `boot.md`, `posix.md`, `terminal.md`, `app_runtime.md`, `web_app.md`, `tc.md`) or the source, named in each step's `sources`.

## Figures

Own procedures in `lib/sy2.scm` only, every name starting with `sy2-`, under 10 KB:

- `sy2-box` -- a labelled box (a process, a layer, a block of memory)
- `sy2-stack` -- labelled boxes stacked downwards, one drawn heavy
- `sy2-flow` -- labelled boxes in a row joined by arrows (a tool chain, a request's path)
- `sy2-membar` -- a memory bar with labelled regions, to scale
- `sy2-nest` -- a packet's headers as nested boxes

Built-in procedures used: `text`, `frame`, `rect`, `line`, `arrow`, `caption`, `for-range`, `fmt`. Controls: sliders to step through a sequence (a boot, a context switch, a FAT chain, a packet going down the layers), choices (a kernel design, the running process).

## Words

- **From part 1** (01-machine/OUTLINE.md), used as known: bit, byte, binary, hexadecimal, word (of bits), kilobyte, megabyte, ASCII, character, logic gate, clock, register, register file, CPU, instruction, program counter, fetch, decode, execute, instruction set architecture, RISC-V, RV32I, assembly language, immediate, machine code, assembler, opcode, branch, jump, return address, address, address space, load, store, load-store architecture, little-endian, RAM, ROM, flash memory, volatile, memory map, cache, memory-mapped I/O, device register, UART, polling, BIOS, interrupt, interrupt handler, IRQ, timer (device), pixel, framebuffer, VRAM, blitter. Part 1's "frame (of video)" is a different frame from this part's "frame (of a network)", which is defined again where it is taught.
- **Part 1 should not use** these words, which this part teaches: operating system, kernel, process, scheduler, system call, compiler, linker, executable, file system, packet, protocol, mailbox (part 1 may say "program" and "software").
- Everyday words used without a keyword: file, folder, program, network, block (of memory), message is taught early (02-operating-system/02-kernel) because every later unit needs it.
- Grade 9-10 words: sentences of 25 words or fewer, "you", present tense, numbers as digits, US spelling; addresses written as in the Zeitlos docs (`0x8000_0000`), typed answers accepting them with and without `_` and `0x`.

## 01-programs/ -- From source to running program

Explain how source code becomes machine code a CPU can run, and how zcc does it on Zeitlos. Standards: 3A-CS-02, 3A-CS-03.

1. `01-source-code.md` -- Explain why a program written in a high-level language must be translated before a CPU can run it.  
   Standards: "3A-CS-02". Keywords: "source code", "high-level language".
2. `02-compilers.md` -- Describe what a compiler does, compare it with an interpreter, and turn a C statement into RISC-V instructions by hand.  
   Standards: "3A-CS-02". Keywords: "compiler", "interpreter", "bytecode".
3. `03-assemblers-and-linkers.md` -- Describe the usual tool chain: compiler, assembler, object files, linker and libraries.  
   Standards: "3A-CS-02". Keywords: "object file", "linker", "library (of code)", "header file". (The assembler is part 1's.)
4. `04-executables.md` -- Read the header of a Zeitlos executable (ZEXE) and say what each field tells the loader.  
   Standards: "3A-CS-02". Keywords: "executable (file)", "header (of a file)", "magic number", "bss", "loader".
5. `05-zcc.md` -- Explain how zcc, the compiler that runs on Zeitlos, goes straight from C to machine code with no assembler and no linker.  
   Standards: "3A-CS-02". Keywords: "cross-compiling", "runtime (library)".
6. `06-errors.md` -- Tell syntax, run-time and logic errors apart and use a systematic method to find a bug.  
   Standards: "3A-CS-03". Keywords: "bug", "syntax error", "run-time error", "logic error", "debugging".

## 02-operating-system/ -- What an operating system does

Describe what an operating system and its kernel do, how Zeitlos starts, and how a program asks the kernel for help. Standards: 3A-CS-01, 3A-CS-02.

1. `01-why-an-os.md` -- Name the four jobs of an operating system and say when a computer needs none.  
   Standards: "3A-CS-01", "3A-CS-02". Keywords: "operating system", "bare metal", "abstraction", "system software".
2. `02-kernel.md` -- Compare a monolithic kernel with a microkernel, with Zeitlos as the example of a microkernel.  
   Standards: "3A-CS-02". Keywords: "kernel", "driver", "monolithic kernel", "microkernel", "file system", "message (between programs)".
3. `03-shells.md` -- Use a shell in a terminal window to give the system commands with arguments.  
   Standards: "3A-CS-02". Keywords: "shell", "terminal", "prompt", "argument (of a command)", "REPL".
4. `04-system-calls.md` -- Explain what a system call is and how a Zeitlos program makes one.  
   Standards: "3A-CS-01", "3A-CS-02". Keywords: "system call".
5. `05-booting.md` -- Trace how a Zeitlos computer starts, from the FPGA's configuration to the desktop.  
   Standards: "3A-CS-02". Keywords: "booting", "firmware", "bootloader", "core app".

## 03-processes/ -- Processes and scheduling

Explain how one CPU runs many programs: processes, their states, the scheduler, context switches, and what goes wrong when two share data. Standards: 3A-CS-02.

1. `01-processes.md` -- Tell a program from a process and say what the kernel keeps for each.  
   Standards: "3A-CS-02". Keywords: "process", "process ID", "pid", "process table".
2. `02-states.md` -- Say whether a process is running, ready or blocked, and read the states in Zeitlos's `ps`.  
   Standards: "3A-CS-02". Keywords: "running state", "ready state", "blocked state".
3. `03-scheduling.md` -- Explain preemptive scheduling with a timer and work out a time slice from the tick rate.  
   Standards: "3A-CS-02". Keywords: "scheduler", "cooperative multitasking", "preemptive multitasking", "time slice", "round robin".
4. `04-context-switch.md` -- Describe what the kernel saves and restores in a context switch, and why.  
   Standards: "3A-CS-02". Keywords: "context switch".
5. `05-blocking.md` -- Explain why a program that waits should block instead of busy-waiting, and how Zeitlos stays responsive.  
   Standards: "3A-CS-02". Keywords: "busy-waiting", "responsiveness".
6. `06-race-conditions.md` -- Show how a race condition loses an update and name ways to protect a critical section.  
   Standards: "3A-CS-02". Keywords: "race condition", "critical section", "atomic (instruction)", "lock (in software)", "deadlock".

## 04-memory/ -- Memory for programs

Explain how the kernel gives each process memory, how Zeitlos translates and protects it, and what privilege means. Standards: 3A-CS-02.

1. `01-allocation.md` -- Work out how much of the pool a Zeitlos process takes, and why a big free total can still refuse a program.  
   Standards: "3A-CS-02". Keywords: "memory allocation", "first fit", "fragmentation".
2. `02-virtual-addresses.md` -- Turn a Zeitlos program's address in its window into a physical address.  
   Standards: "3A-CS-02". Keywords: "physical address", "virtual address", "address translation", "MTU".
3. `03-stack-and-heap.md` -- Describe a program's stack and heap and work out the size a ZEXE size code asks for.  
   Standards: "3A-CS-02". Keywords: "stack (of a program)", "stack pointer", "stack overflow", "heap".
4. `04-protection.md` -- Explain what Zeitlos's memory protection unit allows and blocks, and what happens to a program that breaks the rules.  
   Standards: "3A-CS-02". Keywords: "memory protection unit", "MPU", "fault (of memory)", "crash report".
5. `05-privilege.md` -- Explain privileged code and why a program may enter the kernel only through a gate.  
   Standards: "3A-CS-02". Keywords: "privilege", "privileged code", "gate (into the kernel)".

## 05-messages/ -- Messages between programs

Explain how Zeitlos programs work together by sending messages through the kernel. Standards: 3A-CS-02.

1. `01-ipc.md` -- Compare messages, pipes and shared memory as ways for processes to work together.  
   Standards: "3A-CS-02". Keywords: "inter-process communication", "pipe", "shared memory".
2. `02-mailboxes.md` -- Describe a Zeitlos mailbox and the parts of a message.  
   Standards: "3A-CS-02". Keywords: "mailbox", "subject (of a message)", "tag (of a message)", "payload".
3. `03-request-and-reply.md` -- Follow a request and its reply between a client and a server, matched by a tag.  
   Standards: "3A-CS-02". Keywords: "client", "server".
4. `04-borrowed-data.md` -- Explain why Zeitlos lends a message's data instead of copying it, and the rules that follow.  
   Standards: "3A-CS-02". Keywords: "borrowed payload", "zero-copy".
5. `05-names.md` -- Explain how programs find each other by name through the kernel's name registry.  
   Standards: "3A-CS-02". Keywords: "name registry".

## 06-files/ -- Files and file systems

Explain how files are named, stored in sectors and found again, with FAT and Zeitlos's fs as the examples. Standards: 3A-DA-10, 3A-CS-01.

1. `01-files-and-paths.md` -- Write the path of a file in a tree of folders and read Zeitlos's card layout.  
   Standards: "3A-DA-10". Keywords: "directory", "root (of a file tree)", "path (of a file)".
2. `02-sectors.md` -- Explain that storage is a row of fixed-size sectors and that a file system keeps track of which sectors hold which file.  
   Standards: "3A-DA-10", "3A-CS-01". Keywords: "sector".
3. `03-fat.md` -- Follow a file's chain of clusters through a file allocation table.  
   Standards: "3A-DA-10". Keywords: "FAT", "cluster", "file allocation table", "directory entry".
4. `04-volumes.md` -- Explain how Zeitlos mounts the card, the RAM disk and a USB stick into one tree of names.  
   Standards: "3A-DA-10", "3A-CS-01". Keywords: "volume", "mount", "RAM disk".
5. `05-the-fs-driver.md` -- Describe how a program's file call reaches Zeitlos's fs process and comes back.  
   Standards: "3A-CS-01", "3A-CS-02". Keywords: "file descriptor".
6. `06-loading-a-program.md` -- Trace how Zeitlos finds a program by name, loads it into a new process and starts it.  
   Standards: "3A-CS-02". Keywords: (none new).

## 07-network/ -- The network stack

Explain how data crosses a network in layers -- link, IP, UDP and TCP, applications -- as Zeitlos's net does it, and how everything in this part works together when an app starts. Standards: 3A-NI-04, 3A-CS-02.

1. `01-packets-and-layers.md` -- Explain why messages are cut into packets and how layers each add a header.  
   Standards: "3A-NI-04". Keywords: "packet", "protocol", "layer (of a network)", "Ethernet", "IP", "TCP", "UDP", "frame (of a network)", "DNS".
2. `02-link.md` -- Describe how Ethernet frames reach a neighbor by MAC address, and the network hardware Zeitlos uses.  
   Standards: "3A-NI-04". Keywords: "MAC address", "network switch", "network interface".
3. `03-ip.md` -- Read an IPv4 address, explain how routers carry a packet hop by hop, and find a neighbor's MAC address with ARP.  
   Standards: "3A-NI-04". Keywords: "IP address", "router", "gateway (of a network)", "ARP".
4. `04-udp-tcp.md` -- Compare UDP and TCP and explain how ports pick the program a packet is for.  
   Standards: "3A-NI-04". Keywords: "datagram", "acknowledgment", "port number".
5. `05-dns-dhcp.md` -- Explain how DHCP gives a computer an address and DNS turns a name into one, as Zeitlos's net does.  
   Standards: "3A-NI-04". Keywords: "DHCP", "DNS server".
6. `06-the-net-process.md` -- Describe Zeitlos's whole network stack as one process that other programs ask by message.  
   Standards: "3A-NI-04", "3A-CS-02". Keywords: "network stack", "socket".
7. `07-all-together.md` -- Trace everything that happens, layer by layer, when you start the web browser on Zeitlos and it fetches a page.  
   Standards: "3A-CS-02", "3A-NI-04". Keywords: (none new).
