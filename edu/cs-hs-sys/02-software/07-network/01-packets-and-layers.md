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

# Lecture

## One wire, many computers

Computers share wires and radio with many others. An office network
joins dozens of machines. A Wi-Fi network carries everyone's data
through the same air.

So no conversation can have a line to itself. If one computer sent a
huge file in one go, everyone else would have to wait until it was
done.

The answer is to take turns, in small pieces.

```figure
(define t (seconds))
(still
  (line 20 120 300 120 'ink 3)
  (for-range 0 5
    (lambda (i)
      (sy2-box (+ 20 (* 60 i)) 60 44 30 (string-append "PC" (fmt (+ i 1) 0)) #f)
      (line (+ 42 (* 60 i)) 90 (+ 42 (* 60 i)) 120 'ink 1.5))))
(if (>= (said) 1)
  (begin
    (rect (+ 20 (* 140 (modulo (/ t 4) 1))) 114 140 12 'grey)
    (text 160 160 "one huge file: everyone waits" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "take turns, in small pieces" 'centre 'body 'bold))
```

---

## Packets

The idea that made modern networks possible is this: cut every message
into packets.

A packet is a short block of data. In front of it is a header, which
gives its source, its destination, its length, and a check for damage.

Now packets from many conversations can share the same wire, taking
turns. Each one finds its own way, because it carries its own address.

```figure
(define t (seconds))
(still (line 10 130 310 130 'ink 3))
(if (>= (said) 1)
  (begin
    (frame 60 40 200 40 'ink 1.5)
    (rect 61 41 60 38 'grey)
    (rect 66 52 50 14 'paper)
    (text 91 63 "header" 'centre 'tiny)
    (text 190 64 "data" 'centre 'small)
    (text 160 100 "from, to, length, check" 'centre 'tiny)))
(if (>= (said) 2)
  (for-range 0 6
    (lambda (i)
      (let ((x (+ 10 (modulo (+ (* 40 t) (* 50 i)) 280))))
        (rect x 124 20 12 (if (= 0 (modulo i 2)) 'ink 'grey))))))
(if (>= (said) 2) (text 160 170 "two conversations, one wire" 'centre 'small))
```

---

## Protocols and layers

For this to work, both ends must agree on the rules. A protocol is a
set of rules that two computers follow to talk: what a packet looks
like, and what each side does when one arrives.

Network software is built in layers. Each layer uses the one below it,
and offers a simpler service to the one above.

There are four. At the top, the application layer: a service for the
user. Below it, transport, which delivers data to the right program.
Then network, which carries packets across networks. And at the
bottom, link, which moves them to a neighbor.

```figure
(define hi (if (>= (said) 2) (modulo (floor (/ (seconds) 1.5)) 4) -1))
(if (>= (said) 1)
  (sy2-stack 30 30 260 38 '("application: for the user" "transport: the right program" "network: across networks" "link: to a neighbor") hi))
(if (= (said) 0) (text 160 120 "a protocol: shared rules" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 205 "each uses the one below" 'centre 'small))
```

---

## Names in each layer

Each layer has its well-known protocols.

At the link layer, Ethernet joins machines on a local network by
cable, and Wi-Fi does it by radio. A packet at this layer is called a
frame.

At the network layer, IP, the Internet Protocol, carries packets from
network to network.

At the transport layer, TCP gives a program a reliable stream of bytes.
UDP sends single messages, with no guarantees.

And at the application layer: the web, SSH, and DNS, which turns names
such as example dot org into the numbers IP uses.

```figure
(define rows '(("application" "web, SSH, DNS") ("transport" "TCP, UDP") ("network" "IP") ("link" "Ethernet, Wi-Fi")))
(for-range 0 4
  (lambda (i)
    (let ((show (>= (said) (- 4 i))))
      (sy2-box 20 (+ 30 (* 44 i)) 120 36 (car (list-ref rows i)) show)
      (if show (text 160 (+ 53 (* 44 i)) (cadr (list-ref rows i)) 'left 'body 'bold)))))
```

---

## Why layers?

Why split the work this way? Because each layer can change on its own.

A web page travels to a laptop over Wi-Fi. Later, the same laptop is
plugged in by cable. What must the browser change?

Nothing. Only the link layer differs. The browser uses TCP, which works
the same over any link, and never sees the difference.

```figure
(define wifi (= 0 (modulo (floor (/ (seconds) 2)) 2)))
(sy2-stack 30 30 160 34 (list "browser" "TCP" "IP" (if wifi "Wi-Fi" "Ethernet")) (if (>= (said) 1) 3 -1))
(if (>= (said) 2)
  (begin
    (text 250 64 "same" 'centre 'small 'bold)
    (text 250 98 "same" 'centre 'small)
    (text 250 132 "same" 'centre 'small)
    (text 250 166 "changes" 'centre 'small 'bold)))
```

