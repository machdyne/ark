# Thermal equilibrium

```lesson
(objective "Predict the final temperature when a hot and a cold object reach thermal equilibrium, and state the second law of thermodynamics.")
(standards "HS-PS3-4")
(minutes 25)
(keywords "thermal equilibrium" "second law of thermodynamics")
```

You learn to predict the temperature that a hot and a cold object end
up at when they touch, and the law that says which way heat flows.

Drop a hot iron nail into cold water. Heat flows from the nail into the
water: the nail cools and the water warms. The flow stops when both are
at the same temperature. Objects at the same temperature, with no net
heat flowing between them, are in **thermal equilibrium**.

If no heat leaves or enters the pair, as in a well-closed foam cup, the
heat the hot object loses equals the heat the cold object gains:

$$ m_1 c_1 (T_1 - T) = m_2 c_2 (T - T_2) $$

with $T$ the final temperature, $T_1$ the hot start and $T_2$ the cold
start.

```sources
(source "OpenStax, College Physics 2e (2022), section 13.1, Temperature (the zeroth law), and section 14.2, Temperature Change and Heat Capacity")
```

```check
(choice
  (ask "A hot spoon sits in cool water in a closed foam cup. When does heat stop flowing between them?")
  (right "When the spoon and the water reach the same temperature")
  (wrong "When the spoon has given away all its thermal energy"
    "The spoon keeps plenty of thermal energy: its particles still move. Heat stops flowing once there is no temperature difference.")
  (wrong "When the water reaches the spoon's starting temperature"
    "The spoon cools while the water warms, so they meet in between, not at the spoon's first temperature.")
  (hint "Heat flows because of a temperature difference."))
```

---

## Watching it happen

An object at 90 °C goes into 1.0 kg of water at 20 °C. Choose the
object. The final temperature follows from heat lost = heat gained.

```figure
(define k (choice 'obj '("0.5 kg water" "0.5 kg iron") "Hot object"))
(define mc (if (= k 0) (* 0.5 4186) (* 0.5 452)))
(define tf (/ (+ (* mc 90) (* 4186 20)) (+ mc 4186)))
(define (ty t) (- 200 (* 1.6 t)))
(define (curve t0 role)
  (let loop ((i 40) (pts '()))
    (if (< i 0) (path pts role 2)
        (loop (- i 1) (cons (+ 50 (* 6 i)) (cons (ty (+ tf (* (- t0 tf) (exp (/ i -8))))) pts))))))
(line 50 40 50 200 'ink 1.5)
(line 50 200 300 200 'ink 1.5)
(for-range 0 6 (lambda (j) (line 46 (ty (* 20 j)) 50 (ty (* 20 j)) 'ink 1)
                           (text 42 (+ (ty (* 20 j)) 3) (fmt (* 20 j) 0) 'right 'tiny)))
(text 56 40 "T (°C)" 'small)
(text 300 214 "time" 'right 'small)
(curve 90 'warm)
(curve 20 'cool)
(line 50 (ty tf) 300 (ty tf) 'grey 1)
(text 296 (- (ty tf) 5) (string-append (fmt tf 1) " °C") 'right 'small 'bold)
(text 110 (ty 84) "hot object" 'small)
(text 110 (ty 10) "water" 'small)
(caption "The shape of the curves is typical; the end is exact.")
```

```check
(choice
  (ask "Why does the iron change the water's temperature so much less than the same mass of hot water does?")
  (right "Iron's specific heat capacity is much smaller, so it gives up less heat as it cools")
  (wrong "Iron is a metal, so it keeps its heat inside"
    "Iron passes heat very easily. It simply has less to give: cooling 1 kg of iron by 1 K releases only 452 J, against 4,186 J for water.")
  (wrong "Iron is denser, so it cools faster"
    "The masses are the same, 0.5 kg. What differs is the heat each kilogram gives per kelvin, the specific heat capacity.")
  (hint "Heat given up = m c (T_1 - T). What differs between iron and water?"))
```

---

## Worked example

