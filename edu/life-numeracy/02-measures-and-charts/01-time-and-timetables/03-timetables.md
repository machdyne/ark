# Timetables

```lesson
(objective "Read a bus or train timetable to find a departure and how long a trip takes.")
(minutes 20)
(keywords "table" "timetable")
```

You can find the bus or train you need on a timetable and work out how long the trip takes.

A **table** sets out numbers or words in a grid. A **row** runs across; a **column** runs down. A **timetable** is a table of the times a bus or train leaves each stop. This one is a made-up bus route: each row is a stop, each column is one bus.

| Stop | Bus A | Bus B | Bus C |
|---|---|---|---|
| Station | 07:15 | 08:05 | 09:20 |
| Market St | 07:24 | 08:16 | 09:29 |
| Hospital | 07:38 | 08:33 | 09:43 |
| College | 07:50 | 08:47 | 09:55 |

To follow one bus, read down its column.

```check
(text
  (ask "Bus B leaves the Station at 08:05. When does it get to the Hospital? Write it like 10:45.")
  (accept "08:33") (accept "8:33") (accept "0833") (accept "08.33") (accept "8.33")
  (accept "8:33 am") (accept "8:33 a.m.") (accept "8:33am")
  (wrong-if "07:38" "That is in the Bus A column. Bus B is the next column: read down it to the Hospital row.")
  (wrong-if "08:16" "That is Market St. Go down one more row to the Hospital.")
  (hint "Find the Bus B column, then the Hospital row."))
```

---

## Finding the bus you need

To arrive by a certain time, look along the row of the stop where you get off. Pick the latest time that is not after when you need to be there; then read up that column to see when to leave.

```check
(choice
  (ask "You must be at the College by 09:00. You get on at Market St. Which bus do you take?")
  (right "Bus B, leaving Market St at 08:16")
  (wrong "Bus C, leaving Market St at 09:29"
    "Bus C reaches the College at 09:55, which is after 09:00. You would be late.")
  (wrong "Bus A, leaving Market St at 07:24"
    "Bus A gets you there in time, but at 07:50 -- over an hour early. Bus B arrives at 08:47 and is still on time.")
  (hint "Look along the College row. Which times are before 09:00?")
  (hint "Pick the later of those, then read up to Market St."))
```

---

## How long is the trip?

The time from one stop to another is a duration: count on from the earlier time to the later one in the same column.

```check
(number
  (ask "How many minutes does Bus C take from the Station to the College?")
  (answer 35) (unit "minutes") (from "40 + 55 - 60")
  (wrong-if 23 "That is the trip to the Hospital, at 09:43. The College is one row further down: 09:55.")
  (hint "Read down the Bus C column: 09:20 to 09:55."))
```

---

## A worked example

```example
(example
  (problem "On Bus A, how long is it from Market St to the College?")
  (step "Read down the Bus A column: Market St is 07:24, College is 07:50.")
  (step "Count on: 07:24 to 07:30 is 6 minutes.")
  (step "07:30 to 07:50 is 20 minutes.")
  (answer "6 + 20 = 26 minutes."))
```

```check
(number
  (ask "Now you: on Bus B, how many minutes from the Station to the Hospital?")
  (answer 28) (unit "minutes") (from "33 - 5")
  (wrong-if 33 "Bus B leaves the Station at 08:05, not 08:00. From 08:05 to 08:33 is 28 minutes.")
  (hint "Bus B: Station 08:05, Hospital 08:33."))
```

---

## Practice

The same trip can take a different time on different buses, for example because of traffic at rush hour. Timetables show this.

```check
(choice
  (ask "Which bus takes the longest from the Station to the College?")
  (right "Bus B: 42 minutes" (true "47 + 60 - 65 = 42"))
  (wrong "Bus C: 35 minutes"
    "35 minutes is the shortest time here: Bus A takes 35 too. Bus B takes 08:05 to 08:47, which is 42 minutes.")
  (wrong "Bus A: 35 minutes"
    "Bus A takes 07:15 to 07:50, which is 35 minutes. Bus B takes 42.")
  (hint "Work out each bus from its first row to its last row."))
```

