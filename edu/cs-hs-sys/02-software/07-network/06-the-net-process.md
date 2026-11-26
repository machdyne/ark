# The network as a program

```lesson
(objective "Describe Zeitlos's whole network stack as one process that other programs ask by message.")
(standards "3A-NI-04" "3A-CS-02")
(minutes 20)
(keywords "network stack" "socket")
```

On most systems the network lives inside the kernel; on Zeitlos it is a
single program, and every other program reaches the network by asking
it.

The software of all the layers together is the **network stack**.
Zeitlos's is one process, `net`: the drivers for the network hardware,
ARP, IP, UDP, DHCP, DNS, a time client, TCP, and the services built on
them, such as telnet, SSH and file transfer. As a driver, it is started
again if it crashes, like `fs`.

```sources
(source "Zeitlos docs: networking.md, Networking (introduction)")
(source "Zeitlos docs: kernel.md, The kernel (introduction)")
```

```check
(choice
  (ask "Which layers of the network stack run inside Zeitlos's net process?")
  (right "All of them, from the hardware driver up to TCP and its services")
  (wrong "Only TCP; the kernel does IP and Ethernet"
    "The Zeitlos kernel does not hold the network stack. net holds all of it, from the driver up.")
  (wrong "None: each app has its own copy of the stack"
    "There is one net, and every app asks it.")
  (hint "One process holds the stack."))
```

---

## Sockets

A **socket** is one end of a network connection, as a program sees it:
the program writes bytes in and reads bytes out. A Zeitlos app does not
open a socket itself. It asks `net` by message to connect to an IP
address and port, and then sends and receives the bytes as messages,
through `net`, which carries them over TCP. `net` holds up to 2 such
sockets at once: the browser can load a page while the chat program
`irc` stays connected for hours.

```sources
(source "Zeitlos docs: networking.md, Raw TCP sockets; Three session types, one subject; More than one socket")
```

```check
(number
  (ask "net has 2 socket places. The browser and irc each hold one. How many more programs can open a socket now?")
  (answer 0) (from "2 - 2")
  (wrong-if 1 "Both places are taken. A third program is told every socket is in use.")
  (hint "2 places, 2 in use."))
```

---

## Each layer leaves the bytes alone

Telnet, the old remote terminal protocol, doubles every byte with the
value `0xFF` that it sends, as its rules require. The browser's TLS
traffic is encrypted, so about 1 byte in 256 is `0xFF`, and doubling
them would wreck it. So `net`'s sockets are telnet's design with the
doubling taken out: a socket carries the bytes exactly as given.

```sources
(source "Zeitlos docs: networking.md, Why it is not telnet with a port number")
```

```check
(number
  (ask "In random bytes, about 1 in 256 is 0xFF. About how many 0xFF bytes are in 2,560 random bytes?")
  (answer 10) (from "2560 / 256")
  (wrong-if 256 "256 is how many bytes hold one 0xFF on average. Divide the total by it.")
  (hint "2,560 / 256."))
```

---

## Small enough for every board

`net` is a core app, in flash, and must fit a board with 1 MB of memory.
So the web's own protocols, HTTP and the encryption TLS, live in the
browser, `web`, not in `net`: together they are about 90 KB that no
other program would use.

Moving data costs messages: a page moved in 1,024-byte pieces took
about 250 messages, and in 4,096-byte pieces about 63, which cut one
measured download from 28.1 to 18.3 seconds.

```sources
(source "Zeitlos docs: networking.md, Raw TCP sockets; Cost per segment")
```

```check
(number
  (ask "Pieces grew from 1,024 bytes to 4,096 bytes. How many times fewer messages does the same page need?")
  (answer 4) (from "4096 / 1024")
  (wrong-if 3072 "That is the difference in bytes. The number of messages falls by the ratio of the sizes.")
  (hint "4,096 / 1,024."))
```

---

## Practice

```check
(choice
  (ask "Why does the browser, not net, carry HTTP and TLS?")
  (right "net must stay small enough for a 1 MB board, and only the browser needs them")
  (wrong "Because net cannot use TCP"
    "net is what carries TCP. It just does not need the web's own protocols on top of it.")
  (wrong "Because HTTP is a link-layer protocol"
    "HTTP is an application protocol. That is exactly why it can live in the application, the browser.")
  (hint "Who else would use 90 KB of web code?"))
```

```check
(text
  (ask "What is one end of a network connection, as a program sees it, called?")
  (accept "socket")
  (accept "a socket")
  (hint "A program plugs into it."))
```

So: Zeitlos's whole network stack is the net process; programs ask it
by message for names, connections and sockets, and it carries their
bytes unchanged.