```example
(example
  (problem "You mix 0.20 kg of water at 80 °C with 0.30 kg of water at 20 °C in a foam cup. What is the final temperature?")
  (step "Heat lost by the hot water = heat gained by the cool water. Both are water, so c cancels.")
  (step "0.20 (80 - T) = 0.30 (T - 20), so 16 - 0.20 T = 0.30 T - 6.")
  (step "22 = 0.50 T, so T = 44 °C.")
  (answer "44 °C"))
```

```example
(example
  (problem "You mix 1.0 kg of water at 60 °C with 3.0 kg of water at 20 °C. What is the final temperature?")
  (step "1.0 (60 - T) = 3.0 (T - 20), so 60 - T = 3.0 T - 60.")
  (step (number (ask "T, in °C?") (answer 30) (unit "°C") (from "(1.0 * 60 + 3.0 * 20) / (1.0 + 3.0)")
    (wrong-if 40 "40 °C is halfway, which would be right for equal masses. There is 3 times as much cool water, so the result is nearer 20 °C.")
    (hint "120 = 4.0 T.")))
  (answer "30 °C"))
```

---

## The second law of thermodynamics

Nobody has ever seen a cold drink warm a hot room by itself, or heat
leave a cup of cool water to make it colder while the room gets
warmer. This is a law of nature, the
**second law of thermodynamics**: heat never flows by itself from a
colder object to a hotter one.

A refrigerator does move energy from its cold inside to the warmer
kitchen, but not by itself: it needs a supply of work to do so.

```sources
(source "OpenStax, College Physics 2e (2022), section 15.3, Introduction to the Second Law of Thermodynamics: Heat Engines and Their Efficiency")
```

```check
(choice
  (ask "Which would break the second law of thermodynamics?")
  (right "An ice cube in warm lemonade gets colder while the lemonade warms up")
  (wrong "A refrigerator cools its inside while the kitchen warms"
    "A refrigerator moves energy from cold to hot, but only by using work from outside. The law forbids heat doing this by itself.")
  (wrong "A hot pan cools down on a counter"
    "Heat flowing from the hot pan to the cooler room is exactly what the law allows.")
  (hint "The law is about heat flowing by itself from colder to hotter."))
```

---

## Practice

```check
(number
  (ask "A 0.50 kg iron block at 100 °C is dropped into 1.0 kg of water at 20 °C in a foam box. What is the final temperature, to the nearest tenth of a degree? Iron: 452 J/(kg K). Water: 4,186 J/(kg K).")
  (answer 24.1) (within 0.05) (unit "°C") (from "(0.50 * 452 * 100 + 1.0 * 4186 * 20) / (0.50 * 452 + 1.0 * 4186)")
  (wrong-if 46.7 "That treats iron like water, weighting by mass alone. Each must be weighted by m c, and iron's c is much smaller.")
  (wrong-if 60 "60 °C is halfway between the two. Heat lost = heat gained, weighted by m c, puts the result much nearer the water's temperature.")
  (hint "Heat lost by iron: 0.50 * 452 * (100 - T). Heat gained by water: 1.0 * 4,186 * (T - 20).")
  (hint "T = (226 * 100 + 4,186 * 20) / (226 + 4,186)."))
```

```check
(choice
  (ask "A hot drink and a cold drink sit on a table for many hours. What happens?")
  (right "Both end at the temperature of the room")
  (wrong "The cold drink stays cold, because it has no heat to lose"
    "Objects do not hold heat. The room is warmer than the cold drink, so heat flows into it until they match.")
  (wrong "They swap temperatures"
    "Heat flows only from hotter to colder, and stops when the temperatures are equal. Each drink comes to the room's temperature.")
  (hint "Each drink and the room move toward thermal equilibrium."))
```

So: heat flows from hot to cold until thermal equilibrium, heat lost
equals heat gained, and by the second law it never flows the other way
by itself.

# Lecture

## Meeting in between

Put a hot block against a cold block of the same metal and size. Heat
flows from the hot block into the cold one. The hot one cools, and the
cold one warms.

