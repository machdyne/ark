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
