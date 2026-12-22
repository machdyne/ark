# Request and reply

```lesson
(objective "Follow a request and its reply between a client and a server, matched by a tag.")
(standards "3A-CS-02")
(minutes 20)
(keywords "client" "server")
```

Most messages on Zeitlos come in pairs: a question and its answer; this
lesson follows one pair from start to end.

A **server** is a program that does work for others when they ask, such
as `fs`, which reads and writes files. A **client** is a program that
asks a server for work. The client sends a request message; the server
does the work and sends a reply message back.

```sources
(source "Zeitlos docs: fs_driver.md, Who talks to it; The protocol")
```

```check
(choice
  (ask "The text editor asks fs to read notes.txt. Which is the client and which the server?")
  (right "The editor is the client; fs is the server")
  (wrong "fs is the client; the editor is the server"
    "The one that asks is the client. The editor asks; fs does the work.")
  (wrong "Both are servers"
    "A server does work for others. Here only fs does work for the editor.")
  (hint "Who asks, and who does the work?"))
```

---

## Matching answers to questions

A client may have several questions out at once, and other messages
arrive meanwhile: keys, window events. So each request carries a
**tag**: a number the client chooses, which the server copies into its
reply. The client then waits for the reply with its own tag, and leaves
other mail queued in order.

```figure
(define s (slider 'step 0 4 0 "Step" 1))
(sy2-box 20 40 100 40 "editor" (or (= s 0) (= s 4)))
(sy2-box 200 40 100 40 "fs" (or (= s 2)))
(if (>= s 1) (arrow 120 52 198 52 'ink (if (= s 1) 3 1)))
(if (>= s 1) (text 160 46 "read, tag 7" 'centre 'tiny))
(if (>= s 3) (arrow 198 70 122 70 'ink (if (= s 3) 3 1)))
(if (>= s 3) (text 160 84 "data, tag 7" 'centre 'tiny))
(text 160 150 (list-ref '("the editor needs notes.txt" "request sent; editor blocks" "fs reads the card" "reply sent with the same tag" "editor wakes and takes tag 7") s) 'centre 'body 'bold)
(caption "A request and its reply, matched by the tag.")
```

```sources
(source "Zeitlos docs: messaging.md, z_msg_t; fs_driver.md, The protocol (Each client waits only for its own reply)")
```

```check
(number
  (ask "A client sends a request with tag 12. Which tag does it look for in the reply?")
  (answer 12)
  (wrong-if 13 "The server does not count up: it copies the request's tag into its reply.")
  (hint "The server copies the tag."))
```

---

## Waiting for the answer

On Zeitlos, a client waits for its reply blocked in its mailbox, using
no CPU. When it sends and then blocks, the kernel hands the CPU straight
to the server it just sent to; when the server replies and blocks to
wait for the next request, the CPU goes straight back. Each request to
`fs` costs a round trip of about 1-2 ms when the machine is idle.

```sources
(source "Zeitlos docs: kernel.md, The scheduler (Who goes next when a process blocks)")
(source "Zeitlos docs: fs_driver.md, Measured, Phase 2a")
```

```check
(choice
  (ask "Why does the kernel give the CPU straight to fs when a client sends it a request and blocks?")
  (right "fs is the one that can now do useful work: the client is waiting for it")
  (wrong "Because fs is always the most important program"
    "It is not about fs. The kernel goes to whoever the blocked process just sent to.")
  (wrong "So that the client can run again sooner without an answer"
    "The client cannot go on without its answer. Running fs first is what gets it one.")
  (hint "Who is everyone waiting for?"))
```

---

## When no reply comes

A server can crash before it answers. So a client does not wait for
ever: Zeitlos's file client gives up after 15 seconds (120 for a slow
job such as formatting a card) and reports an error. A program then
tries again, or tells the person.

```sources
(source "Zeitlos docs: fs_driver.md, The protocol; Known limits")
```

```check
(choice
  (ask "fs crashes while a client is waiting for a reply. What does the client see?")
  (right "An error, once its wait gives up")
  (wrong "It waits for ever"
    "Every Zeitlos file request has a time limit, so the client gets an error instead of hanging.")
  (wrong "The right data, from the kernel instead"
    "The kernel has no file system of its own: only fs can answer.")
  (hint "Do clients wait without limit?"))
```

---

## Practice

```check
(choice
  (several)
  (ask "Which are true of a request and reply on Zeitlos?")
  (right "The reply carries the request's tag")
  (right "The client blocks while it waits")
  (right "Other mail stays queued while the client waits for its reply")
  (wrong "The server must answer within one time slice"
    "fs may need many time slices to read the card. The client waits, blocked, as long as it takes, up to its time limit.")
  (hint "Three are true."))
```

