# Race conditions

```lesson
(objective "Show how a race condition loses an update and name ways to protect a critical section.")
(standards "3A-CS-02")
(minutes 25)
(keywords "race condition" "critical section" "atomic (instruction)" "lock (in software)" "deadlock")
```

When two activities share data, the order of their steps can change the
result, and a switch at the wrong moment can quietly lose work.

Adding 1 to a counter in memory takes three instructions: load, add,
store. Suppose an interrupt comes between a program's load and its
store, and the interrupt handler also adds 1 to the same counter. Step
through it:

```figure
(define s (slider 'step 0 4 0 "Step" 1))
(define mem (list-ref '(5 5 5 6 6) s))
(text 70 30 "program" 'centre 'small 'bold)
(text 190 30 "handler" 'centre 'small 'bold)
(text 280 30 "counter" 'centre 'small 'bold)
(define rows '(("load counter (5)" "" ) ("" "load counter (5)") ("" "add 1, store (6)") ("add 1, store (6)" "") ("" "")))
(for-range 0 4 (lambda (i)
  (if (<= i (- s 1))
      (begin
        (text 70 (+ 60 (* i 26)) (car (list-ref rows i)) 'centre 'tiny)
        (text 190 (+ 60 (* i 26)) (cadr (list-ref rows i)) 'centre 'tiny)
        (text 280 (+ 60 (* i 26)) (fmt (list-ref '(5 5 6 6) i) 0) 'centre 'small)))))
(frame 250 170 60 34 'ink 2)
(text 280 193 (fmt mem 0) 'centre 'body 'bold)
(text 120 193 (if (= s 4) "two adds, but only +1" "") 'centre 'small 'bold)
(caption "Each side adds 1, yet the counter goes from 5 to 6.")
```

The handler's addition is lost. This is a **race condition**: a result
that depends on the timing of two activities that share data.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Doing Several Things at Once")
```

```check
(number
  (ask "The counter starts at 5. Both the program and the handler add 1, with the timing in the figure. What is the counter at the end?")
  (answer 6)
  (wrong-if 7 "7 is what it should be. But the program stored 6 from its old copy, after the handler had stored 6.")
  (hint "The program stores its own result, which it worked out from the 5 it loaded."))
```

---

## Why races are hard

A race shows up only when the switch lands in exactly the wrong place:
perhaps once in a million runs. The program passes every test, then
fails one day for no visible reason. That makes races among the hardest
bugs to find.

The few instructions that must not be interrupted while they use shared
data are a **critical section**.

```check
(choice
  (ask "A program with a race condition passes 1,000 tests. What does that prove?")
  (right "Little: the bad timing may simply not have happened yet")
  (wrong "That the race cannot happen"
    "A race depends on timing. It can stay hidden for thousands of runs and still happen.")
  (wrong "That the tests were wrong"
    "The tests can be right; they just never hit the one bad timing.")
  (hint "When does a race show up?"))
```

---

## Protecting a critical section

- **Turn interrupts off** for the few instructions of the critical
  section, on a computer with one CPU. Simple, but interrupts must not
  stay off for long. Zeitlos programs do this with `maskirq()` around
  short sequences of writes to graphics registers.
- **Atomic instructions**: an **atomic** instruction reads, changes and
  writes a memory location in one step that cannot be divided. RISC-V
  has them in its A extension.
- **Locks**: a **lock** is a variable a program sets before it enters
  a critical section and clears after; any other program that finds it
  set waits.
- **Messages**: if only one program owns the data and others ask it by
  message, nothing is shared. Zeitlos's `fs` serves one request at a
  time, so the file system needs no lock.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Doing Several Things at Once")
(source "Zeitlos docs: app_runtime.md, maskirq(): protecting multi-register hardware sequences; fs_driver.md, Inside fs")
```

```check
(choice
  (ask "Zeitlos's fs takes requests one at a time, in the order they come. Why does that avoid races on the card's data?")
  (right "Only fs touches the data, and it does one thing at a time, so no two changes overlap")
  (wrong "Because the card is too slow for two programs to use"
    "Speed has nothing to do with it. One owner doing one request at a time means nothing is shared.")
  (wrong "Because fs turns interrupts off for every request"
    "fs is an ordinary program and can be switched out. It is safe because no one else touches the data.")
  (hint "Who owns the data?"))
```

---

## Deadlock

Locks bring a danger of their own. Process A holds lock 1 and waits for
lock 2, while process B holds lock 2 and waits for lock 1. Both wait
for ever. That is a **deadlock**. It is avoided by always taking locks
in the same order.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Doing Several Things at Once")
```

```check
(choice
  (ask "Every program takes lock 1 before lock 2, never the other way round. Can A and B deadlock on these two locks?")
  (right "No: whoever gets lock 1 first also gets lock 2, and the other waits at lock 1")
  (wrong "Yes, deadlock can always happen with two locks"
    "Deadlock needs each to hold what the other wants. With one order, nobody can hold lock 2 while waiting for lock 1.")
  (hint "Can anyone hold lock 2 without holding lock 1?"))
```

---

## Practice

```check
(choice
  (ask "Two processes each add 1 to a shared total, 1,000 times. The final total is sometimes 1,996. What is the most likely cause?")
  (right "A race condition: some additions were lost between load and store")
  (wrong "The CPU added wrongly"
    "The CPU adds correctly every time. Updates were lost because a switch came between a load and a store.")
  (wrong "A deadlock"
    "In a deadlock both would stop. Here both finished, with a few updates lost.")
  (hint "4 additions went missing."))
```

```check
(text
  (ask "What is the name for code that must not be interrupted while it uses shared data? (two words)")
  (accept "critical section")
  (accept "a critical section")
  (hint "A section that is critical."))
```

So: a race condition loses updates when a switch splits a load and a
store; turn interrupts off, use atomic instructions or locks, or let
one owner handle all changes by message.
