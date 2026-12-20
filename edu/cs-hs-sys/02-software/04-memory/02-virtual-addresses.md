# Virtual addresses

```lesson
(objective "Turn a Zeitlos program's address in its window into a physical address.")
(standards "3A-CS-02")
(minutes 25)
(keywords "physical address" "virtual address" "address translation" "MTU")
```

Every Zeitlos program is built to run at `0x8000_0000`, yet each one's
block is somewhere else in main memory; this lesson shows how both can
be true.

The **physical address** of a byte is where it really is in the
computer's memory. A **virtual address** is the address a program uses,
which the hardware may change into a different physical address. That
change is **address translation**. The simplest kind adds an offset:
a range of virtual addresses is set aside as a window, and the hardware
adds the running process's offset to every address in it.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Protecting Memory")
```

```check
(choice
  (ask "With translation by offset, two processes both use the virtual address 0x8000_0010. Do they reach the same byte?")
  (right "No: each one's offset is different, so the physical addresses differ")
  (wrong "Yes: the same address is always the same byte"
    "That is true of physical addresses. In the window, each process's address is moved by its own offset.")
  (hint "What is added to a virtual address?"))
```

---

## Zeitlos's MTU

On Zeitlos the translating hardware is the **MTU** (memory translation
unit): it maps the window
at `0x8000_0000` onto the block of whichever process is running, and
lets every other address through unchanged. The window always shows the
block of the process that is running.

```text
physical = virtual - 0x8000_0000 + base
```

```sources
(source "Zeitlos docs: kernel.md, Processes; messaging.md, Why messages aren't serialized")
```

```example
(example
  (problem "A process's block starts at 0x4030_0000. It reads the virtual address 0x8000_0100. Which physical address is read?")
  (step "Take off the window's start: 0x8000_0100 - 0x8000_0000 = 0x100.")
  (step "Add the base: 0x4030_0000 + 0x100 = 0x4030_0100.")
  (answer "0x4030_0100"))
```

```check
(text
  (ask "A process with base 0x4010_0000 writes to virtual address 0x8000_2000. What physical address is written?")
  (accept "0x40102000")
  (accept "0x4010_2000")
  (accept "40102000")
  (accept "4010_2000")
  (wrong-if "0x80002000" "That is the virtual address, the process's own view. Translate it: take off 0x8000_0000 and add the base.")
  (wrong-if "0xC0102000" "0x8000_0000 must be taken off before the base is added.")
  (hint "0x8000_2000 - 0x8000_0000 = 0x2000. Now add the base."))
