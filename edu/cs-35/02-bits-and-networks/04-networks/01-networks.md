# Networks

```lesson
(objective "Say what a network is, and that the Internet is a network of networks.")
(standards "1B-NI-04")
(minutes 15)
(keywords "network" "Internet")
```

Computers that are joined together can send messages to each other.

A **network** is a group of computers joined together so they can send
messages to each other. Phones, tablets and printers can be part of a
network too.

They can be joined by wires, or without wires, by radio. Often one box
joins them all. A home can have a small network. So can a school.

```figure
(define (dev x y s)
  (rect (- x 32) (- y 16) 64 32 'paper)
  (frame (- x 32) (- y 16) 64 32 'ink 2)
  (text x (+ y 5) s 'centre 'small 'bold))
(line 70 60 160 115 'ink 2)
(line 250 60 160 115 'ink 2)
(line 70 170 160 115 'ink 2)
(line 250 170 160 115 'ink 2)
(rect 115 100 90 30 'paper)
(frame 115 100 90 30 'ink 2)
(text 160 119 "joins them" 'centre 'small)
(dev 70 60 "laptop")
(dev 250 60 "tablet")
(dev 70 170 "phone")
(dev 250 170 "printer")
(caption "a small network at home")
```

```sources
(source "Timeless Computing (Zeitlos docs, tc.md), Communication")
```

```check
(choice
  (ask "Which of these is a network?")
  (right "The computers in a school, joined so they can send each other messages")
  (wrong "One laptop on a table, not joined to anything"
    "A network needs computers joined together. One laptop on its own has nothing to send messages to.")
  (wrong "A box of new computers, still packed"
    "Computers side by side are not a network yet. They must be joined, by wires or by radio, to send messages.")
  (hint "A network is about being joined."))
```

---

## A network of networks

Networks can be joined to other networks. The **Internet** is many
networks all over the world, joined together. It is a network of
networks.

Your home network joins the Internet. So does your school's network. So
a message from your home can reach a school far away.

```figure
(define (net cx cy s)
  (ring cx cy 38 'ink 1.5)
  (circle (- cx 14) (- cy 8) 7 'ink)
  (circle (+ cx 14) (- cy 8) 7 'ink)
  (circle cx (+ cy 12) 7 'ink)
  (text cx (+ cy 54) s 'centre 'small 'bold))
(line 70 70 250 70 'grey 3)
(line 70 70 160 160 'grey 3)
(line 250 70 160 160 'grey 3)
(net 70 70 "home")
(net 250 70 "school")
(net 160 160 "library")
(caption "three networks, joined: a tiny piece of the Internet")
```

```sources
(source "Timeless Computing (Zeitlos docs, tc.md), Communication: IP: Addresses and Routing")
```

```check
(choice
  (ask "What is the Internet?")
  (right "Many networks around the world, joined together")
  (wrong "One very big computer"
    "No one computer holds the Internet. It is made of many networks, each with many computers, all joined.")
  (wrong "The wires inside one computer"
    "Those wires are inside a single computer. The Internet joins whole networks to each other, all over the world.")
  (hint "Think of the figure: networks joined to networks."))
```

---

## How messages travel

A message travels as bits. On a wire, the bits travel as electricity.
In a glass cable, they travel as flashes of light. Without wires, they
travel as radio waves.

```check
(choice
  (ask "A tablet sends a message with no wire at all. How do the bits travel?")
  (right "As radio waves")
  (wrong "They cannot: a message always needs a wire"
    "Networks can work without wires. The bits travel through the air as radio waves.")
  (wrong "As sound"
    "We cannot hear a tablet send a message. Without wires, the bits travel as radio waves.")
  (hint "How does a network work without wires?"))
```

---

## Practice

```check
(choice
  (several)
  (ask "Which of these can be part of a network? Choose every one.")
  (right "A laptop")
  (right "A phone")
  (right "A printer")
  (wrong "A paper book"
    "A paper book cannot send or receive messages, so it cannot join a network.")
  (hint "Which of them can send or receive messages?"))
```

---

