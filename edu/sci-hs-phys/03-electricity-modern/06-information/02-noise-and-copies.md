# Noise and copies

```lesson
(objective "Weigh the advantages and disadvantages of digital signals: noise, copying, compression and loss.")
(standards "HS-PS4-2")
(minutes 25)
(keywords "noise (in a signal)")
```

You can weigh why most information today is sent and stored digitally,
and what that costs.

Every signal picks up small, random, unwanted changes as it travels
through wires and air or is copied: **noise**. In an analog signal, the
noise becomes part of the signal. Nobody can tell afterward which
wiggles were the sound and which were noise.

A digital signal has only two levels. If the noise is less than half
the gap between them, the receiver still reads every bit rightly, and
can send on a clean new signal.

```figure
(define k (choice 'k '("Analog" "Digital") "Signal"))
(define a (slider 'a 0 1 0.3 "Noise" 0.1))
(define bits '(0 1 1 0 1 0 0 1 1 0))
(define (fr u) (- u (floor u)))
(define (nz i) (* a 70 (- (fr (* 43758.5453 (sin (* 12.9898 (+ i 1))))) 0.5)))
(define (dv i) (list-ref bits (min 9 (quotient i 4))))
(define (clean i) (if (= k 0) (* 30 (sin (* i 0.2))) (if (= (dv i) 1) 30 -30)))
(line 20 80 300 80 'grey 1)
(path (let loop ((i 39) (pts '()))
        (if (< i 0) pts (loop (- i 1) (cons (+ 20 (* 7 i)) (cons (- 80 (clean i) (nz i)) pts)))))
      'ink 1.5)
(text 20 30 "received, with noise" 'small)
(if (= k 1)
    (begin
      (text 20 140 "read as bits:" 'small)
      (for-range 0 10
        (lambda (j)
          (let* ((i (+ 1 (* 4 j))) (v (+ (clean i) (nz i))) (r (if (> v 0) 1 0)))
            (text (+ 30 (* 28 j)) 165 (if (= r 1) "1" "0") 'centre 'body 'bold)
            (if (not (= r (list-ref bits j))) (ring (+ 30 (* 28 j)) 160 10 'ink 1.5)))))
      (caption "Ringed: a bit read wrongly."))
    (caption "The noise is now part of the signal."))
```

```sources
(source "C. E. Shannon, A Mathematical Theory of Communication, Bell System Technical Journal 27 (1948)")
```

```check
(choice
  (ask "In the figure, choose Digital and raise the noise step by step to 1.0. When do bits start to be read wrongly?")
  (right "Only when the noise gets near half the gap between the two levels")
  (wrong "As soon as there is any noise at all"
    "Small noise leaves each bit clearly high or low, so it is read rightly. Errors start only when the noise is big enough to push a bit past the middle.")
  (wrong "Never: digital signals are not affected by noise"
    "Digital signals pick up noise too. They resist it only while it is small; large noise makes errors.")
  (hint "Watch the ringed bits as you move the slider."))
```

---

## Perfect copies

Copy an analog recording, then copy the copy, and noise is added each
time: the tenth copy sounds worse than the first. A digital copy
reads every bit and writes it again, so the thousandth copy can be
exactly the same as the original, bit for bit.

```check
(choice
  (ask "Why can a digital file be copied many times with no loss?")
  (right "Each copy reads each bit as 0 or 1 and writes it again exactly")
  (wrong "Digital files have no noise when they are made"
    "Every signal has some noise. Digital copies are exact because small noise does not change which level each bit is read as.")
  (wrong "Digital copies are made faster"
    "Speed is not the reason. Each bit is read and rewritten as exactly 0 or 1, so nothing builds up.")
  (hint "What happens to small noise when a bit is read?"))
```

---

## Compression

Digital information can be made smaller: **compression** stores the
same information in fewer bits. Lossless compression, as in a zip file,
gives back every bit exactly. Lossy compression, used for most music,
pictures and video, throws away details people barely notice, and can
shrink a file much more; those details are gone for good.

