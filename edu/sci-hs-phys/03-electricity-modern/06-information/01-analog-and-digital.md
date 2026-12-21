# Analog and digital

```lesson
(objective "Tell an analog signal from a digital one, and turn a signal into bits by sampling it.")
(standards "HS-PS4-2")
(minutes 25)
(keywords "signal (information)" "analog signal" "digital signal" "bit (binary digit)" "sampling (of a signal)")
```

You can tell the two ways of carrying information apart, and turn one
into the other.

A **signal** is a quantity that changes in a pattern to carry
information: a voltage on a wire, the brightness of light in a fiber,
the strength of a radio wave.

An **analog signal** can take any value in its range and changes
smoothly, in step with what it stands for. A microphone's voltage rises
and falls as the air pressure of the sound does.

A **digital signal** takes only a few set values, usually just two,
which stand for 0 and 1.

```figure
(define k (choice 's '("Analog" "Digital") "Signal"))
(line 30 110 290 110 'grey 1)
(if (= k 0)
    (path (let loop ((i 50) (pts '()))
            (if (< i 0) pts
                (let ((t (/ i 50)))
                  (loop (- i 1) (cons (+ 30 (* 260 t)) (cons (- 110 (* 60 (+ (* 0.6 (sin (* 2 pi t))) (* 0.3 (sin (+ 1 (* 6 pi t))))))) pts))))))
          'ink 2)
    (path '(30 150 62 150 62 70 94 70 94 150 126 150 126 70 190 70 190 150 222 150 222 70 254 70 254 150 290 150) 'ink 2))
(if (= k 1)
    (for-each (lambda (b x) (text x 190 b 'centre 'small 'bold))
              '("0" "1" "0" "1" "1" "0" "1" "0") '(46 78 110 142 174 206 238 270)))
(caption (if (= k 0) "Any value, changing smoothly." "Two values only: 0 and 1."))
```

```check
(choice
  (ask "A thermometer's output voltage rises smoothly from 0.2 V to 0.8 V as the room warms. What kind of signal is it?")
  (right "Analog")
  (wrong "Digital"
    "A digital signal jumps between a few set values. This voltage can be anything between 0.2 V and 0.8 V, changing smoothly.")
  (hint "Can the voltage take any value in its range?"))
```

---

## Bits

Each 0 or 1 of a digital signal is a **bit**, short for binary digit.
One bit has 2 values. Each extra bit doubles the number of patterns: 2
bits give 4 patterns (00, 01, 10, 11), and $n$ bits give $2^n$.

```check
(number
  (ask "How many different values can a group of 3 bits stand for?")
  (answer 8) (from "2^3")
  (wrong-if 6 "That is 2 x 3. Each bit doubles the count: 2 x 2 x 2 = 8.")
  (wrong-if 3 "3 is the number of bits. They give 2^3 patterns, from 000 to 111.")
  (hint "Each bit doubles the number of patterns."))
```

---

## Sampling

To turn an analog signal into bits, measure it at regular times: this
is **sampling**. Each sample is rounded to the nearest of the levels the
bits can stand for, and stored as bits.

The figure samples the signal. The dots are the samples, rounded to the
levels; the steps are the copy made from them.

```figure
(define n (slider 'n 4 40 8 "Samples" 4))
(define b (slider 'b 1 5 2 "Bits a sample" 1))
(define lv (- (expt 2 b) 1))
(define (sig t) (+ (* 0.6 (sin (* 2 pi t))) (* 0.3 (sin (+ 1 (* 6 pi t))))))
(define (q v) (- (* 2 (/ (round (* (/ (+ v 1) 2) lv)) lv)) 1))
(line 30 110 290 110 'grey 1)
(path (let loop ((i 50) (pts '()))
        (if (< i 0) pts
            (let ((t (/ i 50))) (loop (- i 1) (cons (+ 30 (* 260 t)) (cons (- 110 (* 70 (sig t))) pts))))))
      'grey 1.5)
(path (let loop ((i (- n 1)) (pts '()))
        (if (< i 0) pts
            (let* ((t (/ i n)) (y (- 110 (* 70 (q (sig t))))) (x0 (+ 30 (* 260 t))) (x1 (+ 30 (* 260 (/ (+ i 1) n)))))
              (loop (- i 1) (cons x0 (cons y (cons x1 (cons y pts))))))))
      'ink 2)
(for-range 0 n (lambda (i) (dot (+ 30 (* 260 (/ i n))) (- 110 (* 70 (q (sig (/ i n))))) 'ink)))
(text 160 205 (string-append (fmt (+ lv 1) 0) " levels, " (fmt (* n b) 0) " bits in all") 'centre 'small 'bold)
(caption "Grey: the analog signal. Steps: its digital copy.")
```

