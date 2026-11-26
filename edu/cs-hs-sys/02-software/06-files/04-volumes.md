# Volumes and mounting

```lesson
(objective "Explain how Zeitlos mounts the card, the RAM disk and a USB stick into one tree of names.")
(standards "3A-DA-10" "3A-CS-01")
(minutes 20)
(keywords "volume" "mount" "RAM disk")
```

A Zeitlos computer can have files on a card, in memory, on a USB stick
and in flash all at once, yet every program sees one tree of names.

A **volume** is one storage area with its own file system: a card, a
USB stick, an area of memory. To **mount** a volume is to attach it at
a point in the tree of names, so that its files appear below that
point. Unix-like systems use one tree for everything, and so does
Zeitlos; MS-DOS and Windows give each device a letter instead.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: Files and Names")
```

```check
(choice
  (ask "A USB stick is mounted at /usb. Where does its file photo.jpg appear?")
  (right "At /usb/photo.jpg")
  (wrong "At /photo.jpg"
    "The root / is the card. The stick's files appear below the point where it is mounted.")
  (wrong "At a drive letter, such as E:"
    "Zeitlos uses one tree of names, not drive letters.")
  (hint "Its files appear below the mount point."))
```

---

## Zeitlos's volumes

| Path | Volume |
|---|---|
| / | the SD card |
| /ram and /tmp | the RAM disk |
| /usb | a USB stick, while one is plugged in |
| /nfs | a folder on another computer, read-only, while one is mounted |
| under / | the core apps and files in flash, read-only |

A **RAM disk** is a volume kept in main memory: very fast, and empty
again at every boot. Zeitlos's RAM disk takes an eighth of the memory
pool, at most 4 MB; a board with only 1 MB of memory has none.

```sources
(source "Zeitlos docs: fs_driver.md, What fs serves")
(source "Zeitlos docs: kernel.md, Arenas (the ramdisk takes a share of the pool)")
```

```check
(number
  (ask "A board's memory pool is 16 MB. How big is its RAM disk, at an eighth of the pool?")
  (answer 2) (from "16 / 8")
  (unit "MB")
  (wrong-if 4 "4 MB is the most it can be. An eighth of 16 MB is less than that.")
  (hint "16 / 8."))
```

---

## Coming and going

`/usb` mounts itself when a stick is plugged in and is released when it
is pulled. Pulling a stick while a file is being written to it can
leave its file system half changed, since a change to a file is several
sector writes. The safe way is to let the computer finish first:
the kernel shell's `usbunmount` releases `/usb` before you pull it.

```sources
(source "Zeitlos docs: filesystem.md, Volumes; fs_driver.md, What fs serves (USB)")
(source "Timeless Computing (Zeitlos docs: tc.md), Memory and Storage: Surviving Power Loss")
```

```check
(choice
  (ask "Why can pulling a stick in the middle of a write damage files that were not being written?")
  (right "One change writes several sectors, such as the data, the table and the folder's entry; pulled halfway, they no longer agree")
  (wrong "Because the stick loses all its data when unplugged"
    "A stick keeps its data without power. The danger is a change that is only half written.")
  (wrong "It cannot: only the file being written is at risk"
    "The table and the folder entries are shared by every file. If they are left half changed, other files can be lost too.")
  (hint "What does one change to a file write?"))
```

---

## The flash underneath

The core apps live in flash, read-only. Zeitlos shows them under `/`,
mixed in with the card's own files: `/apps/wm`, for example. A file of
the same name on the card hides the flash copy. Writing to a file that
is only in flash is refused.

```sources
(source "Zeitlos docs: fs_driver.md, What fs serves (The flash underlay)")
```

```check
(choice
  (ask "The card has a file /apps/term, and so does the flash. Which one does a program get when it opens /apps/term?")
  (right "The card's copy, which hides the flash copy")
  (wrong "The flash copy, which is always used first"
    "It is the other way round: a card file shadows its flash copy.")
  (wrong "Neither: two files with one name is an error"
    "This is allowed on purpose, so that a newer program on the card can replace the one in flash.")
  (hint "Which one is underneath?"))
```

---

## Practice

```check
(choice
  (ask "You save a file in /tmp and restart the computer. What happens to the file?")
  (right "It is gone: /tmp is the RAM disk, empty at every boot")
  (wrong "It is still there, like every file on the card"
    "/tmp is not on the card. It is kept in memory, which is empty after a restart.")
  (hint "Where is /tmp kept?"))
```

```check
(text
  (ask "What is it called to attach a volume at a point in the tree of names?")
  (accept "mount")
  (accept "mounting")
  (accept "to mount")
  (accept "mount it")
  (hint "A USB stick is ___ed at /usb."))
```

So: Zeitlos mounts the card at /, the RAM disk at /ram and /tmp, a USB
stick at /usb, and shows the flash's core apps underneath, all in one
tree of names.