---

## Headers inside headers

Going down, each layer puts its own header in front of what the layer
above gave it.

The application hands over its data. TCP puts its header in front. IP
puts its header in front of that. And Ethernet adds the outermost one.
Now it is a frame.

It is like a letter in an envelope, inside a bigger envelope, inside a
parcel.

```figure
(define n (if (>= (said) 1) (+ 1 (min 3 (floor (/ (seconds) 1.5)))) 1))
(define lists '(("data") ("TCP" "data") ("IP" "TCP" "data") ("Ethernet" "IP" "TCP" "data")))
(sy2-nest 10 30 300 140 60 (list-ref lists (- n 1)) n)
(text 160 205 (list-ref '("the application's data" "TCP adds its header" "IP adds its header" "Ethernet adds its header: a frame") (- n 1)) 'centre 'small 'bold)
```

---

## Taking them off

At the other end, the frame comes up through the layers, and each one
takes its own header off.

The last header put on is the outermost, so it comes off first:
Ethernet, then IP, then TCP. What is left is the data, for the
application.

Each layer reads only its own header. Everything inside is just data
to it.

```figure
(define n (if (>= (said) 1) (- 4 (min 3 (floor (/ (seconds) 1.5)))) 4))
(define lists '(("data") ("TCP" "data") ("IP" "TCP" "data") ("Ethernet" "IP" "TCP" "data")))
(sy2-nest 10 30 300 140 60 (list-ref lists (- n 1)) n)
(text 160 205 (list-ref '("the data, for the application" "IP's header off" "Ethernet's header off" "a frame arrives") (- n 1)) 'centre 'small 'bold)
```

---

## What headers cost, slowly

Headers take bytes. An IP header is at least 20, a TCP header at least
20, and an Ethernet header 14.

Say an application sends 500 bytes over TCP. TCP adds 20: 520 bytes.

IP adds 20: 540. Ethernet adds 14: 554 bytes, of which 500 are data.

And an Ethernet frame carries at most 1,500 bytes after its own
header. A bigger message must be cut into several packets.

```figure
(text 160 40 "IP 20+   TCP 20+   Ethernet 14" 'centre 'small)
(define (bar y w label)
  (rect 20 y w 18 'grey)
  (frame 20 y w 18 'ink 1)
  (text (+ 26 w) (+ y 14) label 'left 'small))
(if (>= (said) 1) (bar 70 200 "500 data"))
(if (>= (said) 1) (bar 96 208 "520"))
(if (>= (said) 2) (begin (bar 122 216 "540") (bar 148 222 "554")))
(if (>= (said) 3) (text 160 205 "at most 1,500 after Ethernet's header" 'centre 'small 'bold))
```

---

## Not to save bytes

A common mistake is to think packets make a message smaller. They do
the opposite. Every packet adds headers, so the total gets slightly
bigger.

Another is to think a wire can only carry short messages. It can carry
any amount.

The gain from packets is sharing. Many senders take fair turns on the
same wire, and no one waits for a giant file to finish.

```figure
(define t (seconds))
(text 160 50 "smaller? no: headers add bytes" 'centre 'small)
(if (>= (said) 1) (text 160 85 "short only? no" 'centre 'small))
(if (>= (said) 2)
  (begin
    (line 10 150 310 150 'ink 3)
    (for-range 0 6
      (lambda (i)
        (let ((x (+ 10 (modulo (+ (* 40 t) (* 50 i)) 280))))
          (rect x 144 20 12 (if (= 0 (modulo i 3)) 'ink (if (= 1 (modulo i 3)) 'grey 'warm))))))
    (text 160 200 "the gain: sharing" 'centre 'body 'bold)))
```

---

## In short

Messages are cut into packets, each with a header, so that many
conversations can share the same wires.

Network software is built in four layers: application, transport,
network and link.

Going down, each layer wraps the data in its own header. Coming up,
each takes its own off.

Next, the practice: layers and the bytes they add.

```figure
(define n (+ 1 (modulo (floor (/ (seconds) 1.5)) 4)))
(define lists '(("data") ("TCP" "data") ("IP" "TCP" "data") ("Ethernet" "IP" "TCP" "data")))
(if (>= (said) 1)
  (sy2-nest 10 30 300 140 60 (list-ref lists (- n 1)) n))
(if (= (said) 0) (text 160 110 "packets share the wire" 'centre 'body 'bold))
```

```sources
(source "RFC 791, Internet Protocol (the header)")
(source "RFC 793, Transmission Control Protocol (the header)")
```
