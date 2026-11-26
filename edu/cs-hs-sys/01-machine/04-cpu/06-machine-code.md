# Machine code

```lesson
(objective "Split an instruction's 32 bits into its fields.")
(standards "3A-CS-02")
(minutes 25)
(keywords "machine code" "assembler" "opcode" "field (of an instruction)")
```

The CPU cannot read text. A program called an **assembler** turns each
line of assembly language into the 32-bit number the CPU decodes: its
**machine code**.

addi x5, x0, 10 becomes the number 0x00A00293. In binary:

0000 0000 1010 0000 0000 0010 1001 0011

```sources
(source "Timeless Computing (docs/tc.md), The Computer: Machine Code and Assembly")
```

```check
(choice
  (ask "What does an assembler do?")
  (right "It turns lines of assembly language into machine code")
  (wrong "It runs the instructions one by one"
    "Running them is the CPU's job. The assembler only translates them, before they run.")
  (wrong "It builds the CPU's circuits"
    "The circuits are already there. The assembler makes the numbers that the circuits decode.")
  (hint "The CPU only reads numbers."))
```

---

## Fields

The 32 bits are split into **fields**, groups of bits with one job
each. The **opcode**, the lowest 7 bits, says what kind of instruction
it is. Two short fields, funct3 and funct7, pick the exact operation
within that kind. The other fields name registers and hold the
immediate.

Choose an instruction to see its fields.

```figure
(define c (choice 'c '("addi" "add") "Instruction"))
(if (= c 0)
    (begin
      (text 160 40 "addi x5, x0, 10 = 0x00A00293" 'centre 'small 'bold)
      (sy1-fields 7 80 "00000000101000000000001010010011" '(12 5 3 5 7)
        '("immediate = 10" "rs1 = x0" "funct3" "rd = x5" "opcode")))
    (begin
      (text 160 40 "add x6, x6, x5 = 0x00530333" 'centre 'small 'bold)
      (sy1-fields 7 80 "00000000010100110000001100110011" '(7 5 5 3 5 7)
        '("funct7" "rs2 = x5" "rs1 = x6" "funct3" "rd = x6" "opcode"))))
(text 160 170 "rd: destination   rs1, rs2: sources" 'centre 'small)
(caption "The fields are in the same places in most instructions.")
```

```sources
(source "The RISC-V Instruction Set Manual, Volume I: Unprivileged ISA (RISC-V International), Base Instruction Formats")
```

```check
(number
  (ask "In addi x5, x0, 10, the rd field is 00101. Which register number is that?")
  (answer 5) (from "4 + 1")
  (wrong-if 101 "Read the field as binary: 00101 is 4 + 1.")
  (hint "Read 00101 as a binary number."))
```

---

## Why 5 bits for a register?

A RISC-V CPU has 32 registers, and 5 bits make exactly 32 patterns. So
each register field is 5 bits, from 00000 for x0 to 11111 for x31.

```check
(text
  (ask "Write the 5-bit register field for x7.")
  (accept "00111")
  (wrong-if "111" "That is right as a number, but a register field is always 5 bits.")
  (wrong-if "01110" "That is 14. 7 is 4 + 2 + 1.")
  (hint "7 is 4 + 2 + 1, in 5 bits."))
```

---

## Reading machine code

```example
(example
  (problem "The machine code 0x00300393 is an addi. Find its destination and immediate.")
  (step "In binary: 0000 0000 0011 0000 0000 0011 1001 0011.")
  (step "The top 12 bits are the immediate: 0000 0000 0011, which is 3.")
  (step "Bits 7 to 11 (counting from 0 at the right) are rd: 00111, which is x7.")
  (answer "addi x7, x0, 3."))
```

```check
(number
  (ask "The machine code 0x04100293 is an addi. Its top 12 bits are 0000 0100 0001. What is the immediate?")
  (answer 65) (from "64 + 1")
  (wrong-if 41 "41 is the hex of these bits. As a decimal number it is 4 x 16 + 1.")
  (hint "64 + 1."))
```

---

## Same place, small decoder

The opcode is always in the same place, and so are rd, rs1 and rs2 in
nearly every instruction. That keeps the decoder in the CPU small: it
finds the register numbers in the same bits, whatever the instruction.

```check
(choice
  (ask "addi and add have different opcodes. Which other part can still be found in the same bits in both?")
  (right "rd, the destination register")
  (wrong "The immediate"
    "add has no immediate. Its top bits hold another register and more of the operation.")
  (wrong "Nothing: every field moves"
    "RISC-V keeps rd, rs1 and the opcode in the same places so that decoding is simple.")
  (hint "Look at the bits just above the opcode in both."))
```

So: an assembler turns assembly into machine code, 32-bit numbers split
into fields: the opcode, register numbers and the immediate.