```check
(choice
  (ask "In the figure, which change makes the digital copy follow the signal most closely?")
  (right "More samples and more bits for each sample")
  (wrong "Fewer samples with more bits each"
    "More bits make each sample more exact, but with few samples, quick changes between them are missed. You need both.")
  (wrong "More samples with 1 bit each"
    "With 1 bit, each sample can only be high or low. Many such samples still give a rough copy.")
  (hint "Try the sliders at their highest and lowest."))
```

---

## How fast to sample

To capture a sound, you must take more than 2 samples for each cycle
of its highest frequency. People hear up to about 20,000 Hz, so a music
CD takes 44,100 samples each second, with 16 bits in each sample, for
each of its 2 channels.

```sources
(source "C. E. Shannon, Communication in the Presence of Noise, Proceedings of the IRE 37 (1949)")
(source "International Electrotechnical Commission, IEC 60908: Audio recording, compact disc digital audio system")
```

```check
(number
  (ask "A CD stores 44,100 samples each second for each channel, with 16 bits in each sample. How many bits does one channel store each second?")
  (answer 705600) (from "44100 * 16")
  (wrong-if 2756.25 "That divides. Each of the 44,100 samples has 16 bits: multiply.")
  (wrong-if 1411200 "That is for both channels. The question asks for one channel: 44,100 x 16.")
  (hint "Bits each second = samples each second x bits each sample."))
```

---

## Practice

```check
(choice
  (ask "Which is a digital signal?")
  (right "A voltage on a computer's wire that is either 0 V or 3.3 V")
  (wrong "The voltage from a microphone"
    "A microphone's voltage follows the sound smoothly, taking any value: analog.")
  (wrong "The height of the mercury in an old thermometer"
    "The mercury can stand at any height, changing smoothly: analog.")
  (hint "A digital signal has only a few set values."))
```

```check
(number
  (ask "Each sample of a signal is stored with 8 bits. How many levels can each sample have?")
  (answer 256) (from "2^8")
  (wrong-if 16 "That is 2 x 8. Each bit doubles the count: 2^8.")
  (hint "n bits give 2^n patterns."))
```

---

An analog signal changes smoothly, a digital signal uses a few set
values made of bits, and sampling turns one into the other: more
samples and more bits give a closer copy.

# Lecture

## Signals

A signal is a quantity that changes in a pattern to carry information.

It might be a voltage on a wire, the brightness of light in a glass
fiber, or the strength of a radio wave.

There are two ways for a signal to carry information: analog and
digital.

```figure
(define t (seconds))
(text 20 40 "a voltage on a wire" 'small)
(wv-wave 20 300 72 12 60 t 40 'ink 1.5)
(if (>= (said) 1)
  (begin
    (text 20 110 "light in a glass fiber" 'small)
    (frame 20 120 280 16 'ink 1)
    (for-range 0 5
      (lambda (i) (rect (+ 22 (mc-mod (+ (* 80 t) (* 54 i)) 266)) 124 10 8 'warm)))
    (path '(30 212 40 166 50 212) 'ink 1.5)
    (for-range 0 3
      (lambda (i) (arc 40 175 (+ 10 (mc-mod (+ (* 40 t) (* 30 i)) 90)) -20 20 'ink 1)))
    (text 200 180 "a radio wave" 'small)))
(if (>= (said) 2) (text 160 232 "analog, or digital" 'centre 'small 'bold))
```

---

## Analog

An analog signal can take any value in its range, and it changes
smoothly.

It changes in step with what it stands for. When you speak into a
microphone, the air pressure rises and falls, and the microphone's
voltage rises and falls the same way.

An old thermometer is analog too: its liquid can stand at any height.

