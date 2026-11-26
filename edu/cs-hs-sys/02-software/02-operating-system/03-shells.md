# Shells and terminals

```lesson
(objective "Use a shell in a terminal window to give the system commands with arguments.")
(standards "3A-CS-02")
(minutes 20)
(keywords "shell" "terminal" "prompt" "argument (of a command)" "REPL")
```

The windows and icons are one way to use an operating system; typing
commands is another, older one, and it still works when the screen
does not.

A **shell** is a program that reads commands you type, runs them and
shows the results. It is a program like any other, not part of the
kernel. A **terminal** is a program that shows a text screen, where you
type to a shell on this computer or on another one.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: User Interfaces")
```

```check
(choice
  (ask "In a terminal window you type ls and see a list of files. Which program carried out ls?")
  (right "The shell, connected to the terminal")
  (wrong "The terminal itself"
    "The terminal shows text and sends your keys on. The shell reads the command and runs it.")
  (wrong "The CPU, with no program in between"
    "The CPU runs only machine code. A program, the shell, reads the text ls and decides what to do.")
  (hint "One program shows text; the other runs commands."))
```

---

## Prompts and arguments

The shell shows a **prompt** when it is ready: a short sign such as `$`
or `>`. Each command is one line: the name of a program, then its
**arguments**, the words after the name, separated by spaces, that tell
the program what to work on.

```text
$ cp notes.txt /usb/notes.txt
```

Here `cp` (copy) is the command, and it has 2 arguments: what to copy,
and where to.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: User Interfaces")
```

```check
(number
  (ask "How many arguments does this command have?  wc a.c b.c c.c")
  (answer 3)
  (wrong-if 4 "wc is the command's name, not an argument. The arguments are the words after it.")
  (hint "Count the words after the command's name."))
```

---

## A REPL as a shell

An interpreter can serve as a shell too. A **REPL** (read-eval-print
loop) reads an expression, works out its value, prints it and waits for
the next. Many home computers of the 1980s started at a BASIC prompt of
this kind.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Operating Systems: User Interfaces")
```

```check
(choice
  (ask "At a Scheme REPL you type (+ 2 3). What does the REPL do?")
  (right "Reads it, works out 5, prints 5, and shows the prompt again")
  (wrong "Saves it to compile later"
    "A REPL is an interpreter: it carries out each expression as soon as you type it.")
  (wrong "Prints (+ 2 3) back"
    "It evaluates the expression first, then prints the value, 5.")
  (hint "Read, eval, print, loop."))
```

---

## The shells of Zeitlos

A new `term` window shows a panel with buttons for three shells:

| Button | Shell |
|---|---|
| REPL | Scheme, and system commands |
| POSIX | a Unix-style shell, with zcc and vi |
| CONSOLE | the boot log and the kernel's own shell |

REPL is in flash, so it works with no card. POSIX lives on the card and
needs about 4 MB of memory. CONSOLE works even with no card and no
cable. F12 goes back to the panel.

```sources
(source "Zeitlos docs: terminal.md, Starting out: the panel; Starting the shells")
(source "Zeitlos docs: posix.md, Getting there")
```

```try
(try (app "term")
  (task "Open term from the dock and click POSIX. At the $ prompt, type echo hello world and press Enter. Then close the window and come back here. (If POSIX says it cannot start, this board has too little memory or no card; answer from the lesson: echo prints its arguments.)")
  (check (text (ask "What did echo print?")
    (accept "hello world")
    (wrong-if "echo hello world" "echo prints its arguments, not its own name.")
    (hint "echo prints the words after its name."))))
```

---

## Practice

```check
(choice
  (ask "Which shell should you use on a board with no SD card, to type a command to the kernel?")
  (right "CONSOLE")
  (wrong "POSIX"
    "POSIX lives on the card, so its button is disabled without one.")
  (hint "Which one works with no card and no cable?"))
```

```check
(text
  (ask "What is the short sign called that a shell shows when it is ready for a command?")
  (accept "prompt")
  (accept "a prompt")
  (accept "the prompt")
  (hint "It prompts you to type."))
```

```check
(choice
  (ask "In  cp notes.txt /usb/notes.txt , what is /usb/notes.txt?")
  (right "The second argument: where the copy goes")
  (wrong "The command's name"
    "The name is the first word, cp. Everything after it is an argument.")
  (wrong "The prompt"
    "The prompt is what the shell shows before you type, such as $.")
  (hint "cp copies from its first argument to its second."))
```

So: a shell reads commands, each a program's name and its arguments;
a terminal shows it; on Zeitlos a term window reaches REPL, POSIX or the
kernel's CONSOLE.
