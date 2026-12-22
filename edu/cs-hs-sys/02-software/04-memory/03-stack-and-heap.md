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

# Lecture

## Memory that grows and shrinks

A process's block holds its program image: the code, and the variables
that are there from the start. Those stay the same size.

But a running program also needs memory that grows and shrinks as it
works. A function needs room while it runs. A file read in needs room
of a size nobody knew in advance.

For these, a program uses two areas: the stack and the heap.

```figure
(define t (seconds))
(define g (* 20 (+ 1 (sin t))))
(still
  (frame 110 30 100 180 'ink 2)
  (frame 110 30 100 50 'ink 1)
  (text 160 60 "image" 'centre 'small)
  (text 220 40 "fixed" 'left 'tiny))
(if (>= (said) 1)
  (begin
    (rect 111 81 98 (+ 6 g) 'accent)
    (rect 111 (- 203 g) 98 (+ 6 g) 'cool)
    (text 220 150 "grows and shrinks" 'left 'tiny)))
(if (>= (said) 2)
  (begin
    (text 100 100 "heap" 'right 'small 'bold)
    (text 100 200 "stack" 'right 'small 'bold)))
```

---

## A call inside a call

Start with the stack. When a function is called with jal, the return
address, where to go back to afterwards, is put in register x1.

Now say function f calls g. f's own return address is in x1. The call
to g puts g's return address in x1, and f's is overwritten.

So before f calls g, it must save x1 somewhere. Where? On the stack.

```figure
(still (text 160 130 "x1 holds one return address at a time" 'centre 'tiny))
(define v (if (>= (said) 1) "back into f" "back to f's caller"))
(text 160 50 (cond ((>= (said) 1) "f calls g") (else "someone calls f")) 'centre 'body 'bold)
(text 160 90 (string-append "x1: " v) 'centre 'small)
(if (= (said) 1) (text 160 180 "f's return address: overwritten!" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 180 "save x1 first: on the stack" 'centre 'body 'bold))
```

---

## Last in, first out

The stack is an area of memory where the last item stored is the first
one taken off, like a pile of plates.

Register x2, the stack pointer, holds the address of the top. By the
usual RISC-V rule, the stack grows downward, toward lower addresses.

A function makes room by lowering the stack pointer. It keeps its
saved registers and local variables there. Before it returns, it
raises the pointer again, and the room is free.

```figure
(define n (if (>= (said) 2) (+ 1 (modulo (floor (/ (seconds) 1.2)) 3)) 2))
(still
  (frame 100 40 120 150 'ink 1.5)
  (text 230 52 "lower addresses" 'left 'tiny)
  (text 230 186 "higher" 'left 'tiny))
(for-range 0 n
  (lambda (i)
    (rect 101 (- 159 (* 30 i)) 118 28 'grey)
    (frame 101 (- 159 (* 30 i)) 118 28 'ink 1)))
(if (>= (said) 1)
  (begin
    (arrow 70 (- 189 (* 30 n)) 98 (- 189 (* 30 n)) 'warm 2)
    (text 66 (- 185 (* 30 n)) "x2" 'right 'small 'bold)
    (text 160 210 "x2: the stack pointer" 'centre 'small)))
(if (= (said) 0) (text 160 210 "last on, first off" 'centre 'small 'bold))
```

---

## A call, slowly

Here is what f does, in RISC-V. Say x2 holds 0x8001_0000.

First, addi x2, x2, -16 makes 16 bytes of room. The stack pointer is
now 0x8000_FFF0.

Then sw x1, 12(x2) saves the return address at 0x8000_FFFC.

When g has returned, lw x1, 12(x2) brings the return address back, and
addi x2, x2, 16 gives the room back. The stack pointer is 0x8001_0000
again.

```figure
(define s (min 4 (said)))
(define code '("addi x2, x2, -16" "sw   x1, 12(x2)" "jal  g ..." "lw   x1, 12(x2)" "addi x2, x2, 16"))
(still
  (for-range 0 5 (lambda (i) (text 40 (+ 50 (* 22 i)) (list-ref code i) 'left 'small))))
(define hi (list-ref '(() (0) (1) (3 4) (3 4)) s))
(for-each (lambda (i) (frame 36 (+ 37 (* 22 i)) 130 18 'warm 2)) hi)
(sy1-regs 140 170 '("x2") (list (if (or (= s 0) (>= s 3)) "0x8001_0000" "0x8000_FFF0")) -1)
(if (= s 2) (text 240 75 "at 0x8000_FFFC" 'centre 'tiny))
```

---

## f, g and h

Now say f calls g, and g calls h. Each call that is still running has
its own space on the stack, with its own saved registers and local
variables.

While h runs, h's space is on top, because h was called last. When h
returns, its space is taken off, and g's is on top again.

A function that calls itself without ever stopping keeps adding space.
When the stack runs past the room it has, that is a stack overflow.

```figure
(define t (seconds))
(define n (cond ((>= (said) 2) (+ 1 (floor (* 1.5 (modulo t 4))))) ((>= (said) 1) (if (< (modulo t 4) 2) 3 2)) (else 3)))
(define names '("f" "g" "h" "f" "f" "f" "f"))
(still (frame 100 30 120 170 'ink 1.5))
(for-range 0 (min n 6)
  (lambda (i)
    (rect 101 (- 173 (* 28 i)) 118 26 'grey)
    (frame 101 (- 173 (* 28 i)) 118 26 'ink 1)
    (text 160 (- 191 (* 28 i)) (if (>= (said) 2) "f again" (list-ref names i)) 'centre 'small 'bold)))
(if (>= (said) 2) (if (>= n 6) (text 260 120 "overflow!" 'centre 'small 'bold)))
(if (= (said) 1) (text 260 120 (if (= n 3) "h on top" "g on top") 'centre 'small))
```

