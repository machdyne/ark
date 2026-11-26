# Privilege and the gate

```lesson
(objective "Explain privileged code and why a program may enter the kernel only through a gate.")
(standards "3A-CS-02")
(minutes 20)
(keywords "privilege" "privileged code" "gate (into the kernel)")
```

If any program could change the MPU's rules, it could simply switch the
protection off; so some code must be allowed more than the rest.

Protection needs **privilege**: the right to do what ordinary programs
may not, such as change the protection settings. The kernel has it;
programs do not. **Privileged code** is code that runs with that right.
Many CPUs have privilege modes for this, and the kernel switches
between them.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Protecting Memory")
```

```check
(choice
  (ask "Why must ordinary programs be unable to change the protection settings?")
  (right "A buggy program could switch the protection off and then damage anything")
  (wrong "Because changing them is slow"
    "Speed is not the point. Protection that any program can switch off protects nothing.")
  (wrong "Because programs never need memory"
    "Programs need memory, and the kernel gives it to them. They must not decide the rules themselves.")
  (hint "What would a bug do with the off switch?"))
```

---

## Privilege by place

Zeitlos has no mode bit. Privilege comes from where the running
instruction was fetched:

| Code fetched from | Privileged? |
|---|---|
| the BIOS's memory, 0x0000_0000 to 0x0000_1fff | yes |
| the kernel's code, from 0x4000_0000 to its end | yes |
| anywhere else, such as a program's block | no |

Nothing in software sets or clears a mode: the MPU checks each
instruction's address as it is fetched.

```sources
(source "Zeitlos docs: mpu.md, Summary; The rules")
```

```check
(choice
  (ask "A Zeitlos program's code runs from its block in main memory, well above the kernel. Is it privileged?")
  (right "No: only code fetched from the BIOS's memory or the kernel's code is privileged")
  (wrong "Yes, because it is in main memory like the kernel"
    "Being in main memory is not enough. Only the range that holds the kernel's code counts.")
  (wrong "Yes, if it sets the right mode bit"
    "Zeitlos has no mode bit to set. Privilege comes only from where the code was fetched.")
  (hint "Look at the third row of the table."))
```

---

## The gate

There is a danger in "privilege by place". A bug might jump into the
middle of the kernel's code, through a corrupted pointer that happens to
point there. That code would then run with privilege, on the bug's
behalf.

So a program may enter kernel code only at a **gate**: an entry point
the kernel has chosen. Zeitlos has two: the system call entry, whose
address the kernel leaves at `0x0000_000c`, and the interrupt entry at
`0x10`. A jump from a program to anywhere else in the kernel fails.

```sources
(source "Zeitlos docs: mpu.md, Summary; The rules (The gate)")
```

```check
(choice
  (ask "A bug makes a program jump into the middle of the kernel's code. What does the MPU do?")
  (right "Stops the fetch, because that is not a gate, and the program is ended with a report")
  (wrong "Lets it run with privilege, since it is kernel code"
    "That is exactly the danger the gate exists for. Kernel code is entered only at the gate.")
  (wrong "Nothing: jumps are never checked"
    "Every fetch is checked: inside its own block or at a gate, nowhere else.")
  (hint "How many ways into the kernel are there?"))
```

---

## Coming back

Going back from the kernel to the program needs nothing special: the
kernel returns, and the next fetch is from the program's block again,
so it is unprivileged again. The kernel never calls into a program's
code.

```check
(choice
  (ask "A system call returns to the program. When does the program lose the kernel's privilege?")
  (right "At once: its next instruction is fetched from its own block")
  (wrong "Only when the kernel clears a mode bit"
    "There is no mode bit. The fetch address decides, instruction by instruction.")
  (wrong "Never: once a program has entered the kernel, it stays privileged"
    "Privilege belongs to the code being run, not to the program. Back in its own block, it has none.")
  (hint "Privilege comes from where each instruction is fetched."))
```

---

## Practice

```check
(text
  (ask "At which address is Zeitlos's interrupt entry? (in hex)")
  (accept "0x10")
  (accept "0x00000010")
  (accept "0x0000_0010")
  (accept "10")
  (wrong-if "0x0000000c" "0x0000_000c holds the address of the system call entry. The interrupt entry is at 0x10.")
  (hint "The vector the CPU jumps to on an interrupt."))
```

```check
(choice
  (several)
  (ask "Which are gates into the Zeitlos kernel?")
  (right "The system call entry")
  (right "The interrupt entry at 0x10")
  (wrong "Any function in the kernel's code"
    "That would let a bug borrow the kernel's privilege anywhere. Only the two entries are allowed.")
  (hint "Two entries."))
```

So: privilege lets the kernel do what programs may not; on Zeitlos it
comes from where code is fetched, and programs may enter the kernel only
at its two gates.
