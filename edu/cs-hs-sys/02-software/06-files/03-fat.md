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