---

## The heap

The heap is the other area. It is memory a program asks for while it
runs, for as long as it needs it. In C, the call is malloc.

The heap suits things whose size is known only at run time. A drawing
app learns how big a picture is only when it opens the file. Then it
asks the heap for exactly that much.

Stack space is gone when its function returns. Heap memory stays until
the program gives it back.

```figure
(define t (seconds))
(still (frame 60 50 200 70 'ink 1.5))
(text 160 40 "the heap" 'centre 'small 'bold)
(if (>= (said) 0) (rect 61 51 50 68 'accent))
(if (>= (said) 1)
  (begin
    (rect 111 51 (min 100 (* 40 t)) 68 'cool)
    (text 160 145 "malloc(size of the picture)" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 85 185 "stack: until return" 'centre 'small)
    (text 235 185 "heap: until given back" 'centre 'small)))
```

---

## Stack and heap on Zeitlos

On Zeitlos, a process's block holds its image, then one allowance of
working memory.

The heap grows up from the end of the image. The stack grows down from
the top of the block. They share the allowance, and eat toward each
other.

When the heap would pass the stack pointer, a request for more heap is
refused, rather than allowed to wreck the stack.

```figure
(define t (seconds))
(define h (if (>= (said) 2) (min 46 (* 6 t)) 10))
(define hd (min h 31))
(still
  (frame 110 20 100 200 'ink 2)
  (frame 110 20 100 60 'ink 1)
  (text 160 54 "image" 'centre 'small)
  (text 220 30 "lowest address" 'left 'tiny)
  (text 220 214 "highest" 'left 'tiny))
(if (>= (said) 1)
  (begin
    (rect 111 80 98 (* 3 hd) 'accent)
    (rect 111 172 98 47 'cool)
    (text 100 90 "heap" 'right 'small)
    (text 100 200 "stack" 'right 'small)))
(if (and (>= (said) 2) (> h 31)) (text 265 130 "refused" 'centre 'small 'bold))
```

---

## How much to ask for

How big is the allowance? The program asks, with a size code in its
ZEXE header. Each code is twice the one before: $s = 8 * 2^(c - 1)$,
with s in kilobytes.

```say
(say "How big is the allowance? The program asks, with a size code in its ZEXE header. Each code is twice the one before: s equals eight times two to the power c minus one, with s in kilobytes.")
```

Take code 4. c minus 1 is 3, and two to the 3 is 8. So the allowance
is 8 times 8: 64 kilobytes.

Code 10 gives 8 times two to the 9: 4,096 kilobytes, which is 4
megabytes. That is what zcc and POSIX ask for.

Code 0 means the program did not ask. It gets the default, 16
kilobytes. And the kernel grants at most 8 megabytes.

```figure
(still (math 160 50 "s = 8 * 2^(c - 1)" 24))
(if (>= (said) 1) (text 160 95 "c = 4: 8 x 2^3 = 64 KB" 'centre 'body))
(if (>= (said) 2) (text 160 125 "c = 10: 8 x 2^9 = 4,096 KB = 4 MB" 'centre 'small 'bold))
(if (>= (said) 3)
  (begin
    (text 160 165 "c = 0: did not ask, 16 KB" 'centre 'small)
    (text 160 190 "the most granted: 8 MB" 'centre 'small)))
```

---

## The usual slips

A common slip is to use c as the power, not c minus 1. For code 10,
that gives 8,192 kilobytes: twice too much.

Another is to read code 0 as no memory at all. It means the program
did not ask, and it gets the default.

And remember which way the stack grows. Making room lowers the stack
pointer. Giving room back raises it.

```figure
(text 160 44 "c = 10: 8 x 2^10 = 8,192?" 'centre 'small)
(line 70 40 250 40 'bad 2)
(text 160 68 "the power is c - 1: 4,096 KB" 'centre 'small 'bold)
(if (>= (said) 1) (text 160 110 "code 0: the default, 16 KB" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (text 160 150 "room: addi x2, x2, -16" 'centre 'small)
    (text 160 172 "back: addi x2, x2, 16" 'centre 'small)))
```

---

## In short

The stack holds each running call's saved registers and local
variables, last in, first out. The stack pointer, x2, holds its top.

The heap holds memory asked for while the program runs, such as with
malloc.

On Zeitlos, the heap grows up and the stack grows down, in one
allowance set by the size code.

Next, the practice: the stack, the heap and size codes.

```figure
(define t (seconds))
(define g (* 15 (+ 1 (sin t))))
(still
  (frame 110 20 100 190 'ink 2)
  (frame 110 20 100 50 'ink 1)
  (text 160 50 "image" 'centre 'small))
(rect 111 71 98 (+ 10 g) 'accent)
(rect 111 (- 199 g) 98 (+ 10 g) 'cool)
(text 100 90 "heap" 'right 'small)
(text 100 200 "stack" 'right 'small)
(if (>= (said) 0) (text 230 200 "x2" 'left 'small 'bold))
(if (>= (said) 2) (text 160 140 "one allowance" 'centre 'small))
```

```sources
(source "Zeitlos docs: executables.md, The stack size")
```
