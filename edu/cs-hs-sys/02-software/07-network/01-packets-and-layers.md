# Packets and layers

```lesson
(objective "Explain why messages are cut into packets and how layers each add a header.")
(standards "3A-NI-04")
(minutes 25)
(keywords "packet" "protocol" "layer (of a network)" "Ethernet" "IP" "TCP" "UDP" "frame (of a network)" "DNS")
```

Computers share wires and radio with many others, so no conversation can
have a line to itself; this lesson shows how they take turns, and how
the work of sending is shared out.

The idea that made modern networks possible is to cut every message
into **packets**: short blocks of data, each with a header that gives
its source, its destination, its length and a check for damage. Packets
from many conversations can then share the same wires, taking turns,
and each finds its own way.

A **protocol** is a set of rules that two computers follow to talk: what
a packet looks like and what each side does when one arrives.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Communication: Packets")
```

```check
(choice
  (ask "Why are messages cut into packets instead of sent whole?")
  (right "So that many conversations can share the same wires, taking turns")
  (wrong "Because wires can only carry short messages"
    "A wire can carry any amount of data. Packets let many senders share it fairly.")
  (wrong "To make each message smaller in total"
    "Every packet adds a header, so the total gets slightly bigger. The gain is sharing.")
  (hint "Think of one wire and many computers."))
```

---

## Layers

Network software is built in **layers**. Each layer uses the one below
it and offers a simpler service to the one above:

| Layer | Its job | Examples |
|---|---|---|
| application | a service for the user | the web, SSH, DNS |
| transport | deliver data to the right program | **TCP**, **UDP** |
| network | carry packets across networks | **IP** |
| link | move frames to a neighbor | **Ethernet**, Wi-Fi |

**Ethernet** joins machines on a local network by cable. **IP**, the
Internet Protocol, carries packets from network to network. **TCP**
gives a program a reliable stream of bytes; **UDP** sends single
messages with no guarantees. A packet at the link layer is called a
**frame**. **DNS**, the domain name system, turns names such as
`example.org` into the numbers IP uses.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Communication: Layers")
```

```check
(choice
  (ask "A web page travels over Wi-Fi to a laptop, and later over a cable. What must the browser change?")
  (right "Nothing: only the link layer differs, and the layers above do not see it")
  (wrong "It must be rewritten for each kind of link"
    "The point of layers is that each can change on its own. The browser uses TCP, which works the same over any link.")
  (wrong "The page itself must be sent in a different format"
    "The page is the same. Only the bottom layer, which moves frames to a neighbor, is different.")
  (hint "Which layer is Wi-Fi or a cable?"))
```

---

## Headers inside headers

Going down, each layer puts its own header in front of what the layer
above gave it. Coming up at the other end, each layer takes its header
off. Move the slider to wrap some data on its way down.

```figure
(define n (slider 'n 1 4 1 "Layers wrapped" 1))
(sy2-nest 10 40 300 140 60 (list-ref '(() ("data") ("TCP" "data") ("IP" "TCP" "data") ("Ethernet" "IP" "TCP" "data")) n) n)
(text 160 210 (list-ref '("" "the application's data" "TCP adds its header" "IP adds its header" "Ethernet adds its header: a frame") n) 'centre 'small 'bold)
(caption "Each layer wraps what the layer above gave it.")
```

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Communication: Layers")
```

```check
(choice
  (ask "A packet arrives at a computer. In what order are the headers taken off?")
  (keep-order)
  (right "Ethernet, then IP, then TCP")
  (wrong "TCP, then IP, then Ethernet"
    "That is the order they were put on. Coming up, the outermost header, the link layer's, comes off first.")
  (wrong "All at once, by the application"
    "Each layer removes only its own header and passes the rest up.")
  (hint "The last header put on is the outermost one."))
```

---

## What headers cost

Each header takes bytes: an IP header at least 20, a TCP header at
least 20, and an Ethernet header 14. An Ethernet frame carries at most
1,500 bytes after its own header.

```example
(example
  (problem "An application sends 100 bytes over TCP. How big is the Ethernet frame, without its check bytes at the end?")
  (step "TCP adds 20: 120 bytes.")
  (step "IP adds 20: 140 bytes.")
  (step "Ethernet adds 14: 154 bytes.")
  (answer "154 bytes, of which 100 are data."))
```

```sources
(source "RFC 791, Internet Protocol (the header)")
(source "RFC 793, Transmission Control Protocol (the header)")
(source "Zeitlos docs: networking.md, TFTP (1,514-byte frames, 1,500 bytes after the Ethernet header)")
```

```check
(number
  (ask "An application sends 1,000 bytes over TCP. How big is the Ethernet frame, without its check bytes?")
  (answer 1054) (from "1000 + 20 + 20 + 14")
  (wrong-if 1040 "That has the TCP and IP headers. Ethernet adds its own 14 bytes too.")
  (hint "1,000 + 20 + 20 + 14."))
```

---

## Practice

```check
(choice
  (several)
  (ask "Which are true of layers?")
  (right "Each layer adds its own header on the way down")
  (right "Each layer can change without the others changing")
  (wrong "Every layer reads every header"
    "Each layer reads only its own header. The rest is just data to it.")
  (hint "Two are true."))
```

```check
(text
  (ask "Which layer's job is to deliver data to the right program: application, transport, network or link?")
  (accept "transport")
  (accept "the transport layer")
  (accept "transport layer")
  (wrong-if "network" "The network layer carries packets between computers. Getting to the right program on a computer is the layer above.")
  (hint "TCP and UDP are this layer."))
```

So: data is cut into packets that share the wires, and each layer, from
the application down to the link, wraps the data in its own header.
