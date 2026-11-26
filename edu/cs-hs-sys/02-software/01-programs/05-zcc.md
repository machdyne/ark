# zcc, a compiler on the machine

```lesson
(objective "Explain how zcc, the compiler that runs on Zeitlos, goes straight from C to machine code with no assembler and no linker.")
(standards "3A-CS-02")
(minutes 25)
(keywords "cross-compiling" "runtime (library)")
```

Zeitlos has a C compiler that runs on the FPGA computer itself, and it
is built differently from the usual chain of tools you met in the last
lesson.

Most compilers are large programs on large computers. Programs for a
small computer are usually compiled on a bigger one; that is
**cross-compiling**: compiling on one kind of computer for another.
Most of Zeitlos's own apps are cross-compiled, with the GCC compiler on
another computer.

**zcc**, the Zeitlos C compiler, also runs on the Zeitlos computer: you
can write, compile and run a C program there with no other computer.
It is experimental, and it handles a subset of C.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Thinking in Programs: Compiling")
(source "Zeitlos docs: zcc.md, Status; On the device")
```

```check
(choice
  (ask "A program for Zeitlos is compiled with GCC on a laptop, then copied to the card. What is that called?")
  (right "Cross-compiling")
  (wrong "Interpreting"
    "Nothing is interpreted: GCC makes RISC-V machine code. It is made on one kind of computer for another, which is cross-compiling.")
  (wrong "Linking"
    "Linking is one step inside the compiling. The name for compiling on one machine for another is cross-compiling.")
  (hint "The laptop's CPU is not RISC-V, but the program is."))
```

---

## No assembler, no linker

zcc reads the C source once, from top to bottom, and writes RISC-V
instruction words straight into its output as it goes. It never makes
assembly language, so it needs no assembler. It makes no object files,
so it needs no linker.

That works because of two facts about Zeitlos:

- Every program runs at the same address, `0x8000_0000`, so zcc knows
  every address while it compiles.
- zcc compiles one source file into one program, so there is nothing
  to join.

What a linker would have done, filling in addresses it learns later, is
a small table inside zcc.

```sources
(source "Zeitlos docs: zcc.md, Why there is no assembler and no linker; Shape")
```

```figure
(sy2-flow 10 40 90 34 15 '("hello.c" "zcc" "hello") 1)
(text 55 92 "source" 'centre 'tiny)
(text 160 92 "one pass" 'centre 'tiny)
(text 265 92 "ZEXE program" 'centre 'tiny)
(sy2-flow 14 140 64 30 12 '("hello.c" "compiler" "assembler" "linker") -1)
(text 160 196 "the usual chain, for comparison" 'centre 'small)
(caption "zcc goes from C to a ZEXE file in one program.")
```

```check
(choice
  (ask "Why can zcc do without a linker?")
  (right "It compiles one file into one program, and it knows every address because every program runs at 0x8000_0000")
  (wrong "Because C programs never call functions in other files"
    "C programs often do. zcc can skip linking because it builds one source file at a time, at an address fixed in advance.")
  (wrong "Because the CPU links the program while it runs"
    "The CPU only runs instructions. zcc fills in the addresses itself, in a small table.")
  (hint "Two facts: how many files, and which address."))
```

---

## The price of simplicity

zcc keeps every result in one register, `a0`, and pushes values to
memory while it works on the next part of an expression. That is easy
to get right, but the machine code is about four and a half times
bigger than what GCC makes from the same source.

A small trick helps: zcc looks at the last few instructions it wrote and
replaces some patterns with shorter ones. On one test, the line
`r = zr * zr >> 12` went from 27 instructions to 9.

```sources
(source "Zeitlos docs: zcc.md, The evaluation model, and its cost; The peephole")
```

```check
(number
  (ask "GCC makes a program of 1,000 bytes. About how many bytes would zcc make from the same source, at 4.5 times the size?")
  (answer 4500) (from "1000 * 4.5")
  (wrong-if 1000 "zcc's code is bigger: it keeps everything in one register and moves values to memory and back.")
  (wrong-if 222 "That is 1,000 divided by 4.5. zcc's output is larger, not smaller.")
  (hint "Multiply by 4.5."))
```

---

## The runtime

`printf`, `malloc` and the file and window functions come from a
**runtime** library: ready-made code that a compiled program needs while
it runs. zcc's runtime, libz, is a 5.4 KB block of machine code that zcc
copies into the start of every program it makes. A "hello" program with
`printf` is 5,588 bytes in all; with the usual C library it would be
more than 100 KB.

```sources
(source "Zeitlos docs: zcc.md, The runtime")
```

```check
(choice
  (ask "How does zcc give a program printf without a linker?")
  (right "It copies the whole libz runtime, about 5.4 KB, into every program")
  (wrong "Each program asks zcc for printf while it runs"
    "zcc is not running then. The runtime's machine code is already inside the program.")
  (wrong "printf is built into the CPU"
    "printf is a function written in C and compiled. libz holds its machine code.")
  (hint "The runtime is copied, not linked."))
```

---

## Try it

You run `zcc` from POSIX, the Unix-like command line you reach from
a `term` window. One of its examples prints a few squares in the window.

```try
(try (app "term")
  (task "Open term from the dock and click POSIX. Type: zcc -o /home/hello /data/zcc/examples/hello_term.c && /home/hello and press Enter. Read what it prints, then close the window and come back. (POSIX needs about 4.2 MB of memory and zcc about 4 MB more; on a board with too little, they say they cannot start. Then answer from the example: it prints the square of each number from 1 to 5.)")
  (check (number (ask "What does the program print as 4 squared?")
    (answer 16) (from "4 * 4")
    (wrong-if 8 "That is 4 times 2. Squared means the number times itself.")
    (hint "4 squared is 4 times 4."))))
```

```sources
(source "Zeitlos docs: posix.md, Getting there; The compiler")
(source "Zeitlos source: sw/apps/zcc/examples/hello_term.c")
```

---

## Practice

```check
(choice
  (several)
  (ask "Which of these are true of zcc?")
  (right "It runs on the Zeitlos computer itself")
  (right "It writes machine code directly, with no assembly step")
  (right "Its code is bigger than GCC's for the same source")
  (wrong "It links many object files into one program"
    "zcc makes no object files at all. It compiles one source file straight into one program.")
  (hint "Think of what is missing from zcc's chain."))
```

```check
(text
  (ask "What is compiling on one kind of computer for another kind called?")
  (accept "cross-compiling")
  (accept "cross compiling")
  (accept "crosscompiling")
  (accept "cross-compilation")
  (hint "The compiling crosses from one machine to another."))
```

So: zcc compiles C on the Zeitlos computer itself, in one pass straight
to machine code, trading bigger code for a compiler small enough to
understand.
