# Giving out memory

```lesson
(objective "Work out how much of the pool a Zeitlos process takes, and why a big free total can still refuse a program.")
(standards "3A-CS-02")
(minutes 25)
(keywords "memory allocation" "first fit" "fragmentation")
```

Every process needs memory of its own, and the kernel must find it
somewhere in main memory, quickly, without two processes ever getting
the same bytes.

**Memory allocation** is handing out pieces of memory to the programs
that ask, and taking them back when they are done. The Zeitlos kernel
keeps one pool of memory, starting at `0x4000_0000`, sized at boot to
the RAM the board has. It keeps a list of blocks, used and free, in
address order.

```sources
(source "Zeitlos docs: kernel.md, Memory")
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Protecting Memory")
```

```check
(choice
  (ask "Two processes must never be given the same bytes. Who makes sure of that on Zeitlos?")
  (right "The kernel, which hands out every block from its one pool")
  (wrong "Each program, by choosing an address no one else uses"
    "Programs cannot see what the others hold. Only the kernel, which gives out all the blocks, can keep them apart.")
  (wrong "The CPU, which has a separate memory for each program"
    "There is one main memory. The kernel divides it.")
  (hint "Who keeps the list of blocks?"))
```

---

## Rounding up

A Zeitlos process gets one block: its program image plus the working
memory its header asks for. The kernel rounds every request up to a
whole number of 4 KB pages (4,096 bytes), and never gives less than
32 KB (32,768 bytes).

```example
(example
  (problem "A program's image is 20,000 bytes and it asks for 16 KB (16,384 bytes) of working memory. How big is its block?")
  (step "Add: 20,000 + 16,384 = 36,384 bytes.")
  (step "Round up to whole pages of 4,096: 36,384 / 4,096 is about 8.9, so 9 pages.")
  (step "9 x 4,096 = 36,864 bytes, which is more than 32 KB, so that stands.")
  (answer "36,864 bytes."))
```

```sources
(source "Zeitlos docs: kernel.md, Memory for a process; Memory")
(source "Zeitlos source: sw/os/mem.c, k_mem_alloc()")
```

```check
(number
  (ask "A tiny program's image is 3,000 bytes and it asks for 8,192 bytes of working memory. How many bytes does its block take?")
  (answer 32768)
  (wrong-if 12288 "12,288 is 3 whole pages, but no block is smaller than 32 KB, which is 32,768 bytes.")
  (wrong-if 11192 "That is the request before rounding. Blocks come in whole pages, and never under 32 KB.")
  (hint "3,000 + 8,192 is small. What is the smallest block the kernel gives?"))
```

---

## First fit

To find a block, the Zeitlos kernel uses **first fit**: it walks the
list from the start and takes the first free block that is big
enough, splitting off what it does not need.

```figure
(define req (slider 'req 32 512 96 "Request (KB)" 32))
(define holes '((0 160 #f) (160 224 #t) (224 320 #f) (320 576 #t) (576 704 #f) (704 1024 #t)))
(define (fits h) (and (caddr h) (>= (- (cadr h) (car h)) req)))
(define (first-fit hs) (cond ((null? hs) #f) ((fits (car hs)) (car hs)) (else (first-fit (cdr hs)))))
(define pick (first-fit holes))
(for-each (lambda (h)
  (let ((x (+ 10 (* 300 (/ (car h) 1024)))) (w (* 300 (/ (- (cadr h) (car h)) 1024))))
    (rect x 70 w 50 (if (caddr h) 'paper 'grey))
    (frame x 70 w 50 'ink (if (eq? h pick) 3 1))
    (text (+ x (/ w 2)) 140 (string-append (fmt (- (cadr h) (car h)) 0)) 'centre 'tiny)))
  holes)
(text 160 50 "shaded: used; plain: free (sizes in KB)" 'centre 'small)
(text 160 180 (if pick (string-append "first fit: the free block of " (fmt (- (cadr pick) (car pick)) 0) " KB") "no free block is big enough") 'centre 'small 'bold)
(caption "Move the request: the heavy frame is the block chosen.")
```

