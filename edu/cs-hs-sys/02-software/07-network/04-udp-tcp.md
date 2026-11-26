# UDP, TCP and ports

```lesson
(objective "Compare UDP and TCP and explain how ports pick the program a packet is for.")
(standards "3A-NI-04")
(minutes 25)
(keywords "datagram" "acknowledgment" "port number")
```

IP gets a packet to the right computer, if it can; the transport layer
gets it to the right program, and decides what to do about packets that
go missing.

IP delivers on a best-effort basis: packets may arrive out of order,
twice, or not at all. UDP adds almost nothing to that. It sends single
messages, called **datagrams**, with no promise that they arrive. It is
simple and quick, and suits uses where a lost message does not matter
or will simply be asked for again: looking up a name, setting the
clock, live sound.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Communication: Transport: TCP and UDP")
(source "RFC 768, User Datagram Protocol")
```

```check
(choice
  (ask "A program sends 10 UDP datagrams and 1 is lost on the way. What does UDP do about it?")
  (right "Nothing: UDP makes no promise that datagrams arrive")
  (wrong "It sends the lost one again"
    "That is what TCP does. UDP sends each datagram once and forgets it.")
  (wrong "It stops the other 9 as well"
    "Each datagram travels on its own. The 9 others arrive as usual.")
  (hint "UDP: no guarantees."))
```

---

## TCP

TCP builds a reliable, ordered stream of bytes on top of packets that
may be lost. It numbers every byte it sends. The receiver sends back an
**acknowledgment**, a message saying which bytes it has received, and
the sender sends again anything not acknowledged in time. To the two
programs, a TCP connection behaves like a pair of pipes, one each way:
every byte comes out, in order.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Communication: Transport: TCP and UDP")
(source "RFC 793, Transmission Control Protocol")
```

```check
(choice
  (ask "Which suits a file download, where every byte must arrive in order?")
  (right "TCP")
  (wrong "UDP"
    "UDP gives no promise that data arrives, or in what order. A file needs every byte, in order: TCP.")
  (hint "Which one sends again what was lost?"))
```

---

## Ports

One computer runs many programs that use the network. Both TCP and UDP
carry a **port number**, 16 bits in each header, that names the program
a packet is for. A web server listens on port 80 or 443, an SSH server
on 22, telnet on 23, and DNS on 53. A TCP connection is named by four
numbers: the two IP addresses and the two port numbers.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Communication: Transport: TCP and UDP")
(source "Zeitlos docs: networking.md, Three session types, one subject (telnet, port 23)")
(source "RFC 1035, Domain Names: Implementation and Specification (port 53)")
```

```check
(number
  (ask "A port number is 16 bits. What is the largest port number?")
  (answer 65535) (from "2^16 - 1")
  (wrong-if 65536 "16 bits make 65,536 values, but the first is 0. So the largest is 65,535.")
  (wrong-if 16 "16 is the number of bits, not the largest value.")
  (hint "2 to the power 16, minus 1."))
```

---

## TCP on Zeitlos

Zeitlos's `net` holds at most 8 TCP connections at once, for the whole
system, and keeps 2 of them free for connections it makes itself. It
sends up to 5 packets before it must wait for an acknowledgment, and
sends again after half a second without one, waiting twice as long each
time after.

It does not keep packets that arrive out of order: when one is lost,
every packet behind it is thrown away and sent again. The docs name
this as the biggest limit on speed: measured on a board, a big download
ran at about 11 KB a second, about 1% of its 10-megabit link.

```sources
(source "Zeitlos docs: networking.md, Connections; Sending; Known limits")
```

```check
(number
  (ask "A 258 KB page takes about 23 seconds. About how many KB a second is that? Round to the nearest whole number.")
  (answer 11) (within 0.5) (from "258 / 23")
  (wrong-if 23 "That is the time. Divide the size by the time.")
  (hint "258 / 23."))
```

---

## Practice

```check
(choice
  (ask "Two programs on one computer both receive data from the network. How does the computer know which data is whose?")
  (right "By the port number in each packet")
  (wrong "By the IP address"
    "Both programs are on the same computer, with the same IP address. The port number tells them apart.")
  (wrong "By the MAC address"
    "The MAC address only gets the frame to the computer's interface. Ports pick the program.")
  (hint "Which number names the program?"))
```

```check
(text
  (ask "What is a single UDP message called?")
  (accept "datagram")
  (accept "a datagram")
  (hint "UDP: User ___ Protocol."))
```

So: UDP sends datagrams with no promises; TCP numbers, acknowledges and
resends to give a reliable stream; port numbers pick the program; and
Zeitlos's net holds up to 8 TCP connections.
