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

# Lecture

## A recipe and a meal

A recipe in a book does nothing. It is only words on a page. Cooking
is when someone follows it, with real pans and real food.

A program is like the recipe. On the card, it is just a file.

When it runs, it becomes something more: a process. This lecture is
about the difference, and how the operating system keeps track.

```figure
(define t (seconds))
(sy2-box 30 60 100 70 "recipe" #f)
(if (= (said) 0) (text 80 150 "words on a page" 'centre 'tiny))
(if (>= (said) 1)
  (begin
    (sy2-box 30 60 100 70 "program file" #f)
    (text 80 165 "on the card" 'centre 'tiny)))
(if (>= (said) 2)
  (begin
    (arrow 134 95 176 95 'ink 1.5)
    (sy2-box 180 60 110 70 "process" #t)
    (circle (+ 235 (* 30 (cos (* 3 t)))) (+ 145 (* 6 (sin (* 3 t)))) 4 'warm)
    (text 235 170 "running" 'centre 'tiny)))
```

---

## What a process is

A process is a program that is running. It is more than the code.

It is the code and data in memory. It is the values in its registers,
right now. And it is what it is using, such as the files it has open.

Two processes of the same program have the same code, but everything
else is their own.

```figure
(sy2-box 90 20 140 30 "a process" #t)
(if (>= (said) 1)
  (begin
    (sy2-box 20 80 130 34 "code + data" #f)
    (sy2-box 170 80 130 34 "registers" #f)
    (line 120 50 85 80 'ink 1)
    (line 200 50 235 80 'ink 1)))
(if (>= (said) 2)
  (begin
    (sy2-box 95 140 130 34 "open files" #f)
    (line 160 50 160 140 'ink 1)))
(if (>= (said) 3) (text 160 210 "same code, own state" 'centre 'small 'bold))
```

---

## One program, many processes

Open three term windows. How many term processes are running?

Three. There is one program file, but each window runs it separately,
with its own memory and its own registers.

You type in one window, and the others do not change. A window that is
waiting for a key is still a running process. It is simply waiting.

```figure
(define k (modulo (floor (seconds)) 3))
(sy2-box 120 20 80 30 "term file" #f)
(if (>= (said) 1)
  (for-range 0 3
    (lambda (i)
      (arrow 160 52 (+ 60 (* 100 i)) 88 'ink 1)
      (frame (+ 15 (* 100 i)) 90 90 70 'ink (if (and (>= (said) 2) (= i k)) 3 1))
      (text (+ 60 (* 100 i)) 110 "term" 'centre 'small 'bold)
      (text (+ 60 (* 100 i)) 140 (if (and (>= (said) 2) (= i k)) "typing" "waiting") 'centre 'tiny))))
(if (>= (said) 1) (text 160 200 "1 program, 3 processes" 'centre 'body 'bold))
```

---

## The process table

The kernel, the heart of the operating system, gives each process a
number. It is called the process ID, or pid.

And it keeps what it knows about each process in the process table,
with one entry for each.

On Zeitlos the table has 32 entries. A pid is the number of its entry,
from 0 to 31. So at most 32 processes run at once.

```figure
(define hi (modulo (floor (seconds)) 6))
(if (>= (said) 0) (text 160 30 "pid" 'centre 'small 'bold))
(if (>= (said) 1)
  (for-range 0 6
    (lambda (i)
      (frame 60 (+ 44 (* 22 i)) 200 20 'ink (if (= i hi) 2.5 1))
      (text 80 (+ 59 (* 22 i)) (fmt i 0) 'centre 'small)
      (line 100 (+ 44 (* 22 i)) 100 (+ 64 (* 22 i)) 'ink 1)
      (text 180 (+ 59 (* 22 i)) (list-ref '("kernel" "in use" "in use" "in use" "in use" "free") i) 'centre 'small))))
(if (>= (said) 2)
  (begin
    (text 160 196 "...  up to pid 31" 'centre 'small)
    (text 160 222 "32 entries: 0 to 31" 'centre 'small 'bold)))
```

---

## What an entry holds

Each entry holds, among other things, where the process's block of
memory starts, called its base, and its size.

It holds the process's flags, such as whether it is waiting.