```check
(choice
  (ask "Free blocks of 64 KB, 256 KB and 320 KB lie in that order. With first fit, which one does a request for 100 KB get?")
  (right "The 256 KB block")
  (wrong "The 64 KB block"
    "It comes first, but 64 KB is too small for 100 KB.")
  (wrong "The 320 KB block"
    "It is big enough, but first fit stops at the first one that is: the 256 KB block.")
  (hint "Walk from the start; take the first one big enough."))
```

---

## Free, but in pieces

After many programs have started and ended, the free memory lies in
many small pieces between used blocks. That is **fragmentation**. A
program needs one single block, so a request can fail even when the
free memory, added up, is far more than it asks.

The POSIX `free` command shows the pool's total, used and free memory
and the largest free block, which is the number to watch. zcc asks
for 4 MB of working memory, in one block with its program.

```sources
(source "Zeitlos docs: posix.md, The shell (free); kernel.md, Z_MEM_MIN_BLOCK_SIZE 32KB -> 4KB is the one with a real risk")
```

```check
(choice
  (ask "free shows 6 MB free, but the largest free block is 3 MB. Can zcc, which needs a block of more than 4 MB, start?")
  (right "No: it needs over 4 MB in one piece, and the biggest piece is 3 MB")
  (wrong "Yes: 6 MB free is more than it needs"
    "The 6 MB is in pieces. A process gets one block, and no piece is big enough.")
  (hint "Which number does free say to watch?"))
```

---

## Practice

```check
(number
  (ask "A program's image is 40,000 bytes and it asks for 32,768 bytes of working memory. How many whole 4,096-byte pages does its block take?")
  (answer 18)
  (true "40000 + 32768 > 17 * 4096") (true "40000 + 32768 <= 18 * 4096")
  (wrong-if 17 "72,768 / 4,096 is about 17.8. A part of a page still needs a whole page: round up.")
  (hint "Add, divide by 4,096, and round up."))
```

```check
(text
  (ask "Free memory split into many small pieces between used blocks: what is that called?")
  (accept "fragmentation")
  (accept "memory fragmentation")
  (hint "The free memory is in fragments."))
```

So: the Zeitlos kernel gives each process one block from its pool, in
whole pages and at least 32 KB, found by first fit; fragmentation can
leave plenty free but no block big enough.

# Lecture

## Who gets which bytes?

Every process needs memory of its own. Programs start and end all day,
and each one needs a place.

Two processes must never be given the same bytes. If they were, one
would overwrite the other's data, and both could go wrong.

Programs cannot see what the others hold, so they cannot sort this out
themselves. The kernel does it. Handing out pieces of memory, and
taking them back, is called memory allocation.

```figure
(define t (seconds))
(sy2-box 110 20 100 34 "kernel" #t)
(sy2-membar 20 110 280 36 0 10 '((0 3 "term" grey) (3 5 "clock" grey) (5 10 "free" paper)))
(if (>= (said) 1)
  (begin
    (rect 90 110 50 36 'bad)
    (text 115 170 "same bytes: trouble" 'centre 'tiny)))
(if (>= (said) 2)
  (begin
    (arrow 160 56 160 106 'ink 1.5)
    (text 160 215 "one pool, one keeper" 'centre 'small 'bold)))
```

---

## The pool

The Zeitlos kernel keeps one pool of memory. It starts at address
0x4000_0000, and at boot it is sized to the RAM the board has.

The kernel keeps a list of the blocks in the pool, used and free, in
address order.

When a program starts, the kernel finds it a free block. When it ends,
its block is marked free again.

```figure
(define t (seconds))
(define on (= 0 (modulo (floor (/ t 2)) 2)))
(text 20 60 "0x4000_0000" 'left 'tiny)
(sy2-membar 20 70 280 36 0 16
  (list (list 0 3 "used" 'grey) (list 3 6 "free" 'paper) (list 6 8 "used" 'grey)
        (list 8 12 (if (and (>= (said) 2) on) "new" "free") (if (and (>= (said) 2) on) 'grey 'paper))
        (list 12 16 "free" 'paper)))
(if (>= (said) 1)
  (begin
    (text 160 150 "list, in address order:" 'centre 'small)
    (text 160 170 "used, free, used, free, free" 'centre 'small)))
(if (>= (said) 2) (text 160 210 (if on "a program starts" "it ends: free again") 'centre 'small 'bold))
```

---

## Whole pages

