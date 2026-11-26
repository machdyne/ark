# The file system as a program

```lesson
(objective "Describe how a program's file call reaches Zeitlos's fs process and comes back.")
(standards "3A-CS-01" "3A-CS-02")
(minutes 25)
(keywords "file descriptor")
```

On Zeitlos the file system is not in the kernel: it is a program, `fs`,
and every file a program reads travels there and back by message.

When a program opens a file, the file system gives it a
**file descriptor**: a small number that stands for that open file. The
program passes the number in each read, write and close, instead of the
path. A Zeitlos program's open files belong to it alone: `fs` refuses a
descriptor to any other process, and closes those of a program that has
died.

```sources
(source "Zeitlos docs: fs_driver.md, The protocol; Inside fs; Owners that are gone")
```

```check
(choice
  (ask "Program A opens a file and gets descriptor 3. Program B tries to read with descriptor 3. What does fs do?")
  (right "Refuses it: descriptor 3 belongs to A")
  (wrong "Reads A's file for B"
    "Descriptors belong to the process that opened them. fs checks the owner and refuses anyone else.")
  (wrong "Opens a new file for B"
    "A read does not open anything. B must open its own file to get its own descriptor.")
  (hint "Whose is descriptor 3?"))
```

---

## A read, step by step

```figure
(define s (slider 'step 0 5 0 "Step" 1))
(sy2-flow 8 40 66 36 12 '("app" "kernel" "fs" "card") (list-ref '(0 1 2 3 2 0) s))
(text 160 120 (list-ref '("the app calls a file function" "a system call into the kernel" "the kernel asks fs by message" "fs reads the card's sectors" "fs replies with the data" "the app has its bytes") s) 'centre 'body 'bold)
(text 160 150 "(apps may also message fs directly)" 'centre 'tiny)
(caption "A file read on Zeitlos.")
```

By default, a program's file functions make system calls, and the
kernel sends each one to `fs` as a request message. The client code
that sends requests and waits for replies, `zfsc`, is the same in the
kernel and in programs that talk to `fs` directly. `fs` runs FatFs, a
widely used FAT library, and reads the card through its own driver code.

```sources
(source "Zeitlos docs: fs_driver.md, Who talks to it; What fs serves")
```

```check
(choice
  (ask "Which program actually reads the sectors of the SD card on Zeitlos?")
  (right "fs")
  (wrong "The kernel"
    "The kernel only passes the request on. The card's driver code is in fs.")
  (wrong "The app that wants the file"
    "The app only asks. fs does the reading.")
  (hint "FatFs runs in one process and nowhere else."))
```

---

## One request at a time

`fs` serves one request at a time, in the order they arrive: FatFs was
not written to be used by two at once, and a single program does its
own work in order for free. To keep the trips few, a request can move up
to 32 KB.

```sources
(source "Zeitlos docs: fs_driver.md, Inside fs; The protocol")
```

```check
(number
  (ask "A program reads a 100 KB file in requests of at most 32 KB. How many requests does it need?")
  (answer 4)
  (true "3 * 32 < 100") (true "4 * 32 >= 100")
  (wrong-if 3 "3 requests carry only 96 KB. The last 4 KB needs a fourth.")
  (hint "100 / 32 is about 3.1: round up."))
```

---

## Small writes gathered

A program that writes a little at a time, such as one line of a log,
would pay a trip to `fs` and a card write for each piece. So Zeitlos's
client code keeps 8 KB of writes in a buffer and sends them together.
The first write always goes straight to `fs`, so a full card or a
read-only file fails at once. Any read or close sends the buffer first,
so a program always sees its own writes.

```sources
(source "Zeitlos docs: fs_driver.md, Who talks to it (Small writes are gathered)")
```

```check
(number
  (ask "Lines of 80 bytes are gathered in an 8 KB (8,192-byte) buffer. How many whole lines fit in it?")
  (answer 102)
  (true "102 * 80 <= 8192") (true "103 * 80 > 8192")
  (wrong-if 103 "103 lines are 8,240 bytes, more than the buffer holds. Round down.")
  (hint "8,192 / 80, rounded down."))
```

---

## When fs crashes

`fs` is a program, so it can crash. The kernel starts it again from
flash a second later. The RAM disk keeps its files, since its memory is
the kernel's. Open descriptors are lost: a program holding one gets an
error and opens the file again.

```sources
(source "Zeitlos docs: fs_driver.md, Restarting; Known limits")
```

```check
(choice
  (ask "fs crashes and restarts while a program has a file open on the card. What happens to the program's next read?")
  (right "It gets an error, and must open the file again")
  (wrong "It goes on as if nothing happened"
    "The new fs does not know the old descriptors. The read fails, and the program opens the file again.")
  (wrong "The whole computer restarts"
    "Only fs restarts. That is the point of a file system that runs as a program.")
  (hint "What does the new fs know about old descriptors?"))
```

---

## Practice

```check
(choice
  (several)
  (ask "Which are true of Zeitlos's fs?")
  (right "It is a program, not part of the kernel")
  (right "It serves one request at a time")
  (right "The kernel itself is one of its clients")
  (wrong "Every program has its own copy of fs"
    "There is one fs, registered as fs0, and every program sends it requests.")
  (hint "Three are true."))
```

```check
(text
  (ask "What is the small number called that stands for an open file? (two words)")
  (accept "file descriptor")
  (accept "a file descriptor")
  (accept "descriptor")
  (hint "It describes a file: a file ___."))
```

So: on Zeitlos a file call goes, by system call and message, to the fs
program, which reads the card with FatFs and replies; open files are
file descriptors that belong to the program that opened them.
