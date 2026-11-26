# System calls

```lesson
(objective "Explain what a system call is and how a Zeitlos program makes one.")
(standards "3A-CS-01" "3A-CS-02")
(minutes 20)
(keywords "system call")
```

Programs may not do everything themselves, so they ask the kernel; this
lesson shows what such a request looks like on Zeitlos, down to the
instruction.

A **system call** is a request from a program to the kernel: to start a
program, send a message, read the time, end itself. Each operating
system has its own set of system calls. A language's library wraps them
in ordinary functions, so a program calls a function and never sees the
request underneath.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: System Calls")
```

```check
(choice
  (ask "A C program calls a library function to start another program. What happens underneath?")
  (right "The function makes a system call, and the kernel starts the program")
  (wrong "The library starts the program by itself, without the kernel"
    "Making a new running program means giving it memory and a turn on the CPU. Only the kernel decides those.")
  (wrong "The CPU starts it directly from the function's name"
    "The CPU knows nothing of program names. The kernel finds the program and starts it.")
  (hint "Who decides memory and turns on the CPU?"))
```

---

## How Zeitlos does it

Many systems make a system call with a special instruction that traps
into the kernel; RISC-V has one, `ecall`. Zeitlos does not use it.
Instead, at boot the kernel writes the address of its entry function
into the word at address `0x0000_000c`. A program loads that address
and jumps to it with an ordinary call, passing a number that says which
system call it wants.

```figure
(sy2-box 20 20 120 34 "your program" #f)
(sy2-box 180 20 120 34 "0x0000_000c" #f)
(sy2-box 180 120 120 50 "kernel entry" #t)
(arrow 140 37 178 37 'ink 1.5)
(text 160 30 "1 load" 'centre 'tiny)
(arrow 240 55 240 118 'ink 1.5)
(text 250 92 "2 call" 'left 'tiny)
(arrow 178 160 82 160 'ink 1.5)
(line 80 160 80 56 'ink 1.5)
(arrow 80 160 80 56 'ink 1.5)
(text 130 176 "3 return, with the answer" 'centre 'tiny)
(caption "A Zeitlos system call is an ordinary call through a pointer.")
```

```sources
(source "Zeitlos docs: kernel.md, The syscall boundary; app_runtime.md, The syscall trampoline")
(source "The RISC-V Instruction Set Manual, Volume I: Unprivileged ISA (RISC-V International), RV32I: Environment Call and Breakpoints")
```

```check
(text
  (ask "At which address does the Zeitlos kernel leave the address of its entry function? (in hex)")
  (accept "0x0000000c")
  (accept "0x0000_000c")
  (accept "0xc")
  (accept "c")
  (accept "0x0c")
  (accept "0000000c")
  (accept "0000_000c")
  (hint "A small address near the very start of memory: 0x0000_000_."))
```

---

## Numbered requests

Each system call has a number and a name in the Zeitlos source. A few
of them:

| System call | Asks the kernel to |
|---|---|
| Z_SYS_EXIT | end this program |
| Z_SYS_MSG_SEND | send a message to another program |
| Z_SYS_UPTIME | tell the time since boot |
| Z_SYS_PROC_RUN | start a program by name |

A program does not use the numbers itself. It calls a function that
wraps each one, such as `z_proc_run("term")`, which the dock calls when
you click the term icon. It returns a number for the new program, or 0
if it could not start: no such file, no memory, or no free place.

```sources
(source "Zeitlos docs: app_runtime.md, The syscall trampoline")
```

```check
(choice
  (ask "z_proc_run(\"term\") returns 0. What does that tell the caller?")
  (right "term could not be started: missing, or no memory or free place for it")
  (wrong "term started, and 0 is its number"
    "0 is the answer kept for failure. A program that starts gets a number that is not 0.")
  (wrong "term ended at once with no errors"
    "The function returns when the start is made or refused. 0 means refused.")
  (hint "What does the doc say 0 means?"))
```

---

## Abstraction, again

The program sees `z_proc_run("term")`. Underneath, the kernel finds the
file, gives the new program memory and a turn on the CPU, and loads it.
The function hides all of that: it is an abstraction.

```check
(choice
  (ask "Which is the best reason for wrapping each system call in a function?")
  (right "The program calls a simple function and need not know how the kernel is entered")
  (wrong "Functions run faster than system calls"
    "The function still makes the system call; it adds a little work, not speed. Its point is to hide the details.")
  (wrong "So that a program can never make a system call"
    "The function is how a program makes a system call.")
  (hint "Think of the job called abstraction."))
```

---

## Practice

```check
(choice
  (several)
  (ask "Which of these need a system call on Zeitlos?")
  (right "Starting another program")
  (right "Sending a message to another program")
  (right "Ending this program")
  (wrong "Adding two numbers in registers"
    "An add instruction needs no help from anyone. The CPU does it inside the program.")
  (hint "Which ones need the kernel, and which can the CPU do alone?"))
```

```check
(text
  (ask "What is a request from a program to the kernel called? (two words)")
  (accept "system call")
  (accept "a system call")
  (accept "syscall")
  (hint "A call to the system."))
```

So: a program asks the kernel for help with a system call; on Zeitlos
that is an ordinary call through the address the kernel leaves at
`0x0000_000c`, wrapped in functions such as `z_proc_run`.
