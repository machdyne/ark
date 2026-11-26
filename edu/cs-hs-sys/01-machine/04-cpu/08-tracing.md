# Tracing a program

```lesson
(objective "Trace a loop step by step and give the registers' values.")
(standards "3A-CS-02")
(minutes 30)
(keywords "trace (a program)")
```

To **trace** a program is to follow it one instruction at a time, as
the CPU does, writing down what each register holds after each step.
It is the surest way to find out what a short program does.

This program adds 3 + 2 + 1:

```asm
        addi x5, x0, 3       # 0:  x5 = 3, the counter
        addi x6, x0, 0       # 4:  x6 = 0, the total
loop:   add  x6, x6, x5      # 8:  x6 = x6 + x5
        addi x5, x5, -1      # 12: x5 = x5 - 1
        bne  x5, x0, loop    # 16: if x5 is not 0, go to loop
```

The number after each # is the instruction's address.

```sources
(source "Timeless Computing (docs/tc.md), The Computer: Fetch, Decode, Execute (the same program, counting from 10)")
```

```check
(choice
  (ask "After the first two instructions, what do x5 and x6 hold?")
  (right "x5 = 3, x6 = 0")
  (wrong "x5 = 0, x6 = 3"
    "The first instruction's destination is x5: it gets 0 + 3. The second puts 0 into x6.")
  (wrong "x5 = 3, x6 = 3"
    "The second instruction adds 0 to x0, not to x5, so x6 gets 0.")
  (hint "Each addi adds its immediate to x0."))
```

---

## Step through it

Move the slider one step at a time. The marked line is the instruction
just run; the boxes show the registers after it. A ? is a value the
program has not set yet.

```figure
(define k (slider 'k 0 11 0 "Step" 1))
(define pc '(0 4 8 12 16 8 12 16 8 12 16 20))
(define r5 '("?" "3" "3" "3" "2" "2" "2" "1" "1" "1" "0" "0"))
(define r6 '("?" "?" "0" "3" "3" "3" "5" "5" "5" "6" "6" "6"))
(define ln '(-1 0 1 2 3 4 2 3 4 2 3 4))
(define code '("addi x5, x0, 3" "addi x6, x0, 0" "add x6, x6, x5" "addi x5, x5, -1" "bne x5, x0, loop"))
(for-range 0 5 (lambda (i)
  (let ((y (+ 34 (* 20 i))))
    (if (= i (list-ref ln k)) (rect 8 (- y 13) 150 18 'accent))
    (if (= i (list-ref ln k)) (rect 12 (- y 11) 142 14 'paper))
    (text 14 y (list-ref code i) 'left 'small))))
(text 14 150 (if (= k 0) "before the first step" (string-append "step " (fmt k 0) " of 11")) 'left 'small 'bold)
(sy1-regs 150 20 '("PC" "x5" "x6")
  (list (fmt (list-ref pc k) 0) (list-ref r5 k) (list-ref r6 k)) -1)
(caption "The registers after each instruction.")
```

```check
(number
  (ask "Use the slider. After step 6, what does x6 hold?")
  (answer 5) (from "3 + 2")
  (wrong-if 3 "That is after the first pass. Step 6 is the add in the second pass, which adds x5, now 2.")
  (wrong-if 6 "That is after the third pass. Step 6 is the second add: 3 + 2.")
  (hint "Step 6 is the second time the add runs."))
```

---

## When the loop ends

At step 11 the bne finds x5 equal to 0, so it is not taken. The PC
moves on to 20, past the loop. x6 holds the answer, 3 + 2 + 1 = 6.

```check
(number
  (ask "How many instructions did the CPU run in all?")
  (answer 11) (from "2 + 3 * 3")
  (wrong-if 5 "The program has 5 lines, but the 3 in the loop run once for each pass: 3 passes.")
  (wrong-if 9 "Count the first 2 instructions too: 2 + 3 x 3.")
  (hint "2 before the loop, then 3 instructions in each of 3 passes."))
```

---

## A worked trace

```example
(example
  (problem "Change the first line to addi x5, x0, 4. What is in x6 at the end?")
  (step "x5 counts down 4, 3, 2, 1, and each pass adds it to x6.")
  (step "4 + 3 + 2 + 1 = 10.")
  (step "The loop ends when x5 reaches 0.")
  (answer "x6 = 10."))
```

```check
(number
  (ask "With the first line changed to addi x5, x0, 4, how many instructions run in all?")
  (answer 14) (from "2 + 3 * 4")
  (wrong-if 11 "That is the count for 3. With 4 there is one more pass of 3 instructions.")
  (hint "2, then 3 in each of 4 passes."))
```

---

## Counting from 10

Starting from 10 instead, the same loop adds 10 + 9 + ... + 1 = 55. It
makes 10 passes, so the CPU runs 2 + 3 x 10 = 32 instructions to get
there.

```check
(number
  (ask "Starting from 10, what does x5 hold after the 4th pass through the loop?")
  (answer 6) (from "10 - 4")
  (wrong-if 4 "x5 starts at 10 and goes down by 1 in each pass. After 4 passes it is 10 - 4.")
  (hint "Each pass takes 1 away from x5."))
```

---

```check
(number
  (ask "Starting from 10, what does x6 hold after the 4th pass?")
  (answer 34) (from "10 + 9 + 8 + 7")
  (wrong-if 24 "That takes 1 away before adding. In the loop the add comes first, so the first pass adds 10: 10 + 9 + 8 + 7.")
  (hint "10 + 9 + 8 + 7."))
```

So: tracing follows the program one instruction at a time and writes
down the registers, which shows exactly what it does.