```

---

## The same address, two blocks

```figure
(define p (choice 'run '("A runs" "B runs") "Process"))
(sy2-box 20 30 120 40 "0x8000_0000" #t)
(text 80 90 "the window" 'centre 'small)
(sy2-box 190 40 120 40 "A: 0x4020_0000" (= p 0))
(sy2-box 190 140 120 40 "B: 0x4060_0000" (= p 1))
(arrow 140 50 188 (if (= p 0) 60 160) 'ink 2.5)
(text 215 205 "physical blocks in main memory" 'centre 'tiny)
(caption "The MTU points the window at the running process's block.")
```

Because the window always starts at `0x8000_0000`, every program can be
built for that address, and the loader never has to change one.

```check
(text
  (ask "B runs, with its block at 0x4060_0000. It reads virtual 0x8000_0040. Which physical address is read?")
  (accept "0x40600040")
  (accept "0x4060_0040")
  (accept "40600040")
  (accept "4060_0040")
  (wrong-if "0x40200040" "That would be A's block. While B runs, the window points at B's block.")
  (hint "Take off 0x8000_0000, then add B's base."))
```

---

## Outside the window

Addresses outside the window are not translated: they are physical, the
same for every process. A process can name any of them, such as a
device register or the framebuffer. That is how a Zeitlos program can
pass another program a pointer: the kernel turns a window address into
a physical one, which means the same thing to everyone. Other systems,
with full translation, must copy data between processes instead.

```sources
(source "Zeitlos docs: kernel.md, Processes; messaging.md, Why messages aren't serialized")
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Protecting Memory")
```

```check
(choice
  (ask "A process writes to the UART's register at 0xF000_0000. Does the MTU change that address?")
  (right "No: it is outside the window, so it is used as it is")
  (wrong "Yes: every address a process uses is translated"
    "Only the window at 0x8000_0000 is translated. Every other address passes through unchanged.")
  (hint "Which addresses does the MTU change?"))
```

---

## Practice

```check
(text
  (ask "A process's block starts at 0x4100_0000. A pointer to its data is 0x8000_0400. What physical address does the kernel turn it into?")
  (accept "0x41000400")
  (accept "0x4100_0400")
  (accept "41000400")
  (accept "4100_0400")
  (hint "physical = virtual - 0x8000_0000 + base."))
```

```check
(choice
  (ask "Why can every Zeitlos program be built to run at the same address?")
  (right "The MTU maps that address to a different block for each running process")
  (wrong "Only one program is ever in memory at a time"
    "Many processes are in memory at once, each in its own block. The window shows the running one's block.")
  (wrong "Programs do not contain addresses"
    "They contain many. They can all be the same because of the window.")
  (hint "What does the MTU do at every context switch?"))
```

So: a Zeitlos program uses virtual addresses in its window at
`0x8000_0000`, and the MTU adds its block's base to give the physical
address; every other address is physical already.

# Lecture

## One address, many programs

Every Zeitlos program is built to run at the same address, 0x8000_0000.
Its code and data sit at addresses from there on.

Yet many programs are in main memory at once, each in its own block,
in different places.

So how can each program believe it is at 0x8000_0000? This lecture
shows how both can be true.

```figure
(still
  (sy2-box 30 40 110 36 "program A" #f)
  (sy2-box 180 40 110 36 "program B" #f)
  (text 160 100 "both built for 0x8000_0000" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (frame 30 140 260 26 'ink 1.5)
    (rect 70 140 40 26 'grey)
    (frame 70 140 40 26 'ink 1)
    (rect 200 140 40 26 'grey)
    (frame 200 140 40 26 'ink 1)
    (text 90 186 "A" 'centre 'small 'bold)
    (text 220 186 "B" 'centre 'small 'bold)
    (text 160 132 "main memory" 'centre 'small)))
(if (>= (said) 2) (text 160 210 "how can both be true?" 'centre 'body 'bold))
```

---

## Physical and virtual

There are two kinds of address. The physical address of a byte is
where it really is in the computer's memory.

A virtual address is the address a program uses. The hardware may
change it into a different physical address before memory sees it.

That change is called address translation. The program never sees it
happen.

```figure
(still (sy2-flow 20 90 76 32 26 '("program" "translate" "memory") -1))
(if (= (said) 0) (text 211 80 "physical" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 109 80 "virtual" 'centre 'small 'bold)
    (text 211 80 "physical" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (frame 120 86 80 40 'warm 2)
    (text 160 170 "address translation" 'centre 'body 'bold)
    (text 160 195 "unseen by the program" 'centre 'small)))
```

---

## A window and an offset

The simplest translation adds an offset. A range of virtual addresses
is set aside as a window.

Every address inside the window has the running process's offset added
to it. So the window shows that process's own block.

The program uses window addresses for its own code and data. It never
needs to know where its block really is.

```figure
(define ph (/ (modulo (seconds) 3) 3))
(still
  (text 160 40 "virtual" 'centre 'small 'bold)
  (frame 30 50 260 24 'ink 1.5)
  (rect 190 50 60 24 'grey)
  (frame 190 50 60 24 'ink 1.5)
  (text 220 92 "window" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 140 "physical" 'centre 'small 'bold)
    (frame 30 150 260 24 'ink 1.5)
    (rect 90 150 60 24 'grey)
    (frame 90 150 60 24 'ink 1.5)
    (text 120 192 "its block" 'centre 'small)
    (arrow (lerp 210 200 ph) 76 (lerp 130 110 ph) 148 'ink 1.5)
    (text 200 118 "+ offset" 'left 'small)))
(if (>= (said) 2) (text 160 214 "the program never needs to know" 'centre 'small))
```

---

## Zeitlos's MTU

On Zeitlos, the translating hardware is the MTU, the memory translation
unit.

It maps the window at 0x8000_0000 onto the block of whichever process
is running. Every other address passes through unchanged.

As a rule: take the window's start off the virtual address, then add
the start of the process's block, called its base. Physical equals
virtual, minus 0x8000_0000, plus base.

```figure
(still (sy2-box 110 40 100 36 "MTU" #t))
(if (>= (said) 1)
  (begin
    (text 160 100 "window 0x8000_0000: translated" 'centre 'small)
    (text 160 122 "everything else: unchanged" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 165 "physical =" 'centre 'body 'bold)
    (text 160 190 "virtual - 0x8000_0000 + base" 'centre 'body 'bold)))
```

---

## An example, slowly

Here is one, slowly. A process's block starts at 0x4050_0000. It reads
the virtual address 0x8000_0A00.

First take off the window's start. 0x8000_0A00 minus 0x8000_0000
leaves 0xA00. That is how far into the window the address is.

Then add the base. 0x4050_0000 plus 0xA00 is 0x4050_0A00. That is the
byte really read.

Check it: the answer must lie inside the process's own block, a little
above its base. It does.

```figure
(still
  (text 160 40 "base 0x4050_0000" 'centre 'body)
  (text 160 62 "reads 0x8000_0A00" 'centre 'body))
(if (>= (said) 1) (text 160 100 "0x8000_0A00 - 0x8000_0000 = 0xA00" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 128 "0x4050_0000 + 0xA00" 'centre 'small)
    (text 160 160 "= 0x4050_0A00" 'centre 'big 'bold)))
(if (>= (said) 3) (text 160 200 "inside its block: good" 'centre 'small))
```

---

## The usual slips

The first slip is to stop too early, and give 0x8000_0A00 itself. That
is the program's own view, not where the byte is.

The second slip is to add the base without taking off 0x8000_0000.
That gives 0xC050_0A00, which is not in main memory at all.

A quick check catches both. A translated address must land in the
process's own block.

```figure
(text 160 50 "0x8000_0A00" 'centre 'body)
(line 100 45 220 45 'bad 2)
(text 160 72 "the program's view" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 112 "0xC050_0A00" 'centre 'body)
    (line 100 107 220 107 'bad 2)
    (text 160 134 "forgot to take off 0x8000_0000" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 178 "0x4050_0A00" 'centre 'big 'bold)
    (text 160 204 "in its own block" 'centre 'small)))
```

---

## Switching processes

Now two processes. A's block starts at 0x4020_0000, and B's block
starts at 0x4060_0000. Both use the virtual address 0x8000_0010.

While A runs, the window shows A's block, so A reaches 0x4020_0010.
When the kernel switches to B, the MTU points the window at B's block,
and B reaches 0x4060_0010.

Because the window always starts at 0x8000_0000, every program can be
built for that address. The loader never has to change one.

```figure
(define p (if (>= (said) 1) (modulo (floor (/ (seconds) 2)) 2) -1))
(still
  (sy2-box 20 40 120 40 "0x8000_0010" #t)
  (text 80 100 "the window" 'centre 'small))
(sy2-box 180 40 120 40 "A: 0x4020_0010" (= p 0))
(sy2-box 180 130 120 40 "B: 0x4060_0010" (= p 1))
(if (>= p 0)
  (begin
    (arrow 142 60 178 (if (= p 0) 60 150) 'ink 2.5)
    (text 80 150 (if (= p 0) "A runs" "B runs") 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 205 "every program: built for 0x8000_0000" 'centre 'small))
```

---

## Outside the window

Addresses outside the window are not translated. They are physical,
and the same for every process.

So any process can name a device register, such as the UART at
0xF000_0000, or the framebuffer at 0x2000_0000.

This also lets Zeitlos programs share data cheaply. To pass a pointer,
the kernel turns a window address into a physical one, which means the
same thing to everyone. Systems with full translation must copy the
data instead.

```figure
(define (row y addr what hi)
  (if hi (rect 40 (- y 14) 240 20 'accent))
  (if hi (rect 44 (- y 12) 232 16 'paper))
  (text 50 y addr 'left 'small)
  (text 270 y what 'right 'small))
(still (text 160 36 "who is translated?" 'centre 'small 'bold))
(row 66 "0x2000_0000" "framebuffer: as is" (>= (said) 1))
(row 92 "0x8000_0000" "window: translated" #f)
(row 118 "0xF000_0000" "UART: as is" (>= (said) 1))
(if (>= (said) 2)
  (begin
    (text 160 160 "a pointer, made physical" 'centre 'body 'bold)
    (text 160 185 "the same for everyone" 'centre 'small)
    (text 160 207 "no copying needed" 'centre 'small)))
```

```sources
(source "Zeitlos docs: messaging.md, Why messages aren't serialized")
```

---

## In short

A virtual address is what a program uses. A physical address is where
the byte really is.

On Zeitlos, the MTU maps the window at 0x8000_0000 onto the running
process's block: take off 0x8000_0000, and add the base.

Every other address is physical already, the same for every process.

Next, the practice: translating addresses yourself.

```figure
(still
  (sy2-flow 20 70 76 32 26 '("program" "MTU" "memory") 1)
  (text 109 60 "virtual" 'centre 'small)
  (text 211 60 "physical" 'centre 'small))
(if (>= (said) 1) (text 160 150 "virtual - 0x8000_0000 + base" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 190 "outside the window: as is" 'centre 'small))
```
