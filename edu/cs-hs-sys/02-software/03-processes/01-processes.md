# Processes

```lesson
(objective "Tell a program from a process and say what the kernel keeps for each.")
(standards "3A-CS-02")
(minutes 20)
(keywords "process" "process ID" "pid" "process table")
```

A program on the card is just a file; this lesson is about what it
becomes when it runs.

A **process** is a program that is running: its code and data in
memory, the values in its registers, and what it is using, such as open
files. One program can run as several processes at once: two `term`
windows are two processes running the same program.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Processes")
```

```check
(choice
  (ask "You open three term windows. How many term processes are running?")
  (right "3")
  (wrong "1, because they are the same program"
    "There is one program file, but each window runs it separately, with its own memory and registers. That makes 3 processes.")
  (wrong "0, because term is not running until you type"
    "A window waiting for a key is still a running program; it is simply waiting.")
  (hint "Each running copy is its own process."))
```

---

## Numbers and a table

The kernel gives each process a number, its **process ID** or **pid**,
and keeps what it knows about each in the **process table**: one entry
for each process.

On Zeitlos the table has 32 entries, so at most 32 processes run at
once, and a pid is the number of its entry, from 0 to 31. Each entry
holds, among other things:

- where the process's block of memory starts (its base) and its size;
- its flags, such as whether it is waiting;
- 32 saved registers, for when it is not running;
- how much CPU time it has used.

```sources
(source "Zeitlos docs: kernel.md, Processes; The process table; The limits, and raising them")
```

```check
(number
  (ask "Zeitlos's process table has 32 entries, numbered from 0. What is the highest pid?")
  (answer 31) (from "32 - 1")
  (wrong-if 32 "There are 32 entries, but numbering starts at 0, so the last is 31.")
  (hint "0 to ___ is 32 numbers."))
```

---

## A Zeitlos process

On Zeitlos a process is one unbroken block of main memory, a set of
registers, and a place where messages for it wait. The kernel itself is
pid 0. When a program ends, its entry is freed, and the next program
started usually gets the lowest free pid, so pids are used again.

```figure
(sy2-membar 20 60 280 40 0 32 '((0 4 "kernel" grey) (4 9 "fs" paper) (9 13 "wm" paper) (13 18 "term" accent) (18 23 "term" accent) (23 32 "free" paper)))
(text 160 40 "main memory: one block per process" 'centre 'small)
(text 160 150 "two term processes, one program" 'centre 'small)
(caption "Not to scale: sizes differ from board to board.")
```

```sources
(source "Zeitlos docs: kernel.md, Processes; Process serials")
(source "Zeitlos docs: boot.md, Sequence (init0, registered by pid 0)")
```

```check
(choice
  (ask "A program ends and frees pid 7. Right after, another program starts and 7 is the lowest free pid. What pid does the new one most likely get?")
  (right "7")
  (wrong "32, the next number after all used ones"
    "There are only 32 entries, 0 to 31. The kernel takes the lowest free one.")
  (wrong "It cannot start until the kernel restarts"
    "A freed entry is ready at once for the next program.")
  (hint "The kernel takes the lowest free entry."))
```

---

## Seeing the processes

The kernel's shell has a command, `ps`, that lists every process: its
pid, its state, the base of its block, its size and more.

```try
(try (app "term")
  (task "Open term from the dock and click CONSOLE. Type ps and press Enter. Each line starts with a pid, a state and base:, the start of that process's block. Look at the bases, then close the window and come back here.")
  (check (text (ask "What hex digit does every base start with?") (accept "4")
    (wrong-if "8" "0x8000_0000 is where each program sees its own memory. The base is where the block really is, in main memory.")
    (wrong-if "0" "Region 0 holds the BIOS's memory. Process blocks are in main memory.")
    (hint "Where is main memory in the memory map?"))))
```

```sources
(source "Zeitlos source: sw/os/kernel.c, k_proc_dump() (the ps command)")
```

---

## Practice

```check
(choice
  (ask "What is the difference between a program and a process?")
  (right "A program is code in a file; a process is one running copy of it, with its own memory and registers")
  (wrong "There is none: they are two words for the same thing"
    "One program file can be several processes at once, each with its own state. So they are not the same.")
  (wrong "A process is a program written in C"
    "Any program that runs is a process, whatever language it was written in.")
  (hint "Think of the three term windows."))
```

```check
(text
  (ask "What does the kernel call the table where it keeps one entry for each process? (two words)")
  (accept "process table")
  (accept "the process table")
  (hint "A table of processes."))
```

So: a process is a running program; the kernel numbers each with a pid
and keeps its base, size, registers and state in the process table.
