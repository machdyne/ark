# FAT

```lesson
(objective "Follow a file's chain of clusters through a file allocation table.")
(standards "3A-DA-10")
(minutes 25)
(keywords "FAT" "cluster" "file allocation table" "directory entry")
```

The SD card in a Zeitlos computer uses one of the oldest file systems
still in wide use; this lesson shows how it finds the pieces of a file.

**FAT** was first designed for floppy disks in the late 1970s. Nearly
every computer, camera and operating system can read it, which is why
it is the usual choice for SD cards and USB sticks. Zeitlos's `fs` uses
FAT for the card, for USB sticks, and for a disk it keeps in memory.

FAT gives out space in **clusters**: groups of one or more sectors next
to each other, numbered from the start of the data area. A file takes a
whole number of clusters, which need not be next to each other.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Memory and Storage: Filesystems")
(source "Zeitlos docs: filesystem.md, Volumes; fs_driver.md, What fs serves")
(source "Microsoft Extensible Firmware Initiative FAT32 File System Specification, version 1.03 (Microsoft, 2000)")
```

```check
(number
  (ask "A card's clusters are 8 sectors of 512 bytes. How many bytes is one cluster?")
  (answer 4096) (from "8 * 512")
  (wrong-if 520 "That is 8 + 512. A cluster is 8 sectors of 512 bytes each.")
  (hint "8 x 512."))
