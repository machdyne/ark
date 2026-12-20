# Kilowatt-hours

```lesson
(objective "Compute the energy a device uses in kilowatt-hours and joules, and what it costs at a given price.")
(standards "HS-PS3-1" "HSN-Q.A.1")
(minutes 25)
(keywords "kilowatt-hour")
```

You can work out how much energy a device uses, and what that energy
costs.

Power is energy per second, so the energy a device uses is its power
times the time it runs:

$$ E = P t $$

In watts and seconds, $E$ comes out in joules. A home uses so many
joules that power companies use a bigger unit. The **kilowatt-hour**
(kWh) is the energy a 1 kW device uses in 1 hour:

1 kWh = 1,000 W for 3,600 s = $1000 * 3600$ J = 3,600,000 J.

```sources
(source "OpenStax, Physics (2020), chapter 19, Electrical Circuits")
(source "US Energy Information Administration, Electricity Explained: Measuring Electricity")
```

```check
(number
  (ask "A 2 kW heater runs for 3 hours. How much energy does it use, in kilowatt-hours?")
  (answer 6) (from "2 * 3") (unit "kWh")
  (wrong-if 0.67 "That divides. Energy is power times time: 2 kW x 3 h.")
  (hint "E = P t, with P in kilowatts and t in hours."))
```

---

## Watts and minutes

To get kilowatt-hours, the power must be in kilowatts and the time in
hours. Divide watts by 1,000, and minutes by 60.

```check
(number
  (ask "A 100 W lamp is on for 5 hours. How much energy does it use, in kilowatt-hours?")
  (answer 0.5) (from "100 / 1000 * 5") (unit "kWh")
  (wrong-if 500 "That is in watt-hours. Divide by 1,000 to get kilowatt-hours.")
  (hint "100 W is 0.1 kW."))
```

---

## Kilowatt-hours to joules

Each kilowatt-hour is 3,600,000 J, or $3.6 * 10^6$ J.

```check
(number
  (ask "How many joules is 0.5 kWh?")
  (answer 1800000) (from "0.5 * 3600000") (unit "J")
  (wrong-if 1800 "That multiplies by 3,600 only: watt-hours to joules. A kilowatt-hour is 1,000 times bigger: 3,600,000 J.")
  (wrong-if 500 "That changes kWh to Wh. A watt-hour is 3,600 J, so 0.5 kWh = 500 x 3,600 J.")
  (hint "1 kWh = 3,600,000 J."))
```

---

## What it costs

A power company charges for each kilowatt-hour. The price differs from
place to place and changes over time; here, take a price of 15 cents
per kWh. The cost is the energy in kilowatt-hours times the price of
one kilowatt-hour.

```check
(number
  (ask "At 15 cents per kWh, what does 6 kWh cost, in cents?")
  (answer 90) (from "6 * 15") (unit "cents")
  (wrong-if 0.4 "That divides 6 by 15. The cost is energy times price: 6 x 15.")
  (hint "Multiply the kilowatt-hours by the price of one."))
```

---

## A home's month

This chart shows one example home's use of electricity in a month. It
is an example, not an average: homes differ a great deal with climate,
size and what they heat with.

```figure
(bar-chart '(("Heat" 300) ("Water" 150) ("Fridge" 45) ("Lights" 30) ("Other" 175)) 'cool 320)
(text 40 26 "kWh in one month" 'small)
(caption "One example home, made up for this lesson.")
```

```check
(number
  (ask "At 15 cents per kWh, what does this home's heating cost for the month, in dollars?")
  (answer 45) (from "300 * 15 / 100") (unit "dollars")
  (wrong-if 4500 "That is the cost in cents. Divide by 100 for dollars.")
  (wrong-if 20 "That divides 300 by 15. Multiply: 300 kWh x 15 cents.")
  (hint "300 x 15 cents, then change cents to dollars."))
```

---

## A hair dryer

```example
(example
  (problem "A 1,500 W hair dryer is used 10 minutes a day for 30 days. At 15 cents per kWh, what does that cost?")
  (step "Power: 1,500 W = 1.5 kW. Time: 10 minutes x 30 = 300 minutes = 5 h.")
  (step "Energy: 1.5 x 5 = 7.5 kWh.")
  (step "Cost: 7.5 x 15 = 112.5 cents.")
  (answer "About 113 cents, or 1.13 dollars."))
```

```example
(example
  (problem "A 100 W TV is on 4 hours a day for 30 days. At 15 cents per kWh, what does that cost?")
  (step "Power: 0.1 kW. Time: 4 x 30 = 120 h.")
  (step "Energy: 0.1 x 120 = 12 kWh.")
  (step (number (ask "Cost, in cents?") (answer 180) (from "0.1 * 4 * 30 * 15")
          (wrong-if 1.8 "That is in dollars. In cents: 12 x 15 = 180.")))
  (answer "180 cents, or 1.80 dollars."))
```

