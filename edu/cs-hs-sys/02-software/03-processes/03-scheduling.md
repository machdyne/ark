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
