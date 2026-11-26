# Booting

```lesson
(objective "Trace how a Zeitlos computer starts, from the FPGA's configuration to the desktop.")
(standards "3A-CS-02")
(minutes 20)
(keywords "booting" "firmware" "bootloader" "core app")
```

When you switch the computer on, memory is empty and nothing is
running; this lesson follows the chain of steps that ends with the
desktop.

Starting a computer is **booting**. A CPU starts by fetching from a
fixed address, so the first program must already be there, in memory
that keeps its contents. That first program is part of the computer's
**firmware**: the software built into the hardware itself. Its main job
is to be a **bootloader**: a program that finds the operating system,
copies it into memory and jumps to it.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Booting")
```

```check
(choice
  (ask "Why must the very first program be in non-volatile memory?")
  (right "RAM is empty at power-on, and the CPU fetches its first instruction at once")
  (wrong "Because non-volatile memory is faster than RAM"
    "Flash and ROM are usually slower than RAM. The first program is there because RAM has lost everything when the power was off.")
  (wrong "Because the operating system copies it there"
    "At power-on there is no operating system yet. The first program must be there already.")
  (hint "What does RAM hold after the power was off?"))
```

---

## Zeitlos, step by step

An FPGA computer has one step more: before there is a CPU at all, the
FPGA loads its own configuration, the design that makes it a computer,
from the flash chip. Then:

```figure
(define s (slider 'step 0 5 0 "Step" 1))
(sy2-stack 20 14 280 30 '("1 FPGA loads its design from flash" "2 BIOS copies the kernel to RAM" "3 kernel starts: console, memory" "4 kernel starts fs, reads settings" "5 usb, then init: wm, net, console" "6 the desktop: the dock is ready") s)
(caption "Move the slider through the boot.")
```

The BIOS runs from memory inside the FPGA and copies the kernel from
flash into main memory at `0x4000_0000`. The kernel starts `fs` first,
because nothing can read the card before it runs. Then `init` starts
the window manager `wm`, the network `net` and the rest.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Booting")
(source "Zeitlos docs: boot.md, Sequence; fs_driver.md, Booting")
```

```check
(choice
  (ask "Why is fs started before wm?")
  (right "wm and the other programs may come from the card, and only fs can read the card")
  (wrong "Because fs is the biggest program"
    "Size has nothing to do with it. fs comes first because it is what reads files.")
  (wrong "Because wm is not needed on most boards"
    "wm is the desktop: on a board with a display it is the one program init cannot do without.")
  (hint "Which program reads files?"))
```

---

## Where the programs come from

Zeitlos keeps 1 MB of the flash chip for itself. The kernel takes the
first 160 KB. After it comes an archive of the **core apps**: the
programs the system needs even with no card, such as `fs`, `wm`, `net`
and `term`. Other apps live on the SD card in `/apps`. A copy on the
card wins over the one in flash; `fs` itself always comes from flash.

| In the 1 MB Zeitlos region of flash | Size |
|---|---|
| kernel | 160 KB |
| core apps | 848 KB |
| an area for testing the flash | 4 KB |
| settings that need no card | 8 KB |

```sources
(source "Zeitlos docs: boot.md, The flash layout; fs_driver.md, Booting")
```

```check
(number
  (ask "Add up the four parts of the Zeitlos region. How many KB is that?")
  (answer 1020) (from "160 + 848 + 4 + 8")
  (wrong-if 1024 "1 MB is 1,024 KB, but the four parts in the table add to a little less.")
  (hint "160 + 848 + 4 + 8."))
```

---

## A way back

A good system lets you stop the boot and start something simpler, for
when something is broken. On Zeitlos, a key pressed early stops at the
BIOS's own monitor. Pressing Esc on the serial console in the half
second after `starting init in 500ms` stops before the desktop, at the
kernel's shell.

```sources
(source "Zeitlos docs: boot.md, Sequence; Cancelling init")
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Booting")
```

```check
(choice
  (ask "A new window manager is broken and the screen stays blank after boot. What is the way back?")
  (right "Stop the boot before init starts wm, and fix it from the kernel's shell")
  (wrong "Nothing: the computer is lost until the flash is replaced"
    "The boot can be stopped before the desktop starts, exactly so that a broken desktop can be fixed.")
  (wrong "Wait: the kernel replaces wm by itself"
    "The kernel does restart crashed drivers, but a broken wm program would start broken again.")
  (hint "Which step starts wm? Stop before it."))
```

---

## See it

The kernel keeps what it printed while booting, and `term` can show
it.

```try
(try (app "term")
  (task "Open term from the dock and click CONSOLE. Scroll up to find the lines that start with init:, one for each program init started, with where it came from, such as init: wm (flash). Then close the window and come back here. (If the log begins with a line saying earlier output was overwritten, the boot lines are gone; answer from this lesson.)")
  (check (choice (ask "Which of these does init start?")
    (right "wm, the window manager")
    (wrong "fs, the file system" "fs is started by the kernel itself, before init, since everything else needs files.")
    (wrong "the BIOS" "The BIOS ran long before: it copied the kernel into memory.")
    (hint "init starts the desktop and the programs around it."))))
```

```sources
(source "Zeitlos docs: boot.md, Sequence; terminal.md, Starting out: the panel")
```

---

## Practice

```check
(choice
  (ask "Put the first three steps of a Zeitlos boot in order. Which order is right?")
  (keep-order)
  (right "FPGA loads its design, BIOS copies the kernel, kernel starts fs")
  (wrong "BIOS copies the kernel, FPGA loads its design, kernel starts fs"
    "There is no CPU to run the BIOS until the FPGA has loaded the design that makes it a computer.")
  (wrong "FPGA loads its design, kernel starts fs, BIOS copies the kernel"
    "The kernel cannot start anything before the BIOS has copied it into memory.")
  (hint "What has to exist before any program can run?"))
```

```check
(text
  (ask "What is a program called that finds the operating system, copies it into memory and jumps to it?")
  (accept "bootloader")
  (accept "a bootloader")
  (accept "boot loader")
  (wrong-if "BIOS" "On Zeitlos the BIOS does this job, but the general name for the job is what is asked.")
  (hint "It loads at boot."))
```

So: booting runs from firmware that loads the kernel; on Zeitlos the
FPGA loads its design, the BIOS copies the kernel, and the kernel
starts fs, then init and the desktop.