```check
(choice
  (ask "Kim's home network and her grandpa's home network are in two different countries. How can Kim send him a message?")
  (right "Both networks are joined to the Internet")
  (wrong "She cannot: networks only work in one house"
    "One network may be in one house, but the Internet joins networks all over the world.")
  (wrong "Her computer must be joined by its own wire to his"
    "No wire goes all the way from Kim to her grandpa. Her message goes through the Internet, from network to network.")
  (hint "What joins networks all over the world?"))
```

So: a network joins computers so they can send messages, and the
Internet joins networks all over the world.

# Lecture

## Joined together

Here are two computers. On their own, they cannot talk to each other.

Now join them. One can send a message, and the other gets it.

Computers joined together so they can send messages are called a network.

```figure
(define (pc x y s)
  (rect (- x 32) (- y 20) 64 40 'paper)
  (frame (- x 32) (- y 20) 64 40 'ink 2)
  (text x (+ y 5) s 'centre 'small 'bold))
(if (>= (said) 1) (line 92 100 228 100 'ink 2))
(pc 60 100 "Ana")
(pc 260 100 "Ben")
(define f (clamp (/ (modulo (seconds) 3) 2) 0 1))
(if (>= (said) 1) (cs2-packet (lerp 100 220 f) 80 "hi"))
(if (>= (said) 2) (text 160 190 "a network" 'centre 'big 'bold))
```

---

## A small network

A network is not only computers. Phones, tablets and printers can be part of one too.

Often one box joins them all. A home can have a small network like this. So can a school.

```figure
(define (dev x y s)
  (rect (- x 32) (- y 16) 64 32 'paper)
  (frame (- x 32) (- y 16) 64 32 'ink 2)
  (text x (+ y 5) s 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (line 70 60 160 115 'ink 2)
    (line 250 60 160 115 'ink 2)
    (line 70 170 160 115 'ink 2)
    (line 250 170 160 115 'ink 2)
    (rect 115 100 90 30 'paper)
    (frame 115 100 90 30 'ink 2)
    (text 160 119 "joins them" 'centre 'small)))
(dev 70 60 "laptop")
(dev 250 60 "tablet")
(dev 70 170 "phone")
(dev 250 170 "printer")
(if (>= (said) 1) (text 160 226 "a small network at home" 'centre 'small))
```

---

## Wires or radio

How are they joined? Some are joined by wires.

Others have no wires at all. They send their messages by radio, through the air.

Both ways make a network. What matters is that they can send messages.

```figure
(still
  (frame 30 90 64 40 'ink 2)
  (text 62 115 "laptop" 'centre 'small 'bold)
  (frame 128 95 64 30 'ink 2)
  (text 160 115 "box" 'centre 'small 'bold)
  (frame 226 90 64 40 'ink 2)
  (text 258 115 "tablet" 'centre 'small 'bold))
(line 94 110 128 110 'ink 2)
(text 111 150 "wire" 'centre 'small)
(define r (+ 8 (* 8 (modulo (floor (* 3 (seconds))) 3))))
(if (>= (said) 1)
  (begin
    (arc 192 110 r 0 40 'ink 1.5)
    (arc 192 110 r 320 360 'ink 1.5)
    (arc 226 110 r 140 220 'ink 1.5)
    (text 209 150 "radio" 'centre 'small)))
(if (>= (said) 2) (text 160 200 "both ways: a network" 'centre 'body 'bold))
```

---

## Not a network yet

Here is a common mistake. Some people think computers side by side make a network.

But a box of new computers, still packed, is not a network. Neither is one laptop on its own.

They must be joined, by wires or by radio. A network is about being joined.

```figure
(define (pc x y)
  (frame (- x 24) (- y 16) 48 32 'ink 2))
(pc 70 80)
(pc 130 80)
(pc 190 80)
(pc 250 80)
(if (= (said) 0) (text 160 150 "side by side ..." 'centre 'body))
(if (= (said) 1) (text 160 150 "not joined: not a network" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (line 94 80 106 80 'ink 2)
    (line 154 80 166 80 'ink 2)
    (line 214 80 226 80 'ink 2)
    (text 160 150 "joined: a network" 'centre 'body 'bold)))
```

---

## A network of networks

Networks can be joined to other networks.

Your home network can be joined to a school's network, and to a library's network.

The Internet is many networks all over the world, joined together. It is a network of networks.