The flow slows as the two temperatures get closer, and when they are
equal, it stops. Objects at the same temperature, with no net heat
flowing between them, are in thermal equilibrium.

Notice where they meet: somewhere in between. The hot one does not
cool all the way to the cold one's start, and the cold one does not
warm all the way up.

```figure
(still
  (graph 50 100 240 90 0 10 0 100)
  (graph-axes 2 20 "time" "T (°C)")
  (plot (lambda (t) (+ 50 (* 30 (exp (/ t -2))))) 'warm 2)
  (plot (lambda (t) (- 50 (* 30 (exp (/ t -2))))) 'cool 2))
(graph 50 100 240 90 0 10 0 100)
(define t (min 10 (mc-mod (seconds) 12)))
(define e (exp (/ t -2)))
(define th (+ 50 (* 30 e)))
(define tc (- 50 (* 30 e)))
(rect 70 40 50 40 'warm)
(frame 70 40 50 40 'ink 1.5)
(rect 200 40 50 40 'cool)
(frame 200 40 50 40 'ink 1.5)
(text 95 34 (string-append (fmt th 0) " °C") 'centre 'small)
(text 225 34 (string-append (fmt tc 0) " °C") 'centre 'small)
(if (> e 0.05) (arrow 125 60 (+ 125 (* 70 e)) 60 'ink 2))
(plot-point t th 'warm)
(plot-point t tc 'cool)
(if (>= (said) 1)
  (begin
    (line (gx 0) (gy 50) (gx 10) (gy 50) 'grey 1)
    (text (gx 10) (- (gy 50) 6) "equilibrium" 'right 'tiny)))
(if (>= (said) 2) (text 160 94 "they meet in between" 'centre 'small 'bold))
```

---

## The particles

Look closer, at the particles. Temperature measures their average
kinetic energy. In the hot object they jiggle fast. In the cold one,
slowly.

Where the two touch, particles collide. In a collision, a fast
particle usually gives energy to a slow one. So on average, energy
passes from hot to cold.

At equilibrium the collisions go on. But now energy passes each way
equally, so there is no net flow, and the averages stay the same.

```figure
(still
  (frame 40 60 120 100 'ink 1.5)
  (frame 160 60 120 100 'ink 1.5))
(define t (seconds))
(define f (if (>= (said) 2) 1 (if (= (said) 1) (min 1 (/ t 8)) 0)))
(define (dots x0 a role)
  (for-range 0 4
    (lambda (i)
      (for-range 0 3
        (lambda (j)
          (let ((ph (+ (* 1.7 i) (* 2.3 j))))
            (circle (+ x0 15 (* 30 i) (* a (sin (+ (* 9 t) ph))))
                    (+ 80 (* 30 j) (* a (cos (+ (* 7 t) (* 1.3 ph))))) 4 role)))))))
(dots 40 (- 7 (* 3 f)) 'warm)
(dots 160 (+ 1 (* 3 f)) 'cool)
(if (< (said) 2)
  (begin
    (text 100 50 "hot: fast" 'centre 'small)
    (text 220 50 "cold: slow" 'centre 'small))
  (text 160 50 "the same average" 'centre 'small))
(if (= (said) 1) (text 160 190 "fast gives to slow" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 190 "equal: no net flow" 'centre 'small 'bold))
```

---

## Heat lost, heat gained

Now count the energy. Put the pair in a well-closed foam cup, so no
heat gets in or out.

Then energy is conserved. Every joule the hot object loses, the cold
object gains: heat lost equals heat gained.

Each side is m c times a temperature change:
$m_1 c_1 (T_1 - T) = m_2 c_2 (T - T_2)$, where T is the final
temperature.

```say
(say "Each side is m c times a temperature change: m one c one, times T one minus T, equals m two c two, times T minus T two. Here T is the final temperature.")
```

Write each change as a positive number: the hot object's start minus
the end, and the cold object's end minus the start.

