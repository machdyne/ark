# Packets

```lesson
(objective "Explain why a long message is cut into small packets before it is sent.")
(standards "1B-NI-04")
(minutes 20)
(keywords "packet")
```

A message on the Internet is cut into small pieces before it is sent.

A **packet** is one of those small pieces. The packets travel across
the network one by one. At the end, they are put back together into the
whole message.

Move the Size slider to put more or fewer letters in each packet.

```figure
(define msg "HELLO GRANDMA")
(define len (string-length msg))
(define n (slider 'n 2 6 3 "Size" 1))
(define np (ceiling (/ len n)))
(text 160 40 msg 'centre 'big 'bold)
(for-range 0 np
  (lambda (k)
    (let* ((a (* k n)) (b (min len (+ a n)))
           (col (modulo k 4)) (row (floor (/ k 4)))
           (x (+ 12 (* col 76))) (y (+ 70 (* row 46))))
      (frame x y 70 36 'ink 1.5)
      (text (+ x 6) (+ y 13) (fmt (+ k 1) 0) 'tiny)
      (text (+ x 35) (+ y 27) (substring msg a b) 'centre 'body 'bold))))
(caption (string-append (fmt len 0) " letters and spaces: " (fmt np 0) " packets"))
```

```sources
(source "Timeless Computing (Zeitlos docs, tc.md), Communication: Packets")
```

```check
(number
  (ask "A message has 12 letters. It is cut into packets of 3 letters each. How many packets is that?")
  (answer 4) (from "12 / 3")
  (wrong-if 3 "3 is the letters in each packet. Count the packets: 3, 6, 9, 12 letters.")
  (wrong-if 36 "That multiplies. The message is shared out into packets, so divide: 12 letters, 3 in each packet.")
  (hint "How many 3s make 12?"))
```

---

## Why cut it up?

Many computers share the same wires. They take turns to send.

Think of one huge message, like a long video. If it went in one piece,
everyone else would wait until it was done. In small packets, the turns
are short. Packets from many people can take turns on the same wire.

```check
(choice
  (ask "Why do small packets help when many computers share one wire?")
  (right "Each turn is short, so nobody waits for one huge message")
  (wrong "Small packets make the wire longer"
    "The wire stays the same. Packets help the computers share it, by taking short turns.")
  (wrong "Small packets need no electricity"
    "Every packet travels as bits, which need electricity, light or radio. Packets help by keeping each turn short.")
  (hint "Think of a line of people taking turns."))
```

---

## When something goes wrong

Sometimes a packet is lost or broken on the way. Then only that one
packet needs to be sent again, not the whole message.

```example
(example
  (problem "A photo is sent in 100 packets. Packet 37 is lost. What must be sent again?")
  (step "The other 99 packets arrived safely.")
  (step "Only the lost one is missing.")
  (answer "Only packet 37 is sent again."))
```

```example
(example
  (problem "A message is sent in 20 packets. Packets 4 and 9 are lost. How many packets must be sent again?")
  (step "18 packets arrived safely.")
  (step (number (ask "How many must be sent again?")
    (answer 2) (from "20 - 18")
    (wrong-if 20 "Only the lost packets must be sent again, not all 20.")))
  (answer "2 packets: 4 and 9."))
```

---

## Practice

```check
(number
  (ask "A message has 20 letters. Each packet holds 5 letters. How many packets are needed?")
  (answer 4) (from "20 / 5")
  (wrong-if 5 "5 is the letters in each packet. Count how many 5s make 20.")
  (wrong-if 100 "That multiplies. Share the 20 letters out, 5 in each packet.")
  (hint "5, 10, 15, 20: how many packets?"))
```

---

```check
(choice
  (ask "A long video is sent in one piece, not in packets. Part of it breaks on the way. What happens?")
  (right "The whole video must be sent again")
  (wrong "Only the broken part is sent again"
    "That is what packets allow. In one piece, there is no small part to send again, so the whole video goes again.")
  (wrong "Nothing: the video fixes itself"
    "Broken bits do not fix themselves. Something must be sent again: here, the whole video.")
  (hint "Without packets, what is the smallest thing that can be sent again?"))
```

So: a message is cut into small packets so that many computers can
share the wires, and only lost packets need to be sent again.

# Lecture

## Small pieces