```check
(text
  (ask "You miss Bus A at the Hospital. When is the next bus from the Hospital? Write it like 10:45.")
  (accept "08:33") (accept "8:33") (accept "0833") (accept "08.33") (accept "8.33")
  (accept "8:33 am") (accept "8:33 a.m.") (accept "8:33am")
  (wrong-if "09:43" "That is Bus C. Bus B comes first, at 08:33.")
  (hint "Read along the Hospital row to the next column."))
```

A timetable is a table: read down a column to follow one bus, and along a row to see every bus at one stop.

# Lecture

## Rows and columns

A table sets out numbers or words in a grid. It looks busy at first,
but it has only two directions.

A row runs across. A column runs down.

Every entry sits where one row meets one column. To find it, you need
both: which row, and which column.

```figure
(still
  (text 160 50 "Bus A" 'centre 'small 'bold) (text 220 50 "Bus B" 'centre 'small 'bold) (text 280 50 "Bus C" 'centre 'small 'bold)
  (text 24 80 "Station" 'left 'small) (text 24 104 "Market St" 'left 'small)
  (text 24 128 "Hospital" 'left 'small) (text 24 152 "College" 'left 'small)
  (text 160 80 "07:15" 'centre 'small) (text 220 80 "08:05" 'centre 'small) (text 280 80 "09:20" 'centre 'small)
  (text 160 104 "07:24" 'centre 'small) (text 220 104 "08:16" 'centre 'small) (text 280 104 "09:29" 'centre 'small)
  (text 160 128 "07:38" 'centre 'small) (text 220 128 "08:33" 'centre 'small) (text 280 128 "09:43" 'centre 'small)
  (text 160 152 "07:50" 'centre 'small) (text 220 152 "08:47" 'centre 'small) (text 280 152 "09:55" 'centre 'small))
(if (= (said) 1)
  (begin
    (frame 20 114 280 20 'warm 2)
    (frame 196 36 48 124 'cool 2)
    (text 160 190 "a row across, a column down" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (frame 196 114 48 20 'warm 2)
    (text 160 190 "one row meets one column" 'centre 'small)))
```

---

## A timetable

A timetable is a table of the times a bus or train leaves each stop.

This one is a made-up bus route. Each row is a stop. Each column is one
bus.

To follow one bus, read down its column. Bus B leaves the Station at
08:05. It reaches Market Street at 08:16, the Hospital at 08:33, and
the College at 08:47.

```figure
(still
  (text 160 50 "Bus A" 'centre 'small 'bold) (text 220 50 "Bus B" 'centre 'small 'bold) (text 280 50 "Bus C" 'centre 'small 'bold)
  (text 24 80 "Station" 'left 'small) (text 24 104 "Market St" 'left 'small)
  (text 24 128 "Hospital" 'left 'small) (text 24 152 "College" 'left 'small)
  (text 160 80 "07:15" 'centre 'small) (text 220 80 "08:05" 'centre 'small) (text 280 80 "09:20" 'centre 'small)
  (text 160 104 "07:24" 'centre 'small) (text 220 104 "08:16" 'centre 'small) (text 280 104 "09:29" 'centre 'small)
  (text 160 128 "07:38" 'centre 'small) (text 220 128 "08:33" 'centre 'small) (text 280 128 "09:43" 'centre 'small)
  (text 160 152 "07:50" 'centre 'small) (text 220 152 "08:47" 'centre 'small) (text 280 152 "09:55" 'centre 'small))
(if (>= (said) 1) (text 160 190 "rows: stops   columns: buses" 'centre 'small))
(if (>= (said) 2)
  (begin
    (frame 196 36 48 124 'warm 2)
    (arrow 252 70 252 150 'warm 2)
    (text 160 212 "down a column: one bus" 'centre 'small 'bold)))
```

---

## Along a row

Reading along a row shows every bus at one stop.

Along the Hospital row: 07:38, 08:33, and 09:43. Those are the three
times a bus calls there.

