# Context switches

```lesson
(objective "Describe what the kernel saves and restores in a context switch, and why.")
(standards "3A-CS-02")
(minutes 20)
(keywords "context switch")
```

When the scheduler moves the CPU from one process to another, the first
one must later go on exactly where it stopped, as if nothing had
happened.

A process's progress lives in the CPU: in its registers and its program
counter. Switching processes means saving all of that for the one that
stops and putting back what was saved for the one that starts. That
exchange is a **context switch**.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Scheduling")
```

```check
(choice
  (ask "Process A is halfway through adding up a list, with its running total in register x10. The timer interrupt comes. What must the kernel do with x10?")
  (right "Save it in A's entry of the process table, and put it back before A runs again")
  (wrong "Nothing: x10 belongs to A"
    "Registers belong to the CPU, and the next process will use x10 too. Unless it is saved, A's total is lost.")
  (wrong "Set it to 0, so the next process starts clean"
    "Then A would lose its total. The kernel saves A's value and restores the next process's own.")
  (hint "Where can A's registers wait while A is not running?"))
```

---

## Step by step

```figure
(define s (slider 'step 0 4 0 "Step" 1))
(sy2-box 20 20 120 40 "CPU registers" #t)
(sy2-box 180 20 120 40 "A's entry" (= s 1))
(sy2-box 180 90 120 40 "B's entry" (= s 3))
(if (= s 1) (arrow 140 40 178 40 'ink 2.5))
(if (= s 3) (arrow 178 110 140 50 'ink 2.5))
(text 160 180 (list-ref '("A runs, using the registers" "the tick: save A's registers" "the scheduler picks B" "load B's saved registers" "B runs from where it stopped") s) 'centre 'body 'bold)
(caption "A context switch, from process A to process B.")
```

On Zeitlos, the interrupt's entry code saves all 32 registers of the
process it interrupted, the scheduler picks the next process, and its
saved registers are put back. The CPU then goes on from that process's
saved program counter.

```sources
(source "Zeitlos docs: kernel.md, The process table; Raising Z_PROCS_MAX past 32 (blocking yields on the spot)")
```

```check
(choice
  (ask "After B's registers are put back, where does the CPU fetch its next instruction?")
  (right "At B's saved program counter, where B was stopped")
  (wrong "At the start of B's program"
    "B would then do everything again from the beginning. It goes on from where it stopped.")
  (wrong "At the next instruction of A"
    "A has been stopped and saved. The CPU now runs B.")
  (hint "The program counter is one of the saved values."))
```

---

## More than registers

The CPU's registers are not the only thing a process can leave set up.
Zeitlos's graphics hardware has clip registers that say where drawing
is allowed, and a process can be switched out between setting them and
drawing. So the Zeitlos kernel saves and restores those too, in each
process's entry: 40 bytes more per entry.

```sources
(source "Zeitlos docs: kernel.md, The scissor is part of the context")
```

```check
(number
  (ask "Each of Zeitlos's 32 process entries holds 40 bytes for the clip registers. How many bytes is that in all?")
  (answer 1280) (from "32 * 40")
  (wrong-if 72 "That is 32 + 40. Each of the 32 entries has 40 bytes: multiply.")
  (hint "32 entries of 40 bytes each."))
```

---

## What it costs

A context switch is pure overhead: while the kernel saves and restores,
no program does its own work. On Zeitlos, saving the registers at an
interrupt and putting them back take about 1,500 clock cycles each.

```check
(number
  (ask "Saving takes about 1,500 cycles and restoring about 1,500. A tick is 65,536 cycles. What percentage of a tick is that? Round to the nearest whole percent.")
  (answer 5) (within 0.5) (from "3000 / 65536 * 100")
  (wrong-if 2 "That is only one of the two. Saving and restoring together are 3,000 cycles.")
  (hint "3,000 / 65,536, times 100."))
```

```sources
(source "Zeitlos docs: kernel.md, What a tick costs")
```

---

## Practice

```check
(choice
  (several)
  (ask "Which must a context switch save for the process that stops?")
  (right "Its registers")
  (right "Its program counter")
  (wrong "Its whole block of memory, copied to the card"
    "The block stays where it is in main memory; the next process uses its own block. Only what is in the CPU has to be saved.")
  (hint "What does the next process overwrite?"))
```

```check
(text
  (ask "What is the exchange called in which the kernel saves one process's registers and restores another's? (two words)")
  (accept "context switch")
  (accept "a context switch")
  (hint "It switches the CPU's context."))
```

So: a context switch saves the registers and program counter of the
process that stops and restores those of the next; Zeitlos saves 32
registers, and its graphics clip registers too.
