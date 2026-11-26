# A traffic light

```lesson
(objective "Design a traffic-light controller as states with a timer, and trace it cycle by cycle.")
(minutes 30)
```

A busy main road crosses a quiet side road. The main road should stay
green until a car waits on the side road. A sensor in the side road
gives the input S: 1 when a car is waiting.

The lights change slowly, so the machine runs on a slow tick: one
rising edge every 10 seconds. A counter on a fast clock makes such a
tick, since its top bits run at a fraction of the clock's frequency.
This slow tick is the controller's timer.

```check
(choice
  (ask "A counter runs on a fast clock. How can it give a slow tick for the lights?")
  (right "Use one of its high bits, which goes up and down far more slowly")
  (wrong "Use its lowest bit, Q0"
    "Q0 runs at half the clock's frequency: still fast. Each higher bit halves the frequency again.")
  (wrong "Make the counter count down"
    "Counting down does not slow it. A high bit of the count changes much less often than the clock.")
  (hint "Each bit of a counter runs at half the speed of the bit below it."))
```

---

## The states

Four states, each with its lights as outputs:

| state | main road | side road |
| MG | green | red |
| MY | yellow | red |
| SG | red | green |
| SY | red | yellow |

Transitions, one per tick:

- MG: stay while S = 0; go to MY when S = 1.
- MY goes to SG, SG goes to SY, and SY goes back to MG, whatever S is.

The lights depend only on the state, so this is a Moore machine.

```figure
(fp1-state 80 60 28 "MG" #t)
(fp1-state 240 60 28 "MY" #f)
(fp1-state 240 170 28 "SG" #f)
(fp1-state 80 170 28 "SY" #f)
(fp1-link 80 60 240 60 28 0 "S = 1")
(fp1-link 240 60 240 170 28 0 "")
(fp1-link 240 170 80 170 28 0 "")
(fp1-link 80 170 80 60 28 0 "")
(fp1-loop 80 60 28 "S = 0")
(caption "The controller: only MG waits for an input")
```

```sources
(source "Harris and Harris, Digital Design and Computer Architecture, 2nd ed. (Morgan Kaufmann, 2012), section 3.4, the traffic light controller example")
```

```check
(choice
  (ask "The controller is in MY. What is the next state?")
  (right "SG, whatever S is")
  (wrong "MG, if S = 0"
    "Only MG looks at S. From MY the machine always goes on to SG, so the main road never goes from yellow back to green.")
  (wrong "MY, until S = 0"
    "MY lasts one tick. Its arrow leads to SG with no input on it.")
  (hint "Find the arrow leaving MY."))
```

---

## Tracing it

The machine starts in MG. Before the ticks, S is 0, 0, 1, 1, 0, 0, 1.
Move the slider through the ticks and watch the two lights.

```figure
(define n (slider 'n 0 7 0 "Ticks" 1))
(define ss '(0 0 1 1 0 0 1))
(define (nx st s) (cond ((= st 0) (if (= s 1) 1 0)) ((= st 3) 0) (else (+ st 1))))
(define (st k) (if (= k 0) 0 (nx (st (- k 1)) (list-ref ss (- k 1)))))
(define x (st n))
(define names '("MG" "MY" "SG" "SY"))
(define (light cx main)
  (let ((on (list-ref (if main '(2 1 0 0) '(0 0 2 1)) x)))
    (frame (- cx 18) 30 36 100 'ink 1.5)
    (for-range 0 3 (lambda (k)
      (if (= k on) (circle cx (+ 47 (* k 33)) 12 'ink) (ring cx (+ 47 (* k 33)) 12 'ink 1))))))
(light 70 #t)
(light 250 #f)
(text 70 150 "main" 'centre 'small)
(text 250 150 "side" 'centre 'small)
(text 160 70 (list-ref names x) 'centre 'big)
(text 160 190 (if (= n 0) "start" (string-append "tick " (fmt n 0) ", S was " (fmt (list-ref ss (- n 1)) 0))) 'centre 'body)
(caption "Top: red, middle: yellow, bottom: green")
```

```check
(text
  (ask "Which state is the controller in after tick 4?")
  (accept "SG")
  (wrong-if "MY" "MY lasts just one tick. S = 1 before tick 3 moved MG to MY, and tick 4 moves MY on to SG.")
  (wrong-if "MG" "S became 1 before tick 3, so the machine left MG then.")
  (hint "Use the slider and stop at tick 4."))
```

---

## Safe by design

In every state, at least one road is red. So both roads can never be
green at once, whatever S does. A state machine makes this easy to
check: look at the outputs of each state.

```check
(choice
  (ask "Which state could make a crash likely, if a designer added it?")
  (right "A state with both roads green")
  (wrong "A state with both roads red"
    "Both red is safe: everyone waits. It wastes a little time, but no one crosses into traffic.")
  (wrong "A state that lasts two ticks"
    "How long a state lasts does not matter for safety. What matters is that the two roads are never green together.")
  (hint "Which combination of lights lets cars from both roads drive into the crossing?"))
```

---

## Practice

```example
(example
  (problem "The controller is in MG and S stays 1 for a long time. List the states over the next 4 ticks.")
  (step "Tick 1: S = 1, so MG goes to MY.")
  (step "Ticks 2 and 3: MY to SG, SG to SY.")
  (step "Tick 4: SY to MG.")
  (answer "MY, SG, SY, MG. Then, with S still 1, it starts over."))
```

```check
(number
  (ask "With one tick every 10 seconds, how many seconds is the side road green each time?")
  (answer 10)
  (wrong-if 20 "SG lasts one tick, then the machine always goes on to SY. One tick is 10 seconds.")
  (hint "How many ticks does the machine stay in SG?"))
```

```check
(number
  (ask "How many flip-flops does this controller's state register need?")
  (answer 2)
  (true "2^2 = 4")
  (wrong-if 4 "One flip-flop per state would work, but 2 bits already make the 4 patterns needed.")
  (hint "4 states."))
```

So: a traffic light is a state machine whose states set the lights, a
slow tick from a counter is its timer, and checking each state's
outputs shows it is safe.
