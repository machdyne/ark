# Scheduling

```lesson
(objective "Explain preemptive scheduling with a timer and work out a time slice from the tick rate.")
(standards "3A-CS-02")
(minutes 25)
(keywords "scheduler" "cooperative multitasking" "preemptive multitasking" "time slice" "round robin")
```

Several processes are often ready at once, and something must decide
which one gets the CPU next and for how long.

The **scheduler** is the part of the kernel that decides which ready
process runs next. There are two ways to share the CPU:

- **Cooperative multitasking**: each program runs until it gives up the
  CPU by itself. Simple, but one program that never gives it up, by a
  bug or by bad design, stops the whole system.
- **Preemptive multitasking**: a timer interrupt takes the CPU away from
  the running program at regular times, and the kernel picks another.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Scheduling")
```

```check
(choice
  (ask "A program with a bug loops forever. With cooperative multitasking, what happens to the other programs?")
  (right "They never run again, because the looping program never gives up the CPU")
  (wrong "The kernel's timer takes the CPU away after a while"
    "That is preemptive multitasking. In a cooperative system nothing takes the CPU back from a program that does not give it up.")
  (wrong "They run anyway, on another part of the CPU"
    "There is one CPU core, and the looping program is on it.")
  (hint "Who gives up the CPU in cooperative multitasking?"))
```

---

## Time slices

With preemption, each process runs for a short **time slice**, then the
timer interrupt comes and the scheduler may switch. Zeitlos's timer
interrupt, the tick, comes about 732 times a second: the 48 MHz clock
divided by 65,536.

```example
(example
  (problem "How long is one Zeitlos time slice?")
  (step "The tick rate is 48,000,000 / 65,536, about 732 ticks a second.")
  (step "One slice is one tick: 1 / 732 of a second.")
  (step "1 / 732 s is about 0.00137 s, or 1.37 ms.")
  (answer "About 1.37 ms."))
```

```sources
(source "Zeitlos docs: kernel.md, The scheduler; The tick rate")
```

```check
(number
  (ask "Zeitlos's tick comes every 65,536 clock cycles at 48 MHz. How many ticks are there in a second? Round to a whole number.")
  (answer 732) (within 1) (from "48000000 / 65536")
  (wrong-if 65536 "65,536 is the number of cycles in one tick, not ticks in a second. Divide the clock rate by it.")
  (hint "48,000,000 / 65,536."))
