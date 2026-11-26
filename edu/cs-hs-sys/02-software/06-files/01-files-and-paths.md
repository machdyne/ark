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
