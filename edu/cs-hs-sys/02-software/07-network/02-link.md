# The link layer

```lesson
(objective "Describe how Ethernet frames reach a neighbor by MAC address, and the network hardware Zeitlos uses.")
(standards "3A-NI-04")
(minutes 20)
(keywords "MAC address" "network switch" "network interface")
```

The bottom layer moves a frame from one machine to a neighbor on the
same local network; this lesson is about how a frame finds the right
neighbor.

A **network interface** is the hardware that sends and receives frames
for a computer. Each Ethernet interface has a **MAC address**: a 48-bit
number, usually set at the factory, written as 6 bytes in hex, such as
`02:00:5e:10:00:01`. Every Ethernet frame carries the receiver's MAC
address, the sender's, the data, and a check to catch damage.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Communication: The Link Layer")
```

```check
(number
  (ask "A MAC address is 48 bits. How many hex digits does it take to write?")
  (answer 12) (from "48 / 4")
  (wrong-if 6 "6 is the number of bytes. Each byte is two hex digits.")
  (wrong-if 48 "That is one digit per bit. Each hex digit stands for 4 bits.")
  (hint "Each hex digit is 4 bits."))
```

---

## Switches

A **network switch** joins several cables and forwards each frame only
along the cable that leads to its receiver, by the receiver's MAC
address, once it has learned which cable that is. The other machines
never see it. (A frame for everyone, a broadcast, goes along every
cable.) Wi-Fi does the same job by
radio. Choose a receiver for A's frame and see which cable carries it.

```figure
(define d (choice 'to '("to B" "to C" "to D") "Frame for"))
(sy2-box 120 100 80 40 "switch" #t)
(sy2-box 20 20 60 30 "A" #f)
(sy2-box 240 20 60 30 "B" (= d 0))
(sy2-box 20 190 60 30 "C" (= d 1))
(sy2-box 240 190 60 30 "D" (= d 2))
(line 80 35 120 100 'ink 1)
(line 240 35 200 100 'ink (if (= d 0) 3 1))
(line 80 205 120 140 'ink (if (= d 1) 3 1))
(line 240 205 200 140 'ink (if (= d 2) 3 1))
(arrow 82 38 118 96 'ink 3)
(text 160 234 "A sends; one cable carries it on" 'centre 'tiny)
```

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Communication: The Link Layer")
```

```check
(choice
  (ask "A sends a frame to D through a switch. Which machines receive it?")
  (right "Only D")
  (wrong "B, C and D"
    "A switch forwards a frame only along the cable to its receiver. B and C never see it.")
  (wrong "Every machine on every network in the world"
    "A switch joins one local network. The frame goes only to D.")
  (hint "A switch reads the receiver's MAC address."))
```

---

## Zeitlos's interfaces

Zeitlos's network program, `net`, picks a driver at start-up, by what
the board has, so one program serves every board:

| Hardware | On |
|---|---|
| an SPI Ethernet chip, the ENC28J60 | a small plug-in board |
| an Ethernet circuit built in the FPGA | boards with an Ethernet connector |
| an ESP32 radio module, for Wi-Fi | some boards and plug-ins |
| a USB Ethernet adapter | any board with USB host |

With the Ethernet chip or the circuit in the FPGA, a frame that arrives
raises interrupt 8, and `net`, which was blocked, wakes to read it.

```sources
(source "Zeitlos docs: networking.md, Three MACs and an adapter, chosen at runtime; Receive interrupt")
```

```check
(choice
  (ask "Before the interrupt, net woke 732 times a second to look for frames. Why was that bad?")
  (right "A process that wakes so often takes a full share of the CPU from the program in front")
  (wrong "Because frames could only arrive once a second"
    "Frames can arrive at any time. The trouble was waking up all those times, nearly always for nothing.")
  (wrong "It was not bad: looking often is the fastest way"
    "With an interrupt, net is woken exactly when a frame comes, and costs nothing in between.")
  (hint "Remember busy-waiting."))
```

```sources
(source "Zeitlos docs: networking.md, Receive interrupt (What it replaced)")
```

---

## Time on the wire

At 100 megabits a second, each bit takes 10 nanoseconds. A full-size
frame of 1,518 bytes takes about 122 microseconds to send.

```check
(number
  (ask "How many bits is a frame of 1,518 bytes?")
  (answer 12144) (from "1518 * 8")
  (wrong-if 1518 "That is the bytes. Each byte is 8 bits.")
  (hint "Bytes times 8."))
```

```sources
(source "Zeitlos docs: networking.md, The RMII RX buffer holds four frames, not one")
```

---

## Practice

```check
(choice
  (ask "What does a switch read to decide where a frame goes?")
  (right "The receiver's MAC address")
  (wrong "The data inside the frame"
    "The data is for the receiver. The switch looks only at the address in the frame's header.")
  (wrong "The sender's name"
    "Frames carry addresses, not names. The receiver's MAC address decides the cable.")
  (hint "A link-layer address."))
```

```check
(text
  (ask "What is the 48-bit address of an Ethernet interface called? (two words)")
  (accept "MAC address")
  (accept "a MAC address")
  (accept "MAC")
  (hint "Its three letters stand for media access control."))
```

So: an Ethernet frame carries the receiver's and sender's MAC
addresses, a switch sends it only toward its receiver, and Zeitlos's
net drives whichever interface the board has.

# Lecture

## Next door

The bottom layer of the network has the shortest job. It moves a frame
from one machine to a neighbor on the same local network.

A local network might be the machines in one room, joined by cables or
by radio.

Getting a frame across the world is the job of the layers above. This
one only has to reach next door, and reach the right neighbor.

```figure
(define ph (/ (modulo (seconds) 2) 2))
(still
  (sy2-box 30 80 70 36 "A" #f)
  (sy2-box 220 80 70 36 "B" #f)
  (line 102 98 218 98 'ink 1.5))
(rect (lerp 104 196 ph) 92 18 12 'warm)
(text 160 70 "a frame" 'centre 'small)
(if (>= (said) 1) (text 160 150 "one local network" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 195 "only as far as next door" 'centre 'body 'bold))
```

---

## A name for each interface

The network interface is the hardware that sends and receives frames
for a computer.

Each Ethernet interface has a MAC address: a 48-bit number, usually set
at the factory.

It is written as 6 bytes in hex, with colons between them, such as
02:00:5e:10:00:01. Each byte is two hex digits.

```figure
(still (sy2-box 100 40 120 36 "interface" #t))
(if (>= (said) 1)
  (begin
    (text 160 110 "MAC address: 48 bits" 'centre 'body 'bold)
    (text 160 132 "set at the factory" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 175 "02:00:5e:10:00:01" 'centre 'big 'bold)
    (text 160 205 "6 bytes, 2 hex digits each" 'centre 'small)))
```

---

## Inside a frame

Every Ethernet frame carries four main parts.

First the receiver's MAC address, then the sender's.

Then the data, which is whatever the layer above wants to send.

And last, a check value, to catch damage on the way.

```figure
(define (part x w words)
  (frame x 90 w 34 'ink 1.5)
  (text (+ x (/ w 2)) 112 words 'centre 'small 'bold))
(still (text 160 60 "an Ethernet frame" 'centre 'small))
(if (>= (said) 1)
  (begin
    (part 30 54 "to")
    (part 84 54 "from")))
(if (>= (said) 2) (part 138 112 "data"))
(if (>= (said) 3) (part 250 40 "check"))
(if (>= (said) 1) (text 84 150 "MAC addresses" 'centre 'small))
```

---

## Catching damage

On the way, a bit can be flipped by electrical noise. So the sender
works out the check value from all the bits of the frame, and puts it
at the end.

The receiver works out the same value from the bits that arrived. If
the two agree, the frame is kept. If they differ, the frame was
damaged, and it is thrown away.

A layer above can then notice that something went missing, and ask
again.

```figure
(define bad (= 1 (modulo (floor (/ (seconds) 2.5)) 2)))
(still
  (frame 40 60 240 30 'ink 1.5)
  (line 240 60 240 90 'ink 1.5)
  (text 140 80 "to, from, data" 'centre 'small)
  (text 260 80 "check" 'centre 'small))
(if (>= (said) 1)
  (begin
    (if bad (rect 120 64 12 22 'bad))
    (text 160 130 (if bad "values differ" "values agree") 'centre 'body 'bold)
    (text 160 155 (if bad "thrown away" "kept") 'centre 'small)))
(if (>= (said) 2) (text 160 200 "a layer above can ask again" 'centre 'small))
```

---

## Switches

Several machines are usually joined by a network switch. It joins
several cables.

The switch reads each frame's receiver address, and forwards the frame
only along the cable that leads to that receiver.

The other machines never see it. Wi-Fi does the same job by radio.

```figure
(define d (if (>= (said) 1) (modulo (floor (/ (seconds) 2)) 3) -1))
(still
  (sy2-box 120 95 80 40 "switch" #t)
  (sy2-box 20 40 60 30 "A" #f)
  (line 80 55 120 100 'ink 1))
(sy2-box 240 40 60 30 "B" (= d 0))
(sy2-box 20 160 60 30 "C" (= d 1))
(sy2-box 240 160 60 30 "D" (= d 2))
(line 240 55 200 100 'ink (if (= d 0) 3 1))
(line 80 175 120 130 'ink (if (= d 1) 3 1))
(line 240 175 200 130 'ink (if (= d 2) 3 1))
(if (>= (said) 1) (arrow 82 58 116 96 'ink 3))
(if (>= (said) 1)
  (text 160 212 (string-append "A to " (list-ref '("B" "C" "D") (max 0 d)) ": one cable") 'centre 'small 'bold))
```

---

## How a switch learns

How does a switch know which cable leads where? It learns.

Every frame carries its sender's address. So when a frame from A comes
in on cable 1, the switch notes: A is on cable 1.

Until it has learned where a receiver is, it sends the frame along
every cable. And a frame meant for everyone, a broadcast, always goes
along every cable. Its receiver address is all ones: ff:ff:ff:ff:ff:ff.

```figure
(still
  (text 160 40 "the switch's notes" 'centre 'small 'bold)
  (frame 80 50 160 80 'ink 1.5))
(if (>= (said) 1)
  (begin
    (text 100 76 "A: cable 1" 'left 'body)
    (if (>= (seconds) 2) (text 100 100 "C: cable 3" 'left 'body))))
(if (>= (said) 2)
  (begin
    (text 160 160 "not known yet: every cable" 'centre 'small)
    (text 160 185 "broadcast: every cable" 'centre 'small)
    (text 160 208 "ff:ff:ff:ff:ff:ff" 'centre 'body 'bold)))
```

---

## Zeitlos's interfaces

On Zeitlos, the network program is called net. When it starts, it picks
a driver by what the board has, so one program serves every board.

It can drive a small Ethernet chip on a plug-in board, the ENC28J60. It
can drive an Ethernet circuit built in the FPGA, on boards with an
Ethernet connector.

It can also drive an ESP32 radio module for Wi-Fi, or a USB Ethernet
adapter on any board with USB host.

```figure
(define k (if (>= (said) 1) (modulo (floor (/ (seconds) 1.2)) 4) -1))
(still
  (sy2-box 110 36 100 32 "net" #t)
  (line 160 70 160 84 'ink 1.5)
  (line 75 84 245 84 'ink 1.5))
(sy2-box 20 96 130 30 "ENC28J60 chip" (= k 0))
(sy2-box 170 96 130 30 "FPGA Ethernet" (= k 1))
(if (>= (said) 2)
  (begin
    (sy2-box 20 140 130 30 "ESP32 Wi-Fi" (= k 2))
    (sy2-box 170 140 130 30 "USB Ethernet" (= k 3))))
(text 160 205 "chosen at start-up" 'centre 'small 'bold)
```

---

## Woken by an interrupt

With the Ethernet chip, or the circuit in the FPGA, a frame that arrives
raises interrupt 8.

Until then, net is blocked, using no CPU time. The interrupt wakes it,
and it reads the frame.

Before this, net woke up many times a second to look for frames, nearly
always for nothing. Like the editor that kept checking for keys, that
wasted the CPU.

```figure
(define t (modulo (seconds) 4))
(define up (and (>= (said) 1) (>= t 2)))
(sy2-box 110 60 100 36 (if up "net: ready" "net: blocked") up)
(rect (lerp 20 100 (min 1 (/ t 2))) 74 16 10 'warm)
(text 50 60 "a frame" 'centre 'small)
(if (>= (said) 0) (text 160 130 "interrupt 8" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (text 160 170 "before: woke to look, again and again" 'centre 'small)
    (line 34 166 286 166 'bad 2)
    (text 160 200 "now: woken only when needed" 'centre 'small 'bold)))
```

---

## Time on the wire

On a network of 100 megabits a second, each bit takes 10 nanoseconds:
ten billionths of a second.

A full-size frame is 1,518 bytes, a little over 12,000 bits. It takes a
little more than a ten-thousandth of a second to send.

That is fast, but a CPU at 48 megahertz runs thousands of cycles in
that time. So the frames must be read promptly, before more arrive.

```figure
(define ph (/ (modulo (seconds) 3) 3))
(still
  (frame 30 60 260 20 'ink 1)
  (text 160 48 "100 megabits a second" 'centre 'small 'bold))
(rect 31 61 (* 258 ph) 18 'grey)
(text 160 110 "1 bit: 10 nanoseconds" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 160 145 "1,518 bytes: over 12,000 bits" 'centre 'small)
    (text 160 168 "a little over 0.1 milliseconds" 'centre 'small 'bold)))
(if (>= (said) 2) (text 160 205 "read promptly" 'centre 'body 'bold))
```

```sources
(source "Zeitlos docs: networking.md, The RMII RX buffer holds four frames, not one")
```

---

## In short

The link layer moves a frame to a neighbor on the same local network.

Each frame carries the receiver's and the sender's MAC addresses, the
data, and a check. A switch sends it only toward its receiver.

On Zeitlos, net picks whichever interface the board has, and an
interrupt wakes it when a frame arrives.

Next, the practice: MAC addresses and switches.

```figure
(define (part x w words)
  (frame x 70 w 34 'ink 1.5)
  (text (+ x (/ w 2)) 92 words 'centre 'small 'bold))
(part 30 54 "to")
(part 84 54 "from")
(part 138 112 "data")
(part 250 40 "check")
(if (>= (said) 1) (text 160 150 "switch: only toward the receiver" 'centre 'small))
(if (>= (said) 2) (text 160 190 "Zeitlos: net, woken by interrupt 8" 'centre 'small 'bold))
```
