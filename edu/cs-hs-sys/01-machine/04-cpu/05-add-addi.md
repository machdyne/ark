# add and addi

```lesson
(objective "Read and write add and addi in assembly language.")
(standards "3A-CS-02")
(minutes 25)
(keywords "assembly language" "destination register" "source register" "immediate (value)")
```

People write instructions for a CPU in **assembly language**: one line
for each instruction, with short names instead of bits. Text after a #
is a comment for the reader; the CPU never sees it.

```asm
        add  x6, x6, x5      # x6 = x6 + x5
```

The first register after the name is the **destination register**,
where the result goes. The others are **source registers**, where the
numbers come from. So add x7, x5, x6 puts x5 + x6 into x7.

```sources
(source "Timeless Computing (docs/tc.md), The Computer: Fetch, Decode, Execute; Machine Code and Assembly")
(source "The RISC-V Instruction Set Manual, Volume I: Unprivileged ISA (RISC-V International), Integer Computational Instructions")
```

```check
(choice
  (ask "x5 holds 7 and x6 holds 3. After add x5, x5, x6, what does x5 hold?")
  (right "10" (true "7 + 3 = 10"))
  (wrong "7"
    "x5 is the destination as well as a source here. The sum of 7 and 3 is written back into x5.")
  (wrong "3"
    "x6 keeps its 3, but x5 gets the sum 7 + 3.")
  (hint "The first register gets the sum of the other two."))
```

---

## addi: a number inside the instruction

**addi** means add immediate. One of its numbers is not in a register:
it is written in the instruction itself. That number is the
**immediate**. In RV32I it is a 12-bit signed number, from -2048 to
2047.

```asm
        addi x5, x5, -1      # x5 = x5 - 1
```

There is no "subtract immediate": you add a negative immediate instead.

```check
(number
  (ask "x9 holds 40. After addi x9, x9, -15, what does x9 hold?")
  (answer 25) (from "40 - 15")
  (wrong-if 55 "The immediate is -15, so adding it takes 15 away.")
  (wrong-if -15 "x9 is also a source here: the CPU adds -15 to the 40 already in x9.")
  (hint "40 + (-15)."))
```

---

## Putting a number in a register

x0 always reads 0, so adding an immediate to x0 puts that number into a
register.

```example
(example
  (problem "Put 10 into x5.")
  (step "Use addi: x5 is the destination.")
  (step "The source register is x0, which is always 0.")
  (step "The immediate is 10: 0 + 10 = 10.")
  (answer "addi x5, x0, 10"))
```

```check
(text
  (ask "Write the instruction that puts 65 into x5, using x0.")
  (accept "addi x5, x0, 65") (accept "addi x5,x0,65") (accept "addi x5 x0 65") (accept "addi x5, x0,65") (accept "addi x5,x0, 65")
  (wrong-if "addi x0, x5, 65" "The destination comes first. This would try to write into x0, which stays 0.")
  (wrong-if "add x5, x0, 65" "add takes two registers. A number written in the instruction needs addi.")
  (hint "addi, the destination x5, the source x0, then 65."))
```

---

## A few steps

Instructions run one after another, each using the results of the ones
before.

```asm
        addi x5, x0, 6       # x5 = 6
        addi x6, x0, 4       # x6 = 4
        add  x7, x5, x6      # x7 = 10
        add  x7, x7, x7      # x7 = 20
```

Now follow these yourself:

```asm
        addi x7, x0, 3
        add  x7, x7, x7
        addi x7, x7, 5
```

```check
(number
  (ask "After these 3 instructions, what does x7 hold?")
  (answer 11) (from "3 + 3 + 5")
  (wrong-if 8 "The second instruction doubles x7: 3 + 3 = 6. Then 5 is added.")
  (wrong-if 6 "Keep going: the last instruction adds 5 to the 6.")
  (hint "3, then 3 + 3, then add 5."))
```

---

## Practice

```check
(choice
  (ask "Which instruction doubles the number in x8?")
  (right "add x8, x8, x8")
  (wrong "addi x8, x8, 2"
    "That adds 2, it does not double. Doubling adds x8 to itself.")
  (wrong "add x8, x0, x8"
    "That adds 0 to x8, which leaves it as it was.")
  (hint "Doubling is adding a number to itself."))
```

---

```check
(number
  (ask "x5 holds 100. After addi x5, x0, 7, what does x5 hold?")
  (answer 7) (from "0 + 7")
  (wrong-if 107 "The source register is x0, not x5. So the sum is 0 + 7, and it replaces the 100.")
  (hint "Which register is the source here?"))
```

So: in assembly language, add puts the sum of two source registers into
the destination register, and addi adds an immediate from the
instruction.
