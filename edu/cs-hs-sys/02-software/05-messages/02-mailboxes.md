# Mailboxes

```lesson
(objective "Describe a Zeitlos mailbox and the parts of a message.")
(standards "3A-CS-02")
(minutes 20)
(keywords "mailbox" "subject (of a message)" "tag (of a message)" "payload")
```

A message has to wait somewhere until the program it is for gets round
to reading it; on Zeitlos that place is a mailbox.

Each Zeitlos process has a **mailbox**: a queue in the kernel where
messages for it wait, in the order they came, until it reads them. A
mailbox holds up to 32 messages. If it is full, sending to it fails.

A process that waits for a message blocks in its mailbox and uses no
CPU time. A message arriving wakes it.

```sources
(source "Zeitlos docs: messaging.md, Overview; z_msg_t (Z_MAILBOX_DEPTH)")
(source "Zeitlos docs: kernel.md, Raising Z_PROCS_MAX past 32 (a process is woken by a message arriving)")
```

```check
(choice
  (ask "A process's mailbox already holds 32 messages, and another program sends it one more. What happens?")
  (right "The send fails: the mailbox is full")
  (wrong "The oldest message is thrown away to make room"
    "Zeitlos does not throw away messages that wait. It refuses the new one, and the sender is told.")
  (wrong "The mailbox grows to hold it"
    "Mailboxes have a fixed size, set when the kernel is built: 32 messages.")
  (hint "How many messages can a mailbox hold?"))
```

---

## The parts of a message

| Part | What it is |
|---|---|
| to | the pid it is for |
| from | the pid that sent it, filled in by the kernel |
| subject | a number saying what kind of message it is |
| tag | a number to match an answer to its question |
| payload | the data, such as a number, a string, a list or a map |

The **subject** of a message is a number that says what kind of message
it is, such as "create a window". The **tag** is a number that lets an
answer be matched to its question. The **payload** is the data the
message carries.

```sources
(source "Zeitlos docs: messaging.md, z_msg_t; The object system")
```

```check
(choice
  (ask "Why does the kernel, not the sender, fill in the from part?")
  (right "So that no program can pretend its message came from another")
  (wrong "Because programs do not know their own pid"
    "A program can ask for its pid. The kernel stamps from so that it cannot be faked.")
  (wrong "To save the sender a few instructions"
    "The point is trust, not speed: the receiver can rely on from.")
  (hint "Could a program lie about from if it wrote it itself?"))
```

---

## A full mailbox

A mailbox drains only when its owner reads it. An app busy in a long
call reads nothing, while the window manager goes on sending it pointer
moves and keys. Before October 2026 that could fill all 32 slots; then
the reply the app was waiting for had nowhere to go, and was lost. Now
the kernel refuses keys, pointer moves and wheel turns for a mailbox
that already holds 24 messages, so the last 8 places are kept for
replies.

```sources
(source "Zeitlos docs: messaging.md, A full mailbox; z_msg_t")
```

```check
(number
  (ask "Input stops at 24 messages in a mailbox of 32. How many places are left for replies?")
  (answer 8) (from "32 - 24")
  (wrong-if 24 "24 is where input stops. The places left are the rest of the 32.")
  (hint "32 - 24."))
```

---

## Small and fixed

The kernel keeps each message in its queue as a small record of 24
bytes: to, from, subject, tag and the payload's value or address. All
mailboxes are made when the kernel is built, so sending a message never
needs the kernel to find new memory, and can never fail for want of it.

```sources
(source "Zeitlos docs: kernel.md, Mailboxes stay static")
```

```check
(number
  (ask "A mailbox holds 32 records of 24 bytes each. How many bytes of records is that?")
  (answer 768) (from "32 * 24")
  (wrong-if 56 "That is 32 + 24. Each of the 32 places holds 24 bytes: multiply.")
  (hint "32 x 24."))
```

---

## Practice

```check
(choice
  (ask "A process is blocked, waiting for a message. A message for it arrives. What happens?")
  (right "It is woken and becomes ready")
  (wrong "It stays blocked until its next time slice"
    "A blocked process gets no time slices. The message itself wakes it.")
  (wrong "The message waits until the process stops being blocked by itself"
    "A blocked process cannot stop being blocked by itself: the message is what it waits for.")
  (hint "What was it waiting for?"))
```

```check
(text
  (ask "Which part of a message holds the data it carries?")
  (accept "payload")
  (accept "the payload")
  (wrong-if "subject" "The subject is a number saying what kind of message it is. The data is the payload.")
  (hint "What the message is carrying: its pay___."))
```

So: each Zeitlos process has a mailbox of 32 messages in the kernel;
a message has to, from (stamped by the kernel), subject, tag and payload.
