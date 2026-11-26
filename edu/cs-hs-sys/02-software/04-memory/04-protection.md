# Memory protection

```lesson
(objective "Explain what Zeitlos's memory protection unit allows and blocks, and what happens to a program that breaks the rules.")
(standards "3A-CS-02")
(minutes 25)
(keywords "memory protection unit" "MPU" "fault (of memory)" "crash report")
```

A program with a bug may write through a bad address into another
program's memory, or into the kernel; this lesson is about the hardware
that stops it.

Without protection, every program can read and write all of memory: one
faulty program can corrupt everything. A **memory protection unit**
(**MPU**) is hardware that checks every memory access of the running
program against a few rules and stops one that breaks them before it
takes effect. The stopped access is a **fault**, reported to the
kernel, which can end the faulty program and let the others go on.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Protecting Memory")
```

```check
(choice
  (ask "When does an MPU stop a bad write?")
  (right "Before it changes anything in memory")
  (wrong "After it has happened, by undoing it"
    "Undoing is not possible once other programs may have read the damage. The MPU checks the access first.")
  (wrong "Only once the program has ended"
    "By then the harm would be done. Every access is checked as it is made.")
  (hint "A fault stops the access before it takes effect."))
```

---

## Zeitlos's rules

Every Zeitlos board is built with an MPU, and the kernel switches it on
at boot, enforcing the rules. A program, while it runs, may:

| Access | Allowed |
|---|---|
| write | its own block, and most devices |
| run code | from its own block only |
| read | anything but the SD card's registers, which only drivers use |

A store that breaks the rules is dropped; a load from an address that is
not allowed reads 0; a fetch from outside the block fails. Then the
program is ended with a report.

```sources
(source "Zeitlos docs: mpu.md, Summary; The rules")
```

```check
(choice
  (several)
  (ask "Which of these does the Zeitlos MPU allow a program?")
  (right "Writing to its own block")
  (right "Reading another program's block")
  (wrong "Writing to another program's block"
    "Writes go only to the program's own block and to devices. A write to another block is dropped and reported.")
  (wrong "Running code from another program's block"
    "A program may run code only from its own block.")
  (hint "Write: own block. Run: own block. Read: nearly anything."))
```

---

## Not a lock on the door

Zeitlos is a computer for one person, and every app is trusted. Its MPU
is there to contain bugs, not to keep secrets: a program can still read
nearly all of memory. The goal, in the docs' words, is that a bug in one app must
not take down the system. A wild pointer or a bad jump ends that app
with a report saying what happened and where, instead of silently
corrupting another app, the kernel, or the hardware.

```sources
(source "Zeitlos docs: mpu.md, Memory Protection (goal)")
```

```check
(choice
  (ask "Could the Zeitlos MPU stop a program from reading a password another program holds in memory?")
  (right "No: reading other blocks is allowed; the MPU contains bugs, not secrets")
  (wrong "Yes: the MPU blocks all access to other blocks"
    "Only writes and running code are limited to the program's own block. Reading another block is allowed.")
  (hint "Look at the read row of the table."))
```

---

## The crash report

When the MPU stops an access in enforcing mode, the kernel ends the
program and prints a **crash report**: a few lines saying what the
program did, at which address, and where in its code. The rest of the
system carries on. A crash in the kernel's own code instead stops the
machine with a panic report, rather than a silent hang.

```sources
(source "Zeitlos docs: mpu.md, Summary")
```

```check
(choice
  (ask "A drawing app writes through a bad pointer into the kernel's memory. What happens on Zeitlos?")
  (right "The write is dropped, the app is ended with a crash report, and the rest goes on")
  (wrong "The kernel's memory is changed and the machine slowly goes wrong"
    "That is what happens with no protection. The MPU drops the write before it lands.")
  (wrong "The whole machine stops with a panic"
    "A panic is for a crash in the kernel's own code. A faulty app is ended alone.")
  (hint "The goal: a bug in one app must not take down the system."))
```

---

## What it costs

The Zeitlos MPU adds no clock cycles to any access. It costs some logic
in the FPGA and one register write at each context switch. It reads the
running program's block from the same register the MTU uses, and each
process has its own setting of which devices it may use: the network
driver `net`, for one, may use more than an app.

```sources
(source "Zeitlos docs: mpu.md, Summary; Where it sits")
(source "Zeitlos docs: kernel.md, The process table (the MPU mask); networking.md, The kernel side")
```

```check
(choice
  (ask "Why does the MPU need a new setting at every context switch?")
  (right "Each process has its own block and its own setting of which devices it may use")
  (wrong "Because it forgets its rules every time slice"
    "The rules stay the same. What changes is whose block and whose devices they apply to.")
  (wrong "It does not: one setting serves every process"
    "A driver such as net may use more than an app, and every process has its own block.")
  (hint "After a switch, a different process runs."))
```

---

## Practice

```check
(text
  (ask "What does MPU stand for? (three words)")
  (accept "memory protection unit")
  (accept "a memory protection unit")
  (hint "Memory ___ unit."))
```

```check
(choice
  (ask "A program loads from an address that is not allowed. What value does the load give?")
  (right "0")
  (wrong "The real value, since reads are always allowed"
    "Reads are allowed nearly everywhere, but not everywhere: the SD card's registers, for one. A load from a place not allowed reads 0.")
  (wrong "A random value"
    "The MPU gives a fixed 0, not whatever was there.")
  (hint "Look at what happens to a blocked load."))
```

So: Zeitlos's MPU lets a program write and run code only in its own
block, but read nearly anywhere; a broken rule ends that program with a crash
report, and the rest of the system goes on.
