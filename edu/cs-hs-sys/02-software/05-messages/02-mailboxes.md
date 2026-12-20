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

# Lecture

## Somewhere to wait

Programs on Zeitlos ask each other for work with messages. But the
program a message is for may be busy when it arrives.

So the message has to wait somewhere until that program gets round to
reading it.

On Zeitlos, that place is a mailbox. Every process has one, kept inside
the kernel.

```figure
(define ph (/ (modulo (seconds) 2.5) 2.5))
(still
  (sy2-box 20 70 70 36 "sender" #f)
  (sy2-box 230 70 70 36 "receiver" #f))
(if (= (said) 0) (circle (lerp 94 226 ph) 88 5 'warm))
(if (>= (said) 1) (text 265 128 "busy" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (rect 110 150 100 40 'grey)
    (frame 110 150 100 40 'ink 3)
    (sy2-box 120 158 80 24 "mailbox" #t)
    (text 160 210 "inside the kernel" 'centre 'small)
    (arrow 92 100 118 152 'ink 1.5)
    (arrow 202 152 228 108 'ink 1)
    (circle (lerp 94 116 ph) (lerp 100 150 ph) 4 'warm)))
```

---

## A queue

A mailbox is a queue. Messages wait in the order they came, and the
owner reads the oldest first.

Each mailbox holds up to 32 messages. That number is set when the kernel
is built.

If a mailbox is full, sending to it fails, and the sender is told.
Zeitlos does not throw away messages that are already waiting.

```figure
(define n (if (>= (said) 1) (min 32 (floor (* 5 (seconds)))) 3))
(still
  (for-range 0 32
    (lambda (i)
      (frame (+ 40 (* 15 (modulo i 16))) (+ 60 (* 20 (floor (/ i 16)))) 15 20 'ink 1)))
  (text 160 46 "oldest first" 'centre 'small))
(for-range 0 n
  (lambda (i)
    (rect (+ 42 (* 15 (modulo i 16))) (+ 62 (* 20 (floor (/ i 16)))) 11 16 'grey)))
(text 160 130 (string-append (fmt n 0) " of 32") 'centre 'body 'bold)
(if (and (>= (said) 2) (= n 32))
  (begin
    (text 160 170 "full: the send fails" 'centre 'body 'bold)
    (text 160 195 "nothing waiting is thrown away" 'centre 'small)))
```

---

## Waiting costs nothing

A process with nothing to do until a message comes waits in its
mailbox. It is blocked, and uses no CPU time at all.

When a message arrives, the kernel wakes it. As you saw with process
states, it becomes ready, and runs when its turn comes.

So a program that is waiting for messages costs the CPU nothing.

```figure
(define t (if (>= (said) 1) (modulo (seconds) 4) 0))
(still (text 160 40 "a process" 'centre 'small 'bold))
(sy2-box 110 60 100 36 (if (< t 1.5) "blocked" "ready") (>= t 1.5))
(if (>= (said) 1)
  (begin
    (if (< t 1.5) (circle (lerp 40 106 (/ t 1.5)) 78 5 'warm))
    (text 40 120 "a message" 'left 'small)
    (if (>= t 1.5) (text 160 130 "woken" 'centre 'small 'bold))))
(if (= (said) 0) (text 160 130 "no CPU time" 'centre 'small))
(if (>= (said) 2) (text 160 190 "waiting costs the CPU nothing" 'centre 'body 'bold))
```

---

## Inside a message

Now look inside a message. It has five parts.

To is the pid it is for. From is the pid that sent it.

The subject is a number saying what kind of message it is, such as
"create a window". The tag is a number that matches an answer to its
question.

And the payload is the data it carries: a number, a string, a list or
a map.

```figure
(define t (floor (seconds)))
(define hi (cond ((= (said) 1) (modulo t 2)) ((= (said) 2) (+ 2 (modulo t 2))) ((>= (said) 3) 4) (else -1)))
(sy1-regs 60 40 '("to" "from" "subject" "tag" "payload")
  '("pid 12" "pid 7" "what kind" "to match" "the data") hi)
(if (= (said) 0) (text 160 190 "five parts" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 190 "number, string, list or map" 'centre 'small))
```

---

## Who sent it?

One part is special. The sender does not write from. The kernel fills
it in.

Why? If programs wrote it themselves, a program could pretend its
message came from another, such as the window manager.

Because the kernel stamps it, the receiver can trust from.