```figure
(define ph (* 0.25 (seconds)))
(define (sig u) (+ (* 0.6 (sin (* 2 pi u))) (* 0.3 (sin (+ 1 (* 6 pi u))))))
(define (curve yc)
  (line 30 yc 290 yc 'grey 1)
  (path (let loop ((i 50) (pts '()))
          (if (< i 0) pts
              (let ((u (/ i 50)))
                (loop (- i 1) (cons (+ 30 (* 260 u)) (cons (- yc (* 30 (sig (+ u ph)))) pts))))))
        'ink 2))
(curve 160)
(text 30 120 (if (>= (said) 1) "the microphone's voltage" "any value, smoothly") 'small)
(if (>= (said) 1)
  (begin
    (curve 70)
    (text 30 30 "air pressure of the sound" 'small)))
(if (>= (said) 2) (text 160 226 "a thermometer's liquid: analog too" 'centre 'small))
```

---

## Digital

A digital signal takes only a few set values. Usually there are just
two: a low voltage and a high one.

They stand for 0 and 1. A wire in a computer might be at 0 volts for 0,
and 3.3 volts for 1.

Between the set values, nothing counts. The signal jumps from one to the
other.

```figure
(define xs (+ 30 (mc-mod (* 40 (seconds)) 260)))
(still
  (line 30 110 290 110 'grey 1)
  (path '(30 150 62 150 62 70 94 70 94 150 126 150 126 70 190 70 190 150 222 150 222 70 254 70 254 150 290 150) 'ink 2))
(line xs 56 xs 164 'warm 1)
(if (>= (said) 1)
  (begin
    (for-each (lambda (b x) (text x 190 b 'centre 'small 'bold))
              '("0" "1" "0" "1" "1" "0" "1" "0") '(46 78 110 142 174 206 238 270))
    (text 160 214 "0: 0 V      1: 3.3 V" 'centre 'small)))
(if (>= (said) 2) (text 160 234 "it jumps: nothing in between" 'centre 'small))
```

---

## Why digital?

Why go to the trouble? Because of noise. Every wire and every radio
link adds small random wiggles to a signal.

In an analog signal, the noise becomes part of the signal. Nobody can
tell which wiggles were meant and which were not. Copy it again and
again, and it gets worse each time.

In a digital signal, the receiver only has to tell high from low. Small
noise does not change that. So, as long as the noise stays small, it
can rebuild a clean copy, exactly the same, every time.

```figure
(define t (seconds))
(define (nz x) (+ (* 4 (sin (+ (* 0.9 x) (* 7 t)))) (* 3 (sin (- (* 2.3 x) (* 5 t))))))
(define (sig u) (+ (* 0.6 (sin (* 2 pi u))) (* 0.3 (sin (+ 1 (* 6 pi u))))))
(define bits '(0 1 0 1 1 0 1 0))
(define (nth l k) (if (< k 0.5) (car l) (nth (cdr l) (- k 1))))
(path (let loop ((i 60) (pts '()))
        (if (< i 0) pts
            (let* ((u (/ i 60)) (x (+ 30 (* 260 u))))
              (loop (- i 1) (cons x (cons (+ (- 60 (* 30 (sig u))) (nz x)) pts))))))
      'ink 1.5)
(path (let loop ((i 60) (pts '()))
        (if (< i 0) pts
            (let* ((x (+ 30 (* 260 (/ i 60))))
                   (b (nth bits (min 7 (floor (/ (- x 30) 32.5))))))
              (loop (- i 1) (cons x (cons (+ (if (= b 1) 110 150) (nz x)) pts))))))
      'ink 1.5)
(if (>= (said) 1) (text 300 20 "analog: the noise stays" 'right 'small))
(if (>= (said) 2)
  (begin
    (line 30 130 290 130 'cool 1)
    (text 26 134 "?" 'right 'small)
    (for-each (lambda (b x) (text x 190 b 'centre 'small 'bold))
              '("0" "1" "0" "1" "1" "0" "1" "0") '(46 78 110 142 174 206 238 270))
    (text 160 222 "digital: high or low? a clean copy" 'centre 'small 'bold)))
```

---

## Bits

Each 0 or 1 is a bit, short for binary digit. One bit has 2 values.

Add a second bit, and you get 4 patterns: 0 0, 0 1, 1 0, and 1 1. Each
extra bit doubles the number of patterns.

So n bits give 2 to the n patterns. 3 bits give 8. 8 bits give 256.

A slip to avoid: 3 bits do not give 6 patterns. It is 2 times 2 times
2, which is 8.