That is how to find the next bus. Say you just miss Bus A at the
Hospital. Move along the row to the next column: the next bus is Bus
B, at 08:33.

```figure
(still
  (text 160 50 "Bus A" 'centre 'small 'bold) (text 220 50 "Bus B" 'centre 'small 'bold) (text 280 50 "Bus C" 'centre 'small 'bold)
  (text 24 80 "Station" 'left 'small) (text 24 104 "Market St" 'left 'small)
  (text 24 128 "Hospital" 'left 'small) (text 24 152 "College" 'left 'small)
  (text 160 80 "07:15" 'centre 'small) (text 220 80 "08:05" 'centre 'small) (text 280 80 "09:20" 'centre 'small)
  (text 160 104 "07:24" 'centre 'small) (text 220 104 "08:16" 'centre 'small) (text 280 104 "09:29" 'centre 'small)
  (text 160 128 "07:38" 'centre 'small) (text 220 128 "08:33" 'centre 'small) (text 280 128 "09:43" 'centre 'small)
  (text 160 152 "07:50" 'centre 'small) (text 220 152 "08:47" 'centre 'small) (text 280 152 "09:55" 'centre 'small))
(if (>= (said) 1) (frame 20 114 280 20 'warm 2))
(if (>= (said) 2)
  (begin
    (line 140 124 180 124 'ink 1.5)
    (frame 196 114 48 20 'ink 2)
    (text 160 196 "missed A? next: B at 08:33" 'centre 'small 'bold)))
```

---

## Keep your place

The most common slip is to drift into the wrong row or column. The
lines of a timetable are close together, and the times look alike.

Use a finger, or the edge of a sheet of paper, to keep your place. Find
the column first, then slide down it to the row.

Then check the answer makes sense. The same bus must reach each stop
later than the one before.

```figure
(still
  (text 160 50 "Bus A" 'centre 'small 'bold) (text 220 50 "Bus B" 'centre 'small 'bold) (text 280 50 "Bus C" 'centre 'small 'bold)
  (text 24 80 "Station" 'left 'small) (text 24 104 "Market St" 'left 'small)
  (text 24 128 "Hospital" 'left 'small) (text 24 152 "College" 'left 'small)
  (text 160 80 "07:15" 'centre 'small) (text 220 80 "08:05" 'centre 'small) (text 280 80 "09:20" 'centre 'small)
  (text 160 104 "07:24" 'centre 'small) (text 220 104 "08:16" 'centre 'small) (text 280 104 "09:29" 'centre 'small)
  (text 160 128 "07:38" 'centre 'small) (text 220 128 "08:33" 'centre 'small) (text 280 128 "09:43" 'centre 'small)
  (text 160 152 "07:50" 'centre 'small) (text 220 152 "08:47" 'centre 'small) (text 280 152 "09:55" 'centre 'small))
(if (>= (said) 1)
  (let ((y (+ 60 (* 24 (modulo (floor (seconds)) 4)))))
    (line 20 (+ y 25) 300 (+ y 25) 'ink 2)
    (text 160 190 "column first, then down" 'centre 'small)))
(if (>= (said) 2) (text 160 212 "each stop later than the last" 'centre 'small 'bold))
```

---

## Arriving on time

Often you need to arrive by a certain time. Then start from the stop
where you get off.

Say you must be at Market Street by 09:30, and you get on at the
Station. Look along the Market Street row for the latest time that is
not after 09:30. That is 09:29, on Bus C.

Now read up that column to your stop. Bus C leaves the Station at
09:20. It gets you there with one minute to spare.