In the last lesson, a message went across the Internet, from network to network. But it does not travel in one piece.

Before it is sent, the message is cut into small pieces.

Each small piece is called a packet. The packets travel one by one.

```figure
(define msg "HELLO GRANDMA")
(define (piece k) (substring msg (* 3 k) (min 13 (+ 3 (* 3 k)))))
(still (text 160 50 msg 'centre 'big 'bold))
(if (>= (said) 1)
  (for-range 0 5
    (lambda (k)
      (frame (+ 20 (* 56 k)) 80 48 30 'ink 1.5)
      (text (+ 44 (* 56 k)) 100 (piece k) 'centre 'body 'bold))))
(define t (modulo (seconds) 8))
(if (>= (said) 2)
  (for-range 0 5
    (lambda (k)
      (if (>= t (* 0.8 k))
          (cs2-packet (+ 40 (clamp (* 80 (- t (* 0.8 k))) 0 240)) 170 (piece k))))))
(if (>= (said) 2) (text 160 210 "packets, one by one" 'centre 'body))
```

---

## How many packets?

Here is a message: HELLO GRANDMA. It has 13 letters and spaces. The space counts too.

Say each packet holds 3. The first packet is H, E, L. The next is L, O and the space.

Then G, R, A. Then N, D, M. The last packet holds just one letter: the final A.

So this message needs 5 packets. The last one does not have to be full.

```figure
(define msg "HELLO GRANDMA")
(still
  (for-range 0 13
    (lambda (i)
      (if (= i 5)
          (dot (+ 40 (* 20 i)) 54 'grey)
          (text (+ 40 (* 20 i)) 58 (substring msg i (+ i 1)) 'centre 'body 'bold)))))
(define (group k)
  (frame (+ 30 (* 60 k)) 38 (if (= k 4) 20 60) 28 'ink 1.5)
  (text (+ (+ 30 (* 60 k)) (if (= k 4) 10 30)) 32 (cs1-n (+ k 1)) 'centre 'small))
(if (>= (said) 1) (begin (group 0) (group 1)))
(if (>= (said) 2) (begin (group 2) (group 3) (group 4)))
(if (>= (said) 3)
  (begin
    (text 160 120 "3 + 3 + 3 + 3 + 1 = 13" 'centre 'body)
    (text 160 160 "13 letters and spaces: 5 packets" 'centre 'small 'bold)))
```

---

## Across, and back together

The packets travel across the network one by one. They do not all go at once.

At the end, the packets are put back together. The whole message is there again.

```figure
(define msg "HELLO GRANDMA")
(define (piece k) (substring msg (* 3 k) (min 13 (+ 3 (* 3 k)))))
(still (cs2-net #f))
(define s (modulo (seconds) 10))
(define (tk k) (- (* 1.2 s) (* 0.9 k)))
(for-range 0 5
  (lambda (k)
    (if (and (> (tk k) 0) (< (tk k) 4))
        (let ((p (cs2-hop '(0 1 2 4 5) (tk k))))
          (cs2-packet (car p) (- (cadr p) 26) (piece k))))))
(define arrived (if (>= (tk 4) 4) 5 (if (>= (tk 3) 4) 4 (if (>= (tk 2) 4) 3 (if (>= (tk 1) 4) 2 (if (>= (tk 0) 4) 1 0))))))
(if (and (>= (said) 1) (> arrived 0))
  (text 160 214 (substring msg 0 (min 13 (* 3 arrived))) 'centre 'body 'bold))
```

---

## Sharing the wires

Why cut a message up at all? Because many computers share the same wires.

They take turns to send.

Now think of one huge message, like a long video. If it went in one piece, everyone else would wait until it was done.

```figure
(define (pc y s)
  (frame 24 (- y 12) 36 24 'ink 1.5)
  (text 42 (+ y 5) s 'centre 'small 'bold)
  (line 60 y 100 120 'ink 1.5))
(still
  (pc 60 "A")
  (pc 120 "B")
  (pc 180 "C")
  (line 100 120 290 120 'ink 2))
(if (>= (said) 1) (text 200 100 "one wire, shared" 'centre 'small))
(if (>= (said) 2)
  (begin
    (rect 110 114 170 12 'grey)
    (frame 110 114 170 12 'ink 1)
    (text 195 148 "one long video" 'centre 'small 'bold)
    (text 160 205 "everyone else waits ..." 'centre 'body)))
```