```

---

## Round robin

Zeitlos's scheduler uses **round robin**: the ready processes take
turns in a fixed order, one slice each, and after the last comes the
first again. Move the slider to see three ready processes share the
CPU.

```figure
(define t (slider 't 0 11 0 "Slice" 1))
(define names '("A" "B" "C"))
(for-range 0 12 (lambda (i)
  (if (<= i t) (rect (+ 20 (* i 24)) 114 22 6 'ink))
  (frame (+ 20 (* i 24)) 70 22 40 'ink (if (= i t) 3 1))
  (text (+ 31 (* i 24)) 95 (list-ref names (modulo i 3)) 'centre 'small)))
(text 160 50 "slices of about 1.37 ms each" 'centre 'small)
(text 160 150 (string-append "on the CPU now: " (list-ref names (modulo t 3))) 'centre 'body 'bold)
(caption "Round robin: A, B, C, A, B, C ...")
```

Because a slice is so short, every program seems to run all the time.

```sources
(source "Zeitlos docs: kernel.md, The scheduler")
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Scheduling")
```

```check
(text
  (ask "Processes A, B and C take turns by round robin, starting with A. Which one runs in the 8th slice?")
  (accept "B")
  (wrong-if "C" "Count them: A B C, A B C, A B. The 8th is B.")
  (wrong-if "A" "The 7th slice is A, the first of the third round. The 8th comes after it.")
  (hint "The order repeats every 3 slices: 8 = 3 + 3 + 2."))
```

---

## How much each one gets

```check
(number
  (ask "4 processes are ready and never block; they share the CPU by round robin. About how many slices does each get in one second, with 732 slices a second?")
  (answer 183) (within 1) (from "732 / 4")
  (wrong-if 732 "That is every slice in the second. Shared four ways, each gets a quarter.")
  (hint "Share 732 slices among 4 processes."))
```

A slice of 1.37 ms is only about 8,000 instructions on this CPU, so the
kernel's own work at every tick is not small. The kernel's docs measure
the tick at about 10 to 17% of the CPU, and record that a change to
half the rate is the recommended next step.

```sources
(source "Zeitlos docs: kernel.md, The tick rate; What a tick costs")
```

---

## Practice

```check
(choice
  (several)
  (ask "Which are true of preemptive multitasking?")
  (right "A timer interrupt takes the CPU back at regular times")
  (right "A program stuck in a loop cannot stop the others")
  (wrong "Each program must give up the CPU by itself"
    "That is the cooperative way. Preemption takes the CPU back whether the program gives it up or not.")
  (hint "Pre-empt: take before the program gives it."))
```

```check
(text
  (ask "What is the part of the kernel called that decides which ready process runs next?")
  (accept "scheduler")
  (accept "the scheduler")
  (hint "It makes the schedule."))
```

So: the scheduler shares the CPU in time slices; Zeitlos preempts with
a tick about 732 times a second and takes ready processes in round
robin.

# Lecture

## Who goes next?

In the last lesson, a process was running, ready or blocked. Often
several processes are ready at once, and only one can have the CPU.

Something must decide which one runs next, and for how long. That is
the scheduler: the part of the kernel that makes this choice.

There are two ways to share the CPU. They differ in one thing: who
gives the CPU up.

```figure
(define k (if (>= (said) 1) (modulo (floor (/ (seconds) 1.2)) 3) -1))
(still
  (sy2-box 200 80 90 40 "CPU" #f)
  (text 75 40 "ready" 'centre 'small 'bold))
(for-range 0 3
  (lambda (i) (sy2-box 30 (+ 54 (* 40 i)) 90 32 (list-ref '("A" "B" "C") i) (= i k))))
(if (>= (said) 1)
  (begin
    (arrow 122 (+ 70 (* 40 k)) 198 100 'ink 1.5)
    (text 245 150 "the scheduler picks" 'centre 'small)))
(if (>= (said) 2) (text 160 205 "who gives the CPU up?" 'centre 'body 'bold))
```

---

## Cooperative

The first way is cooperative multitasking. Each program runs until it
gives up the CPU by itself, and then the next one gets a turn.

That is simple. But it trusts every program. One that never gives up
the CPU, through a bug or bad design, stops the whole system. The
others never run again.

```figure
(define t (seconds))
(define w (if (>= (said) 1) (min 260 (* 40 t)) 60))
(still
  (text 26 64 "A" 'right 'small 'bold)
  (text 26 94 "B" 'right 'small 'bold)
  (text 26 124 "C" 'right 'small 'bold))
(if (= (said) 0)
  (begin
    (rect 32 54 60 14 'grey)
    (rect 92 84 40 14 'grey)
    (rect 132 114 70 14 'grey)
    (text 160 170 "each gives up the CPU itself" 'centre 'small)))
(if (>= (said) 1)
  (begin
    (rect 32 54 w 14 'grey)
    (text 160 170 "A never gives it up" 'centre 'body 'bold)
    (text 160 196 "B and C: stuck for good" 'centre 'small)))
```

---

## Preemptive

The second way is preemptive multitasking. A timer interrupt takes the
CPU away from the running program at regular times, whether the
program likes it or not.

Each time, the kernel's scheduler runs, and may hand the CPU to
another ready process.

So a program stuck in a loop cannot stop the others. It keeps its
turns, but everyone else still gets theirs.

```figure
(define n (min 12 (floor (* 3 (seconds)))))
(still
  (text 26 64 "A" 'right 'small 'bold)
  (text 26 94 "B" 'right 'small 'bold)
  (text 26 124 "C" 'right 'small 'bold)
  (for-range 0 13 (lambda (i) (line (+ 32 (* 20 i)) 40 (+ 32 (* 20 i)) 140 'grey 1))))
(for-range 0 n
  (lambda (i) (rect (+ 33 (* 20 i)) (+ 54 (* 30 (modulo i 3))) 18 14 'grey)))
(if (>= (said) 0) (text 160 30 "a timer interrupt at every line" 'centre 'tiny))
(if (>= (said) 2) (text 160 175 "a stuck A still loses the CPU" 'centre 'body 'bold))
```

---

## The tick

Zeitlos shares its CPU preemptively. Its timer interrupt is called the
tick.

The tick comes every 65,536 cycles of the 48 megahertz clock. 65,536
is two to the sixteen: the timer is a 16-bit counter, and each time it
runs round, a tick comes.

So the ticks in one second are 48 million divided by 65,536. That is
about 732.

```figure
(define t (seconds))
(still (text 160 40 "the tick" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (frame 40 70 240 20 'ink 1)
    (rect 41 71 (* 238 (- (* 2 t) (floor (* 2 t)))) 18 'grey)
    (text 160 110 "16-bit counter: 65,536 cycles" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 160 150 "48,000,000 / 65,536" 'centre 'body)
    (text 160 180 "= about 732 ticks a second" 'centre 'body 'bold)))
```

---

## One slice, slowly

Each process runs for a short time slice, and then the tick may switch
to another. On Zeitlos, one slice is one tick.

So how long is a slice? One second shared into 732 pieces: one
732nd of a second.

That is about 0.00137 seconds, or 1.37 milliseconds.

The usual slip is to mix up the two numbers. 65,536 is the cycles in
one tick. 732 is the ticks in one second.

```figure
(still (text 160 40 "one slice = one tick" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 80 "1 second / 732" 'centre 'body))
(if (>= (said) 2) (text 160 115 "= 0.00137 s = 1.37 ms" 'centre 'big 'bold))
(if (>= (said) 3)
  (begin
    (text 160 165 "65,536: cycles in a tick" 'centre 'small)
    (text 160 187 "732: ticks in a second" 'centre 'small)))
```

---

## Round robin

Zeitlos's scheduler uses round robin. The ready processes take turns in
a fixed order, one slice each. After the last comes the first again.

With A, B and C ready, the slices go A, B, C, A, B, C, and so on.

Which one runs in the 8th slice? The order repeats every 3. Two whole
rounds take 6 slices, and 2 more bring you to B.

```figure
(define n (if (>= (said) 2) 8 (+ 1 (modulo (floor (* 2 (seconds))) 12))))
(define names '("A" "B" "C"))
(still
  (for-range 0 12
    (lambda (i)
      (frame (+ 28 (* 22 i)) 70 20 36 'ink 1)
      (text (+ 38 (* 22 i)) 93 (list-ref names (modulo i 3)) 'centre 'small)
      (text (+ 38 (* 22 i)) 124 (fmt (+ i 1) 0) 'centre 'tiny))))
(frame (+ 26 (* 22 (- n 1))) 68 24 40 'warm 3)
(if (>= (said) 1) (text 160 50 "A, B, C, A, B, C ..." 'centre 'small))
(if (>= (said) 2) (text 160 170 "8 = 3 + 3 + 2: B" 'centre 'body 'bold))
```

---

## Sharing a second

Say 4 processes are ready, and never block. In one second there are
about 732 slices, so each gets about a quarter: 183.

Each turn is so short that every program seems to run all the time.
Your eye cannot see turns of a millisecond or so.

And most processes are blocked, as you saw. Blocked processes take no
turns, so the few that are ready share the CPU among themselves.

```figure
(define t (seconds))
(still
  (frame 40 60 240 24 'ink 1)
  (text 160 50 "one second: 732 slices" 'centre 'small))
(for-range 0 4
  (lambda (i)
    (rect (+ 41 (* 60 i)) 61 58 22 (list-ref '(grey accent warm cool) i))
    (text (+ 70 (* 60 i)) 104 "183" 'centre 'small)))
(if (>= (said) 1) (text 160 145 "too quick to see: all seem to run" 'centre 'small))
(if (>= (said) 2) (text 160 180 "blocked: no turns at all" 'centre 'body 'bold))
```

---

## Giving up the turn early

A process does not have to use all of its slice. If it blocks, waiting
for a key or a reply, it gives up the rest of its turn at once.

On Zeitlos, when a process blocks just after sending a message, the CPU
goes straight to the process that got the message. A request and its
answer then pass quickly, without waiting a round for every other
process.

So a program that is waiting should block, not loop asking. A loop is
ready all the time, and every turn it gets is a whole slice wasted.

```figure
(still
  (text 26 74 "app" 'right 'tiny)
  (text 26 114 "fs" 'right 'tiny)
  (for-range 0 7 (lambda (i) (line (+ 40 (* 40 i)) 50 (+ 40 (* 40 i)) 130 'grey 1))))
(rect 41 64 22 14 'grey)
(if (>= (said) 0) (text 72 60 "blocks" 'left 'tiny))
(if (>= (said) 1)
  (begin
    (arrow 63 78 70 102 'ink 1.5)
    (rect 70 104 18 14 'warm)
    (arrow 88 104 96 80 'ink 1.5)
    (rect 96 64 22 14 'grey)
    (text 160 160 "message, then straight to fs" 'centre 'small)))
(if (>= (said) 2) (text 160 196 "waiting? block, do not loop" 'centre 'body 'bold))
```

```sources
(source "Zeitlos docs: kernel.md, The scheduler (the hand-off; waiting means blocking)")
```

---

## The cost of a tick

Every tick, the kernel itself runs first, to count and to switch. On
this CPU, a slice is only about 8,000 instructions, so that work is not
small.

The kernel's docs measure the tick at about 10 to 17 percent of the
CPU. They record that halving the rate, to about 366 ticks a second, is
the recommended next step.

That is the trade. Faster ticks share the CPU more finely. Slower
ticks waste less of it.

```figure
(still
  (frame 40 60 240 26 'ink 1)
  (text 160 50 "the CPU's time" 'centre 'small))
(rect 41 61 (if (>= (said) 1) 34 20) 24 'warm)
(if (>= (said) 1) (text 58 104 "10-17%: the tick" 'left 'small))
(if (>= (said) 1) (text 160 140 "next step: about 366 a second" 'centre 'small))
(if (>= (said) 2)
  (begin
    (text 160 175 "faster: finer sharing" 'centre 'small 'bold)
    (text 160 197 "slower: less overhead" 'centre 'small 'bold)))
```

---

## In short

The scheduler decides which ready process runs next. Cooperative
sharing trusts each program to give up the CPU. Preemptive sharing
takes it back with a timer.

Zeitlos's tick comes about 732 times a second, so a slice lasts about
one and a third milliseconds. Ready processes take turns by round
robin.

Next, the practice: slices, ticks and turns.

```figure
(define t (floor (* 2 (seconds))))
(still
  (for-range 0 12 (lambda (i) (frame (+ 28 (* 22 i)) 60 20 30 'ink 1))))
(for-range 0 12
  (lambda (i) (text (+ 38 (* 22 i)) 80 (list-ref '("A" "B" "C") (modulo i 3)) 'centre 'small)))
(frame (+ 26 (* 22 (modulo t 12))) 58 24 34 'warm 3)
(if (>= (said) 1) (text 160 130 "732 ticks a second: 1.37 ms each" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 165 "round robin" 'centre 'body))
```
