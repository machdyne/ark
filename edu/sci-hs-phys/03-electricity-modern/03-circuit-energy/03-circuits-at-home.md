# Circuits at home

```lesson
(objective "Explain why a home's outlets are wired in parallel, and how fuses, circuit breakers and grounding protect people.")
(standards "HS-PS3-3")
(minutes 25)
(keywords "fuse" "circuit breaker")
```

You can explain how the wiring in a home is arranged, and what keeps it
from overheating or giving someone a shock.

This lesson describes how home wiring works, so you understand it. It
does not teach wiring or repairs.

```warn
(warn "Home wiring is for electricians" "Never open an outlet, a switch, a light fitting or the home's electrical panel, and never try to repair wiring, a plug or a damaged cord. Never touch a plug, cord or device with wet hands. The outlets supply about 120 volts in the US and Canada (about 230 volts in much of the world), enough to kill. Any work on home wiring is for a licensed electrician.")
```

```sources
(source "US Occupational Safety and Health Administration, Controlling Electrical Hazards (OSHA 3075)")
```

```check
(choice
  (ask "A wall outlet stops working. What is the safe thing to do?")
  (right "Leave it alone and have an adult call a licensed electrician")
  (wrong "Unscrew its cover and look at the wires"
    "Behind the cover the wires may be live, at about 120 or 230 volts. Opening it risks a deadly shock. That is work for an electrician.")
  (wrong "Push a metal tool into it to test it"
    "Metal in an outlet makes your body part of the circuit. Never put anything but a plug into an outlet.")
  (hint "Which choice keeps your body out of the circuit?"))
```

---

## Outlets in parallel

The outlets supply about 120 volts in the US and Canada. Each outlet
and each light is on its own branch, in parallel. So every device gets
the full voltage, and each can be switched on or off without affecting
the others.

Each device takes its own current, $I = P / V$, and the wires feeding a
group of outlets carry all those currents added together.

```check
(number
  (ask "A 1,200 W heater and a 1,500 W hair dryer run on the same 120 V home circuit. What total current do they draw, in amperes?")
  (answer 22.5) (within 0.05) (from "1200 / 120 + 1500 / 120") (unit "A")
  (wrong-if 10 "That is the heater alone, 1,200 / 120. The dryer adds 1,500 / 120 = 12.5 A, since currents in parallel add.")
  (hint "Find each current with I = P / V, then add them."))
```

---

## Fuses

A current in a wire heats it ($P = I^2 R$). Too much current can make
the wires in a wall hot enough to start a fire. So every home circuit
is protected.

A **fuse** is a short, thin wire in series with the circuit. If the
current goes above the fuse's rating, the thin wire heats up and melts.
That opens the circuit and the current stops. A blown fuse in a home's
fuse box is replaced only with one of the same rating, after the fault
is found: work for a licensed electrician.

```sources
(source "OpenStax, College Physics (2012), section 20.6, Electric Hazards and the Human Body")
```

```check
(choice
  (ask "Why must a blown fuse never be replaced by one with a higher rating?")
  (right "The wires could then carry more current than is safe without the fuse melting")
  (wrong "A higher rating makes the devices use more power"
    "Each device takes its own current, I = P / V, whatever the fuse. The danger is that a bigger fuse lets the wires overheat.")
  (wrong "It would melt too soon"
    "A higher rating melts later, not sooner. That is the danger: the wires can overheat first.")
  (hint "The fuse protects the wires. When would a bigger one melt?"))
```

---

## Circuit breakers

Newer homes usually have circuit breakers instead of fuses. A
**circuit breaker** is a switch that opens by itself when the current is too
large. Once the fault is found and fixed, it can be switched back on.
A breaker that opens again and again means a fault in the wiring or a
device: a job for a licensed electrician.

Switch devices on in this simulated home circuit. Its breaker opens
above 15 A.

