# Executable files

```lesson
(objective "Read the header of a Zeitlos executable (ZEXE) and say what each field tells the loader.")
(standards "3A-CS-02")
(minutes 20)
(keywords "executable (file)" "header (of a file)" "magic number" "bss" "loader")
```

The finished program is saved as a file, and this lesson reads the
start of such a file on Zeitlos, byte by byte.

An **executable** file holds a program ready to run: its machine code,
its starting data, and what the system needs to know to load it. That
last part is the file's **header**: a few bytes at the start of a file
that describe what follows. On a PC, executables are usually in a
format called ELF or PE. Zeitlos has its own small format, **ZEXE**.

```sources
(source "Zeitlos docs: executables.md, Layout")
```

```check
(choice
  (ask "Why does a program file need a header at all?")
  (right "So the system knows how to load it before it reads the rest")
  (wrong "So the CPU can run the header as the first instructions"
    "The header is data about the file, not code. The system reads it and then loads the code that follows.")
  (wrong "To hold the program's source code"
    "An executable holds machine code. The source code stays in its own file.")
  (hint "A header describes what follows it."))
```

---

## The ZEXE header

Every ZEXE file starts with 16 bytes:

| Offset | Bytes | Field |
|---|---|---|
| 0 | 4 | the letters ZEXE |
| 4 | 2 | version, now 1 |
| 6 | 2 | flags: size code (bits 3-0), compressed (bit 8), a few others |
| 8 | 4 | how many zero bytes to add after the data |
| 12 | 4 | 0, or the unpacked size when compressed |
| 16 | ... | the program's machine code and data |

The first 4 bytes, the letters, are called a **magic number**: a fixed
value that says what kind of file this is. The size code says how much
working memory the program wants beyond its own bytes.

```sources
(source "Zeitlos docs: executables.md, Layout")
```

```try
(try (app "hex")
  (task "Open hex from the dock (it is in the Tools group). Open a program from the apps folder, such as info, with the open button or Ctrl+O. Look at the first four bytes, then close hex and come back here.")
  (check (choice (ask "What are the first four bytes, in hex?")
    (right "5A 45 58 45")
    (wrong "45 58 45 5A" "The letters are stored in the order they are read, Z first. Only numbers are stored lowest byte first.")
    (wrong "7F 45 4C 46" "That is the start of an ELF file, the format programs have on a PC. Zeitlos programs are ZEXE.")
    (hint "In ASCII, Z is 0x5A, E is 0x45 and X is 0x58."))))
```

---

## Zeros that are not stored

Many of a program's variables start at zero. Older Zeitlos programs
stored all those zeros in the file. For `repl`, that was 109,628 bytes
of zeros in a 237 KB file, and reading them was 46% of its load time.

Now they are a number. The **bss** is the part of a program's memory
that starts as all zeros. The header gives its size in bytes. The
**loader**, the part of the system that copies a program into memory and
starts it, clears that much memory after the data. That is far faster
than reading zeros from a card.

```sources
(source "Zeitlos docs: executables.md, What it replaces; Layout")
```

```check
(choice
  (ask "A program's bss is 40,000 bytes. How much of the ZEXE file does it take up?")
  (right "Just the 4-byte number at offset 8")
  (wrong "40,000 bytes of zeros"
    "That is how it used to be. The header now says how many zeros there are, and the loader writes them into memory.")
  (wrong "Nothing, and the loader cannot know its size"
    "The loader must know how much memory to clear. The size is in the header at offset 8.")
  (hint "Which field is \"how many zero bytes to add\"?"))
```

---

## Reading the fields

Numbers in the header are stored lowest byte first (little-endian), as
everything is on RISC-V.

```example
(example
  (problem "Bytes 4 to 7 of a ZEXE file are 01 00 03 00. What are the version and the size code?")
  (step "Bytes 4 and 5 are 01 00, lowest byte first: the version is 0x0001, which is 1.")
  (step "Bytes 6 and 7 are 03 00: the flags are 0x0003.")
  (step "The size code is bits 3 to 0 of the flags: 3.")
  (answer "Version 1, size code 3."))
```

```check
(number
  (ask "Bytes 6 and 7 (the flags) are 05 00. What is the size code?")
  (answer 5)
  (wrong-if 500 "Those are the two bytes side by side. Lowest byte first, the flags are 0x0005, and bits 3 to 0 are 5.")
  (wrong-if 0 "The low byte comes first: 05 is the low byte, so the code is 5.")
  (hint "Lowest byte first: the flags word is 0x0005.")
  (hint "Bits 3 to 0 of 0x0005 are 0101."))
```

---

## No addresses to fix

On Zeitlos every program is built to run at the same address,
`0x8000_0000`. (How every program can use the same address at once is
for the unit on memory.) So the loader does not have to change any
addresses in the code. It copies the data into memory, clears the bss,
and starts the program.

```sources
(source "Zeitlos docs: kernel.md, Processes; executables.md, Layout")
```

```check
(choice
  (ask "Why can the Zeitlos loader copy a program's bytes into memory without changing any of them?")
  (right "Every program is built for the same address, 0x8000_0000")
  (wrong "Because RISC-V programs contain no addresses"
    "Programs are full of addresses: jumps, calls, variables. They need no change because they were all made for 0x8000_0000.")
  (wrong "Because the header lists every address to fix"
    "ZEXE has no such list. Nothing needs fixing, since every program is built for the same address.")
  (hint "Where is every Zeitlos program built to run?"))
```

---

## Practice

```check
(number
  (ask "A ZEXE file is 9,016 bytes long. How many bytes of machine code and data follow the header?")
  (answer 9000) (from "9016 - 16")
  (wrong-if 9016 "The first 16 bytes are the header. The data is what comes after it.")
  (wrong-if 9012 "The header is 16 bytes, not 4: the magic number is only its first field.")
  (hint "The data starts at offset 16."))
```

```check
(text
  (ask "What are the 4 letters at the very start of every Zeitlos program file?")
  (accept "ZEXE")
  (wrong-if "ELF" "ELF is a format used on PCs. Zeitlos programs start with their own magic number.")
  (hint "The format's name is its magic number."))
```

```check
(number
  (ask "The flags are 0x0100. Which bit is set? (Bit 0 is the lowest.)")
  (answer 8)
  (wrong-if 1 "0x0100 is 256 in decimal, which is 2 to the power 8. The 1 in the hex is in the third hex digit, bits 11 to 8.")
  (wrong-if 100 "100 is the hex written out. Each hex digit is 4 bits: 0x0100 has its 1 in bit 8.")
  (hint "0x0100 = 256 = 2 to the power ___."))
```

By the table, bit 8 says the data is compressed, so the loader must
unpack it.

So: an executable holds machine code and data behind a header, and a
ZEXE header's 16 bytes tell the loader what it is, how much working
memory it wants, and how many zeros to add.
