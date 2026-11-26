# Borrowed, not copied

```lesson
(objective "Explain why Zeitlos lends a message's data instead of copying it, and the rules that follow.")
(standards "3A-CS-02")
(minutes 25)
(keywords "borrowed payload" "zero-copy")
```

Copying every string from one process to another would be slow on a
48 MHz CPU, so Zeitlos does not copy: it lends.

On a system with full address translation, a pointer means different
memory in each process, so the kernel must copy a message's data into
the receiver's memory. On Zeitlos, every byte has one physical address
that any process may read. So when a message carries a string, list or
map, the kernel only turns the sender's pointer into a physical one:

```text
physical = pointer - 0x8000_0000 + the sender's base
```

and the receiver reads the data where it lies. (For a list or map, only
its small outline is rebuilt for the receiver; the strings and numbers
in it stay where they are.) Sending without copying the data is called
**zero-copy**.

```sources
(source "Zeitlos docs: messaging.md, Why messages aren't serialized")
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Protecting Memory")
```

```example
(example
  (problem "A process with base 0x4030_0000 sends a string at 0x8000_0100. Where does the receiver read it?")
  (step "Take off the window: 0x8000_0100 - 0x8000_0000 = 0x100.")
  (step "Add the sender's base: 0x4030_0000 + 0x100 = 0x4030_0100.")
  (answer "At the physical address 0x4030_0100, in the sender's block."))
```

```check
(text
  (ask "A sender with base 0x4050_0000 sends a list at 0x8000_0800. At which physical address does the receiver read it?")
  (accept "0x40500800")
  (accept "0x4050_0800")
  (accept "40500800")
  (accept "4050_0800")
  (wrong-if "0x80000800" "That is the sender's own view, in its window. The receiver's window shows its own block, not the sender's.")
  (wrong-if "0xC0500800" "Take 0x8000_0000 off before adding the base.")
  (hint "Take off 0x8000_0000, then add the sender's base."))
```

---

## Numbers are copied

Not everything is borrowed. A number in a payload is copied into the
message, which costs nothing extra. Only a string, a list or a map is
lent: a **borrowed payload**, data that stays in the sender's memory
while the receiver reads it.

```sources
(source "Zeitlos docs: messaging.md, Why messages aren't serialized")
```

```check
(choice
  (several)
  (ask "Which of these payloads are borrowed rather than copied?")
  (right "A string")
  (right "A list")
  (right "A map")
  (wrong "A 32-bit number"
    "A number fits in the message itself and is copied, at no extra cost. Only data behind a pointer is lent.")
  (hint "What needs a pointer?"))
```

---

## The rules of borrowing

Since the data stays in the sender's memory:

- **The sender** must not change or free it until it has its reply.
- **The receiver** must treat it as read-only and never free it. If it
  needs to keep or change the data, it copies it first.

So borrowed payloads suit a request and its reply. Messages sent with
no reply expected should carry only numbers.

```sources
(source "Zeitlos docs: messaging.md, The cost: borrowed data has a lifetime")
```

```check
(choice
  (ask "A program receives a string and wants it in capitals. What should it do?")
  (right "Copy it into its own memory first, then change the copy")
  (wrong "Change it where it lies; it is only a string"
    "It lies in the sender's memory, which the receiver may not write. The MPU drops the store and the program is ended with a report.")
  (wrong "Free it and ask for it again"
    "A receiver must never free a borrowed payload: it is not its memory.")
  (hint "Whose memory is the string in?"))
```

---

## Protection helps

What if a receiver breaks the rule? The MPU lets a program write only
its own block, so a receiver's store into a borrowed payload is blocked
and reported, instead of silently changing the sender's data. Reading
is allowed, so a receiver that reads after the sender has changed the
data simply gets the new bytes; that rule is the programs' to keep.

```sources
(source "Zeitlos docs: messaging.md, The cost: borrowed data has a lifetime; mpu.md, Summary")
```

```check
(choice
  (ask "The sender frees its string before the receiver has read it. Does the MPU stop the receiver from reading garbage?")
  (right "No: reads are allowed, so the receiver may read whatever is there now")
  (wrong "Yes: the MPU blocks every read of another block"
    "The MPU limits writes and running code, not reads. Keeping the data until the reply is the sender's job.")
  (hint "What does the MPU check: reads, writes, or both?"))
```

---

## Practice

```check
(choice
  (ask "Why can Zeitlos lend message data, when a system with full address translation must copy it?")
  (right "On Zeitlos every byte has one physical address that any process may read")
  (wrong "Because Zeitlos messages are always short"
    "Length is not the reason. A physical address means the same thing to every process, so the receiver can read the sender's data where it is.")
  (wrong "Because the kernel copies it later"
    "The data itself is never copied: that is the point of zero-copy.")
  (hint "What does an address outside the window mean to each process?"))
```

```check
(text
  (ask "What is a message's data called when it stays in the sender's memory while the receiver reads it? (two words)")
  (accept "borrowed payload")
  (accept "a borrowed payload")
  (hint "The receiver borrows it."))
```

So: Zeitlos lends a message's strings, lists and maps instead of
copying them; the sender keeps them unchanged until its reply, and the
receiver only reads them.