```figure
(define a (toggle 'a "Lamp" #t))
(define b (toggle 'b "TV" #f))
(define c (toggle 'c "Heater" #f))
(define d (toggle 'd "Dryer" #f))
(define amps (/ (+ (if a 60 0) (if b 120 0) (if c 1200 0) (if d 1500 0)) 120))
(define trip (> amps 15))
(path '(30 95 30 40 60 40) 'ink 1.5) (path '(110 40 290 40) 'ink 1.5) (path '(30 135 30 180 290 180) 'ink 1.5)
(frame 10 95 40 40 'ink 1.5) (text 30 113 "120 V" 'centre 'tiny) (text 30 126 "supply" 'centre 'tiny)
(frame 60 30 50 20 'ink 1.5) (text 85 44 "15 A" 'centre 'tiny)
(text 85 22 "breaker" 'centre 'tiny)
(for-each
  (lambda (it)
    (let ((x (car it)) (on (cadr it)))
      (dot x 40) (dot x 180)
      (path (list x 40 x 70) 'ink 1.5)
      (el-switch x 70 x 90 on)
      (path (list x 90 x 108) 'ink 1.5) (path (list x 132 x 180) 'ink 1.5)
      (el-lamp x 120 (if (and on (not trip)) 0.6 0))
      (text x 194 (caddr it) 'centre 'tiny)))
  (list (list 140 a "60 W") (list 185 b "120 W") (list 230 c "1200 W") (list 275 d "1500 W")))
(text 160 214 (if trip "breaker open: everything off" (string-append "current: " (fmt amps 1) " A")) 'centre 'small 'bold)
(caption "Each device drawn as a lamp symbol.")
```

```check
(choice
  (ask "In the figure, the lamp and TV are on, and then the heater and the dryer. What happens, and why?")
  (right "The breaker opens: the currents add up to more than 15 A")
  (wrong "Only the dryer goes off, since it was last"
    "The breaker is in series with the whole branch. When it opens, the current stops in every device on it.")
  (wrong "Nothing: each device has its own branch"
    "Each device has its own branch, but all the branches draw their current through the same breaker and wires. 0.5 + 1 + 10 + 12.5 = 24 A.")
  (hint "Add the currents: I = P / V for each device."))
```

---

## Grounding and shocks

Many plugs have a third pin, the ground pin. It joins the metal case
of the device to ground through the home's wiring. If a loose wire inside
touches the case, a large current flows through the grounding wire,
not through a person, and the breaker or fuse opens.

A **ground-fault circuit interrupter** (GFCI; in many countries a
residual-current device, RCD), used where water is near, checks that the current going out to a device equals the current coming
back. If a little goes missing, perhaps through a person, it opens the
circuit in a fraction of a second.

```sources
(source "US Consumer Product Safety Commission, GFCI Fact Sheet (publication 099)")
```

```check
(choice
  (ask "A washing machine's metal case is grounded, and a loose live wire touches it inside. What happens?")
  (right "A large current flows to ground through the grounding wire, and the breaker opens")
  (wrong "The case stays charged until someone touches it"
    "The grounding wire gives the charge a path of very low resistance to ground. The current is so large that the breaker opens at once.")
  (wrong "Nothing, since the case is metal"
    "Metal is a conductor, which is the danger. The grounding wire is what makes it safe.")
  (hint "What does a grounding wire give the current?"))
```

---

## Practice

```check
(number
  (ask "A home circuit runs at 120 V with a 15 A breaker. What is the most power its devices can draw together without opening the breaker, in watts?")
  (answer 1800) (from "120 * 15") (unit "W")
  (wrong-if 8 "That divides. P = I V = 15 x 120.")
  (hint "P = I V."))
```

```check
(choice
  (ask "Why are the lights and outlets in a home wired in parallel, not in series?")
  (right "Each gets the full voltage and works whether the others are on or off")
  (wrong "Parallel wiring uses less current in all"
    "Each branch adds its own current, so the total grows with every device. Parallel is used so each device gets the full voltage on its own branch.")
  (wrong "Series wiring would be more dangerous to touch"
    "In series, switching off one device would switch off all, and they would share the voltage. That is the reason, not safety to touch.")
  (hint "Think of what would happen in series when one lamp is switched off."))
```

```check
(choice
  (ask "What does a fuse do when the current is too large?")
  (right "Its thin wire melts and opens the circuit")
  (wrong "It stores the extra charge"
    "A fuse does not store charge. It is a thin wire that melts, leaving a gap, so no current flows.")
  (wrong "It sends the extra current to ground"
    "That is the grounding wire's job. A fuse melts and opens the circuit.")
  (hint "A fuse is a thin wire in series."))
```

---

Home outlets are wired in parallel; fuses and circuit breakers open a
circuit that carries too much current, and grounding gives a fault
current a safe path.

# Lecture

## Understand it, never touch it

This lesson explains how the wiring in a home works, so that you
understand it. It does not teach you to wire or repair anything.