What does a process ask for? One block, holding its program image plus
the working memory its header asks for.

The kernel never gives an odd size. It rounds every request up to a
whole number of 4 KB pages. A page is 4,096 bytes.

And it never gives less than 32 KB, which is 32,768 bytes. Even a tiny
program gets that much.

```figure
(define (pages n)
  (for-range 0 n
    (lambda (i)
      (frame (+ 30 (* 30 (modulo i 9))) (+ 80 (* 30 (floor (/ i 9)))) 26 26 'ink 1))))
(sy2-box 30 20 110 34 "image" #f)
(text 160 42 "+" 'centre 'body 'bold)
(sy2-box 180 20 120 34 "working memory" #f)
(if (>= (said) 1)
  (begin
    (pages 9)
    (text 160 170 "whole pages of 4,096 bytes" 'centre 'small)))
(if (>= (said) 2) (text 160 210 "at least 32 KB = 8 pages" 'centre 'small 'bold))
```

---

## An example, slowly

A program's image is 100,000 bytes, and it asks for 16 KB, 16,384
bytes, of working memory. How big is its block?

First, add: 100,000 plus 16,384 is 116,384 bytes.

Next, pages. 116,384 divided by 4,096 is about 28.4.

A part of a page still needs a whole page, so round up: 29 pages.

29 times 4,096 is 118,784 bytes. That is more than 32 KB, so it
stands.

```figure
(text 160 34 "image 100,000 + work 16,384" 'centre 'small)
(if (>= (said) 1) (text 160 64 "= 116,384 bytes" 'centre 'body))
(if (>= (said) 2) (text 160 94 "/ 4,096 = about 28.4" 'centre 'body))
(if (>= (said) 3)
  (begin
    (text 160 124 "round up: 29 pages" 'centre 'body 'bold)
    (rect 20 140 (* 280 (/ 28.4 29)) 14 'grey)
    (for-range 0 29 (lambda (i) (frame (+ 20 (* i (/ 280 29))) 140 (/ 280 29) 14 'ink 1)))))
(if (>= (said) 4) (text 160 195 "29 x 4,096 = 118,784 bytes" 'centre 'body 'bold))
```

---

## Two slips

The first slip is rounding down, or not rounding at all. 28.4 pages
cannot be handed out. A block is made of whole pages, so it is 29.

The second is forgetting the smallest size. Take an image of 2,000
bytes and 10,000 bytes of working memory. That is 12,000 bytes, which
rounds up to 3 pages: 12,288 bytes.

But no block is smaller than 32 KB. So this program's block is 32,768
bytes, whatever it asked for.

```figure
(text 160 40 "28.4 pages: round up to 29" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (text 160 90 "2,000 + 10,000 = 12,000" 'centre 'small)
    (text 160 110 "3 pages = 12,288" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (line 100 106 220 106 'bad 1)
    (text 160 150 "smallest block: 32,768" 'centre 'body 'bold)))
```

---

## First fit

To find a block, the Zeitlos kernel uses first fit. It walks the list
from the start, and takes the first free block that is big enough.

It splits that block. The front part goes to the process, and what is
left over stays free.

Watch a request for 96 kilobytes. The first free block, 64, is too
small. The next, 256, is big enough, so the walk stops there: 96 go to
the process, and 160 stay free.

```figure
(define holes '((0 160 #f) (160 224 #t) (224 320 #f) (320 576 #t) (576 704 #f) (704 1024 #t)))
(define frees '((160 224) (320 576)))
(define (ux a) (+ 10 (* 300 (/ a 1024))))
(define k (if (>= (said) 2) (min 1 (floor (/ (seconds) 1.5))) -1))
(for-each (lambda (h)
  (let ((x (ux (car h))) (w (- (ux (cadr h)) (ux (car h)))))
    (rect x 70 w 50 (if (caddr h) 'paper 'grey))
    (frame x 70 w 50 'ink 1)
    (text (+ x (/ w 2)) 140 (fmt (- (cadr h) (car h)) 0) 'centre 'tiny)))
  holes)
(text 160 50 "shaded: used; plain: free (KB)" 'centre 'small)
(if (>= k 0)
  (let ((f (list-ref frees k)))
    (frame (ux (car f)) 70 (- (ux (cadr f)) (ux (car f))) 50 'ink 3)
    (text 160 180 (if (= k 0) "64: too small, walk on" "256: big enough, stop") 'centre 'small 'bold)))
(if (or (= (said) 1) (= k 1))
  (begin
    (rect (ux 320) 71 (- (ux 416) (ux 320)) 48 'warm)
    (text (ux 368) 160 "96 used" 'centre 'tiny)
    (text (ux 496) 160 "160 free" 'centre 'tiny)))
```