```figure
(text 20 40 "1 bit:" 'small 'bold)
(text 100 40 "0  1" 'small)
(if (>= (said) 1)
  (begin
    (text 20 80 "2 bits:" 'small 'bold)
    (text 100 80 "00  01  10  11" 'small)))
(if (>= (said) 2)
  (begin
    (text 20 120 "3 bits:" 'small 'bold)
    (text 100 120 "000 001 010 011" 'small)
    (text 100 138 "100 101 110 111" 'small)
    (text 160 176 "n bits: 2^n patterns" 'centre 'body 'bold)))
(if (>= (said) 3) (text 160 222 "2 x 2 x 2 = 8, not 6" 'centre 'small 'bold))
```

---

## Sampling

To turn an analog signal into bits, measure it at regular times. This is
called sampling.

Each sample is rounded to the nearest of the levels the bits can stand
for. With 2 bits, there are 4 levels.

Each rounded sample is stored as bits. Join the samples up as steps, and
you have a digital copy of the signal.

```figure
(define (sig u) (+ (* 0.6 (sin (* 2 pi u))) (* 0.3 (sin (+ 1 (* 6 pi u))))))
(define (lvl v) (round (* (/ (+ v 1) 2) 3)))
(define (q v) (- (* 2 (/ (lvl v) 3)) 1))
(define k (min 8 (+ 1 (floor (* 2 (seconds))))))
(still
  (line 30 110 290 110 'grey 1)
  (path (let loop ((i 50) (pts '()))
          (if (< i 0) pts
              (let ((u (/ i 50))) (loop (- i 1) (cons (+ 30 (* 260 u)) (cons (- 110 (* 70 (sig u))) pts))))))
        'grey 1.5))
(if (>= (said) 1)
  (for-range 0 4
    (lambda (j) (line 30 (- 110 (* 70 (- (* 2 (/ j 3)) 1))) 290 (- 110 (* 70 (- (* 2 (/ j 3)) 1))) 'cool 1))))
(for-range 0 k
  (lambda (i)
    (let ((u (/ i 8)))
      (dot (+ 30 (* 260 u)) (- 110 (* 70 (if (>= (said) 1) (q (sig u)) (sig u)))) 'ink))))
(if (>= (said) 2)
  (begin
    (path (let loop ((i 7) (pts '()))
            (if (< i 0) pts
                (let* ((u (/ i 8)) (y (- 110 (* 70 (q (sig u))))))
                  (loop (- i 1) (cons (+ 30 (* 260 u)) (cons y (cons (+ 30 (* 260 (/ (+ i 1) 8))) (cons y pts))))))))
          'ink 2)
    (for-range 0 8
      (lambda (i)
        (let ((j (lvl (sig (/ i 8)))))
          (text (+ 46 (* 32.5 i)) 206 (if (= j 0) "00" (if (= j 1) "01" (if (= j 2) "10" "11"))) 'centre 'small 'bold))))))
(if (< (said) 2) (text 160 210 (if (>= (said) 1) "4 levels: rounded" "measure at regular times") 'centre 'small))
```

---

## A closer copy

How good is the copy? That depends on two things.

More samples catch quick changes between them. More bits for each sample
give more levels, so each sample is rounded less.

You need both. Many samples of one bit each still give a rough copy.
And a few very exact samples miss what happens between them.

```figure
(define (sig u) (+ (* 0.6 (sin (* 2 pi u))) (* 0.3 (sin (+ 1 (* 6 pi u))))))
(define (copy n b)
  (let* ((lv (- (expt 2 b) 1))
         (q (lambda (v) (- (* 2 (/ (round (* (/ (+ v 1) 2) lv)) lv)) 1))))
    (path (let loop ((i (- n 1)) (pts '()))
            (if (< i 0) pts
                (let* ((u (/ i n)) (y (- 110 (* 70 (q (sig u))))))
                  (loop (- i 1) (cons (+ 30 (* 260 u)) (cons y (cons (+ 30 (* 260 (/ (+ i 1) n))) (cons y pts))))))))
          'ink 2)
    (text 160 205 (string-append (fmt n 0) " samples, " (fmt b 0) (if (= b 1) " bit each" " bits each")) 'centre 'small 'bold)))
(still
  (line 30 110 290 110 'grey 1)
  (path (let loop ((i 50) (pts '()))
          (if (< i 0) pts
              (let ((u (/ i 50))) (loop (- i 1) (cons (+ 30 (* 260 u)) (cons (- 110 (* 70 (sig u))) pts))))))
        'grey 1.5))
(if (= (said) 0) (copy 8 2))
(if (= (said) 1) (copy 40 5))
(if (>= (said) 2) (if (< (mc-mod (seconds) 6) 3) (copy 40 1) (copy 4 5)))
(if (>= (said) 2) (text 160 228 "you need both" 'centre 'small))
```

