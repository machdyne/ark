# Caches

```lesson
(objective "Explain the memory hierarchy, cache hits and misses, and why caches work.")
(standards "3A-DA-10")
(minutes 25)
(keywords "memory hierarchy" "cache" "cache hit" "cache miss")
```

No kind of memory is fast, large, cheap and lasting all at once. So a
computer uses several kinds, from small and fast to large and slow.
This is the **memory hierarchy**. The **cache** in it is explained in
the next step.

| Level | Typical size | Speed | Keeps data without power |
|---|---|---|---|
| CPU registers | 128 bytes | fastest | no |
| cache | kilobytes | faster | no |
| main memory (RAM) | MB to GB | fast | no |
| storage: flash, disks | KB to TB | slower | yes |

```sources
(source "Timeless Computing (docs/tc.md), Memory and Storage: The Memory Hierarchy")
```

```check
(choice
  (ask "Why does a computer not use only its fastest memory?")
  (right "The fastest memory is small and costly for each bit")
  (wrong "Fast memory is non-volatile, so it cannot be changed"
    "Registers and caches are volatile and change all the time. The limit is size and cost.")
  (wrong "Fast memory would make the CPU too fast to control"
    "A faster memory only means less waiting. The trouble is that fast memory is small and costly.")
  (hint "Look at the sizes in the table."))
```

---

## The cache

Reading a word from main memory can take many clock cycles while a
simple CPU waits. A **cache** is a small, fast memory between the CPU
and main memory that keeps copies of recently used words.

When the CPU needs a word, the cache is checked first. If the word is
there, that is a **cache hit**, and it is fast. If not, that is a
**cache miss**: the word is fetched from main memory, together with its
neighbors, and kept in the cache for next time.

```sources
(source "Timeless Computing (docs/tc.md), The Computer: Caches")
```

```check
(choice
  (ask "The CPU asks for a word that is not in the cache. What happens?")
  (right "A miss: the word and its neighbors come from main memory and are kept in the cache")
  (wrong "The CPU gets an error"
    "A miss is normal. It is only slower: the word comes from main memory instead.")
  (wrong "The cache makes up the value"
    "The cache only holds copies. On a miss it must fetch the real word from main memory.")
  (hint "A miss is slower, not wrong."))
```

---

## Why caches work

Programs use memory in two ways that can be predicted:

- A place used once is likely to be used again soon, as in a loop.
- A place used is likely to have its neighbors used soon, as when
  instructions run one after another or a program reads through a list.

So a small cache can serve most accesses.

```example
(example
  (problem "100 reads: 95 hit at 1 cycle each, 5 miss at 11 cycles each. What is the average?")
  (step "Hits: 95 x 1 = 95 cycles.")
  (step "Misses: 5 x 11 = 55 cycles.")
  (step "Total 150 cycles for 100 reads.")
  (answer "1.5 cycles a read on average."))
```

```check
(number
  (ask "100 reads: 90 hit at 1 cycle each, 10 miss at 11 cycles each. What is the average, in cycles a read?")
  (answer 2) (from "(90 * 1 + 10 * 11) / 100")
  (wrong-if 6 "That averages 1 and 11 as if hits and misses were equally common. 90 of the 100 reads are hits.")
  (wrong-if 1 "That counts only the hits. The 10 misses cost 11 cycles each.")
  (hint "Add 90 x 1 and 10 x 11, then divide by 100."))
```

---

## In Zeitlos

Zeitlos boards with slow main memory build an instruction cache.
Measured in simulation with SDRAM, where a word takes about 11 cycles,
the CPU ran 2.84 million instructions a second without the cache and
8.14 million with it.

The cache holds copies of main memory only. Device addresses, such as
the screen's or the pins', are never cached: their values can
change without the CPU knowing.

```sources
(source "docs/icache.md, Why this exists (the measured table); only main memory is cached")
(source "Timeless Computing (docs/tc.md), The Computer: Caches")
```

```check
(choice
  (ask "Why must a device's addresses never be cached?")
  (right "A device can change its values without the CPU, so a cached copy could be wrong")
  (wrong "Devices are too far from the CPU"
    "Distance is not the problem. A cached copy of a device's value would go stale when the device changes it.")
  (wrong "Device addresses are too big to fit in the cache"
    "Any address could fit. The danger is reading an old copy instead of the device's current value.")
  (hint "Think of a key press arriving while an old copy sits in the cache."))
```

---

## Practice

```check
(number
  (ask "In that measurement, about how many times faster did the CPU run with the cache? Round to the nearest whole number.")
  (answer 3) (from "8.14 / 2.84") (within 0.2)
  (wrong-if 5 "That subtracts: 8.14 - 2.84 is about 5.3. How many times faster is a division.")
  (hint "8.14 / 2.84."))
```

So: a cache is a small fast memory of recent copies; hits are fast,
misses go to main memory, and programs' habits make hits common.
