# Finding each other by name

```lesson
(objective "Explain how programs find each other by name through the kernel's name registry.")
(standards "3A-CS-02")
(minutes 20)
(keywords "name registry")
```

To send a message you need the receiver's pid, but pids change; this
lesson shows how Zeitlos programs find each other anyway.

A driver that crashes is started again, and may get a different pid. A program
that keeps `fs`'s old pid would send to nobody, or to whoever took that
pid next. So programs find each other by name, through the kernel's
**name registry**: a table of names and the pids that registered them.

```sources
(source "Zeitlos docs: app_runtime.md, The syscall trampoline (the pid name registry)")
(source "Zeitlos docs: networking.md, The kernel side")
```

```check
(choice
  (ask "Why should a program not store fs's pid at start and use it for ever?")
  (right "If fs crashes and is restarted, it may get a different pid")
  (wrong "Because pids are secret"
    "Any program can ask for a pid. The trouble is that a pid can change.")
  (wrong "Because fs has no pid"
    "fs is a process like any other, with a pid. That pid can change when it restarts.")
  (hint "What happens to fs when it crashes?"))
```

---

## Registering and looking up

A program registers a name, and the kernel adds a number: the first
`term` becomes `term0`, the next `term1`. Others look a name up and get
the pid. Some names on a running Zeitlos:

| Name | Program |
|---|---|
| fs0 | the file system |
| wm0 | the window manager |
| net0 | the network |
| usb0 | the USB host |
| init0 | registered by the kernel when boot has started the apps |
| posix0, repl0 | the shells |

```sources
(source "Zeitlos docs: app_runtime.md, The syscall trampoline; fs_driver.md, Booting; boot.md, Sequence")
(source "Zeitlos docs: posix.md, Getting there")
```

```check
(text
  (ask "Three term windows are open. Under which name did the third one register?")
  (accept "term2")
  (wrong-if "term3" "Numbering starts at 0: term0, term1, term2.")
  (wrong-if "term" "The kernel adds a number to the name each program asks for.")
  (hint "The first is term0."))
```

---

## Names in use

The names do real work:

- At boot, the kernel starts `fs` and waits up to 3 seconds for `fs0` to
  appear before it goes on.
- The dock stays off until `init0` exists: then boot has finished
  starting the apps.
- In a `term` window, the POSIX button connects to `posix0`; typing
  `port posix0` does the same.
- When data arrives from the network, the kernel can find `net` by its
  name to wake it, rather than by a fixed pid.

```sources
(source "Zeitlos docs: fs_driver.md, Booting; boot.md, Sequence; posix.md, Getting there; networking.md, The kernel side")
```

```check
(choice
  (ask "How does the window manager know that boot has finished starting the apps?")
  (right "The name init0 has been registered")
  (wrong "It counts the seconds since power-on"
    "Boot takes different times on different boards. The registered name is a sure sign.")
  (wrong "It asks fs for a file called init0"
    "init0 is a name in the kernel's registry, not a file.")
  (hint "Look at the list above."))
```

---

## A limit one layer out

The registry has 64 places, for every name of every process together.
When Zeitlos went from 16 to 32 processes, the registry had 32 places:
it would have become the limit, quietly. A program whose name does not
register runs on, but nobody can find it. It was raised to 64. The
docs draw a lesson from it: a limit raised in one place tends to move
the limit somewhere else.

```sources
(source "Zeitlos docs: kernel.md, Z_PIDREG_MAX 32 -> 64 -- DONE, and it was nearly missed")
```

```check
(choice
  (ask "posix starts, but its name does not register because the registry is full. What happens when you press POSIX in term?")
  (right "term cannot find posix0, so it cannot connect, though posix is running")
  (wrong "posix stops with an error at once"
    "The failure is quiet: posix runs on. Only finding it by name fails.")
  (wrong "term connects by pid instead"
    "term finds the shell by its name. With no name, it has nothing to connect to.")
  (hint "The registry is how others find a program."))
```

---

## Practice

```check
(choice
  (ask "A program wants to send a message to net, the network program. What should it do first?")
  (right "Look up net0 in the name registry to get net's pid")
  (wrong "Send to pid 3, where net usually is"
    "net's pid depends on the order things started, and changes if net restarts. Look the name up.")
  (wrong "Send it to every pid until net answers"
    "That would bother every program. The registry gives the pid at once.")
  (hint "Names last; pids change."))
```

```check
(text
  (ask "Under which name does the window manager register?")
  (accept "wm0")
  (wrong-if "wm" "The kernel adds a number: the first wm is wm0.")
  (hint "wm, plus the first number."))
```

So: Zeitlos programs register names such as fs0 and wm0 in the kernel's
name registry, and look each other up by name, since pids change.