Home outlets supply about 120 volts in the US and Canada, and about
230 volts in much of the world. That is enough to kill.

So never open an outlet, a switch, a light fitting or the electrical
panel. Never try to repair a plug or a damaged cord, and never touch a
plug or a device with wet hands. Any work on home wiring is for a
licensed electrician.

```figure
(still
  (frame 125 50 70 100 'ink 2)
  (rect 141 78 6 24 'ink)
  (rect 173 78 6 24 'ink)
  (arc 160 132 7 0 180 'ink 1.5)
  (line 153 132 167 132 'ink 1.5))
(text 160 180 (if (>= (said) 1) "about 120 V or 230 V: it can kill" "understand it; do not touch it") 'centre 'small 'bold)
(if (>= (said) 2) (text 160 204 "any wiring work: an electrician" 'centre 'small 'bold))
```

---

## Every outlet its own branch

Every outlet and every light in a home is on its own branch, in
parallel. So each one gets the full voltage.

And each can be switched on or off without affecting the others.

In series, switching one off would switch them all off, and they would
have to share the voltage.

```figure
(define t (seconds))
(define (br x on)
  (dot x 60) (dot x 170)
  (path (list x 60 x 78) 'ink 1.5)
  (el-switch x 78 x 96 on)
  (path (list x 96 x 103) 'ink 1.5)
  (el-lamp x 115 (if on 0.5 0))
  (path (list x 127 x 170) 'ink 1.5))
(still
  (path '(44 95 44 60 270 60) 'ink 1.5)
  (path '(44 135 44 170 270 170) 'ink 1.5)
  (frame 24 95 40 40 'ink 1.5)
  (text 44 113 "120 V" 'centre 'tiny)
  (text 44 126 "supply" 'centre 'tiny)
  (text 160 40 "each on its own branch" 'centre 'small 'bold))
(for-each (lambda (k)
            (br (+ 120 (* 70 k)) (or (< (said) 1) (< (mc-mod (+ t (* 1.7 k)) 4) 2.6))))
          '(0 1 2))
(if (>= (said) 1) (text 160 194 "switch one: the others stay on" 'centre 'small))
(if (>= (said) 2) (text 160 214 "in series: one off, all off" 'centre 'small 'bold))
```

---

## The currents add

Each device takes its own current: I equals P over V. On 120 volts, a
60 watt lamp takes half an ampere, and a 1,200 watt heater takes 10
amperes.

But all the branches start from the same pair of wires. Those wires
carry all the currents added together.

Lamp, TV and heater together: half an ampere, plus 1 for a 120 watt
TV, plus 10. That is 11.5 amperes in the shared wires.

```figure
(still
  (path '(44 95 44 60 270 60) 'ink 1.5)
  (path '(44 135 44 170 270 170) 'ink 1.5)
  (frame 24 95 40 40 'ink 1.5)
  (text 44 113 "120 V" 'centre 'tiny)
  (text 44 126 "supply" 'centre 'tiny)
  (for-each (lambda (it)
              (let ((x (car it)))
                (dot x 60) (dot x 170)
                (path (list x 60 x 103) 'ink 1.5)
                (el-lamp x 115 0.4)
                (path (list x 127 x 170) 'ink 1.5)
                (text x 194 (cadr it) 'centre 'small)))
            '((120 "60 W") (190 "120 W") (260 "1200 W")))
  (text 128 150 "0.5 A" 'small)
  (text 198 150 "1 A" 'small)
  (text 268 150 "10 A" 'small))
(if (>= (said) 1)
  (begin
    (line 44 60 120 60 'warm 4)
    (line 44 170 120 170 'warm 4)
    (text 82 52 "shared" 'centre 'small)))
(if (>= (said) 2) (text 160 214 "0.5 + 1 + 10 = 11.5 A shared" 'centre 'small 'bold))
```

---

## Hot wires

Why does that matter? A current heats the wire it flows through, at a
rate of I squared R.

The wires in the walls have a little resistance. Too much current, and
they can get hot enough to start a fire.

The square makes it worse. Twice the current gives the wires 4 times
the heat.

