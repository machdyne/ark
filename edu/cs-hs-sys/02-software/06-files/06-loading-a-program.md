# Loading a program

```lesson
(objective "Trace how Zeitlos finds a program by name, loads it into a new process and starts it.")
(standards "3A-CS-02")
(minutes 25)
```

You click an icon in the dock and, a moment later, a window opens; this
lesson follows everything between, using what this part has taught so
far.

A program is started by its name alone, such as `term`, through the
`z_proc_run()` system call; the dock calls it for you, and the kernel
shell's `run` command does the same. The kernel looks for the program
on the card, such as `/apps/term`, and in the flash archive of core
apps. A copy on the card wins.

```sources
(source "Zeitlos docs: app_runtime.md, The syscall trampoline (Z_SYS_PROC_RUN); fs_driver.md, Booting; boot.md, Sequence")
```

```check
(choice
  (ask "You click the term icon. Which system call starts term?")
  (right "z_proc_run, with the name term")
  (wrong "A message to fs asking it to run term"
    "fs only reads and writes files. Starting a program is the kernel's work, asked for with a system call.")
  (wrong "None: the dock runs term's code itself"
    "The dock is a separate program. It asks the kernel to make a new process for term.")
  (hint "The system call that starts a program by name."))
```

---

## The steps

```figure
(define s (slider 'step 0 5 0 "Step" 1))
(sy2-stack 20 10 280 32 '("1 find /apps/term, or term in flash" "2 read its header: size, zeros, memory" "3 a process and a block from the pool" "4 the new process loads the program" "5 clear the zeros, jump to 0x8000_0000" "6 term asks wm0 for a window") s)
(caption "From a click to a running program.")
```

1. The kernel finds the file and reads its ZEXE header.
2. It makes a process with one block from the pool: the image, plus
   the working memory the header asks for. If there is no room, the
   start is refused at once.
3. The new process loads its own program, in its own time slices,
   reading the file through `fs`. Meanwhile `ps` shows it as `load`.
4. The loader clears the bss and jumps to `0x8000_0000`, where every
   program starts.

```sources
(source "Zeitlos docs: kernel.md, Launching in the background; Memory for a process")
(source "Zeitlos docs: executables.md, Layout")
```

```check
(choice
  (ask "Why does the new process load its own program, rather than the dock loading it?")
  (right "So the dock and the desktop go on answering while a big program loads")
  (wrong "Because the dock may not read files"
    "The dock can read files. The point is that loading takes time, and the caller should not stop while it does.")
  (wrong "Because the program must check its own header"
    "The kernel reads the header first, to size the block. The new process does the slow part: reading the rest.")
  (hint "What did the caller do while it loaded, in the old way?"))
```

---

## Why it changed

Before, the caller loaded the program, and did nothing else until it
was in. A 3 MB demo took 15 seconds to load, and all that time the
desktop, or the kernel shell, was stuck. Now the caller gets the new
pid at once, and the program loads while everything else goes on.

```sources
(source "Zeitlos docs: kernel.md, Launching in the background")
```

```check
(choice
  (ask "A load fails halfway, because the file is cut short. When does the dock learn about it?")
  (right "Later: the start call already returned the pid, and the load fails afterwards")
  (wrong "At once, from z_proc_run's return value"
    "z_proc_run returns as soon as the process is made. The load itself happens later, in the new process.")
  (wrong "Never: the program runs anyway"
    "A failed load ends the process with a message saying it was not started.")
  (hint "What does z_proc_run return, and when?"))
```

---

## See it

```try
(try (app "term")
  (task "Open term from the dock and click CONSOLE. Type run clock and press Enter. A clock window opens on the desktop. Read the line run printed, then close the clock and the term window and come back here.")
  (check (text (ask "The line reads clock: pid ..., then which word comes next?")
    (accept "loading")
    (wrong-if "loaded" "Look again: the line is printed at once, while the load is still going on.")
    (hint "The program is still being loaded when the line is printed."))))
```

```sources
(source "Zeitlos source: sw/os/sh.c, the run command")
```

---

## Practice

```check
(choice
  (ask "The card has no /apps/files, but files is a core app. What happens when you start files?")
  (right "The kernel loads it from the flash archive")
  (wrong "It cannot start without a card copy"
    "Core apps are in flash so that they work with no card at all.")
  (wrong "fs copies it to the card first"
    "Nothing is copied to the card. It is loaded from flash into the new process's block.")
  (hint "Where do core apps live?"))
```

```check
(number
  (ask "A program's image is 30,000 bytes and its header asks for 16,384 bytes of working memory. How many bytes, before rounding, does the kernel ask the pool for?")
  (answer 46384) (from "30000 + 16384")
  (wrong-if 30000 "That is only the image. The block holds the working memory too.")
  (hint "Image plus working memory."))
```

So: Zeitlos finds a program by name on the card or in flash, makes a
process with one block for it, and lets the new process load its own
program and jump to `0x8000_0000`.
