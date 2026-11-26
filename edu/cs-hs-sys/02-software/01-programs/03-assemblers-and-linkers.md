# Assemblers and linkers

```lesson
(objective "Describe the usual tool chain: compiler, assembler, object files, linker and libraries.")
(standards "3A-CS-02")
(minutes 20)
(keywords "object file" "linker" "library (of code)" "header file")
```

Most C compilers do not make a whole program in one go: a chain of tools
does it, and this lesson follows a C program along that chain.

A big program is split into many source files. A usual C compiler, such
as GCC, turns each file into assembly language, and an assembler turns
that into machine code. The result for one source file is an
**object file**: its machine code, plus a list of the names it uses but does not
define itself, such as a function in another file.

```figure
(sy2-flow 8 40 68 34 12 '("game.c" "compiler" "assembler" "game.o") 3)
(text 42 92 "source" 'centre 'tiny)
(text 122 92 "assembly" 'centre 'tiny)
(text 202 92 "machine code" 'centre 'tiny)
(text 282 92 "object file" 'centre 'tiny)
(caption "One source file becomes one object file.")
```

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Thinking in Programs: Compiling")
(source "Zeitlos docs: zcc.md, Why there is no assembler and no linker")
```

```check
(choice
  (ask "A program has 3 source files. With a usual C compiler, how many object files are made before the last step?")
  (right "3, one for each source file")
  (wrong "1, for the whole program"
    "Each source file is compiled on its own into its own object file. Joining them is a separate, last step.")
  (wrong "0: the compiler makes the program directly"
    "A usual C compiler stops at an object file for each source file. Another tool joins them.")
  (hint "Each source file is compiled separately."))
```

---

## The linker

A **linker** is the program that joins object files into one finished
program. It places each part at its address, and fills in every name
that one file uses and another defines: where `draw_ship` really is,
where a variable really lives.

A **library** (of code) is a collection of ready-made functions, kept as
compiled code, that the linker can join to a program. C's standard
library has `printf` for output, `malloc` for memory and string
functions. Programs that use only the standard library can be compiled
for almost any computer.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Thinking in Programs: Compiling")
```

```check
(choice
  (ask "game.c calls printf, which is in the standard library. Which tool puts the address of printf into game's machine code?")
  (right "The linker")
  (wrong "The compiler"
    "When the compiler reads game.c, printf is not in that file. It leaves a gap, noted in the object file, for the linker.")
  (wrong "The CPU, when the call runs"
    "The CPU runs the call with whatever address is there. The address must already be filled in, by the linker.")
  (hint "Which tool joins the object files and libraries?"))
```

---

## Header files

How can the compiler check a call to `printf` it has never seen? A
**header file**, a file ending in `.h`, declares the functions and
types that a library or another source file provides: their names,
what they take and what they return. A source file names the header files
it needs with `#include`:

```c
#include <stdio.h>      /* declares printf */
```

The header file says that `printf` exists and how to call it. The library
holds its machine code.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Thinking in Programs: Compiling")
```

```check
(choice
  (ask "What does stdio.h give a program that includes it?")
  (right "The declaration of printf: its name and how to call it")
  (wrong "The machine code of printf"
    "A header file is text the compiler reads. The machine code is in the library, and the linker joins it.")
  (wrong "A copy of the whole C language"
    "A header file declares a few functions and types, nothing more.")
  (hint "Declares, not defines."))
```

---

## The whole chain

```figure
(define s (slider 'step 0 5 0 "Step" 1))
(sy2-flow 6 20 70 30 10 '("a.c" "compiler" "assembler" "a.o") (if (< s 4) s -1))
(sy2-flow 6 70 70 30 10 '("b.c" "compiler" "assembler" "b.o") (if (< s 4) s -1))
(sy2-box 246 120 70 30 "libc" #f)
(sy2-box 166 170 70 30 "linker" (= s 4))
(sy2-box 246 206 70 30 "program" (= s 5))
(arrow 248 51 192 168 'ink 1)
(arrow 252 101 210 168 'ink 1)
(arrow 246 140 230 168 'ink 1)
(arrow 237 192 244 212 'ink 1)
(text 10 150 (list-ref '("two source files" "each is compiled" "each is assembled" "two object files" "the linker joins them" "one finished program") s) 'body 'bold)
```

Move the slider through the chain. The library joins in only at the
linker. On a big program, when one source file changes, only that file
is compiled again; the linker then joins the new object file with the
old ones.

```check
(choice
  (ask "In a program of 50 source files, you change one. What must be compiled again?")
  (right "Only that one file; then everything is linked again")
  (wrong "All 50 files"
    "Each object file depends only on its own source file. The 49 others are unchanged, so their object files can be used again.")
  (wrong "Nothing: the linker notices the change"
    "The linker joins object files. The changed source must be compiled into a new object file first.")
  (hint "Each source file has its own object file."))
```

---

## Practice

```check
(choice
  (several)
  (ask "Which of these does a linker do?")
  (right "Joins object files into one program")
  (right "Fills in the addresses of functions defined in other files")
  (right "Joins in library code the program uses")
  (wrong "Turns C into assembly language"
    "That is the compiler's work, done before the linker is reached.")
  (hint "The linker works on object files, not on source code."))
```

```check
(text
  (ask "What is the name for the machine code made from one source file, with a list of names still to fill in? (two words)")
  (accept "object file")
  (accept "an object file")
  (accept "object")
  (wrong-if "program" "The finished program comes after linking. One file's machine code still has gaps for the linker.")
  (hint "Its name often ends in .o."))
```

So: a usual C toolchain compiles and assembles each source file into an
object file, and the linker joins them, with libraries, into one
program.