```figure
(define t (seconds))
(still (math 160 56 "P = I^2 R" 22))
(if (>= (said) 1)
  (begin
    (frame 40 80 240 50 'ink 1)
    (line 50 115 270 115 'warm 3)
    (for-range 0 6
      (lambda (i)
        (let ((x (+ 60 (* 36 i))) (y (- 104 (* 3 (sin (+ (* 4 t) i))))))
          (path (list x y (+ x 4) (- y 6) x (- y 12) (+ x 4) (- y 18)) 'ink 1))))
    (text 160 148 "too hot: a fire risk" 'centre 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 40 180 "I" 'small 'bold)
    (rect 70 170 30 12 'warm)
    (frame 70 170 30 12 'ink 1)
    (text 108 180 "heat x 1" 'small)
    (text 40 206 "2I" 'small 'bold)
    (rect 70 196 120 12 'warm)
    (frame 70 196 120 12 'ink 1)
    (text 198 206 "heat x 4" 'small)))
```

---

## Fuses

So every home circuit is protected. One way is a fuse: a short, thin
wire in series with the circuit.

If the current rises above the fuse's rating, the thin wire heats up
and melts. That opens the circuit, and the current stops.

The fuse is there to protect the wires. A blown fuse is replaced only
with one of the same rating, once the fault is found: work for a
licensed electrician.

```figure
(define t (mc-mod (seconds) 6))
(define blown (and (>= (said) 1) (> t 3)))
(define hot (and (>= (said) 1) (not blown) (> t 1.5)))
(still
  (path '(60 90 60 60 130 60) 'ink 1.5)
  (path '(190 60 260 60 260 98) 'ink 1.5)
  (path '(260 122 260 160 60 160 60 130) 'ink 1.5)
  (frame 40 90 40 40 'ink 1.5)
  (text 60 108 "120 V" 'centre 'tiny)
  (text 60 121 "supply" 'centre 'tiny)
  (frame 130 52 60 16 'ink 1.5)
  (text 160 40 "fuse" 'centre 'small 'bold))
(if blown
  (begin (line 130 60 152 60 'ink 1) (line 168 60 190 60 'ink 1))
  (line 130 60 190 60 (if hot 'warm 'ink) (if hot 3 1)))
(el-lamp 260 110 (if blown 0 1))
(if (>= (said) 1)
  (text 160 196 (cond (blown "melted: the circuit is open")
                      (hot "too much current: it heats")
                      (else "current above the rating?")) 'centre 'small 'bold))
(if (>= (said) 2) (text 160 214 "same rating; an electrician fits it" 'centre 'small))
```

---

## Circuit breakers

Newer homes usually have circuit breakers instead. A breaker is a
switch that opens by itself when the current is too large.

Here the lamp, TV and heater draw 11.5 amperes, under this breaker's
limit of 15. Now add a 720 watt microwave: 6 amperes more, 17.5 in
all. The breaker opens, and every device on it goes off.

Once the fault is fixed, a breaker can be switched back on. One that
opens again and again means a fault: a job for a licensed electrician.

```figure
(define t (seconds))
(define mw (and (>= (said) 1) (or (>= (said) 2) (> (mc-mod t 6) 2))))
(define amps (+ 11.5 (if mw 6 0)))
(define trip (> amps 15))
(still
  (path '(40 95 40 40 70 40) 'ink 1.5)
  (path '(120 40 268 40) 'ink 1.5)
  (path '(40 135 40 180 268 180) 'ink 1.5)
  (frame 20 95 40 40 'ink 1.5)
  (text 40 113 "120 V" 'centre 'tiny)
  (text 40 126 "supply" 'centre 'tiny)
  (frame 70 30 50 20 'ink 1.5)
  (text 95 44 "15 A" 'centre 'tiny))
(for-each
  (lambda (it)
    (let ((x (car it)) (on (cadr it)))
      (dot x 40) (dot x 180)
      (path (list x 40 x 64) 'ink 1.5)
      (el-switch x 64 x 84 on)
      (path (list x 84 x 108) 'ink 1.5)
      (path (list x 132 x 180) 'ink 1.5)
      (el-lamp x 120 (if (and on (not trip)) 0.1 0))
      (text x 194 (caddr it) 'centre 'tiny)))
  (list (list 136 #t "60 W") (list 180 #t "120 W") (list 224 #t "1200 W") (list 268 mw "720 W")))
(text 95 66 (if trip "open" "breaker") 'centre 'tiny 'bold)
(text 160 214 (cond ((>= (said) 2) "fix the fault, then switch it back on")
                    (trip "17.5 A: the breaker opens")
                    (else (string-append "current: " (fmt amps 1) " A"))) 'centre 'small 'bold)
```