```

---

## The table

The **file allocation table**, which gives FAT its name, has one entry
for each cluster. Apart from a few rare marks, such as one for a damaged
cluster, an entry says one of three things:

- 0: this cluster is free;
- a cluster number: the file goes on in that cluster;
- an end mark: the file ends in this cluster.

So each file is a chain: its first cluster, then the next, and so on to
the end mark.

```figure
(define s (slider 'step 0 3 0 "Step" 1))
(define fat '(("4" "0") ("5" "6") ("6" "9") ("7" "0") ("8" "end") ("9" "end") ("10" "8")))
(text 60 22 "cluster" 'centre 'small 'bold)
(text 130 22 "FAT entry" 'centre 'small 'bold)
(define on (list-ref '("5" "6" "9" "") s))
(for-range 0 7 (lambda (i)
  (let ((r (list-ref fat i)) (y (+ 30 (* i 26))))
    (frame 30 y 140 24 'ink (if (string=? (car r) on) 3 1))
    (text 60 (+ y 17) (car r) 'centre 'small)
    (text 130 (+ y 17) (cadr r) 'centre 'small))))
(text 250 60 "notes.txt" 'centre 'small 'bold)
(text 250 78 "starts at 5" 'centre 'small)
(text 245 140 (list-ref '("5: next is 6" "6: next is 9" "9: the end" "chain: 5, 6, 9") s) 'centre 'small 'bold)
(caption "Follow the chain of notes.txt through the table.")
```

```sources
(source "Microsoft Extensible Firmware Initiative FAT32 File System Specification, version 1.03 (Microsoft, 2000)")
```

```check
(text
  (ask "In the figure, another file starts at cluster 10. Which clusters does it use, in order? (Write them with commas.)")
  (accept "10, 8")
  (accept "10,8")
  (accept "10 8")
  (wrong-if "10" "Look at entry 10: it is not the end mark. It says the file goes on in cluster 8.")
  (wrong-if "10, 8, 9" "Entry 8 is the end mark: the file ends in cluster 8.")
  (hint "Start at 10 and follow the entries until you reach end."))
```

---

## The directory entry

Where does a chain start? Each folder holds a **directory entry** for
every file in it: the file's name, its size in bytes, its date and time,
and the number of its first cluster. Opening `/home/notes.txt` means
reading the root's entries to find `home`, then `home`'s entries to find
`notes.txt`, then following its chain.

FAT keeps times to 2 seconds, and its dates cannot go back before 1980.

```sources
(source "Microsoft Extensible Firmware Initiative FAT32 File System Specification, version 1.03 (Microsoft, 2000)")
(source "Zeitlos docs: filesystem.md, Timestamps")
```

```check
(choice
  (ask "Which of these is NOT in a FAT directory entry?")
  (right "The numbers of all the file's clusters")
  (wrong "The file's name"
    "The name is exactly what the folder's entries are searched by.")
  (wrong "The number of the first cluster"
    "That is where the chain starts. The rest of the chain is in the table.")
  (wrong "The file's size"
    "The size is in the entry: it says where in the last cluster the file ends.")
  (hint "Where is the rest of the chain kept?"))
```

---

## Chains cost reads

To find the 100th cluster of a file, the chain must be followed from
the start, 99 steps. Zeitlos's `fs` avoids that for files open for
reading: it keeps a map of the file's clusters, so a jump backwards in
the file does not walk the chain again, one card read per step.

```sources
(source "Zeitlos docs: fs_driver.md, Inside fs")
```

```check
(number
  (ask "Without a map, how many steps along the chain reach a file's 50th cluster, starting from the first?")
  (answer 49) (from "50 - 1")
  (wrong-if 50 "You start at the first cluster, which the directory entry gives. Each step goes one further: 49 steps to the 50th.")
  (hint "From cluster 1 of the file to cluster 50."))
```

---

## Practice

```check
(choice
  (ask "A FAT entry holds 0. What does that mean?")
  (right "The cluster is free")
  (wrong "The file ends here"
    "The end of a file has its own end mark. 0 means no file uses the cluster.")
  (wrong "The file goes on in cluster 0"
    "Cluster numbers in a chain point at data clusters; 0 is kept for free.")
  (hint "One of the three kinds of entry."))
```

```check
(text
  (ask "What does FAT stand for? (three words)")
  (accept "file allocation table")
  (accept "the file allocation table")
  (hint "File ___ table."))
```

So: FAT gives out space in clusters, and the file allocation table
chains each file's clusters together, starting from the first cluster
in the file's directory entry.

# Lecture

## Keeping track

In the last lesson, a card was a row of numbered sectors, and the file
system kept track of which sectors make up each file. Now see how one
real file system does it.

It is called FAT. It was first designed for floppy disks in the late
1970s, and it is still everywhere. Nearly every computer, camera and
operating system can read it, so SD cards and USB sticks usually use
it.

Zeitlos's fs uses FAT for the card, for USB sticks, and for a disk it
keeps in memory.

```figure
(still
  (for-range 0 8
    (lambda (i)
      (frame (+ 40 (* 30 i)) 50 30 26 'ink 1)
      (text (+ 55 (* 30 i)) 68 (fmt (+ 20 i) 0) 'centre 'small))))
(if (= (said) 0) (text 160 110 "which sectors make up a file?" 'centre 'small))
(if (>= (said) 1) (text 160 110 "FAT: late 1970s, still everywhere" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (sy2-box 30 140 80 30 "card" #f)
    (sy2-box 120 140 80 30 "USB" #f)
    (sy2-box 210 140 80 30 "RAM disk" #f)
    (text 160 196 "all FAT, all through fs" 'centre 'small)))
```

---

## Clusters

FAT does not hand out single sectors. It gives out space in clusters:
groups of sectors that sit next to each other.

Say a cluster is 8 sectors of 512 bytes. That is 4,096 bytes.

A file takes a whole number of clusters. And those clusters need not be
next to each other on the card: a file can be in pieces, scattered
about.

```figure
(define t (seconds))
(still
  (for-range 0 8
    (lambda (i) (frame (+ 40 (* 30 i)) 50 30 24 'ink 1)))
  (frame 40 48 240 28 'ink 2.5)
  (text 160 40 "one cluster: 8 sectors" 'centre 'small))
(if (>= (said) 1) (text 160 100 "8 x 512 = 4,096 bytes" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (for-range 0 8
      (lambda (i)
        (if (or (= i 1) (= i 2) (= i 5)) (rect (+ 41 (* 30 i)) 131 28 26 'grey))
        (frame (+ 40 (* 30 i)) 130 30 28 'ink 1.5)
        (text (+ 55 (* 30 i)) 175 (fmt (+ 4 i) 0) 'centre 'tiny)))
    (text 160 205 "one file: clusters 5, 6 and 9" 'centre 'small 'bold)))
```

---

## The table

The file allocation table, which gives FAT its name, has one entry for
each cluster.

Apart from a few rare marks, such as one for a damaged cluster, an
entry says one of three things. 0 means the cluster is free. A cluster
number means the file goes on in that cluster. And an end mark means
the file ends here.

FAT comes in sizes named for the bits in each entry: FAT12, FAT16 and
FAT32. More bits can number more clusters, for bigger cards.

```figure
(define fat '(("4" "0") ("5" "6") ("6" "9") ("7" "0") ("8" "end") ("9" "end") ("10" "8")))
(still
  (text 60 22 "cluster" 'centre 'small 'bold)
  (text 130 22 "entry" 'centre 'small 'bold)
  (for-range 0 7
    (lambda (i)
      (let ((r (list-ref fat i)) (y (+ 30 (* i 26))))
        (frame 30 y 140 24 'ink 1)
        (text 60 (+ y 17) (car r) 'centre 'small)
        (text 130 (+ y 17) (cadr r) 'centre 'small)))))
(if (>= (said) 1)
  (begin
    (text 240 60 "0: free" 'centre 'small)
    (text 240 84 "6: goes on in 6" 'centre 'small)
    (text 240 108 "end: ends here" 'centre 'small)))
(if (>= (said) 2) (text 240 160 "FAT12, FAT16, FAT32" 'centre 'small 'bold))
```

---

## A chain, slowly

So each file is a chain. Follow one: notes.txt starts at cluster 5.

Look up entry 5. It says 6, so the file goes on in cluster 6.

Look up entry 6. It says 9, so the file goes on in cluster 9.

Look up entry 9. It is the end mark. So notes.txt is clusters 5, 6 and
9, in that order.

```figure
(define fat '(("4" "0") ("5" "6") ("6" "9") ("7" "0") ("8" "end") ("9" "end") ("10" "8")))
(define s (min 3 (said)))
(define on (list-ref '("5" "5" "6" "9") s))
(for-range 0 7
  (lambda (i)
    (let ((r (list-ref fat i)) (y (+ 30 (* i 26))))
      (frame 30 y 140 24 'ink (if (string=? (car r) on) 3 1))
      (text 60 (+ y 17) (car r) 'centre 'small)
      (text 130 (+ y 17) (cadr r) 'centre 'small))))
(text 245 60 "notes.txt" 'centre 'small 'bold)
(text 245 78 "starts at 5" 'centre 'small)
(text 245 140 (list-ref '("start: 5" "5: next is 6" "6: next is 9" "9: the end") s) 'centre 'small 'bold)
(if (>= (said) 3) (text 245 170 "chain: 5, 6, 9" 'centre 'body 'bold))
```

---

## Where a chain starts

But where does the chain start? Each folder holds a directory entry
for every file in it.

The entry has the file's name, its size in bytes, its date and time,
and the number of its first cluster. Only the first: the rest of the
chain is in the table.

The size says where the file ends inside its last cluster. A file of
10,000 bytes takes three clusters of 4,096. The last one holds only
1,808 bytes of it.

FAT keeps times to 2 seconds, and none of its dates can be earlier
than 1980.

```figure
(sy1-regs 70 36 '("name" "size" "date" "first") '("notes.txt" "10,000" "2026" "5") (if (>= (said) 1) 3 -1))
(if (>= (said) 2)
  (begin
    (text 160 158 "4,096 + 4,096 + 1,808 = 10,000" 'centre 'small)
    (text 160 180 "3 clusters" 'centre 'small 'bold)))
(if (>= (said) 3) (text 160 208 "times to 2 s; dates from 1980" 'centre 'small))
```

---

## Opening a path

Now open /home/notes.txt from the start.

First, fs reads the root folder's entries, and finds the one named
home. It gives home's first cluster.

Then it reads home's entries, and finds notes.txt. That gives the first
cluster of the file.

Last, it follows the chain through the table, and reads the clusters
in order.

```figure
(define s (min 3 (said)))
(sy2-flow 14 70 60 34 12 '("/" "home" "notes.txt" "chain") (if (= s 0) -1 s))
(text 160 44 "/home/notes.txt" 'centre 'body 'bold)
(if (>= s 1) (text 44 130 "find home" 'centre 'tiny))
(if (>= s 2) (text 116 130 "find notes.txt" 'centre 'tiny))
(if (>= s 3) (text 188 150 "follow the table" 'centre 'tiny))
```

---

## Growing and deleting

To make a file longer, fs looks for a free cluster, one whose entry
is 0. It writes that cluster's number into the old end, and puts the
end mark in the new one.

Deleting goes the other way. The file's entries in the table are set
back to 0, so its clusters are free again.

But the bytes in those clusters are not wiped. They stay on the card
until something new is written there. That is why a deleted file can
sometimes be brought back.

```figure
(define s (min 2 (said)))
(define rows (cond ((= s 0) '(("4" "0") ("5" "6") ("6" "9") ("7" "0") ("9" "7")))
                   (else '(("4" "0") ("5" "0") ("6" "0") ("7" "0") ("9" "0")))))
(for-range 0 5
  (lambda (i)
    (let ((r (list-ref rows i)) (y (+ 40 (* i 26))))
      (frame 30 y 140 24 'ink 1)
      (text 60 (+ y 17) (car r) 'centre 'small)
      (text 130 (+ y 17) (if (and (= s 0) (= i 3)) "end" (cadr r)) 'centre 'small))))
(text 245 60 (if (= s 0) "grow: 9 -> 7" "deleted: all 0") 'centre 'small 'bold)
(if (>= s 2)
  (begin
    (text 245 120 "the bytes stay" 'centre 'small)
    (text 245 140 "until written over" 'centre 'small)))
```

---

## Chains cost reads

A chain has one weakness. To find the 100th cluster of a file, you
must follow the chain from the start: 99 steps.

Each step may mean reading the table from the card, and card reads are
slow.

So Zeitlos's fs keeps a map of the clusters of each file that is open
for reading. A jump backwards in the file does not walk the chain again,
one card read per step.

```figure
(define n (min 99 (floor (* 20 (seconds)))))
(still (text 160 44 "to the 100th cluster" 'centre 'small 'bold))
(for-range 0 10
  (lambda (i)
    (if (< (* 10 i) n) (rect (+ 41 (* 24 i)) 71 22 22 'grey))
    (frame (+ 40 (* 24 i)) 70 24 24 'ink 1)))
(text 160 120 (string-append "steps: " (fmt n 0)) 'centre 'body 'bold)
(if (>= (said) 1) (text 160 150 "each step: maybe a card read" 'centre 'small))
(if (>= (said) 2) (text 160 185 "fs keeps a map of open files" 'centre 'small 'bold))
```

---

## The usual slips

A common slip is to read 0 as the end of a file. 0 means free. The end
has its own mark.

Another is to think the directory entry lists all of a file's clusters.
It holds only the first. The table holds the rest.

So a file that starts at 10, in our table, is not just cluster 10.
Entry 10 says 8, and entry 8 is the end mark: the file is 10, then 8.

```figure
(text 160 44 "0 = end?" 'centre 'body)
(line 116 40 204 40 'bad 2)
(text 160 66 "0 = free" 'centre 'body 'bold)
(if (>= (said) 1) (text 160 110 "entry: the first cluster only" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (text 160 150 "10 -> 8 -> end" 'centre 'big 'bold)
    (text 160 176 "chain: 10, 8" 'centre 'small)))
```

---

## In short

FAT gives out space in clusters, groups of sectors.

The file allocation table has an entry for each cluster: free, next,
or end. So each file is a chain of clusters.

The chain starts at the first cluster in the file's directory entry,
which also holds its name, size and date.

Next, the practice: following chains yourself.

```figure
(define fat '(("4" "0") ("5" "6") ("6" "9") ("7" "0") ("8" "end") ("9" "end") ("10" "8")))
(define on (list-ref '("5" "6" "9") (modulo (floor (/ (seconds) 1.2)) 3)))
(for-range 0 7
  (lambda (i)
    (let ((r (list-ref fat i)) (y (+ 30 (* i 26))))
      (frame 30 y 140 24 'ink (if (string=? (car r) on) 3 1))
      (text 60 (+ y 17) (car r) 'centre 'small)
      (text 130 (+ y 17) (cadr r) 'centre 'small))))
(if (>= (said) 1) (text 245 100 "free, next, end" 'centre 'small 'bold))
(if (>= (said) 2)
  (begin
    (text 240 140 "starts in its" 'centre 'small)
    (text 240 160 "directory entry" 'centre 'small)))
```

```sources
(source "Microsoft Extensible Firmware Initiative FAT32 File System Specification, version 1.03 (Microsoft, 2000)")
```