---

## Not the best, the first

People often think the kernel picks the best block, or the biggest. It
does not. It takes the first one that is big enough, even if a better
fit comes later.

Say free blocks of 64, 256 and 320 kilobytes lie in that order, and a
program asks for 100. 64 is too small. 256 is big enough, so first fit
takes it, and never looks at 320.

First fit is simple and quick, which suits a small kernel.

```figure
(define sizes '(64 256 320))
(define k (if (>= (said) 1) (min 1 (floor (/ (seconds) 1.5))) -1))
(for-range 0 3
  (lambda (i)
    (sy2-box (+ 20 (* 100 i)) 80 80 50 (string-append (fmt (list-ref sizes i) 0) " KB") (= i k))))
(if (>= (said) 1)
  (begin
    (text 160 50 "ask: 100 KB" 'centre 'small 'bold)
    (if (>= k 0) (text 60 150 "too small" 'centre 'tiny))
    (if (>= k 1) (text 160 150 "first fit" 'centre 'small 'bold))))
(if (>= (said) 2) (text 160 210 "simple and quick" 'centre 'small))
```

---

## Free, but in pieces

After many programs have started and ended, the free memory lies in
many small pieces between used blocks. That is fragmentation.

A program needs one single block. So a request can fail even when the
free memory, added up, is far more than it asks.

It is like a car park with ten empty spaces, none of them next to each
other. A bus still cannot park.

```figure
(sy2-membar 10 70 300 40 0 20
  '((0 2 "" grey) (2 4 "free" paper) (4 7 "" grey) (7 9 "free" paper) (9 11 "" grey)
    (11 13 "free" paper) (13 16 "" grey) (16 18 "free" paper) (18 20 "" grey)))
(text 160 50 "free memory, in fragments" 'centre 'small 'bold)
(if (>= (said) 1)
  (begin
    (frame 60 150 200 30 'ink 2)
    (text 160 170 "one block needed" 'centre 'small)
    (line 60 180 260 150 'bad 1)))
(if (>= (said) 2) (text 160 220 "lots free, no single place" 'centre 'small))
```

---

## The number to watch

The POSIX free command shows the pool's total, the memory used, the
memory free, and the largest free block.

The largest free block is the number to watch. The total free can look
plenty while every piece is too small.

The program zcc asks for 4 megabytes of working memory, in one
block with its program. If the largest free block is smaller than
that, zcc cannot start, however much is free in all.

```figure
(frame 20 30 280 120 'ink 1.5)
(text 30 50 "> free" 'left 'small 'bold)
(text 30 74 "total, used, free" 'left 'small)
(if (>= (said) 1)
  (text 30 96 "largest free block  <- watch" 'left 'small 'bold)
  (text 30 96 "largest free block" 'left 'small))
(if (>= (said) 2)
  (begin
    (sy2-box 90 170 140 34 "zcc: over 4 MB" #t)
    (text 160 225 "needs one piece that big" 'centre 'small)))
```

---

## In short

The kernel gives each process one block from its single pool, so no
two processes ever share bytes.

Each block is a whole number of 4 KB pages, and never less than 32 KB.

The kernel finds it by first fit: the first free block big enough.

And fragmentation can leave plenty free, but no single block big
enough. Next, the practice: working out blocks.

```figure
(sy2-membar 10 60 300 40 0 16 '((0 4 "used" grey) (4 9 "new" warm) (9 11 "free" paper) (11 13 "used" grey) (13 16 "free" paper)))
(if (>= (said) 1) (text 160 140 "whole 4 KB pages, at least 32 KB" 'centre 'small))
(if (>= (said) 2) (text 160 170 "first fit" 'centre 'body 'bold))
(if (>= (said) 3) (text 160 205 "watch the largest free block" 'centre 'small))
```