---

## A kitchen, slowly

A kitchen circuit at 120 volts has a 20 ampere breaker. Can a 1,500
watt kettle and a 1,000 watt toaster run on it together?

Find the most power the circuit can deliver. P equals I V: 20 times
120, which is 2,400 watts.

The two together draw 2,500 watts. That is more than 2,400, so the
breaker opens.

Check with currents: 12.5 amperes, plus about 8.3, is about 20.8
amperes. Just over 20.

```figure
(still
  (text 24 40 "120 V, 20 A breaker" 'body)
  (text 24 64 "kettle 1,500 W + toaster 1,000 W" 'small))
(if (>= (said) 1) (text 24 96 "most: 20 x 120 = 2,400 W" 'body 'bold))
(if (>= (said) 2) (text 24 128 "2,500 W > 2,400 W: it opens" 'body 'bold))
(if (>= (said) 3) (text 24 164 "12.5 A + 8.3 A = 20.8 A" 'small))
```

---

## The ground pin

Many plugs have a third pin, the ground pin. Through the home's
wiring, it joins the metal case of the device to the ground.

Suppose a loose live wire inside touches the case. A large current
flows through the grounding wire, not through a person, and the
breaker or fuse opens.

Without the ground wire, the case would sit live, waiting for someone
to touch it. That is why a ground pin must never be removed or bent.

```figure
(still
  (frame 140 60 100 90 'ink 2)
  (text 190 52 "metal case" 'centre 'small)
  (line 40 90 170 90 'ink 1.5)
  (frame 170 82 30 16 'ink 1)
  (text 40 82 "live" 'small)
  (line 190 150 190 185 'ink 1.5)
  (line 176 185 204 185 'ink 1.5)
  (line 181 191 199 191 'ink 1.5)
  (line 186 197 194 197 'ink 1.5)
  (text 210 196 "ground" 'small))
(if (>= (said) 1)
  (begin
    (path '(185 98 210 115 240 120) 'ink 1.5)
    (dot 240 120 'warm)
    (arrow 198 156 198 180 'warm 2.5)
    (text 160 214 (if (>= (said) 2) "never remove a ground pin" "a big current: the breaker opens") 'centre 'small 'bold)))
```

---

## A guard near water

Near water, in bathrooms and kitchens, outlets have one more guard: a
ground-fault circuit interrupter, or GFCI. Many countries call it a
residual-current device.

It checks that the current going out to a device equals the current
coming back.

If a little goes missing, perhaps through a person to the ground, it
opens the circuit in a fraction of a second.

```figure
(still
  (frame 40 80 60 60 'ink 1.5)
  (text 70 115 "GFCI" 'centre 'body 'bold)
  (line 100 95 260 95 'ink 1.5)
  (line 100 125 260 125 'ink 1.5)
  (frame 260 80 40 60 'ink 1.5)
  (text 280 72 "device" 'centre 'tiny)
  (arrow 170 95 200 95 'ink 2)
  (arrow 200 125 170 125 'ink 2)
  (text 160 40 "near water: a GFCI" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (text 180 86 "out: 5.00 A" 'centre 'small)
    (text 180 146 (if (>= (said) 2) "back: 4.99 A" "back: 5.00 A") 'centre 'small)))
(if (>= (said) 2)
  (begin
    (arrow 230 125 230 170 'warm 1.5)
    (text 236 168 "leak" 'small)
    (text 160 196 "0.01 A missing: it opens" 'centre 'small 'bold)))
```

---

## In short

Home outlets are wired in parallel: each device gets the full voltage,
and their currents add in the shared wires.

Fuses and breakers open a circuit that carries too much current. A
ground wire gives a fault current a safe path, and a GFCI watches for
current that goes missing.

All work on home wiring is for a licensed electrician. Now practice.

```figure
(still
  (text 160 44 "in parallel: full voltage each" 'centre 'small 'bold)
  (text 160 66 "currents add in the shared wires" 'centre 'small))
(if (>= (said) 1)
  (begin
    (text 160 106 "fuses, breakers: too much current" 'centre 'small)
    (text 160 128 "ground wire, GFCI: a safe path" 'centre 'small)))
(if (>= (said) 2) (text 160 176 "wiring work: an electrician" 'centre 'body 'bold))
```

```sources
(source "US Consumer Product Safety Commission, GFCI Fact Sheet (publication 099)")
```