```check
(number
  (ask "A 50 MB recording is compressed to 5 MB. By what factor was it shrunk?")
  (answer 10) (from "50 / 5")
  (wrong-if 45 "That is the space saved, 50 - 5. The factor is how many times smaller: 50 / 5.")
  (hint "Divide the original size by the new size."))
```

---

## The costs of digital

Digital signals have disadvantages too:

- **Sampling loses detail.** Changes too fast for the samples to
  follow, and the rounding of each sample to a level, are lost.
- **More to send.** A digital signal usually needs many bits each
  second, more than an analog one carrying the same sound.
- **Sudden failure.** A weak digital signal works perfectly, until the
  noise is large enough to cause many errors; then it fails at once,
  where an analog one would only get worse.

```check
(choice
  (ask "A digital TV picture is perfect, then freezes and breaks up as you drive farther from the transmitter. An analog picture would have grown slowly snowier. Why the difference?")
  (right "Digital bits are read rightly until the noise is about half the gap between levels, then errors come quickly")
  (wrong "Digital signals do not travel as far as analog ones"
    "Both kinds travel as radio waves. The difference is how noise affects them: no effect until it is large, then failure.")
  (wrong "The digital picture was compressed too much"
    "Compression is the same near and far. It is the growing noise that makes the bits start to be read wrongly.")
  (hint "Think of the figure as the noise grows."))
```

---

## Practice

```check
(choice (several)
  (ask "Which are advantages of digital signals? Choose every one.")
  (right "Copies can be exactly the same as the original")
  (right "Small noise can be removed completely")
  (wrong "No information is lost in sampling"
    "Sampling always loses the rounding of each sample, and any change too fast for the samples to follow. More samples and bits make the loss smaller, but never zero.")
  (wrong "They never fail, however weak"
    "A weak enough digital signal fails suddenly, once noise causes many errors.")
  (hint "Two are true; the others overstate it."))
```

```check
(choice
  (ask "Which kind of compression should be used for a computer program's file, where every bit must be exact?")
  (right "Lossless")
  (wrong "Lossy"
    "Lossy compression throws details away for good. A program with changed bits may not run at all.")
  (hint "Which kind gives back every bit?"))
```

---

Digital signals resist small noise and copy perfectly, and can be
compressed, but sampling loses detail, they need more bits, and they
fail suddenly when noise is large.

# Lecture

## Half the gap

Every signal picks up noise: small, random, unwanted changes. A digital
receiver does not try to remove it. It only asks one question about
each bit: high or low?

It draws a line halfway between the two levels. Above the line is a 1,
below it a 0.

So noise does no harm while it stays less than half the gap. Each bit
is still on the right side of the line. Past that, bits start to be
read wrongly.

```figure
(define bits '(0 1 1 0 1 0 0 1 1 0))
(define a (if (>= (said) 2) (* 1.3 (- 0.5 (* 0.5 (cos (/ (* 2 pi (seconds)) 10))))) 0.3))
(define (fr u) (- u (floor u)))
(define (nz i) (* a 60 (- (fr (* 43758.5453 (sin (* 12.9898 (+ i 1))))) 0.5)))
(define (dv i) (list-ref bits (min 9 (quotient i 4))))
(define (clean i) (if (= (dv i) 1) 30 -30))
(path (let loop ((i 39) (pts '()))
        (if (< i 0) pts (loop (- i 1) (cons (+ 20 (* 7 i)) (cons (- 90 (clean i) (nz i)) pts)))))
      'ink 1.5)
(if (>= (said) 1)
  (begin
    (line 20 90 300 90 'cool 1)
    (text 300 214 "the halfway line" 'right 'small)
    (for-range 0 10
      (lambda (j)
        (let* ((i (+ 1 (* 4 j))) (v (+ (clean i) (nz i))) (r (if (> v 0) 1 0)))
          (text (+ 30 (* 28 j)) 175 (if (= r 1) "1" "0") 'centre 'body 'bold)
          (if (not (= r (list-ref bits j))) (ring (+ 30 (* 28 j)) 170 10 'ink 1.5)))))))
(if (>= (said) 2) (text 24 214 (string-append "noise: " (fmt (* 0.5 a) 2) " of the gap") 'small))
```