---

## Practice

```check
(number
  (ask "A 50 W laptop charger runs for 6 hours. How much energy is that, in kilowatt-hours?")
  (answer 0.3) (from "50 / 1000 * 6") (unit "kWh")
  (wrong-if 300 "That is in watt-hours. Divide by 1,000.")
  (hint "50 W = 0.05 kW."))
```

```check
(number
  (ask "A 2,000 W oven runs for 45 minutes. How much energy does it use, in kilowatt-hours?")
  (answer 1.5) (from "2 * 45 / 60") (unit "kWh")
  (wrong-if 90 "That uses 45 for the time. 45 minutes is 0.75 h.")
  (hint "45 minutes = 0.75 h. Then E = 2 kW x 0.75 h."))
```

```check
(choice
  (ask "Which uses more energy: a 1,000 W kettle for 6 minutes, or a 10 W lamp for 8 hours?")
  (right "The kettle: 0.1 kWh against 0.08 kWh")
  (wrong "The lamp, since it runs much longer"
    "Time matters, but so does power. Kettle: 1 kW x 0.1 h = 0.1 kWh. Lamp: 0.01 kW x 8 h = 0.08 kWh.")
  (wrong "The kettle, by 100 times, since its power is 100 times bigger"
    "Its power is 100 times bigger, but it runs for a much shorter time. Work out both: 0.1 kWh and 0.08 kWh.")
  (hint "Work out P x t for both, in kW and hours."))
```

---

Energy is power times time, $E = P t$; a kilowatt-hour is 1 kW for 1
hour, 3,600,000 J, and the cost is the kilowatt-hours times the price.

# Lecture

## What the meter counts

Every home has an electricity meter. It does not measure how fast you
use energy. It adds up how much you have used.

Power is a rate: joules each second. Energy is the total. So the
energy a device uses is its power times the time it runs: $E = P t$.

```say
(say "Power is a rate: joules each second. Energy is the total. So the energy a device uses is its power times the time it runs: E equals P t.")
```

It is like speed and distance. Speed times time gives distance. Power
times time gives energy.

```figure
(define t (seconds))
(still
  (frame 90 50 140 60 'ink 2)
  (frame 104 66 112 28 'ink 1)
  (text 160 130 "the meter: a running total" 'centre 'small))
(text 160 86 (fmt (+ 4512 (floor (* 0.5 t))) 0) 'centre 'big 'bold)
(text 186 86 "kWh" 'small)
(if (>= (said) 1) (math 160 170 "E = P t" 24))
(if (>= (said) 2) (text 160 210 "speed x time = distance" 'centre 'small))
```

---

## Too many joules

In watts and seconds, the energy comes out in joules. But a home uses
a great many joules.

A 1,200 watt heater, on for one hour, uses 1,200 times 3,600 seconds:
4,320,000 joules. In one hour, from one heater.

So power companies use a much bigger unit.

```figure
(define t (min 3600 (* 600 (seconds))))
(text 160 50 "1,200 W heater" 'centre 'body 'bold)
(text 160 90 (string-append "t = " (fmt t 0) " s") 'centre 'body)
(if (>= (said) 1)
  (text 160 130 (string-append "E = " (fmt (* 1200 t) 0) " J") 'centre 'body 'bold))
(if (>= (said) 2) (text 160 190 "too many joules: a bigger unit" 'centre 'small))
```

---

## The kilowatt-hour

The kilowatt-hour is the energy a 1 kilowatt device uses in 1 hour.

In joules, that is 1,000 watts for 3,600 seconds: 3,600,000 joules.
That is 3.6 million joules in one kilowatt-hour.

So the heater's hour was 1.2 kilowatt-hours. A much friendlier number.

```figure
(math 160 50 "1 kWh = 1 kW x 1 h" 22)
(if (>= (said) 1)
  (begin
    (math 160 100 "= 1000 W x 3600 s" 20)
    (text 160 146 "= 3,600,000 J" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 196 "the heater's hour: 1.2 kWh" 'centre 'body))
```

---

## Kilowatts and hours

To get kilowatt-hours, the power must be in kilowatts and the time in
hours.

Divide watts by 1,000 to get kilowatts. Divide minutes by 60 to get
hours.

A 60 watt lamp is 0.06 kilowatts. Left on for 50 hours, it uses 0.06
times 50: 3 kilowatt-hours.

```figure
(text 160 50 "kW x h = kWh" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 160 90 "W / 1,000 = kW" 'centre 'small)
    (text 160 110 "min / 60 = h" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (el-lamp 80 170 0.5)
    (text 160 166 "60 W = 0.06 kW" 'small)
    (text 160 186 "0.06 x 50 = 3 kWh" 'small 'bold)))
```

