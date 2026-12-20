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

# Lecture

## Two ways to translate

A CPU runs only machine code, so source code must be translated. There
are two ways to do it.

One way is to translate the whole program first, and run it afterwards.
That is what a compiler does.

The other way is to read the source and carry it out as you go,
translating and running together. That is what an interpreter does.

Think of a book translated in advance, and a person interpreting a
speech live, sentence by sentence.

```figure
(if (>= (said) 1)
  (begin
    (sy2-flow 30 60 70 30 25 '("source" "compile" "run") -1)
    (text 160 46 "compiler" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (sy2-flow 30 130 70 30 25 '("source" "interpret") -1)
    (text 160 116 "interpreter" 'centre 'small 'bold)
    (text 220 150 "as it goes" 'left 'small)))
(if (= (said) 0) (text 160 120 "two ways" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 205 "a book first, or a speech live" 'centre 'small))
```

---

## A compiler

A compiler is a program. Its input is a whole program's source code.
Its output is machine code, saved in a file.

The saved machine code runs at the full speed of the CPU. Nothing has
to be translated while it runs.

And the compiler reads every line before anything runs. So it can
report many mistakes, such as a misspelled name, before the program
ever starts.

C is normally compiled. On Zeitlos, the C compiler is zcc.

```figure
(still
  (sy2-box 20 70 60 32 "source" #f)
  (arrow 82 86 108 86 'ink 1.5)
  (sy2-box 110 70 70 32 "compiler" #t)
  (arrow 182 86 208 86 'ink 1.5)
  (sy2-box 210 70 90 32 "machine code" #f))
(if (>= (said) 1)
  (begin
    (text 255 122 "saved" 'centre 'small)
    (text 160 150 "runs at full speed" 'centre 'small)))
(if (>= (said) 2) (text 160 178 "mistakes: found before it runs" 'centre 'small))
(if (>= (said) 3) (text 160 208 "C on Zeitlos: zcc" 'centre 'body 'bold))
```

---

## Once, then run

Here is the key point about a compiler: the translation happens once.

Run the program every day for a year, and every run uses the same
saved machine code. The source is not read again.

Change one line of the source, though, and you must compile again
before the change can run.

```figure
(define n (floor (* 2 (seconds))))
(still
  (sy2-box 30 60 80 32 "compile" #t)
  (text 70 115 "once" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (arrow 112 76 188 76 'ink 1.5)
    (sy2-box 190 60 100 32 "run" #f)
    (text 240 115 (string-append "runs: " (fmt n 0)) 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 170 "change the source:" 'centre 'small)
    (text 160 195 "compile again" 'centre 'body 'bold)))
```

---

## An interpreter

An interpreter is also a program, but it works differently. It reads
the source code and carries out each part directly, as it goes.

Nothing is saved as machine code. The interpreter's own machine code
does all the work: it reads a line, works out what it means, and does
it.

BASIC and Scheme are usually interpreted. On Zeitlos, the basic and
repl apps are interpreters.

```figure
(define k (modulo (floor (/ (seconds) 0.8)) 3))
(sy2-flow 26 70 76 32 20 '("read" "work out" "do it") k)
(path (list 256 104 256 124 64 124) 'ink 1.5)
(arrow 64 124 64 106 'ink 1.5)
(if (>= (said) 1) (text 160 160 "nothing saved" 'centre 'small))
(if (>= (said) 2) (text 160 200 "Zeitlos: basic, repl" 'centre 'body 'bold))
```

---

## The cost

That reading and working out costs time, every time. Say one line sits
inside a loop that runs a thousand times.

A compiler translated that line once. An interpreter must read it and
work out what it means a thousand times.

So interpreted programs are often ten or more times slower than
compiled ones. Where speed matters most, programs are usually
compiled.

```figure
(define t (modulo (seconds) 12))
(still
  (text 30 70 "compiled" 'left 'small)
  (frame 30 78 260 16 'ink 1)
  (text 30 130 "interpreted" 'left 'small)
  (frame 30 138 260 16 'ink 1))
(text 160 44 "one line, run 1,000 times" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (rect 31 79 (* 258 (min 1 (/ t 1.2))) 14 'grey)
    (rect 31 139 (* 258 (/ t 12)) 14 'grey)))
(if (>= (said) 2) (text 160 200 "often 10 times slower, or more" 'centre 'small 'bold))
```