---

## Clean again

That gives digital signals a trick. A receiver that reads every bit
rightly can send on a brand new, clean signal.

A long cable can have stations along it that do just this. Each one
reads the bits and sends them on, fresh.

So the noise never builds up, however far the message goes. An analog
signal boosted along the way would boost its noise too.

```figure
(define t (seconds))
(define (fr u) (- u (floor u)))
(define (seg x0 noisy)
  (path (let loop ((i 12) (pts '()))
          (if (< i 0) pts
              (let ((x (+ x0 (* 6 i))))
                (loop (- i 1) (cons x (cons (- 100 (if (= (modulo (quotient i 3) 2) 0) -14 14)
                                               (* noisy 18 (- (fr (* 437.585 (sin (* 12.98 (+ i x0 (floor (* 4 t))))))) 0.5))) pts))))))
        'ink 1.5))
(still
  (frame 96 80 20 40 'ink 1.5)
  (frame 196 80 20 40 'ink 1.5)
  (text 106 140 "read" 'centre 'tiny)
  (text 206 140 "read" 'centre 'tiny))
(seg 24 0)
(seg (+ 24 100) (if (>= (said) 1) 0 1))
(seg (+ 24 200) (if (>= (said) 1) 0 1))
(text 50 60 "clean" 'centre 'small)
(if (>= (said) 1) (text 160 190 "each station sends a fresh copy" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 210 "analog: the noise is boosted too" 'centre 'small))
```

---

## Copies of copies

The same holds for copies. Copy an analog recording, then copy the
copy. Each time, a little more noise is added, and the tenth copy is
worse than the first.

A digital copy reads each bit as 0 or 1, and writes it again exactly.
The thousandth copy can be the same as the original, bit for bit.

```figure
(define g (+ 1 (floor (mc-mod (seconds) 5))))
(define (fr u) (- u (floor u)))
(define (nz i) (* 4 g (- (fr (* 43758.5453 (sin (* 12.9898 (+ i g))))) 0.5)))
(text 160 40 (string-append "copy number " (fmt g 0)) 'centre 'body 'bold)
(path (let loop ((i 40) (pts '()))
        (if (< i 0) pts (loop (- i 1) (cons (+ 30 (* 6.5 i)) (cons (+ (- 90 (* 20 (sin (* i 0.3)))) (nz i)) pts)))))
      'ink 1.5)
(text 24 130 "analog" 'small)
(if (>= (said) 1)
  (begin
    (path '(30 190 62 190 62 160 94 160 94 190 126 190 126 160 190 160 190 190 222 190 222 160 290 160) 'ink 1.5)
    (text 24 214 "digital: the same every time" 'small 'bold)))
```

---

## Checking bits, slowly

Digital signals can even check themselves. Here is the simplest way: a
parity bit.

Take 7 bits: 1 0 1 1 0 0 1. Count the 1s: there are four, an even
number.

Add one more bit, chosen so that the count of 1s stays even. Here
that is a 0. Send all 8 bits.

Now say noise flips one bit on the way. The receiver counts five 1s:
an odd number. It knows something went wrong, and can ask for the
message again.

```figure
(define bits (if (>= (said) 3) '(1 0 1 1 1 0 1 0) '(1 0 1 1 0 0 1 0)))
(define n (if (>= (said) 2) 8 7))
(for-range 0 n
  (lambda (i)
    (let ((x (+ 50 (* 30 i))))
      (frame (- x 12) 70 24 30 (if (= i 7) 'warm 'ink) 1.5)
      (text x 92 (if (= (list-ref bits i) 1) "1" "0") 'centre 'body 'bold))))
(if (and (>= (said) 1) (< (said) 3)) (text 160 140 "four 1s: even" 'centre 'small))
(if (>= (said) 2) (text 260 60 "parity bit" 'centre 'tiny))
(if (>= (said) 3)
  (begin
    (ring 170 85 18 'ink 1.5)
    (text 160 170 "five 1s: odd. An error!" 'centre 'small 'bold)))
```