```figure
(define (net cx cy s)
  (ring cx cy 38 'ink 1.5)
  (circle (- cx 14) (- cy 8) 7 'ink)
  (circle (+ cx 14) (- cy 8) 7 'ink)
  (circle cx (+ cy 12) 7 'ink)
  (text cx (+ cy 54) s 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (line 70 70 250 70 'grey 3)
    (line 70 70 160 160 'grey 3)
    (line 250 70 160 160 'grey 3)))
(net 70 70 "home")
(if (>= (said) 1)
  (begin
    (net 250 70 "school")
    (net 160 160 "library")))
(if (>= (said) 2) (text 160 20 "a network of networks" 'centre 'body 'bold))
```

---

## Not one big computer

Some people think the Internet is one very big computer. It is not.

No one computer holds the Internet. It is made of many networks. Each network has many computers, and they are all joined.

```figure
(define (net cx cy)
  (ring cx cy 26 'ink 1.5)
  (circle (- cx 9) (- cy 5) 5 'ink)
  (circle (+ cx 9) (- cy 5) 5 'ink)
  (circle cx (+ cy 8) 5 'ink))
(define pts '(50 60 140 40 250 60 80 160 180 140 270 170))
(still
  (line 50 60 140 40 'grey 2) (line 140 40 250 60 'grey 2)
  (line 50 60 80 160 'grey 2) (line 140 40 180 140 'grey 2)
  (line 250 60 270 170 'grey 2) (line 80 160 180 140 'grey 2)
  (line 180 140 270 170 'grey 2))
(for-range 0 6 (lambda (i) (net (list-ref pts (* 2 i)) (list-ref pts (+ 1 (* 2 i))))))
(if (= (said) 0) (text 160 224 "one big computer? no" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 224 "many networks, all joined" 'centre 'body 'bold))
```

---

## How messages travel

A message travels as bits, the 1s and 0s you met before.

On a wire, the bits travel as electricity.

In a cable made of glass, they travel as flashes of light.

And without wires, they travel as radio waves.

```figure
(define s (seconds))
(if (>= (said) 1)
  (begin
    (line 40 60 280 60 'ink 2)
    (for-range 0 6 (lambda (i) (dot (+ 40 (modulo (+ (* 40 i) (* 60 s)) 240)) 60 'ink)))
    (text 160 84 "wire: electricity" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (frame 40 112 240 10 'ink 1)
    (if (= 0 (modulo (floor (* 4 s)) 2)) (rect (+ 40 (* 40 (modulo (floor (* 4 s)) 6))) 113 30 8 'ink))
    (text 160 140 "glass: flashes of light" 'centre 'small)))
(if (>= (said) 3)
  (begin
    (for-range 0 3
      (lambda (i)
        (let ((r (+ 10 (* 14 i) (* 6 (modulo (floor (* 3 s)) 3)))))
          (arc 60 185 r 0 30 'ink 1.5)
          (arc 60 185 r 330 360 'ink 1.5))))
    (text 200 190 "air: radio waves" 'centre 'small)))
(if (= (said) 0) (text 160 120 "1 0 1 1 0" 'centre 'big 'bold))
```

---

## An example, slowly

Let's follow one message. Kim is at home. Her grandpa lives in another country.

Kim sends a message from her laptop. First it goes to her home network.

Her home network is joined to the Internet. So the message goes on, from network to network.

At last it reaches her grandpa's home network, and then his computer. No single wire goes all the way!

```figure
(still (cs2-net #f))
(define t (if (>= (said) 1) (if (>= (said) 2) (if (>= (said) 3) 4 (min 3 (+ 1 (modulo (seconds) 3)))) (min 1 (modulo (seconds) 2))) 0))
(define p (cs2-hop '(0 1 2 4 5) t))
(cs2-packet (car p) (- (cadr p) 26) "hi")
(text 30 160 "Kim" 'centre 'small)
(text 290 160 "Grandpa" 'centre 'small)
```

---

## In short

A network is a group of computers joined together, so they can send messages. Phones, tablets and printers can join in too.

They can be joined by wires, or by radio.

The Internet is a network of networks. It joins networks all over the world.

```figure
(still (text 160 40 "network: computers, joined" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 100 "by wire or by radio" 'centre 'body))
(if (>= (said) 2)
  (begin
    (text 160 160 "Internet:" 'centre 'big 'bold)
    (text 160 190 "a network of networks" 'centre 'body)))
```
