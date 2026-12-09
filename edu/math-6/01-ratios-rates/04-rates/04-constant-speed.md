# Constant speed

```lesson
(objective "Find a constant speed as a unit rate, such as 150 miles in 3 hours is 50 miles per hour, and use it to find distances and times.")
(standards "6.RP.A.3b")
(minutes 25)
(keywords "constant speed")
```

You can find how fast something goes as a unit rate, and use it.

**Speed** is the distance traveled per unit of time, such as miles per
hour or meters per second. A train that goes the same distance in every
hour moves at a **constant speed**: its speed stays the same.

A train goes 150 miles in 3 hours at a constant speed. Its speed is the
unit rate in miles per hour:

$$ 150 ÷ 3 = 50 $$

50 miles per hour.

```figure
(m6p1-dnl 80 290 80 4 "miles" "hours" '("0" "50" "100" "150" "200") '("0" "1" "2" "3" "4"))
(caption "At a constant speed: 50 miles each hour")
```

```check
(number
  (ask "A cyclist rides 36 miles in 3 hours at a constant speed. What is her speed in miles per hour?")
  (answer 12) (from "36 ÷ 3") (unit "miles per hour")
  (wrong-if 108 "108 is 36 × 3. Per hour is for 1 hour: divide the miles by the hours.")
  (wrong-if 33 "33 is 36 - 3. Share 36 miles equally among 3 hours.")
  (hint "Miles ÷ hours."))
```

---

## Finding a distance

At a constant speed, each hour adds the same distance. So the distance
is the speed times the time:

**distance = speed × time**

At 50 miles per hour for 4 hours: $50 * 4 = 200$ miles.

This works only when the speed stays the same. A car in traffic speeds
up and slows down, so its distance is not simply one speed times the
time.

```check
(number
  (ask "A boat goes at a constant speed of 15 miles per hour for 5 hours. How far does it go?")
  (answer 75) (from "15 * 5") (unit "miles")
  (wrong-if 3 "3 is 15 ÷ 5. Each of the 5 hours adds 15 miles: multiply.")
  (wrong-if 20 "20 is 15 + 5. Each hour adds 15 miles, 5 times.")
  (hint "15 miles each hour, for 5 hours."))
```

---

## Finding a time

To find the time, ask how many hours of the speed fit in the distance:
divide the distance by the speed. At 50 miles per hour, 250 miles take
$250 ÷ 50 = 5$ hours.

```check
(number
  (ask "A truck goes at a constant speed of 60 miles per hour. How many hours does it take to go 300 miles?")
  (answer 5) (from "300 ÷ 60") (unit "hours")
  (wrong-if 18000 "18,000 is 300 × 60. Find how many 60-mile hours fit in 300 miles: divide.")
  (wrong-if 240 "240 is 300 - 60. Divide to find how many hours of 60 miles make 300.")
  (hint "300 ÷ 60 = ?"))
```

---

## Worked example

```example
(example
  (problem "A walker goes 6 kilometers in 2 hours at a constant speed. How far does she go in 5 hours?")
  (step "Speed: 6 ÷ 2 = 3 kilometers per hour.")
  (step "Distance in 5 hours: 3 × 5 = 15 kilometers.")
  (step "Check with a ratio table: 6 : 2 and 15 : 5 both equal 3 kilometers per hour.")
  (answer "15 kilometers"))
```

Now one to finish: a swimmer swims 400 meters in 8 minutes at a
constant speed.

```check
(number
  (ask "What is the swimmer's speed in meters per minute?")
  (answer 50) (from "400 ÷ 8") (unit "meters per minute")
  (wrong-if 3200 "3,200 is 400 × 8. Per minute: divide the meters by the minutes.")
  (hint "400 ÷ 8 = ?"))
```

```check
(number
  (ask "At that constant speed, how many meters does she swim in 20 minutes?")
  (answer 1000) (from "50 * 20") (unit "meters")
  (wrong-if 70 "70 is 50 + 20. Each minute adds 50 meters, 20 times.")
  (hint "50 meters each minute for 20 minutes."))
```

---

## Practice

```check
(text
  (ask "A snail moves 3 feet in 2 minutes at a constant speed. What is its speed in feet per minute, as a decimal?")
  (accept "1.5") (accept "1.50")
  (true "3 ÷ 2 = 1.5")
  (wrong-if "0.67" "That is minutes per foot, about 2 ÷ 3. Feet per minute: 3 ÷ 2.")
  (wrong-if "6" "6 is 3 × 2. Per minute: divide the feet by the minutes.")
  (hint "Feet ÷ minutes."))
```

```check
(number
  (ask "A plane flies at a constant speed of 480 miles per hour. How many hours does it take to fly 1,440 miles?")
  (answer 3) (from "1440 ÷ 480") (unit "hours")
  (wrong-if 960 "960 is 1,440 - 480. Divide to find how many hours of 480 miles make 1,440.")
  (hint "1,440 ÷ 480 = ?"))
```

So: at a constant speed, the speed is the distance per unit of time; distance = speed × time, and time = distance ÷ speed.
