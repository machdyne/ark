# Choosing a result: the ALU

```lesson
(objective "Say how a multiplexer chooses a result and what an ALU does.")
(minutes 20)
(keywords "multiplexer" "ALU")
```

A **multiplexer** chooses one of several inputs and passes it to its
output. A select input says which one. A 2-to-1 multiplexer outputs A
when the select bit S is 0, and B when S is 1.

In gates: out = (A AND NOT S) OR (B AND S).

```sources
(source "Timeless Computing (docs/tc.md), Digital Logic: Combinational Circuits")
```

```check
(choice
  (ask "A 2-to-1 multiplexer has A = 0, B = 1 and select S = 1. What is its output?")
  (right "1, the value of B")
  (wrong "0, the value of A"
    "A is passed through only when S is 0. With S = 1, the multiplexer passes B.")
  (wrong "It depends on whether A and B are equal"
    "A multiplexer does not compare. It just passes the input the select bit chooses.")
  (hint "S = 1 chooses B."))
```

---

## More inputs

With more select bits, a multiplexer chooses among more inputs: 2
select bits choose 1 of 4, and 3 choose 1 of 8. A processor uses
multiplexers to choose which value goes into its adder, and which
result is kept.

```check
(number
  (ask "A multiplexer has 16 inputs. How many select bits does it need?")
  (answer 4) (true "2^4 = 16")
  (wrong-if 16 "One bit per input would work, but the select input is a binary number: 4 bits make 16 patterns.")
  (wrong-if 8 "8 bits make 256 patterns, far more than 16.")
  (hint "How many bits make 16 patterns?"))
```

---

## The ALU

An **ALU**, arithmetic logic unit, is the part of a processor that
computes. It holds an adder that can also subtract, gates for AND, OR
and XOR on whole numbers, and a multiplexer that chooses which result
comes out. A few control bits pick the operation.

Choose an operation and move the inputs. Each operation works on all
4 bits at once, bit by bit.

```figure
(define op (choice 'op '("ADD" "AND" "OR" "XOR") "Operation"))
(define a (slider 'a 0 15 12 "A" 1))
(define b (slider 'b 0 15 10 "B" 1))
(define (bw f) (let loop ((i 0) (acc 0))
  (if (> i 3) acc (loop (+ i 1) (+ acc (* (expt 2 i) (f (sy1-bit a i) (sy1-bit b i))))))))
(define r (cond ((= op 0) (modulo (+ a b) 16))
                ((= op 1) (bw (lambda (x y) (* x y))))
                ((= op 2) (bw (lambda (x y) (max x y))))
                (else (bw (lambda (x y) (modulo (+ x y) 2))))))
(text 60 40 "A" 'right 'body 'bold)
(sy1-bits 80 20 4 a 30 #f)
(text 60 90 "B" 'right 'body 'bold)
(sy1-bits 80 70 4 b 30 #f)
(text 250 90 (list-ref '("ADD" "AND" "OR" "XOR") op) 'left 'body 'bold)
(line 70 112 210 112 'ink 2)
(sy1-bits 80 120 4 r 30 #f)
(text 250 140 (fmt r 0) 'left 'body 'bold)
(caption "The multiplexer passes the chosen result.")
```

```check
(text
  (ask "An ALU does AND on 1100 and 1010. What 4 bits come out?")
  (accept "1000")
  (wrong-if "1110" "That is OR. AND gives 1 only where both numbers have a 1, and that is only the leftmost place.")
  (wrong-if "0110" "That is XOR. AND keeps only the places where both bits are 1.")
  (hint "Line up the bits and AND each column."))
```

---

## Every operation at once

Inside the ALU, every operation is worked out at the same time from the
same inputs. The multiplexer simply passes the one that was asked for.
That is simpler and faster than switching circuits on and off.

```check
(choice
  (ask "An ALU is asked to ADD. What happens to the AND, OR and XOR circuits?")
  (right "They still work out their results, but the multiplexer does not pass them")
  (wrong "They are switched off to save time"
    "They have their inputs all the time, so they always compute. The multiplexer chooses the ADD result.")
  (wrong "Their results are added to the sum"
    "Only one result leaves the ALU. The multiplexer passes the chosen one and ignores the rest.")
  (hint "What does the multiplexer do with the results?"))
```

---

## Practice

```check
(text
  (ask "An ALU does XOR on 1111 and 0101. What 4 bits come out?")
  (accept "1010")
  (wrong-if "0101" "That is AND. XOR gives 1 where the bits differ.")
  (wrong-if "1111" "That is OR. XOR gives 0 where both bits are 1.")
  (hint "XOR each column: 1 and 0 differ, 1 and 1 do not."))
```

So: a multiplexer passes the input its select bits choose, and an ALU
computes many results at once and passes the one asked for.