```check
(text
  (ask "What do you call a program that does work for others when they ask, such as fs?")
  (accept "server")
  (accept "a server")
  (wrong-if "client" "The client is the one that asks. The one that does the work serves it.")
  (hint "It serves the others."))
```

So: a client sends a request with a tag, blocks, and takes the reply
with the same tag; the server does the work, and Zeitlos hands the CPU
between them directly.

# Lecture

## Questions and answers

In the last lesson, you looked inside a message: to, from, subject,
tag and payload. Now watch messages at work.

Most messages on Zeitlos come in pairs: a question, and its answer.
One program asks for something, and another sends back the result.

This lecture follows one such pair, from start to end.

```figure
(define ph (/ (modulo (seconds) 3) 3))
(still
  (sy2-box 20 70 90 40 "asks" #f)
  (sy2-box 210 70 90 40 "answers" #f))
(if (>= (said) 1)
  (begin
    (arrow 112 80 208 80 'ink 1.5)
    (arrow 208 100 112 100 'ink 1.5)
    (if (< ph 0.5)
      (circle (lerp 114 206 (* 2 ph)) 80 4 'warm)
      (circle (lerp 206 114 (- (* 2 ph) 1)) 100 4 'warm))
    (text 160 72 "question" 'centre 'tiny)
    (text 160 116 "answer" 'centre 'tiny)))
(if (>= (said) 2) (text 160 180 "one pair, start to end" 'centre 'body 'bold))
```

---

## Client and server

A server is a program that does work for others when they ask. fs is
one: it reads and writes files for everyone.

A client is a program that asks a server for work. The text editor is
a client of fs when it opens a file.

The names describe a role, not a program. fs itself is a client when
it asks the usb driver for data from a USB stick.

```figure
(still
  (sy2-box 20 60 90 40 "editor" #f)
  (sy2-box 120 60 80 40 "fs" #t)
  (arrow 112 80 118 80 'ink 1.5))
(text 65 120 "client" 'centre 'small 'bold)
(text 160 120 "server" 'centre 'small 'bold)
(if (>= (said) 2)
  (begin
    (sy2-box 230 60 70 40 "usb" #f)
    (arrow 202 80 228 80 'ink 1.5)
    (text 265 120 "server" 'centre 'small 'bold)
    (text 160 140 "and a client" 'centre 'small)
    (text 160 190 "a role, not a program" 'centre 'body 'bold)))
```

---

## A request, slowly

The editor needs the file notes.txt. It sends fs a request message:
read this file, tag 7.

Then the editor blocks in its mailbox. It can do nothing useful until
the answer comes, so it uses no CPU.

fs does the work. It reads the card, which may take many time slices.

Then fs sends a reply message, with the data and the same tag, 7. The
editor wakes up, takes the reply, and goes on.

```figure
(define s (min 3 (said)))
(still
  (sy2-box 20 40 100 40 "editor" #f)
  (sy2-box 200 40 100 40 "fs" #f))
(if (>= s 0)
  (begin
    (arrow 120 52 198 52 'ink (if (= s 0) 3 1))
    (text 160 46 "read, tag 7" 'centre 'tiny)))
(if (>= s 3)
  (begin
    (arrow 198 70 122 70 'ink 3)
    (text 160 84 "data, tag 7" 'centre 'tiny)))
(text 160 150
  (list-ref '("request sent" "editor blocks: no CPU" "fs reads the card" "reply with the same tag") s)
  'centre 'body 'bold)
(if (= s 1) (text 70 100 "blocked" 'centre 'small))
(if (= s 2) (text 250 100 "working" 'centre 'small))
(if (= s 3) (text 70 100 "wakes" 'centre 'small))
```

---

## Why a tag?

Why does the request need a tag? Because a client may have several
questions out at once. And other mail arrives in the meantime: keys,
pointer moves, window events.

So the client chooses a number for each request. The server copies it
into the reply. The server does not count up, and does not choose its
own.

Then the client waits only for the reply with its own tag. Any other
mail stays queued, in order, to be read afterwards.

```figure
(define mail '("key" "pointer" "tag 7" "key"))
(still
  (for-range 0 4
    (lambda (i)
      (frame (+ 40 (* 62 i)) 90 56 30 'ink 1)
      (text (+ 68 (* 62 i)) 110 (list-ref mail i) 'centre 'small)))
  (text 160 76 "the editor's mailbox" 'centre 'small))
(if (>= (said) 1) (text 160 50 "request tag 7: reply tag 7" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (frame 162 87 62 36 'warm 3)
    (text 160 150 "taken: the reply with tag 7" 'centre 'small 'bold)
    (text 160 172 "the rest wait, in order" 'centre 'small)))
```

---

## Straight across

On Zeitlos, when a process sends a message and then blocks, the kernel
gives the CPU straight to the process it just sent to. That is the one
that can now do useful work.

When the server replies and blocks to wait for the next request, the
CPU goes straight back to the client.

