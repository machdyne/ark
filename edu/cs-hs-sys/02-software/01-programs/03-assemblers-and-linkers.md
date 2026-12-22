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

# Lecture

## Many files

In the last lesson, a compiler turned source code into machine code.
For a small program, that is one step. But big programs are not one
file.

A game might have one file for the ship, one for the score, and one
for the screen. Each file is easier to read, and different people can
work on different files.

This lecture follows those files along the chain of tools that makes
them into one program.

```figure
(define hi (if (>= (said) 1) (modulo (floor (/ (seconds) 1.2)) 3) -1))
(sy2-box 40 60 70 34 "ship.c" (= hi 0))
(sy2-box 125 60 70 34 "score.c" (= hi 1))
(sy2-box 210 60 70 34 "screen.c" (= hi 2))
(if (= (said) 0) (text 160 140 "one program, many files" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 140 "easier to read, easier to share" 'centre 'small))
(if (>= (said) 2) (text 160 190 "a chain of tools" 'centre 'body 'bold))
```

---

## One file at a time

A usual C compiler, such as GCC, works on one source file at a time.
It turns the file into assembly language.

Then an assembler turns the assembly into machine code, instruction by
instruction.

The result for one source file is an object file, often with a name
ending in dot o. Three source files make three object files.

```figure
(sy2-flow 8 50 68 34 12 '("game.c" "compiler" "assembler" "game.o") (+ 1 (min 2 (said))))
(still
  (text 42 104 "source" 'centre 'tiny)
  (text 122 104 "assembly" 'centre 'tiny)
  (text 202 104 "machine code" 'centre 'tiny)
  (text 282 104 "object file" 'centre 'tiny))
(if (>= (said) 2)
  (begin
    (text 160 150 "ship.c  ->  ship.o" 'centre 'small)
    (text 160 172 "score.c  ->  score.o" 'centre 'small)
    (text 160 200 "one object file each" 'centre 'small 'bold)))
```

---

## Gaps in an object file

Here is the catch. game.c calls a function, draw_ship, that is written
in ship.c.

When the compiler works on game.c, it has never seen ship.c. It does
not know where draw_ship will be in memory.

So it leaves a gap in the call instruction, and writes a note in the
object file: this file needs draw_ship. And ship.o carries a note of
its own: this file defines draw_ship.

```figure
(still
  (frame 20 40 130 110 'ink 1.5)
  (text 85 32 "game.o" 'centre 'small 'bold)
  (frame 170 40 130 110 'ink 1.5)
  (text 235 32 "ship.o" 'centre 'small 'bold)
  (text 180 66 "draw_ship:" 'left 'small)
  (text 190 86 "..." 'left 'small))
(text 30 66 "..." 'left 'small)
(text 30 90 (if (>= (said) 1) "call ????" "call draw_ship") 'left 'small 'bold)
(if (>= (said) 1) (frame 26 76 80 20 'warm 2))
(if (>= (said) 2)
  (begin
    (text 85 140 "needs: draw_ship" 'centre 'tiny)
    (text 235 140 "defines: draw_ship" 'centre 'tiny)
    (text 160 190 "a gap, and a note" 'centre 'body 'bold)))
```

---

## The linker

The linker is the program that joins object files into one finished
program.

First it places each part at its address. Now it knows exactly where
draw_ship begins.

Then it goes through the notes and fills every gap. The call in the
game's code now jumps to the right place.

```figure
(still
  (sy2-box 20 40 70 30 "game.o" #f)
  (sy2-box 20 90 70 30 "ship.o" #f)
  (arrow 92 55 128 75 'ink 1.5)
  (arrow 92 105 128 85 'ink 1.5)
  (sy2-box 130 62 60 34 "linker" #t)
  (arrow 192 79 208 79 'ink 1.5))
(if (>= (said) 0)
  (begin
    (frame 210 40 90 130 'ink 1.5)
    (text 255 32 "program" 'centre 'small 'bold)))
(if (>= (said) 1)
  (begin
    (line 210 100 300 100 'ink 1)
    (text 255 64 "game code" 'centre 'tiny)
    (text 255 124 "draw_ship:" 'centre 'tiny)))
(if (>= (said) 2)
  (begin
    (text 255 82 "call draw_ship" 'centre 'tiny)
    (path '(296 80 306 80 306 120) 'ink 1.5)
    (arrow 306 120 292 120 'ink 1.5)
    (text 160 200 "every gap filled" 'centre 'body 'bold)))
```

---

## Libraries

Some functions are needed by nearly every program. Printing text is
one. Getting a piece of memory is another.

So they come ready-made, in a library: a collection of functions,
already compiled. C's standard library has printf for output, malloc
for memory, and functions for strings.

The linker joins library code in, just like another object file. And
programs that use only the standard library can be compiled for almost
any computer.

```figure
(still
  (sy2-flow 6 30 70 30 10 '("a.c" "compiler" "assembler" "a.o") -1)
  (sy2-flow 6 80 70 30 10 '("b.c" "compiler" "assembler" "b.o") -1)
  (sy2-box 166 170 70 30 "linker" #f)
  (arrow 248 61 192 168 'ink 1)
  (arrow 252 111 210 168 'ink 1))
(if (>= (said) 1)
  (begin
    (sy2-box 246 130 70 30 "libc" #t)
    (arrow 246 150 230 168 'ink 1)
    (text 90 150 "printf, malloc ..." 'centre 'small)))
(if (>= (said) 2) (text 80 196 "joined at the end" 'centre 'small 'bold))
```

