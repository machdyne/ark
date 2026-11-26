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