So a request to fs takes a round trip of about 1 to 2 milliseconds
when the machine is idle. Before this hand-off, the answer waited a
whole round of the other processes, and with one busy program running
a request cost about 8 milliseconds instead of about 2.

```figure
(define ph (/ (modulo (seconds) 2) 2))
(still
  (sy2-box 20 60 90 40 "editor" #f)
  (sy2-box 210 60 90 40 "fs" #f))
(if (< ph 0.5)
  (circle (lerp 114 206 (* 2 ph)) 72 4 'warm)
  (circle (lerp 206 114 (- (* 2 ph) 1)) 88 4 'ink))
(if (>= (said) 0) (text 160 130 "send, block: the CPU goes to fs" 'centre 'small))
(if (>= (said) 1) (text 160 152 "reply, block: the CPU comes back" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 185 "idle: about 1-2 ms a round trip" 'centre 'small 'bold)
    (text 160 205 "without the hand-off: about 8 ms" 'centre 'small)))
```

---

## Big requests

Every request pays for a round trip, however little it asks. So it
pays to ask for a lot at once.

fs answers a read with up to 32 kilobytes. Opening a file also returns
its size, so the client knows at once how much to ask for.

So reading a 100 kilobyte file whole is an open, then four reads of
up to 32 kilobytes, then a close: six round trips in all.

```figure
(still
  (frame 30 70 260 30 'ink 1.5)
  (text 160 58 "a 100 KB file" 'centre 'small 'bold))
(if (>= (said) 1)
  (for-range 0 4
    (lambda (i)
      (let ((w (if (< i 3) 80 10)))
        (rect (+ 31 (* 80 i)) 71 (- w 2) 28 (if (= 0 (modulo i 2)) 'grey 'accent))
        (text (+ 31 (* 80 i) (/ w 2)) 120 (if (< i 3) "32 KB" "4") 'centre 'tiny)))))
(if (>= (said) 2)
  (begin
    (text 160 160 "open, 4 reads, close" 'centre 'body)
    (text 160 185 "6 round trips" 'centre 'body 'bold)))
```

---

## When no reply comes

A server can crash before it answers. Then no reply will ever come.

So a client never waits for ever. Zeitlos's file client gives up after
15 seconds, or 120 for a slow job such as formatting a card, and
reports an error.

The program can then try again. By then the kernel has started fs
again: it does so a second after a crash.

```figure
(define t (modulo (seconds) 5))
(still
  (sy2-box 20 60 90 40 "client" #f)
  (frame 230 60 70 40 'ink 1))
(line 230 60 300 100 'bad 2)
(line 230 100 300 60 'bad 2)
(text 265 120 "fs crashed" 'centre 'small)
(if (>= (said) 1)
  (begin
    (frame 30 150 160 14 'ink 1)
    (rect 31 151 (* 158 (/ t 5)) 12 'grey)
    (text 110 184 "wait: up to 15 s" 'centre 'small)))
(if (>= (said) 2) (text 160 212 "then an error: try again" 'centre 'small 'bold))
```

---

## The usual slips

A common slip is to swap the names. The client is the one that asks.
The server is the one that does the work.

Another is to think the server makes up a new tag for its reply. It
copies the request's tag, so tag 12 comes back as tag 12.

And a client waiting for a reply should block, not loop asking its
mailbox. Blocked, it costs the CPU nothing.

```figure
(text 160 44 "asks: client    works: server" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 160 90 "request tag 12: reply tag 13?" 'centre 'small)
    (line 60 86 260 86 'bad 2)
    (text 160 114 "the tag is copied: 12" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 170 "waiting? block, do not loop" 'centre 'body 'bold))
```

---

## In short

A client sends a server a request with a tag, and blocks.

The server does the work and replies with the same tag. The client
takes that reply, and leaves its other mail in order.

On Zeitlos the CPU passes straight from client to server and back,
and a client gives up after a time limit if no reply comes.

Next, the practice: clients, servers and tags.

```figure
(define ph (/ (modulo (seconds) 3) 3))
(still
  (sy2-box 20 60 90 40 "client" #f)
  (sy2-box 210 60 90 40 "server" #f)
  (arrow 112 72 208 72 'ink 1)
  (arrow 208 92 112 92 'ink 1)
  (text 160 66 "request, tag 7" 'centre 'tiny)
  (text 160 108 "reply, tag 7" 'centre 'tiny))
(if (< ph 0.5)
  (circle (lerp 114 206 (* 2 ph)) 72 4 'warm)
  (circle (lerp 206 114 (- (* 2 ph) 1)) 92 4 'warm))
(if (>= (said) 2) (text 160 170 "straight across, both ways" 'centre 'small 'bold))
```

```sources
(source "Zeitlos docs: fs_driver.md, What fs serves; The protocol")
(source "Zeitlos docs: kernel.md, The scheduler (the hand-off)")
```