```figure
(still
  (text 160 50 "Bus A" 'centre 'small 'bold) (text 220 50 "Bus B" 'centre 'small 'bold) (text 280 50 "Bus C" 'centre 'small 'bold)
  (text 24 80 "Station" 'left 'small) (text 24 104 "Market St" 'left 'small)
  (text 24 128 "Hospital" 'left 'small) (text 24 152 "College" 'left 'small)
  (text 160 80 "07:15" 'centre 'small) (text 220 80 "08:05" 'centre 'small) (text 280 80 "09:20" 'centre 'small)
  (text 160 104 "07:24" 'centre 'small) (text 220 104 "08:16" 'centre 'small) (text 280 104 "09:29" 'centre 'small)
  (text 160 128 "07:38" 'centre 'small) (text 220 128 "08:33" 'centre 'small) (text 280 128 "09:43" 'centre 'small)
  (text 160 152 "07:50" 'centre 'small) (text 220 152 "08:47" 'centre 'small) (text 280 152 "09:55" 'centre 'small)
  (text 160 190 "start where you get off" 'centre 'small))
(if (>= (said) 1) (frame 256 90 44 20 'warm 2))
(if (>= (said) 2)
  (begin
    (frame 256 66 44 20 'ink 2)
    (text 160 212 "leave at 09:20" 'centre 'small 'bold)))
```

---

## How long is the trip?

The time from one stop to another is a duration. Find both times in
the same column, and count on from the earlier to the later.

On Bus C, from Market Street to the Hospital: 09:29 to 09:43. From 09:29
to 09:30 is 1 minute. From 09:30 to 09:43 is 13 more. The trip takes 14
minutes.

Be sure both times are in one column. A time from another bus belongs
to a different trip.

```figure
(still
  (text 160 50 "Bus A" 'centre 'small 'bold) (text 220 50 "Bus B" 'centre 'small 'bold) (text 280 50 "Bus C" 'centre 'small 'bold)
  (text 24 80 "Station" 'left 'small) (text 24 104 "Market St" 'left 'small)
  (text 24 128 "Hospital" 'left 'small) (text 24 152 "College" 'left 'small)
  (text 160 80 "07:15" 'centre 'small) (text 220 80 "08:05" 'centre 'small) (text 280 80 "09:20" 'centre 'small)
  (text 160 104 "07:24" 'centre 'small) (text 220 104 "08:16" 'centre 'small) (text 280 104 "09:29" 'centre 'small)
  (text 160 128 "07:38" 'centre 'small) (text 220 128 "08:33" 'centre 'small) (text 280 128 "09:43" 'centre 'small)
  (text 160 152 "07:50" 'centre 'small) (text 220 152 "08:47" 'centre 'small) (text 280 152 "09:55" 'centre 'small))
(if (>= (said) 1)
  (begin
    (frame 256 90 44 44 'warm 2)
    (text 160 190 "1 + 13 = 14 minutes" 'centre 'body 'bold)))
(if (>= (said) 2) (text 160 212 "both times in one column" 'centre 'small))
```

---

## Not every bus is as fast

The same trip can take a different time on different buses. Traffic
at rush hour is one reason.

From the Station to Market Street, Bus A takes 9 minutes and Bus C
takes 9. But Bus B, at 8 in the morning, takes 11.

A timetable shows this. So work out the trip for the bus you will
actually take, not for another one.

```figure
(still
  (text 160 50 "Station to Market St" 'centre 'body 'bold))
(if (>= (said) 1)
  (begin
    (text 60 90 "A" 'left 'small) (rect 80 78 90 16 'grey) (text 178 90 "9 min" 'left 'small)
    (text 60 120 "B" 'left 'small) (rect 80 108 110 16 'warm) (text 198 120 "11 min" 'left 'small)
    (text 60 150 "C" 'left 'small) (rect 80 138 90 16 'grey) (text 178 150 "9 min" 'left 'small)))
(if (>= (said) 2) (text 160 200 "work it out for your bus" 'centre 'small 'bold))
```

---

## In short

A timetable is a table. Each row is a stop, and each column is one bus.

Read down a column to follow one bus. Read along a row to see every
bus at one stop. For the length of a trip, count on between two times
in the same column.

Next, the practice: the slowest bus, and the next one after a miss.

```figure
(still
  (text 160 60 "rows: stops" 'centre 'body)
  (text 160 86 "columns: buses" 'centre 'body))
(if (>= (said) 1)
  (begin
    (text 160 130 "down: one bus" 'centre 'small)
    (text 160 152 "along: one stop" 'centre 'small)
    (text 160 176 "trip: count on, one column" 'centre 'small 'bold)))
```