```figure
(still
  (path '(90 80 110 190 210 190 230 80) 'ink 2)
  (line 86 78 234 78 'ink 3)
  (line 100 112 220 112 'cool 1)
  (rect 112 100 8 70 'grey))
(if (>= (said) 1) (text 160 40 "heat lost = heat gained" 'centre 'small 'bold))
(if (>= (said) 2) (math 160 66 "m_1 c_1 (T_1 - T) = m_2 c_2 (T - T_2)" 16))
(text 160 214 (if (>= (said) 3) "changes: T1 - T and T - T2" "closed: no heat in or out") 'centre 'small)
```

---

## Where in between?

If the two are the same material and the same mass, they meet exactly
halfway. A kilogram of water at 80 degrees and a kilogram at 20 end at
50.

If not, the end is pulled toward the one with more m c. Two kilograms
of water at 70 degrees and half a kilogram at 20 end at 60, much
nearer the bigger one.

It works like a balance. The final temperature is an average of the
two starting temperatures, weighted by m c.

```figure
(still (number-line 40 280 170 0 100 10 20))
(define (tx v) (+ 40 (* 2.4 v)))
(define (blk v s lab)
  (rect (- (tx v) (/ s 2)) (- 120 s) s s 'grey)
  (frame (- (tx v) (/ s 2)) (- 120 s) s s 'ink 1.5)
  (text (tx v) (- 114 s) lab 'centre 'tiny))
(define (pivot v)
  (poly (list (tx v) 122 (- (tx v) 8) 138 (+ (tx v) 8) 138) 'ink)
  (text (tx v) 154 "T" 'centre 'small 'bold))
(if (= (said) 0)
  (begin
    (line (tx 20) 121 (tx 80) 121 'ink 3)
    (blk 20 20 "1 kg")
    (blk 80 20 "1 kg")
    (pivot 50)
    (text 160 44 "same mass, same material: halfway" 'centre 'small)))
(if (>= (said) 1)
  (begin
    (line (tx 20) 121 (tx 70) 121 'ink 3)
    (blk 20 14 "0.5 kg")
    (blk 70 28 "2 kg")
    (pivot 60)
    (text 160 44 "more m c pulls T its way" 'centre 'small)))
(if (>= (said) 2) (text 160 212 "T: an average weighted by m c" 'centre 'small 'bold))
```

---

## Iron into water

Now drop half a kilogram of iron at 90 degrees into 1 kilogram of
water at 20.

Iron's c is 452, and water's is 4,186. So the iron's m c is only 226,
against the water's 4,186. The water wins the balance by far.

The end is about 23.6 degrees. The iron falls about 66 degrees, while
the water rises less than 4. Yet each change is the same energy, about
15,000 joules.

```figure
(still
  (frame 90 40 20 150 'ink 1.5)
  (frame 210 40 20 150 'ink 1.5)
  (text 100 206 "iron, 0.5 kg" 'centre 'small)
  (text 220 206 "water, 1 kg" 'centre 'small))
(define t (if (>= (said) 2) (min 10 (mc-mod (seconds) 12)) 0))
(define e (exp (/ t -2)))
(define ti (+ 23.6 (* 66.4 e)))
(define tw (- 23.6 (* 3.6 e)))
(rect 92 (- 190 (* 1.5 ti)) 16 (* 1.5 ti) 'warm)
(rect 212 (- 190 (* 1.5 tw)) 16 (* 1.5 tw) 'cool)
(text 116 (- 194 (* 1.5 ti)) (string-append (fmt ti 1) " °C") 'small)
(text 236 (- 194 (* 1.5 tw)) (string-append (fmt tw 1) " °C") 'small)
(if (>= (said) 1) (text 300 40 "m c: 226 vs 4,186" 'right 'small 'bold))
(if (>= (said) 2) (text 300 60 "about 15,000 J each" 'right 'small))
```

---

## An example, slowly

You pour 0.5 kilograms of water at 90 degrees into 1.0 kilogram of
water at 20, in a foam cup. What is the final temperature?

Both are water, so c cancels. Heat lost equals heat gained: 0.5 times
90 minus T, equals 1.0 times T minus 20.