---

## How fast to sample

For sound, how many samples are enough? In 1949, Claude Shannon set out
the rule, building on earlier work by others: take more than 2 samples for each cycle of the highest
frequency you want to keep.

People hear up to about 20,000 hertz. So you need more than 40,000
samples each second.

A music CD takes 44,100 samples each second, a little more than that,
with 16 bits in each sample.

```figure
(define (wave yc n)
  (line 30 yc 290 yc 'grey 1)
  (path (let loop ((i 60) (pts '()))
          (if (< i 0) pts
              (let ((u (/ i 60))) (loop (- i 1) (cons (+ 30 (* 260 u)) (cons (- yc (* 26 (sin (* 2 pi 3 u)))) pts))))))
        'grey 1)
  (path (let loop ((i n) (pts '()))
          (if (< i 0) pts
              (let ((u (/ i n))) (loop (- i 1) (cons (+ 30 (* 260 u)) (cons (- yc (* 26 (sin (* 2 pi 3 u)))) pts))))))
        'ink 1.5)
  (for-range 0 (+ n 1)
    (lambda (i) (dot (+ 30 (* 260 (/ i n))) (- yc (* 26 (sin (* 2 pi 3 (/ i n))))) 'ink))))
(still
  (wave 60 24)
  (text 30 28 "8 samples a cycle: the wave is kept" 'small)
  (wave 150 4)
  (text 30 118 "too few: a wrong, slow wave" 'small))
(if (>= (said) 1) (text 160 206 "20,000 Hz: more than 40,000 a second" 'centre 'small))
(if (>= (said) 2) (text 160 228 "CD: 44,100 a second, 16 bits each" 'centre 'small 'bold))
```

---

## An example, slowly

How many bits does a CD store each second? Work it slowly.

Each second, one channel takes 44,100 samples. Each sample has 16 bits.
So that is 44,100 times 16: 705,600 bits each second.

A CD has 2 channels, left and right. So double it: 1,411,200 bits,
about 1.4 million bits every second.

Do not divide by 16. Each sample has 16 bits, so there are more bits
than samples.

```figure
(text 20 30 "bits each second = ?" 'body)
(if (>= (said) 1) (text 20 66 "44,100 x 16 = 705,600" 'body 'bold))
(if (>= (said) 1) (text 20 84 "one channel" 'tiny))
(if (>= (said) 2) (text 20 120 "x 2 = 1,411,200" 'body 'bold))
(if (>= (said) 2) (text 20 138 "two channels: about 1.4 million" 'tiny))
(if (>= (said) 3) (text 20 186 "more bits than samples: multiply" 'small))
```

---

## In short

An analog signal changes smoothly and can take any value. A digital
signal uses a few set values, made of bits.

n bits give 2 to the n patterns.

Sampling turns analog into digital. More samples, and more bits, give a
closer copy. Next, the practice.

```figure
(define (sig u) (+ (* 0.6 (sin (* 2 pi u))) (* 0.3 (sin (+ 1 (* 6 pi u))))))
(still
  (path (let loop ((i 50) (pts '()))
          (if (< i 0) pts
              (let ((u (/ i 50))) (loop (- i 1) (cons (+ 30 (* 260 u)) (cons (- 150 (* 50 (sig u))) pts))))))
        'grey 1.5))
(text 160 30 "analog: smooth.  digital: bits." 'centre 'small 'bold)
(if (>= (said) 1) (text 160 64 "n bits: 2^n patterns" 'centre 'body 'bold))
(if (>= (said) 2)
  (for-range 0 16
    (lambda (i) (dot (+ 30 (* 260 (/ i 16))) (- 150 (* 50 (sig (/ i 16)))) 'ink))))
```

```sources
(source "C. E. Shannon, Communication in the Presence of Noise, Proceedings of the IRE 37 (1949)")
(source "International Electrotechnical Commission, IEC 60908: Audio recording, compact disc digital audio system")
```