---

## Short turns

In small packets, each turn is short. A packet goes, and then someone else's packet can go.

So packets from many people take turns on the same wire. Nobody waits long.

It is like a line for a slide. Everyone gets a short turn, again and again.

```figure
(define (pc y s)
  (frame 24 (- y 12) 36 24 'ink 1.5)
  (text 42 (+ y 5) s 'centre 'small 'bold)
  (line 60 y 100 120 'ink 1.5))
(still
  (pc 60 "A")
  (pc 120 "B")
  (pc 180 "C")
  (line 100 120 290 120 'ink 2))
(define t (seconds))
(for-range 0 4
  (lambda (k)
    (cs2-packet (+ 116 (modulo (+ (* 40 t) (* 40 k)) 160)) 120
                (cs1-nth '("A" "B" "C" "A") k))))
(if (>= (said) 1) (text 200 160 "turns: A, B, C, A ..." 'centre 'small))
(if (>= (said) 2) (text 160 205 "a short turn each, again and again" 'centre 'small 'bold))
```

---

## A lost packet

Sometimes a packet is lost or broken on the way.

Then only that one packet needs to be sent again. Not the whole message.

Say a photo is sent in 100 packets, and packet 37 is lost. The other 99 arrived safely. So only packet 37 is sent again.

```figure
(still
  (for-range 0 100
    (lambda (i)
      (if (= i 36)
          (frame (+ 90 (* 14 (modulo i 10))) (+ 30 (* 14 (floor (/ i 10)))) 12 12 'ink 1)
          (rect (+ 90 (* 14 (modulo i 10))) (+ 30 (* 14 (floor (/ i 10)))) 12 12 'ink)))))
(text 236 82 "37: lost" 'small 'bold)
(define f (clamp (/ (modulo (seconds) 4) 3) 0 1))
(if (>= (said) 1) (cs2-packet (lerp 40 180 f) (lerp 190 78 f) "37"))
(if (>= (said) 2) (text 160 210 "99 arrived: send only 37" 'centre 'body 'bold))
```

---

## In one piece

Now think of a long video sent in one piece, with no packets.

Part of it breaks on the way. There is no small part to send again.

So the whole video must be sent again, from the start. Packets save all that.

```figure
(still
  (frame 40 90 240 30 'ink 2)
  (text 160 80 "one long video" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (rect 150 88 14 34 'paper)
    (line 150 90 156 120 'ink 1.5)
    (line 164 90 158 120 'ink 1.5)
    (text 157 140 "broken" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 180 "send it all again!" 'centre 'big 'bold)
    (text 160 210 "with packets: just the lost one" 'centre 'small)))
```

---

## An example, slowly

Let's try one together. A message is sent in 20 packets. Packets 4 and 9 are lost.

How many arrived safely? 20 take away 2 is 18.

How many must be sent again? Only the lost ones. That is 2 packets: number 4 and number 9.

Not all 20! That is what packets are good for.

```figure
(still
  (for-range 0 20
    (lambda (i)
      (let ((x (+ 30 (* 26 (modulo i 10)))) (y (+ 40 (* 30 (floor (/ i 10))))))
        (if (or (= i 3) (= i 8))
            (begin
              (frame x y 22 22 'ink 1)
              (text (+ x 11) (+ y 16) (cs1-n (+ i 1)) 'centre 'small))
            (begin
              (rect x y 22 22 'ink)
              (text (+ x 11) (+ y 16) (cs1-n (+ i 1)) 'centre 'small 'paper)))))))
(if (>= (said) 1) (text 160 130 "20 - 2 = 18 arrived" 'centre 'body))
(if (>= (said) 2) (text 160 165 "send again: 4 and 9" 'centre 'big 'bold))
(if (>= (said) 3) (text 160 205 "not all 20" 'centre 'body 'bold))
```

---

## In short

A long message is cut into small pieces, called packets.

Packets let many computers share the wires, with short turns.

And if a packet is lost, only that one is sent again.

```figure
(still (text 160 50 "packets: small pieces" 'centre 'big 'bold))
(if (>= (said) 1) (text 160 110 "short turns on shared wires" 'centre 'body))
(if (>= (said) 2) (text 160 160 "lost? send just that one again" 'centre 'body 'bold))
```