```figure
(still
  (frame 80 50 160 90 'ink 1.5)
  (text 100 80 "to: pid 12" 'left 'body)
  (text 100 110 "from:" 'left 'body))
(define st (if (>= (said) 0) (min 1 (/ (seconds) 1.5)) 0))
(if (>= st 1) (text 154 110 "pid 7" 'left 'body 'bold))
(if (< st 1) (frame 150 (- 60 (* -36 st)) 70 26 'warm 2))
(text 160 165 "stamped by the kernel" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 192 "from: window manager?" 'centre 'small)
    (line 82 188 238 188 'bad 2)))
(if (>= (said) 2) (text 160 214 "from can be trusted" 'centre 'body 'bold))
```

---

## Subject and tag

Say a program asks the file system two questions, one after the
other: open this file, and how big is that one?

It gives the first question tag 1 and the second tag 2. Each answer
comes back with the same tag as its question.

So even if the answers arrive in the other order, the program knows
which is which. The subject says what kind; the tag says which one.

```figure
(define ph (/ (modulo (seconds) 3) 3))
(still
  (sy2-box 20 80 70 36 "app" #f)
  (sy2-box 230 80 70 36 "fs" #f))
(text 160 54 "open: tag 1" 'centre 'small)
(text 160 74 "size: tag 2" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 160 134 "answer: tag 2" 'centre 'small 'bold)
    (text 160 154 "answer: tag 1" 'centre 'small 'bold)
    (circle (lerp 226 94 ph) 128 4 'warm)))
(if (>= (said) 2)
  (begin
    (text 160 190 "subject: what kind" 'centre 'small)
    (text 160 210 "tag: which one" 'centre 'small)))
```

---

## A full mailbox

A mailbox empties only when its owner reads it. Picture an app busy
with one long job, reading nothing.

Meanwhile the window manager keeps sending it pointer moves and keys.
Before October 2026, those could fill all 32 places.

Then the reply the app was really waiting for had nowhere to go, and
it was lost.

Now the kernel refuses keys, pointer moves and wheel turns for a
mailbox that already holds 24 messages. The last 8 places are kept for
replies.

```figure
(define lim (if (>= (said) 3) 24 32))
(define n (min lim (floor (* 6 (seconds)))))
(still
  (for-range 0 32
    (lambda (i)
      (frame (+ 40 (* 15 (modulo i 16))) (+ 60 (* 20 (floor (/ i 16)))) 15 20 'ink 1)))
  (text 160 46 "the app's mailbox" 'centre 'small))
(for-range 0 n
  (lambda (i)
    (rect (+ 42 (* 15 (modulo i 16))) (+ 62 (* 20 (floor (/ i 16)))) 11 16 'grey)))
(text 160 130 "grey: keys and pointer moves" 'centre 'small)
(if (= (said) 2) (text 160 170 "full: the reply is lost" 'centre 'body 'bold))
(if (>= (said) 3)
  (begin
    (line 160 78 160 104 'bad 2)
    (if (= n 24) (rect 162 82 11 16 'warm))
    (text 160 170 "input stops at 24" 'centre 'body 'bold)
    (text 160 195 "the last 8: kept for replies" 'centre 'small)))
```

---

## Small and fixed

Inside the kernel, each waiting message is a small record of 24 bytes:
to, from, subject, tag, and the payload's value or its address.

All the mailboxes are made when the kernel is built. So sending a
message never needs the kernel to find new memory.

That means a send can never fail for want of memory. It fails only
when a mailbox is full.

```figure
(still
  (for-range 0 24
    (lambda (i) (frame (+ 40 (* 10 i)) 60 10 20 'ink 1)))
  (text 160 46 "one record: 24 bytes" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (for-range 0 6
      (lambda (i)
        (sy2-box (+ 40 (* 42 i)) 110 36 30 "box" #f)))
    (text 160 165 "all made when the kernel is built" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "no new memory, ever" 'centre 'body 'bold))
```

```sources
(source "Zeitlos docs: kernel.md, Mailboxes stay static")
```

---

## In short

Each Zeitlos process has a mailbox in the kernel: a queue of up to 32
messages, read oldest first.

A message has to, from, subject, tag and payload. The kernel stamps
from, so it can be trusted.

Waiting for a message costs no CPU time, and the last 8 places of a
mailbox are kept for replies.

Next, the practice: mailboxes and the parts of a message.

```figure
(sy1-regs 60 30 '("to" "from" "subject" "tag" "payload")
  '("pid" "kernel" "kind" "match" "data") (if (>= (said) 1) 1 -1))
(if (>= (said) 2) (text 160 190 "32 places, 8 kept for replies" 'centre 'small 'bold))
```