---

## Smaller files

Digital information can also be made smaller. Compression stores the
same information in fewer bits.

Lossless compression gives back every bit exactly. A long run of the
same bit, say a thousand 0s, can be stored as just "a thousand 0s".
Zip files work in ways like this.

Lossy compression, used for most music, photos and video, throws away
details people barely notice. It shrinks files much more, but those
details are gone for good.

```figure
(still (text 160 40 "compression: fewer bits" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 24 80 "0000000000...0000" 'small)
    (text 24 100 "stored as: 1,000 x 0" 'small 'bold)
    (text 300 100 "lossless" 'right 'small)))
(if (>= (said) 2)
  (begin
    (rect 40 140 120 30 'grey)
    (frame 40 140 120 30 'ink 1)
    (rect 200 140 30 30 'grey)
    (frame 200 140 30 30 'ink 1)
    (text 100 190 "original" 'centre 'small)
    (text 215 190 "lossy" 'centre 'small)
    (text 160 214 "some detail gone for good" 'centre 'small 'bold)))
```

---

## The costs

Digital has costs too. Sampling always loses something: the rounding
of each sample, and changes too quick for the samples to follow.

A digital signal usually needs many bits each second. That is more to
send than an analog signal carrying the same sound.

And it fails suddenly. As a signal gets weaker, an analog picture grows
slowly snowier. A digital one stays perfect, then freezes and breaks
up, once the noise passes half the gap.

```figure
(still
  (graph 70 40 210 130 0 10 0 1)
  (graph-axes 2 0.5 "noise" "quality"))
(if (>= (said) 2)
  (begin
    (plot (lambda (x) (- 1 (* 0.09 x))) 'grey 2)
    (plot (lambda (x) (if (< x 5) 1 (if (< x 6) (- 6 x) 0))) 'ink 2)
    (text 300 34 "analog: gradual" 'right 'small)
    (text 300 54 "digital: a cliff" 'right 'small 'bold)))
(if (< (said) 2) (text 175 110 "sampling loses a little" 'centre 'small))
(if (= (said) 1) (text 175 130 "and more bits to send" 'centre 'small))
```

---

## Weighing it up

So why is almost everything digital today? Because, for most uses, the
gains win.

Bits can be checked, copied and compressed, and sent on clean over any
distance. Computers can store them and work on them directly.

And the costs can be made small. More samples and more bits shrink the
sampling loss, and faster links carry the extra bits.

```figure
(define tilt (if (>= (said) 1) 12 0))
(still (poly '(150 200 170 200 160 120) 'grey))
(line (- 160 100) (+ 120 tilt) (+ 160 100) (- 120 tilt) 'ink 2)
(rect 40 (+ 100 tilt) 40 20 'paper) (frame 40 (+ 100 tilt) 40 20 'ink 1)
(rect 240 (- 100 tilt) 40 20 'paper) (frame 240 (- 100 tilt) 40 20 'ink 1)
(text 60 (+ 90 tilt) "gains" 'centre 'small 'bold)
(text 260 (- 90 tilt) "costs" 'centre 'small)
(if (>= (said) 1) (text 84 (+ 150 tilt) "check, copy, compress" 'centre 'tiny))
(if (>= (said) 2) (text 260 (- 150 tilt) "made small" 'centre 'tiny))
```

---

## In short

A digital receiver reads each bit as high or low. Noise under half the
gap does no harm, and the signal can be sent on clean.

So digital copies can be perfect, errors can be checked, and files can
be compressed.

But sampling loses detail, more bits must be sent, and a weak signal
fails all at once. Now you practice.

```figure
(text 160 60 "noise < half the gap: no harm" 'centre 'small 'bold)
(if (>= (said) 1) (text 160 110 "perfect copies, checks, compression" 'centre 'small))
(if (>= (said) 2) (text 160 160 "but: sampling loss, more bits, a cliff" 'centre 'small))
```
