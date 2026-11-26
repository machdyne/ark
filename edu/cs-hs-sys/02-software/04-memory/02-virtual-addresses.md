# Virtual addresses

```lesson
(objective "Turn a Zeitlos program's address in its window into a physical address.")
(standards "3A-CS-02")
(minutes 25)
(keywords "physical address" "virtual address" "address translation" "MTU")
```

Every Zeitlos program is built to run at `0x8000_0000`, yet each one's
block is somewhere else in main memory; this lesson shows how both can
be true.

The **physical address** of a byte is where it really is in the
computer's memory. A **virtual address** is the address a program uses,
which the hardware may change into a different physical address. That
change is **address translation**. The simplest kind adds an offset:
a range of virtual addresses is set aside as a window, and the hardware
adds the running process's offset to every address in it.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Protecting Memory")
```

```check
(choice
  (ask "With translation by offset, two processes both use the virtual address 0x8000_0010. Do they reach the same byte?")
  (right "No: each one's offset is different, so the physical addresses differ")
  (wrong "Yes: the same address is always the same byte"
    "That is true of physical addresses. In the window, each process's address is moved by its own offset.")
  (hint "What is added to a virtual address?"))
```

---

## Zeitlos's MTU

On Zeitlos the translating hardware is the **MTU** (memory translation
unit): it maps the window
at `0x8000_0000` onto the block of whichever process is running, and
lets every other address through unchanged. The window always shows the
block of the process that is running.

```text
physical = virtual - 0x8000_0000 + base
```

```sources
(source "Zeitlos docs: kernel.md, Processes; messaging.md, Why messages aren't serialized")
```

```example
(example
  (problem "A process's block starts at 0x4030_0000. It reads the virtual address 0x8000_0100. Which physical address is read?")
  (step "Take off the window's start: 0x8000_0100 - 0x8000_0000 = 0x100.")
  (step "Add the base: 0x4030_0000 + 0x100 = 0x4030_0100.")
  (answer "0x4030_0100"))
```

```check
(text
  (ask "A process with base 0x4010_0000 writes to virtual address 0x8000_2000. What physical address is written?")
  (accept "0x40102000")
  (accept "0x4010_2000")
  (accept "40102000")
  (accept "4010_2000")
  (wrong-if "0x80002000" "That is the virtual address, the process's own view. Translate it: take off 0x8000_0000 and add the base.")
  (wrong-if "0xC0102000" "0x8000_0000 must be taken off before the base is added.")
  (hint "0x8000_2000 - 0x8000_0000 = 0x2000. Now add the base."))
```

---

## The same address, two blocks

```figure
(define p (choice 'run '("A runs" "B runs") "Process"))
(sy2-box 20 30 120 40 "0x8000_0000" #t)
(text 80 90 "the window" 'centre 'small)
(sy2-box 190 40 120 40 "A: 0x4020_0000" (= p 0))
(sy2-box 190 140 120 40 "B: 0x4060_0000" (= p 1))
(arrow 140 50 188 (if (= p 0) 60 160) 'ink 2.5)
(text 215 205 "physical blocks in main memory" 'centre 'tiny)
(caption "The MTU points the window at the running process's block.")
```

Because the window always starts at `0x8000_0000`, every program can be
built for that address, and the loader never has to change one.

```check
(text
  (ask "B runs, with its block at 0x4060_0000. It reads virtual 0x8000_0040. Which physical address is read?")
  (accept "0x40600040")
  (accept "0x4060_0040")
  (accept "40600040")
  (accept "4060_0040")
  (wrong-if "0x40200040" "That would be A's block. While B runs, the window points at B's block.")
  (hint "Take off 0x8000_0000, then add B's base."))
```

---

## Outside the window

Addresses outside the window are not translated: they are physical, the
same for every process. A process can name any of them, such as a
device register or the framebuffer. That is how a Zeitlos program can
pass another program a pointer: the kernel turns a window address into
a physical one, which means the same thing to everyone. Other systems,
with full translation, must copy data between processes instead.

```sources
(source "Zeitlos docs: kernel.md, Processes; messaging.md, Why messages aren't serialized")
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Protecting Memory")
```

```check
(choice
  (ask "A process writes to the UART's register at 0xF000_0000. Does the MTU change that address?")
  (right "No: it is outside the window, so it is used as it is")
  (wrong "Yes: every address a process uses is translated"
    "Only the window at 0x8000_0000 is translated. Every other address passes through unchanged.")
  (hint "Which addresses does the MTU change?"))
```

---

## Practice

```check
(text
  (ask "A process's block starts at 0x4100_0000. A pointer to its data is 0x8000_0400. What physical address does the kernel turn it into?")
  (accept "0x41000400")
  (accept "0x4100_0400")
  (accept "41000400")
  (accept "4100_0400")
  (hint "physical = virtual - 0x8000_0000 + base."))
```

```check
(choice
  (ask "Why can every Zeitlos program be built to run at the same address?")
  (right "The MTU maps that address to a different block for each running process")
  (wrong "Only one program is ever in memory at a time"
    "Many processes are in memory at once, each in its own block. The window shows the running one's block.")
  (wrong "Programs do not contain addresses"
    "They contain many. They can all be the same because of the window.")
  (hint "What does the MTU do at every context switch?"))
```

So: a Zeitlos program uses virtual addresses in its window at
`0x8000_0000`, and the MTU adds its block's base to give the physical
address; every other address is physical already.
