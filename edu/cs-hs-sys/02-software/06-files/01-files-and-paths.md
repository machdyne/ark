# Folders and paths

```lesson
(objective "Write the path of a file in a tree of folders and read Zeitlos's card layout.")
(standards "3A-DA-10")
(minutes 20)
(keywords "directory" "root (of a file tree)" "path (of a file)")
```

A card can hold thousands of files, and a file is only useful if a
program can name exactly the one it wants.

Files are kept in folders, and folders can hold other folders. A folder
is also called a **directory**. Together they make a tree. The folder
at the top, which holds everything else, is the **root**, written `/`.

A **path** names a file by the folders you pass through from the root
to reach it, separated by `/`:

```text
/sys/zeitlos.cfg
```

is the file `zeitlos.cfg` in the folder `sys`, in the root.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Files and Names")
```

```check
(choice
  (ask "In the path /data/net/net.cfg, which folder holds the file net.cfg?")
  (right "net, which is in data, which is in the root")
  (wrong "data"
    "data holds the folder net. The file is one level further down, in net.")
  (wrong "The root"
    "The root holds data. Read the path from the left: root, data, net, then the file.")
  (hint "The last name is the file; the name just before it is its folder."))
```

---

## The Zeitlos card

The folders on a Zeitlos card follow one plan:

```figure
(text 20 24 "/" 'left 'body 'bold)
(define rows '(("apps" "programs, one file each") ("data" "each app's other files") ("sys" "the system's own files") ("docs" "the documentation") ("media" "pictures and sound") ("home" "yours") ("tmp" "scratch, gone at boot")))
(for-range 0 7 (lambda (i)
  (line 26 (+ 30 (* i 26)) 26 (+ 44 (* i 26)) 'ink 1)
  (line 26 (+ 44 (* i 26)) 40 (+ 44 (* i 26)) 'ink 1)
  (text 46 (+ 48 (* i 26)) (car (list-ref rows i)) 'left 'small 'bold)
  (text 110 (+ 48 (* i 26)) (cadr (list-ref rows i)) 'left 'small)))
(caption "The top of the tree on a Zeitlos card.")
```

Every app has exactly two places: `/apps/` and its name for its
program, and `/data/` and its name for everything else. Removing an app
means deleting those two, and nothing of it is left anywhere else.

```sources
(source "Zeitlos docs: layout.md, The tree; The rules")
```

```check
(text
  (ask "The app web keeps its other files in its own folder. What is the path of that folder?")
  (accept "/data/web")
  (accept "/data/web/")
  (wrong-if "/apps/web" "/apps/web is the program itself, one file. Everything else an app has goes under /data.")
  (wrong-if "data/web" "A path from the root starts with /.")
  (hint "Every app's other files are in /data/ and its name."))
```

---

## Names without case

The card's file system does not tell capital letters from small ones,
so neither do Zeitlos paths: `/SYS/Zeitlos.CFG` names the same
file as `/sys/zeitlos.cfg`.

```sources
(source "Zeitlos docs: fs_driver.md, What fs serves (Paths)")
```

```check
(choice
  (ask "On Zeitlos, can one folder hold both Notes.txt and notes.txt?")
  (right "No: the two names are the same file")
  (wrong "Yes: they differ in their first letter"
    "Only in its case. Zeitlos paths do not tell capitals from small letters, so both names reach the same file.")
  (hint "Do Zeitlos paths care about capitals?"))
```

---

## See it

```try
(try (app "files")
  (task "Open files from the dock. Double-click the sys folder to open it, and look for the system's settings file. Then close files and come back here. (With no card there is no sys folder; answer from the lesson.)")
  (check (text (ask "What is the name of the settings file in /sys?")
    (accept "zeitlos.cfg")
    (wrong-if "sys" "sys is the folder. The file inside it is the one asked for.")
    (hint "It is named after the system, and ends in .cfg."))))
```

```sources
(source "Zeitlos docs: file_browser.md, Using it; layout.md, The tree")
```

---

## Practice

```check
(number
  (ask "How many folders, counting the root, do you pass through to reach /data/zcc/examples/hello.c?")
  (answer 4)
  (wrong-if 3 "Count the root too: /, data, zcc, examples.")
  (wrong-if 5 "hello.c is the file, not a folder. The folders are /, data, zcc and examples.")
  (hint "Root, data, zcc, examples."))
```

```check
(text
  (ask "What is the folder at the top of the tree called, written /?")
  (accept "root")
  (accept "the root")
  (accept "root directory")
  (accept "the root directory")
  (hint "The tree grows from it."))
```

So: files live in a tree of directories under the root /, and a path
names one by the folders from the root down; Zeitlos keeps programs in
/apps and their other files in /data.

# Lecture

## Thousands of files

A memory card can hold thousands of files. Programs, settings,
pictures, documents, your own notes.

A file is only useful if a program can name exactly the one it wants.
"The settings file" is not enough when there are many.

So files are not kept in one long heap. They are kept in folders, and
folders can hold other folders.

```figure
(define t (seconds))
(if (< (said) 2)
  (for-range 0 40
    (lambda (i)
      (frame (+ 20 (* 28 (modulo (* i 7) 10))) (+ 40 (* 18 (modulo (* i 3) 8))) 22 12 'ink 1))))
(if (>= (said) 1) (text 160 205 "which one?" 'centre 'body 'bold))
(if (>= (said) 2)
  (begin
    (sy2-box 40 50 100 40 "folder" #f)
    (sy2-box 180 50 100 40 "folder" #f)
    (sy2-box 60 120 80 30 "folder" #f)
    (line 90 90 100 120 'ink 1)))
```

---

## A tree

A folder is also called a directory. Folders inside folders make a
tree, drawn upside down, with its root at the top.

The folder at the top, which holds everything else, is the root. It is
written as a single slash.

Every file and folder hangs somewhere below the root, by exactly one
route.

```figure
(define hi (if (>= (said) 2) (modulo (floor (seconds)) 3) -1))
(sy2-box 135 20 50 30 "/" (>= (said) 1))
(sy2-box 30 90 80 30 "apps" (= hi 0))
(sy2-box 120 90 80 30 "data" (= hi 1))
(sy2-box 210 90 80 30 "sys" (= hi 2))
(line 160 50 70 90 'ink 1)
(line 160 50 160 90 'ink 1)
(line 160 50 250 90 'ink 1)
(sy2-box 210 160 90 30 "zeitlos.cfg" #f)
(line 250 120 255 160 'ink 1)
(if (>= (said) 1) (text 60 40 "the root" 'centre 'small))
```

---

## A path

A path names a file by the folders you pass through from the root to
reach it, with a slash between each.

Here is one: slash sys, slash zeitlos dot cfg.

Read it from the left. Start at the root. Go into the folder sys. The
last name, zeitlos.cfg, is the file itself.

```figure
(text 160 50 "/sys/zeitlos.cfg" 'centre 'big 'bold)
(define k (if (>= (said) 2) (min 2 (floor (/ (seconds) 1.2))) -1))
(if (>= (said) 2)
  (sy2-flow 20 110 80 36 20 '("/" "sys" "zeitlos.cfg") k))
(if (>= (said) 2)
  (begin
    (text 60 170 "root" 'centre 'tiny)
    (text 160 170 "folder" 'centre 'tiny)
    (text 260 170 "file" 'centre 'tiny)))
```

---

## A longer one, slowly

Take a longer path: slash home, slash notes, slash todo dot txt.

Begin at the root, slash.

Inside it, the folder home. Inside home, the folder notes.

The last name, todo.txt, is the file. So the folder that holds it is
notes, the name just before it.

To reach it you passed through three folders, counting the root: slash,
home and notes.

```figure
(text 160 40 "/home/notes/todo.txt" 'centre 'body 'bold)
(define names '("/" "home" "notes" "todo.txt"))
(define upto (cond ((>= (said) 3) 3) ((>= (said) 2) 2) ((>= (said) 1) 0) (else -1)))
(for-range 0 4
  (lambda (i)
    (if (<= i upto)
      (begin
        (sy2-box (+ 20 (* 40 i)) (+ 60 (* 36 i)) 100 30 (list-ref names i) (= i upto))
        (if (> i 0) (line (+ 30 (* 40 i)) (+ 54 (* 36 i)) (+ 30 (* 40 i)) (+ 60 (* 36 i)) 'ink 1))))))
(if (>= (said) 4) (text 250 220 "3 folders" 'centre 'small 'bold))
```

---

## Three slips

Here are the slips people make with paths.

First, taking the last name as a folder. It is the file. Its folder is
the name just before it.

Second, leaving out the first slash. A path from the root starts with
one: slash data, not just data.

Third, forgetting the root when counting folders. The root is a folder
too.

```figure
(if (>= (said) 1)
  (begin
    (text 40 60 "/sys/zeitlos.cfg" 'left 'small)
    (text 200 60 "last: a file" 'left 'small 'bold)))
(if (>= (said) 2)
  (begin
    (text 40 110 "data" 'left 'small)
    (line 36 106 74 106 'bad 1)
    (text 90 110 "/data" 'left 'small 'bold)
    (text 200 110 "start at /" 'left 'small 'bold)))
(if (>= (said) 3)
  (begin
    (text 40 160 "/ home notes" 'left 'small)
    (text 200 160 "count the root" 'left 'small 'bold)))
(if (= (said) 0) (text 160 120 "three slips" 'centre 'body 'bold))
```

---

## The Zeitlos card

The folders on a Zeitlos card follow one plan.

apps holds the programs, one file each. data holds each app's other
files. sys holds the system's own files, and docs the documentation.

media holds pictures and sound. home is yours. And tmp is scratch
space, gone at every boot.

```figure
(text 20 24 "/" 'left 'body 'bold)
(define rows '(("apps" "programs, one file each") ("data" "each app's other files") ("sys" "the system's own files") ("docs" "the documentation") ("media" "pictures and sound") ("home" "yours") ("tmp" "scratch, gone at boot")))
(define n (cond ((>= (said) 2) 7) ((>= (said) 1) 4) (else 0)))
(for-range 0 n (lambda (i)
  (line 26 (+ 30 (* i 26)) 26 (+ 44 (* i 26)) 'ink 1)
  (line 26 (+ 44 (* i 26)) 40 (+ 44 (* i 26)) 'ink 1)
  (text 46 (+ 48 (* i 26)) (car (list-ref rows i)) 'left 'small 'bold)
  (text 110 (+ 48 (* i 26)) (cadr (list-ref rows i)) 'left 'small)))
```

---

## Two places per app

The plan has one strong rule. Every app has exactly two places.

Say there is an app called draw. Its program is the one file slash
apps slash draw. Everything else it keeps goes under slash data slash
draw.

So removing an app means deleting those two, and nothing of it is left
anywhere else on the card.

```figure
(sy2-box 135 20 50 30 "/" #f)
(sy2-box 40 80 90 30 "apps" #f)
(sy2-box 190 80 90 30 "data" #f)
(line 160 50 85 80 'ink 1)
(line 160 50 235 80 'ink 1)
(if (>= (said) 1)
  (begin
    (sy2-box 40 140 90 30 "draw" #t)
    (sy2-box 190 140 90 30 "draw/" #t)
    (line 85 110 85 140 'ink 1)
    (line 235 110 235 140 'ink 1)
    (text 85 190 "the program" 'centre 'tiny)
    (text 235 190 "everything else" 'centre 'tiny)))
(if (>= (said) 2) (text 160 225 "delete two: the app is gone" 'centre 'small 'bold))
```

---

## Capitals do not count

The card's file system does not tell capital letters from small ones.
So neither do Zeitlos paths.

Slash SYS slash Zeitlos dot CFG, in capitals, names the same file as
slash sys slash zeitlos dot cfg.

That means one folder cannot hold both Notes.txt and notes.txt. They
are the same name. Some other systems do tell them apart, so take care
when moving files between computers.

```figure
(text 160 60 "/SYS/Zeitlos.CFG" 'centre 'body)
(if (>= (said) 1)
  (begin
    (text 160 90 "=" 'centre 'body 'bold)
    (text 160 120 "/sys/zeitlos.cfg" 'centre 'body)))
(if (>= (said) 2)
  (begin
    (text 160 175 "Notes.txt = notes.txt" 'centre 'small 'bold)
    (text 160 200 "one file, not two" 'centre 'small)))
```

---

## In short

Files live in a tree of folders, also called directories. The root, a
slash, is at the top.

A path names a file by the folders from the root down, with a slash
between each. The last name is the file.

On Zeitlos, programs live in apps and their other files in data, and
capitals do not count.

Next, the practice: reading and writing paths.

```figure
(sy2-box 135 20 50 30 "/" #t)
(line 160 50 85 80 'ink 1)
(line 160 50 235 80 'ink 1)
(sy2-box 40 80 90 30 "apps" #f)
(sy2-box 190 80 90 30 "data" #f)
(if (>= (said) 1) (text 160 160 "/folder/folder/file" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 200 "apps and data; no case" 'centre 'small))
```