Multiply out: 45 minus 0.5 T equals T minus 20. Add 0.5 T and 20 to
both sides: 65 equals 1.5 T.

So T is 65 over 1.5, about 43.3 degrees. Check it: that is between 20
and 90, and nearer 20, where there is more water.

```figure
(still
  (number-line 40 280 196 0 100 10 20)
  (nl-mark 20 'cool "20")
  (nl-mark 90 'warm "90"))
(text 24 34 "0.5 kg at 90 °C + 1.0 kg at 20 °C" 'small)
(if (>= (said) 1) (text 24 62 "0.5 (90 - T) = 1.0 (T - 20)" 'body))
(if (>= (said) 2)
  (begin
    (text 24 90 "45 - 0.5 T = T - 20" 'body)
    (text 24 114 "65 = 1.5 T" 'body)))
(if (>= (said) 3)
  (begin
    (text 24 144 "T = 65 / 1.5 = 43.3 °C" 'body 'bold)
    (nl-mark 43.3 'ink "T")))
```

---

## Only one way

Every time, heat flowed from hot to cold. Nobody has ever seen it go
the other way by itself: a cool spoon in hot soup getting colder,
while the soup gets hotter.

This is a law of nature, the second law of thermodynamics: heat never
flows by itself from a colder object to a hotter one.

Energy would be conserved either way. The second law is a separate
rule. It says which way things go.

```figure
(still
  (rect 40 80 70 50 'warm)
  (frame 40 80 70 50 'ink 1.5)
  (text 75 150 "hot" 'centre 'small)
  (rect 210 80 70 50 'cool)
  (frame 210 80 70 50 'ink 1.5)
  (text 245 150 "cold" 'centre 'small)
  (arrow 115 92 205 92 'ink 2.5)
  (text 160 84 "by itself" 'centre 'small))
(arrow 205 120 115 120 'grey 2)
(line 150 110 170 130 'bad 2.5)
(line 150 130 170 110 'bad 2.5)
(text 160 146 "never by itself" 'centre 'small 'bold)
(if (>= (said) 1) (text 160 190 "second law of thermodynamics" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 212 "energy is conserved either way" 'centre 'small))
```

---

## The refrigerator

A refrigerator does move energy from its cold inside to the warmer
kitchen. But not by itself: it uses work, from electricity, to pump
the energy out.

That is why the back of a refrigerator feels warm. It gives the
kitchen the energy taken from inside, plus the work it used.

So leaving its door open does not cool the kitchen. Over time, it
warms it a little.

```figure
(still
  (frame 60 50 90 150 'ink 2)
  (line 60 110 150 110 'ink 1)
  (text 105 84 "cold" 'centre 'small)
  (path '(158 60 168 75 158 90 168 105 158 120 168 135 158 150 168 165) 'ink 1.5))
(define p (mc-mod (* 40 (seconds)) 60))
(arrow (+ 110 (* 0.5 p)) 84 (+ 130 (* 0.5 p)) 84 'cool 2)
(arrow (+ 175 p) 120 (+ 195 p) 120 'warm 2.5)
(text 205 106 "heat out" 'centre 'small)
(arrow 260 184 155 184 'ink 1.5)
(text 300 176 "work in" 'right 'small)
(if (>= (said) 1) (text 300 40 "the back: warm" 'right 'small 'bold))
(if (>= (said) 2) (text 160 214 "door open: the kitchen warms" 'centre 'small 'bold))
```

---

## In short

Heat flows from hot to cold until the two reach the same temperature:
thermal equilibrium.

In a closed cup, heat lost equals heat gained, so the final temperature
is an average weighted by m c.

And by the second law, heat never flows by itself from colder to
hotter. Next, you practice.

```figure
(still (text 160 50 "hot to cold, until equal" 'centre 'body 'bold))
(if (>= (said) 1) (text 160 110 "heat lost = heat gained" 'centre 'body))
(if (>= (said) 2) (text 160 170 "never cold to hot by itself" 'centre 'body 'bold))
```