---

## The reward

So why use an interpreter at all? Because you can type one line and
see what it does, at once.

There is no compile step to wait for. You can try an idea, change it
and try again, even while the program is running.

That makes interpreters good for learning, for trying things out, and
for small jobs where speed hardly matters.

```figure
(define t (seconds))
(still
  (frame 40 40 240 130 'ink 1.5)
  (text 52 64 "> (+ 2 3)" 'left 'body))
(if (>= t 1) (text 52 88 "5" 'left 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 52 118 "> (* 6 7)" 'left 'body)
    (if (>= (modulo t 4) 1.5) (text 52 142 "42" 'left 'body 'bold))))
(if (>= (said) 2) (text 160 205 "type it, see it" 'centre 'body 'bold))
```

---

## A compiler's job, by hand

Now do a compiler's job yourself, slowly. Say x is the word at the
address in register x8, y is 4 bytes after it, and z is 8 bytes after
it. Compile z equals x plus y.

RISC-V adds only registers, so first load both. lw x5, 0(x8) brings in
x, and lw x6, 4(x8) brings in y.

Then add them: add x5, x5, x6. Now x5 holds x plus y.

Last, store the result where z lives: sw x5, 8(x8). One line of C has
become four instructions.

```figure
(still
  (text 160 40 "z = x + y;" 'centre 'big 'bold)
  (text 160 64 "x: 0(x8)   y: 4(x8)   z: 8(x8)" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 80 100 "lw  x5, 0(x8)" 'left 'body)
    (text 80 124 "lw  x6, 4(x8)" 'left 'body)))
(if (>= (said) 2) (text 80 148 "add x5, x5, x6" 'left 'body))
(if (>= (said) 3)
  (begin
    (text 80 172 "sw  x5, 8(x8)" 'left 'body)
    (text 160 205 "1 line of C: 4 instructions" 'centre 'small 'bold)))
```

---

## Taking away

Here is a detail a compiler must know. RV32I has no subtract-immediate
instruction.

So to compile x equals x minus 3, it adds minus three instead: addi
x5, x5, -3. Adding a negative number takes it away.

The usual slip is to write addi x5, x5, 3. That adds three. The minus
sign must go into the immediate.

```figure
(still (text 160 44 "x = x - 3;" 'centre 'big 'bold))
(text 160 80 "no subtract-immediate in RV32I" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 120 "addi x5, x5, -3" 'centre 'body 'bold)
    (text 160 142 "add minus three" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 185 "addi x5, x5, 3" 'centre 'body)
    (line 90 180 230 180 'bad 2)
    (text 160 207 "that adds 3" 'centre 'small)))
```

---

## In between

Many systems lie between the two. An interpreter may first turn the
source into a compact form, called bytecode.

Bytecode is not the CPU's machine code. But the interpreter can read it
much faster than text, so the program runs faster.

So the choice is not all or nothing. Each way trades speed against how
quickly you can try a change.

```figure
(sy2-flow 22 60 84 32 12 '("source" "bytecode" "interpreter") 1)
(if (>= (said) 1)
  (begin
    (text 160 125 "not machine code" 'centre 'small)
    (text 160 147 "but quicker to read than text" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 185 "compiler: fast to run" 'centre 'small 'bold)
    (text 160 207 "interpreter: fast to try" 'centre 'small 'bold)))
```

---

## In short

A compiler translates a whole program into machine code before it runs.
The program then runs at full speed, and it is translated only once.

An interpreter carries out the source as it reads it. It is slower, but
you see each change at once.

On Zeitlos, zcc compiles C, while basic and repl interpret.

Next, the practice: choosing between them, and compiling by hand.

```figure
(sy2-flow 30 50 70 30 25 '("source" "compile" "run") (if (= (said) 0) 1 -1))
(if (>= (said) 1) (sy2-flow 30 110 70 30 25 '("source" "interpret") 1))
(if (>= (said) 2) (text 160 190 "zcc compiles; basic, repl interpret" 'centre 'small 'bold))
```