It holds 32 saved registers. While a process is not running, the CPU's
registers belong to someone else. So the kernel saves this process's
values here, and puts them back when its turn comes.

And it holds how much CPU time the process has used.

```figure
(define rows '("base, size" "flags: waiting?" "32 saved registers" "CPU time used"))
(text 160 30 "one entry" 'centre 'small 'bold)
(for-range 0 4
  (lambda (i)
    (if (or (= i 0) (and (= i 1) (>= (said) 1)) (and (= i 2) (>= (said) 2)) (and (= i 3) (>= (said) 3)))
      (sy2-box 60 (+ 40 (* 36 i)) 200 32 (list-ref rows i) (= i (min 3 (said)))))))
(if (= (said) 2)
  (begin
    (arrow 264 128 300 128 'warm 1.5)
    (text 300 160 "saved" 'right 'tiny)))
```

---

## A Zeitlos process

On Zeitlos, a process is one unbroken block of main memory, a set of
registers, and a place where messages for it wait.

The kernel itself is pid 0.

Here are two term processes. Each has its own block, though they run
the same program.

```figure
(sy2-membar 20 70 280 40 0 32 '((0 4 "kernel" grey) (4 9 "fs" paper) (9 13 "wm" paper) (13 18 "term" accent) (18 23 "term" accent) (23 32 "free" paper)))
(text 160 50 "main memory: one block per process" 'centre 'small)
(if (>= (said) 1) (text 37 140 "pid 0" 'centre 'small 'bold))
(if (>= (said) 2) (text 200 160 "two term processes" 'centre 'small 'bold))
(text 160 220 "not to scale" 'centre 'tiny)
```

---

## Pids are used again

When a program ends, its entry is freed. The next program started
usually gets the lowest free pid.

Here is an example. Pids 0 to 5 are in use. The program with pid 3
ends, so entry 3 is free.

Now a new program starts. The lowest free pid is 3, so it most likely
gets 3. Pids are used again.

The slip is to expect pid 6, as if numbers only went up. And never
expect 32: there are only 32 entries, 0 to 31.

```figure
(define (row i name hi)
  (frame 60 (+ 30 (* 24 i)) 200 22 'ink (if hi 2.5 1))
  (text 80 (+ 46 (* 24 i)) (fmt i 0) 'centre 'small)
  (text 180 (+ 46 (* 24 i)) name 'centre 'small))
(define names '("kernel" "in use" "in use" "in use" "in use" "in use" "free"))
(for-range 0 7
  (lambda (i)
    (row i
      (cond ((and (= i 3) (>= (said) 2)) "new program")
            ((and (= i 3) (>= (said) 1)) "free")
            (else (list-ref names i)))
      (and (= i 3) (>= (said) 1)))))
(if (>= (said) 3) (text 160 220 "not 6, never 32" 'centre 'small 'bold))
```

---

## Seeing them

You can see the processes yourself. The kernel's shell has a command,
ps, that lists every one.

Each line shows a pid, the process's state, the base of its block, its
size, and more. It is the process table, printed out.

In the practice, you will open a term window and try it.

```figure
(define lines '("pid state base: ..." "0   ..." "1   ..." "2   ..." "3   ..."))
(frame 20 30 280 160 'ink 1.5)
(text 30 50 "> ps" 'left 'small 'bold)
(if (>= (said) 1)
  (for-range 0 (min 5 (+ 1 (floor (* 2 (seconds)))))
    (lambda (i) (text 30 (+ 74 (* 20 i)) (list-ref lines i) 'left 'small))))
(if (>= (said) 2) (text 160 220 "the table, printed" 'centre 'small 'bold))
```

---

## In short

A program is code in a file. A process is one running copy of it, with
its own memory, registers and open files.

The kernel numbers each process with a pid, and keeps its entry in the
process table: base, size, flags, saved registers and CPU time.

On Zeitlos, there are 32 entries, pid 0 is the kernel, and freed pids
are used again.

```figure
(sy2-box 20 40 110 40 "program" #f)
(arrow 134 60 176 60 'ink 1.5)
(sy2-box 180 40 120 40 "process" #t)
(if (>= (said) 1) (text 160 130 "pid, process table" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 170 "32 entries: 0 to 31" 'centre 'small))
```