---

## Header files

But wait. When the compiler meets a call to printf, how can it check
the call? printf is not in the file.

The answer is a header file, a file whose name ends in dot h. It
declares functions: their names, what they take, and what they return.

A source file names the headers it needs with an include line. The
header stdio.h says that printf exists and how to call it. The library
holds its machine code.

```figure
(still (text 160 44 "printf(...);" 'centre 'body 'bold))
(if (= (said) 0) (text 160 80 "not in this file: how to check it?" 'centre 'small))
(if (>= (said) 1)
  (begin
    (sy2-box 30 80 120 40 "stdio.h" #t)
    (text 90 140 "declares printf" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 175 "#include <stdio.h>" 'centre 'body)
    (sy2-box 180 80 110 40 "library" #f)
    (text 235 140 "printf's code" 'centre 'small)))
```

---

## Two kinds of error

This split explains two kinds of error message. Call a function that
has no declaration, and the compiler complains: it has nothing to check
the call against.

Declare a function but never write it anywhere, and the compiler is
happy. Only the linker finds out. It has a gap to fill, and nothing to
fill it with. Its message usually says undefined reference.

```figure
(still
  (sy2-box 30 50 110 34 "compiler" #f)
  (sy2-box 180 50 110 34 "linker" #f))
(text 85 110 "no declaration?" 'centre 'small)
(text 85 130 "the compiler stops" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 235 110 "declared, never written?" 'centre 'small)
    (text 235 130 "undefined reference" 'centre 'small 'bold)
    (text 160 190 "who complains tells you what is missing" 'centre 'small)))
```

---

## Change one file

Splitting a program has one more prize. Change one source file, and
only that file is compiled again.

The linker then joins the new object file with all the old ones. On a
program of hundreds of files, that saves a great deal of waiting.

```figure
(define t (seconds))
(still
  (for-range 0 3
    (lambda (i)
      (text 60 (+ 60 (* 36 i)) (list-ref '("game.c" "ship.c" "score.c") i) 'centre 'small)
      (text 190 (+ 60 (* 36 i)) (list-ref '("game.o" "ship.o" "score.o") i) 'centre 'small))))
(frame 20 82 240 30 'warm 2)
(arrow 100 92 150 92 'ink 1.5)
(text 125 86 "compile" 'centre 'tiny)
(text 280 96 "new" 'centre 'tiny)
(if (>= (said) 1)
  (begin
    (text 280 60 "kept" 'centre 'tiny)
    (text 280 132 "kept" 'centre 'tiny)
    (text 160 185 "then link them all again" 'centre 'body 'bold)))
```

---

## The usual slips

A common slip is to think a header file holds a function's code. It
does not. It only declares: this exists, and here is how to call it.

Another is to think the compiler fills in the address of printf. It
cannot, because printf is not in the file it is compiling. The linker
does that, at the end.

```figure
(text 160 50 "stdio.h holds printf's code?" 'centre 'small)
(line 64 46 256 46 'bad 2)
(text 160 76 "it only declares it" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 160 126 "the compiler fills in printf?" 'centre 'small)
    (line 60 122 260 122 'bad 2)
    (text 160 152 "the linker does, at the end" 'centre 'body 'bold)))
```

---

## Zeitlos's shortcut

Zeitlos's own C compiler, zcc, takes a shortcut. It writes machine code
directly, with no assembler and no linker.

It can, because every Zeitlos app is placed at the same address,
0x8000_0000, and zcc builds a program from one source file. The few
gaps are filled in by the compiler itself. You will meet zcc soon.

```figure
(still (sy2-flow 30 60 76 34 26 '("prog.c" "zcc" "program") 1))
(if (>= (said) 0) (text 160 130 "no assembler, no linker" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 160 165 "every app at 0x8000_0000" 'centre 'small)
    (text 160 190 "gaps filled by zcc itself" 'centre 'small)))
```

---

## In short

A usual C compiler and assembler turn each source file into an object
file: machine code with gaps, and notes about names.

The linker joins the object files and libraries into one program, and
fills every gap.

Header files declare what a library or another file provides, so the
compiler can check each call.

Next, the practice: which tool does what.

```figure
(define s (min 3 (said)))
(sy2-flow 6 40 70 30 10 '("a.c" "compiler" "assembler" "a.o") (if (= s 0) 3 -1))
(sy2-box 166 100 70 30 "linker" (= s 1))
(sy2-box 246 100 70 30 "libc" (= s 1))
(arrow 280 71 210 98 'ink 1)
(arrow 246 115 238 115 'ink 1)
(if (>= (said) 2) (text 160 170 "stdio.h: declares" 'centre 'small 'bold))
(if (>= (said) 3) (text 160 200 "library: the code" 'centre 'small))
```

```sources
(source "docs/zcc.md, Why there is no assembler and no linker")
```
