# Compilers and interpreters

```lesson
(objective "Describe what a compiler does, compare it with an interpreter, and turn a C statement into RISC-V instructions by hand.")
(standards "3A-CS-02")
(minutes 20)
(keywords "compiler" "interpreter" "bytecode")
```

Source code is translated into machine code in one of two ways, and
the choice decides how fast a program runs and how quickly you can try
a change.

A **compiler** is a program that translates a whole program into
machine code before it runs. The result is saved, and it runs at the
full speed of the CPU. Many mistakes are reported before the program
runs at all. C is normally compiled.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Thinking in Programs: Compilers and Interpreters")
```

```check
(choice
  (ask "When does a compiler translate a program?")
  (right "All of it, before the program runs")
  (wrong "One line at a time, while the program runs"
    "That is the other way of running source code. A compiler finishes translating first, and the machine code can then be run many times.")
  (wrong "Only the lines that have mistakes"
    "A compiler translates every line. It also reports the mistakes it finds, but that is not all it does.")
  (hint "The compiler's result is saved and run later."))
```

---

## Interpreters

An **interpreter** is a program that reads source code and carries out
each part directly, as it goes. Nothing is saved as machine code: the
interpreter's own machine code does the work. This is often ten or more
times slower than compiled code. In return you can type one line and
see its effect at once, and change a program while it runs. BASIC and
Scheme are usually interpreted; on Zeitlos, the `basic` and `repl`
apps are interpreters.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Thinking in Programs: Compilers and Interpreters")
```

```check
(choice
  (ask "You want to try out one line of a program and see what it does, right now. Which suits that best?")
  (right "An interpreter")
  (wrong "A compiler"
    "A compiler translates the whole program first, then you run it. An interpreter carries out a line as soon as you type it.")
  (hint "Which one carries out each part directly, as it goes?"))
```

---

## Doing a compiler's job by hand

A compiler has to choose instructions for each statement. Say `x` is
the word at the address in register x8, and `y` is the word 4 bytes
after it. Here is `y = x + 5;` compiled by hand:

```example
(example
  (problem "Compile y = x + 5; into RISC-V. x is at 0(x8), y at 4(x8).")
  (step "Load x into a register: lw x5, 0(x8).")
  (step "Add the constant 5 with an immediate: addi x5, x5, 5.")
  (step "Store the result where y lives: sw x5, 4(x8).")
  (answer "lw x5, 0(x8) / addi x5, x5, 5 / sw x5, 4(x8)"))
```

```example
(example
  (problem "Compile x = x - 3; with x at 0(x8).")
  (step "Load x: lw x5, 0(x8).")
  (step "Take 3 away by adding -3, since RV32I has no subtract-immediate: addi x5, x5, -3.")
  (step "Store it back: sw x5, 0(x8).")
  (answer "lw x5, 0(x8) / addi x5, x5, -3 / sw x5, 0(x8)"))
```

```check
(choice
  (ask "Which instruction takes 7 away from x5?")
  (right "addi x5, x5, -7")
  (wrong "addi x5, x5, 7" "That adds 7. RV32I has no subtract-immediate; you add a negative immediate instead.")
  (wrong "sw x5, -7(x8)" "sw stores to memory; it does no arithmetic. The -7 there would change the address.")
  (hint "Adding a negative number takes it away."))
```

```sources
(source "The RISC-V Instruction Set Manual, Volume I: Unprivileged ISA (RISC-V International), RV32I: Integer Computational Instructions; Load and Store Instructions")
```

```check
(text
  (ask "Finish compiling y = x + 5; with x at 0(x8) and y at 4(x8): lw x5, 0(x8) / addi x5, x5, 5 / ___ . Type the last instruction.")
  (accept "sw x5, 4(x8)")
  (accept "sw x5,4(x8)")
  (accept "sw x5 , 4(x8)")
  (wrong-if "sw x5, 0(x8)" "0(x8) is where x lives. y is 4 bytes further on, so the offset is 4.")
  (wrong-if "lw x5, 4(x8)" "lw loads from memory into the register. To put the result into y you store it.")
  (hint "The result goes from register x5 into memory at y's address.")
  (hint "Store word, register x5, offset 4 from x8."))
```

---

## Which is used where

| | Compiler | Interpreter |
|---|---|---|
| translates | the whole program, first | each part, as it runs |
| speed | full speed | often 10 times slower or more |
| trying a change | translate again, then run | type it and see |
| examples | C (zcc) | BASIC, Scheme (basic, repl) |

Many systems lie between the two: an interpreter may first turn the
source into a compact form, often called **bytecode**, which it can
read faster than text.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Thinking in Programs: Compilers and Interpreters")
```

```check
(choice
  (ask "A game must draw 60 pictures a second on a slow CPU. Which is more likely to keep up?")
  (right "The game compiled to machine code")
  (wrong "The game run by an interpreter"
    "An interpreter does extra work for every part it carries out, often making the program ten or more times slower. A tight time budget favors compiled code.")
  (hint "Which way runs at the full speed of the CPU?"))
```

---

## Practice

```check
(choice
  (ask "A compiled program is run 1,000 times. How many times is its source code translated?")
  (right "Once, before the first run")
  (wrong "1,000 times, once for every run"
    "That is what happens with an interpreter. A compiler saves its machine code, so each run uses the same translation.")
  (wrong "Never: the CPU reads the source code"
    "A CPU runs only machine code. Someone had to translate it, once.")
  (hint "What does a compiler save?"))
```

```check
(choice
  (ask "Which instruction loads the word at 8 bytes after the address in x8 into x6?")
  (right "lw x6, 8(x8)")
  (wrong "sw x6, 8(x8)" "sw goes the other way: it copies x6 into memory. Loading is lw.")
  (wrong "addi x6, x8, 8" "That puts the address itself, x8 + 8, into x6. lw reads the word at that address.")
  (hint "Load word: lw, destination, offset(base)."))
```

```check
(text
  (ask "What kind of program translates a whole program into machine code before it runs?")
  (accept "compiler")
  (accept "a compiler")
  (wrong-if "interpreter" "An interpreter carries out the source as it goes and saves no machine code.")
  (wrong-if "assembler" "An assembler translates assembly language, one line per instruction. A high-level language needs a compiler.")
  (hint "zcc is one: the Zeitlos C ___."))
```

So: a compiler translates a whole program into machine code before it
runs, and an interpreter carries out the source as it reads it, more
slowly but at once.
