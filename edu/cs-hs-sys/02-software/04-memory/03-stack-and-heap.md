# Stack and heap

```lesson
(objective "Describe a program's stack and heap and work out the size a ZEXE size code asks for.")
(standards "3A-CS-02")
(minutes 25)
(keywords "stack (of a program)" "stack pointer" "stack overflow" "heap")
```

Besides its code and its variables, a running program needs memory that
grows and shrinks as it works; this lesson is about the two areas it
uses for that.

When a function calls another, the return address in `x1` would be
overwritten, so it is saved first, on the **stack**: an area of memory
where the last item stored is the first one taken off. Register `x2`,
the **stack pointer**, holds the address of the top. A function makes
room by lowering the stack pointer, keeps its saved registers and local
variables there, and raises the pointer again before it returns.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), The Computer: Subroutines and the Stack")
```

```check
(choice
  (ask "Function f calls g, and g calls h. Which call's space is on top of the stack while h runs?")
  (right "h's, the last one called")
  (wrong "f's, the first one called"
    "f's space is at the bottom. The last item stored is the first taken off, so h's is on top.")
  (wrong "They all share one space"
    "Each active call has its own space, so each keeps its own local variables.")
  (hint "Last stored, first taken off."))
```

---

## Running out

A function that calls itself without stopping makes the stack grow and
grow. When it runs past the space it has, that is a **stack overflow**.

The **heap** is the other area: memory a program asks for while it
runs, for as long as it needs it, with a call such as `malloc` in C. It
is used for things whose size is known only at run time, such as a file
read into memory.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), The Computer: Subroutines and the Stack")
(source "Zeitlos docs: kernel.md, Memory for a process")
```

```check
(choice
  (ask "A drawing app reads a picture whose size it learns only when it opens the file. Where should it keep the picture?")
  (right "On the heap, asked for once the size is known")
  (wrong "On the stack, as a local variable"
    "A function's stack space is for small, short-lived things, gone when it returns. A big picture of unknown size belongs on the heap.")
  (wrong "In the program's machine code"
    "The code is fixed when the program is compiled. The picture's size is not known then.")
  (hint "Which area is asked for while the program runs?"))
```

---

## Stack and heap on Zeitlos

A Zeitlos process's block holds its image, then one allowance of
working memory. The heap grows up from the end of the image; the stack
grows down from the top of the block. They share the allowance and eat
toward each other, and the heap is refused rather than allowed to pass
the stack pointer.

```figure
(define h (slider 'heap 0 40 10 "Heap used" 1))
(define st (slider 'stack 0 40 15 "Stack used" 1))
(frame 40 20 80 60 'ink 1)
(text 80 54 "image" 'centre 'small)
(frame 40 20 80 200 'ink 2)
(define hd (if (> (+ h st) 46) (- 46 st) h))
(rect 41 80 78 (* 3 hd) 'accent)
(rect 41 (- 219 (* 3 st)) 78 (* 3 st) 'cool)
(if (> hd 0) (text 125 (+ 84 (* 1.5 hd)) "heap" 'left 'small))
(if (> st 0) (text 125 (min 204 (- 214 (* 1.5 st))) "stack" 'left 'small))
(text 125 30 "lowest address" 'left 'tiny)
(text 125 218 "highest address" 'left 'tiny)
(text 240 130 (if (> (+ h st) 46) "no room: heap refused" "room between them") 'centre 'small 'bold)
(caption "Heap and stack grow toward each other.")
```

```sources
(source "Zeitlos docs: kernel.md, Memory for a process")
```

```check
(choice
  (ask "A Zeitlos program's stack is already large. What happens when it asks for more heap than is left between them?")
  (right "The request is refused, since the heap may not pass the stack pointer")
  (wrong "The kernel gives it a second block somewhere else"
    "A process's working memory is fixed when it starts: one allowance, shared by heap and stack.")
  (wrong "The heap grows over the stack"
    "That would wreck the stack. Zeitlos refuses the request instead.")
  (hint "Heap and stack share one allowance."))
```

---

## Asking for the allowance

The allowance is the size code in the ZEXE header. Each code is twice
the one before:

$$ s = 8 * 2^(c - 1) $$

where s is the size in KB and c is the code, from 1 to 14. Code 0 means "did not ask": the default,
16 KB. The kernel grants up to 8 MB; zcc and POSIX ask for 4 MB.

```example
(example
  (problem "A program's size code is 4. How much working memory does it ask for?")
  (step "c - 1 = 3, and 2 to the power 3 is 8.")
  (step "8 KB x 8 = 64 KB.")
  (answer "64 KB."))
```

```sources
(source "Zeitlos docs: executables.md, The stack size; kernel.md, Memory for a process")
```

```check
(number
  (ask "A program's size code is 10. How many KB of working memory does it ask for?")
  (answer 4096) (from "8 * 2^(10 - 1)")
  (unit "KB")
  (wrong-if 80 "That is 8 x 10. Each code doubles the size: 8 x 2 to the power 9.")
  (wrong-if 8192 "That is 8 x 2 to the power 10. The power is c - 1, which is 9.")
  (hint "8 x 2 to the power (10 - 1)."))
```

---

## Practice

```check
(number
  (ask "A ZEXE file's size code is 0. How many KB of working memory does the program get?")
  (answer 16)
  (unit "KB")
  (wrong-if 4 "The formula is for codes 1 to 14. Code 0 means the program did not ask, and it gets the default.")
  (wrong-if 0 "0 means \"did not ask\", not \"none\". The kernel gives the default.")
  (hint "The default."))
```

```check
(text
  (ask "Which register holds the address of the top of the stack in RISC-V, by convention?")
  (accept "x2")
  (accept "sp")
  (wrong-if "x1" "x1 holds the return address. The stack pointer is the next one.")
  (hint "It is the register right after the return address."))
```

So: the stack holds each call's saved registers and local variables,
the heap holds memory asked for at run time, and on Zeitlos both share
one allowance set by the size code.