---

## Watts are not watt-hours

A common mix-up is kilowatts and kilowatt-hours. They sound alike, but
they measure different things.

A kilowatt is a rate, like kilometers per hour. A kilowatt-hour is an
amount, like a kilometer.

A 2 kilowatt heater always draws 2 kilowatts. How many kilowatt-hours
it uses depends on how long it runs.

```figure
(define t (mc-mod (seconds) 8))
(text 70 50 "kW" 'centre 'big 'bold)
(text 70 74 "a rate" 'centre 'small)
(text 240 50 "kWh" 'centre 'big 'bold)
(text 240 74 "an amount" 'centre 'small)
(if (>= (said) 1)
  (begin
    (text 70 100 "like km/h" 'centre 'small)
    (text 240 100 "like km" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (text 70 160 "2 kW" 'centre 'body)
    (text 240 160 (string-append (fmt (* 2 (/ t 2)) 1) " kWh") 'centre 'body 'bold)
    (text 160 200 (string-append "after " (fmt (/ t 2) 1) " h") 'centre 'small)))
```

---

## What it costs

The power company charges a price for each kilowatt-hour. Prices
differ from place to place and change over time. Here, take 15 cents
per kilowatt-hour.

The cost is the energy in kilowatt-hours times the price of one. So 3
kilowatt-hours cost 3 times 15: 45 cents.

```figure
(text 160 50 "cost = kWh x price" 'centre 'body 'bold)
(text 160 80 "price: 15 cents per kWh" 'centre 'small)
(if (>= (said) 1) (text 160 130 "3 kWh x 15 cents = 45 cents" 'centre 'body))
```

---

## A kettle, slowly

A 2,400 watt kettle boils water for 3 minutes, 4 times a day, for 30
days. What does that cost at 15 cents per kilowatt-hour?

Power first: 2,400 watts is 2.4 kilowatts.

Time: 3 minutes, 4 times a day, for 30 days, is 360 minutes. Divide by
60: 6 hours.

Energy: 2.4 times 6 is 14.4 kilowatt-hours. Cost: 14.4 times 15 is 216
cents, or 2 dollars and 16 cents.

A slip to avoid: leaving the time in minutes gives 864 kilowatt-hours,
sixty times too much.

```figure
(text 24 36 "2,400 W, 3 min x 4 x 30" 'body)
(if (>= (said) 1) (text 24 62 "P = 2.4 kW" 'body))
(if (>= (said) 2) (text 24 88 "t = 360 min = 6 h" 'body))
(if (>= (said) 3)
  (begin
    (text 24 114 "E = 2.4 x 6 = 14.4 kWh" 'body 'bold)
    (text 24 140 "14.4 x 15 = 216 cents" 'body 'bold)))
(if (>= (said) 4) (text 24 180 "not 2.4 x 360: hours, not minutes" 'small))
```

---

## Small but always on

A low power can still add up, if it never stops. A device on standby
might draw 5 watts, all day, every day.

A year has 8,760 hours. 0.005 kilowatts times 8,760 hours is about 44
kilowatt-hours: at 15 cents, about 6 and a half dollars, for doing
nothing useful.

And swapping an old 60 watt bulb for an LED bulb of about 10 watts,
which gives about as much light, cuts that lamp's energy by five
sixths.

```figure
(define f (min 1 (/ (seconds) 6)))
(still
  (line 40 190 290 190 'ink 1.5)
  (text 40 40 "standby, 5 W" 'small 'bold))
(rect 40 70 (* 220 f) 16 'warm)
(frame 40 70 220 16 'ink 1)
(text 40 110 (string-append (fmt (* 8760 f) 0) " h: " (fmt (* 43.8 f) 1) " kWh") 'small)
(if (>= (said) 2)
  (begin
    (rect 80 130 30 60 'grey)
    (frame 80 130 30 60 'ink 1)
    (text 95 210 "60 W" 'centre 'small)
    (rect 200 180 30 10 'warm)
    (frame 200 180 30 10 'ink 1)
    (text 215 210 "10 W LED" 'centre 'small)))
```

```sources
(source "US Department of Energy, Energy Saver: LED Lighting")
```

---

## In short

Energy is power times time: E equals P t.

A kilowatt-hour is 1 kilowatt for 1 hour: 3,600,000 joules. Use
kilowatts and hours to get it.

The cost is the kilowatt-hours times the price of one. Now you
practice.

```figure
(math 160 50 "E = P t" 26)
(if (>= (said) 1) (text 160 110 "1 kWh = 3,600,000 J" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 170 "cost = kWh x price" 'centre 'body))
```
