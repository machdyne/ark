# Branches and jumps

```lesson
(objective "Follow beq, bne and jal as they change the program counter.")
(standards "3A-CS-02")
(minutes 25)
(keywords "branch (instruction)" "label (in assembly)" "jump (instruction)" "return address")
```

So far the PC has always moved on by 4. A **branch** is an instruction
that changes the PC only if a test holds:

- beq x5, x6, target: if x5 equals x6, go to target.
- bne x5, x6, target: if x5 is not equal to x6, go to target.

If the test fails, the PC moves on by 4 as usual.

```sources
(source "Timeless Computing (docs/tc.md), The Computer: The Instruction Set; Fetch, Decode, Execute")
(source "The RISC-V Instruction Set Manual, Volume I: Unprivileged ISA (RISC-V International), Conditional Branches")
```

```check
(choice
  (ask "x5 holds 3 and x6 holds 3. The CPU runs bne x5, x6, target. What happens?")
  (right "The PC moves on by 4: the branch is not taken")
  (wrong "The PC goes to target"
    "bne means branch if not equal. 3 equals 3, so the test fails and the branch is not taken.")
  (hint "bne: branch if not equal."))
```

---

## Labels

In assembly you mark a line with a **label**, a name and a colon, and
a branch can name it as its target. Labels are only for people: the
assembler works out how many bytes away the target is and puts that
distance in the instruction. The CPU adds the distance to the PC.

```asm
loop:   add  x6, x6, x5      # address 8
        addi x5, x5, -1      # address 12
        bne  x5, x0, loop    # address 16: back to 8
```

Here the bne holds the distance -8: 16 - 8 = 8.

```sources
(source "Timeless Computing (docs/tc.md), The Computer: Machine Code and Assembly")
```

```check
(number
  (ask "A branch at address 40 holds the distance -12 and is taken. What address does the PC get?")
  (answer 28) (from "40 - 12")
  (wrong-if 52 "The distance is negative, so the target is before the branch: 40 + (-12).")
  (wrong-if 44 "That is the next instruction, which is where the PC goes when the branch is not taken.")
  (hint "Add the distance to the branch's own address."))
```

---

## Loops

A branch back to an earlier label makes a loop: the same instructions
run again and again until the test fails.

```check
(choice
  (ask "In the loop above, x5 counts down by 1 each time. When does the loop stop?")
  (right "When x5 reaches 0, so the bne is not taken")
  (wrong "After exactly 3 instructions"
    "Those 3 instructions run again each time the branch goes back. The loop stops only when bne x5, x0 finds x5 equal to 0.")
  (wrong "When x6 reaches 0"
    "The test compares x5 with x0. x6 only collects the sum.")
  (hint "Which register does the bne compare?"))
```

---

## Jumps and coming back

A **jump** changes the PC always, with no test. jal, jump and link,
jumps to a label and saves the address of the instruction after it in
a register, by convention x1. That saved address is the
**return address**: the piece of code it jumped to can jump back there
when it is done, with jalr.

```example
(example
  (problem "jal x1, print is at address 100. What do the PC and x1 hold after it?")
  (step "The PC gets the address of the label print.")
  (step "x1 gets the address after the jal: 100 + 4 = 104.")
  (answer "PC = the address of print, x1 = 104."))
```

```sources
(source "Timeless Computing (docs/tc.md), The Computer: Subroutines and the Stack")
(source "The RISC-V Instruction Set Manual, Volume I: Unprivileged ISA (RISC-V International), Unconditional Jumps")
```

```check
(number
  (ask "jal x1, draw is at address 0x40. What return address goes into x1? Answer in decimal.")
  (answer 68) (from "64 + 4")
  (wrong-if 64 "That is the jal's own address. The return address is the instruction after it, 4 bytes on.")
  (hint "0x40 is 64. Add 4."))
```

---

## Practice

```check
(choice
  (ask "x8 holds 0. The CPU runs beq x8, x0, done. What happens?")
  (right "The PC goes to done")
  (wrong "The PC moves on by 4"
    "x0 is always 0, and x8 is 0 too, so they are equal and beq branches.")
  (hint "Is x8 equal to x0?"))
```

---

```check
(choice
  (ask "What is the difference between a branch and a jump?")
  (right "A branch tests a condition first; a jump always goes")
  (wrong "A branch goes forward and a jump goes back"
    "Both can go either way. The difference is the test: a branch is taken only if its test holds.")
  (wrong "A jump changes the PC and a branch does not"
    "A taken branch changes the PC too. Only a branch whose test fails leaves it moving on by 4.")
  (hint "Which one compares two registers?"))
```

So: a branch changes the PC if its test holds, a jump always does, and
jal saves a return address to come back to.
