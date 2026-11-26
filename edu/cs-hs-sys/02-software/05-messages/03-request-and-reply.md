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
