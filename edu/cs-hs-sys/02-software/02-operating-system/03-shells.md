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

# Lecture

## Another way in

Windows, icons and a mouse are one way to use an operating system.
Typing commands is another, older way.

Typing still matters. It is quick once you know the words, a list of
commands can be saved and run again, and it works over a plain cable
when there is no screen to draw on.

In the last lesson, the kernel stayed small, and much of the system
ran as ordinary programs. The program you type to is one of those.

```figure
(still
  (frame 20 40 130 100 'ink 1.5)
  (rect 20 40 130 14 'grey)
  (frame 40 70 30 24 'ink 1)
  (frame 90 70 30 24 'ink 1)
  (text 85 160 "click" 'centre 'small))
(if (>= (said) 0)
  (begin
    (frame 170 40 130 100 'ink 1.5)
    (text 180 62 "$ ls" 'left 'small)
    (text 180 80 "notes.txt" 'left 'small)
    (text 180 98 "$" 'left 'small)
    (if (= 0 (modulo (floor (* 2 (seconds))) 2)) (rect 190 88 7 12 'ink))
    (text 235 160 "type" 'centre 'small)))
(if (>= (said) 2) (text 160 205 "not part of the kernel" 'centre 'small 'bold))
```

---

## Two programs

Two programs work together here, and their names are easy to mix up.

A terminal is a program that shows a text screen. It sends on the keys
you type, and shows the text that comes back.

A shell is the program that reads your commands, runs them and shows
the results. The terminal only carries the words. The shell decides
what they mean.

```figure
(define ph (/ (modulo (seconds) 2) 2))
(still
  (sy2-box 20 70 90 40 "terminal" #f)
  (sy2-box 210 70 90 40 "shell" #f)
  (line 112 84 208 84 'ink 1)
  (line 112 96 208 96 'ink 1))
(if (>= (said) 1)
  (begin
    (circle (lerp 114 206 ph) 84 4 'warm)
    (text 160 76 "keys" 'centre 'tiny)
    (text 65 130 "shows text" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (circle (lerp 206 114 ph) 96 4 'ink)
    (text 160 112 "results" 'centre 'tiny)
    (text 255 130 "runs commands" 'centre 'small 'bold)))
```

---

## The prompt

When a shell is ready for a command, it shows a prompt: a short sign,
such as a dollar sign or an arrow.

The prompt means: your turn. Type a line, press Enter, and the shell
takes it from there.

When the command is finished, the prompt comes back, and the shell
waits again.

```figure
(define t (modulo (seconds) 6))
(still (frame 40 40 240 140 'ink 1.5))
(text 52 64 "$" 'left 'body 'bold)
(if (>= (said) 1)
  (begin
    (if (>= t 1) (text 66 64 "echo hello" 'left 'body))
    (if (>= t 2.5) (text 52 88 "hello" 'left 'body))))
(if (and (>= (said) 2) (>= t 3.5)) (text 52 112 "$" 'left 'body 'bold))
(if (= (said) 0) (text 160 205 "the prompt: your turn" 'centre 'small 'bold))
(if (>= (said) 2) (text 160 205 "done: the prompt comes back" 'centre 'small 'bold))
```

---

## Commands and arguments

Each command is one line. First comes the name of a program. Then come
its arguments: the words after the name, separated by spaces, that tell
the program what to work on.

Take cp notes.txt /usb/notes.txt. The command is cp, which copies
files.

It has two arguments. The first says what to copy. The second says
where the copy goes.

```figure
(still (text 160 60 "cp  notes.txt  /usb/notes.txt" 'centre 'small 'bold))
(if (>= (said) 1)
  (begin
    (frame 55 45 21 20 'warm 2)
    (text 65 88 "command" 'centre 'small)))
(if (>= (said) 2)
  (begin
    (frame 83 45 70 20 'ink 1)
    (frame 160 45 105 20 'ink 1)
    (text 118 112 "argument 1" 'centre 'small)
    (text 212 112 "argument 2" 'centre 'small)
    (text 118 130 "what" 'centre 'tiny)
    (text 212 130 "where to" 'centre 'tiny)))
(if (= (said) 0) (text 160 150 "a name, then arguments" 'centre 'body))
```

---

## Counting arguments

How many arguments does wc a.c b.c c.c have?

Split the line at the spaces: wc, a.c, b.c and c.c. That is four
words.

But the first word is the program's name, not an argument. So the
answer is three: the three files that wc should count.

```figure
(define w '("wc" "a.c" "b.c" "c.c"))
(still (text 160 50 "wc a.c b.c c.c" 'centre 'big 'bold))
(if (>= (said) 1)
  (for-range 0 4
    (lambda (i)
      (frame (+ 40 (* 62 i)) 80 54 30 'ink 1)
      (text (+ 67 (* 62 i)) 100 (list-ref w i) 'centre 'body))))
(if (>= (said) 2)
  (begin
    (line 40 80 94 110 'bad 2)
    (text 67 130 "the name" 'centre 'tiny)
    (text 195 130 "3 arguments" 'centre 'small 'bold)))
```

---

## What a shell does

A typical shell does the same few things, over and over.

It shows the prompt and reads a line. It splits the line into words.
It finds the program named by the first word, and starts it, handing
it the other words as its arguments.

Then it waits for that program to finish, and shows the prompt again.
That loop is the whole job.

```figure
(define k (if (>= (said) 1) (modulo (floor (/ (seconds) 1.2)) 4) -1))
(define names '("prompt, read" "split words" "start program" "wait"))
(for-range 0 4
  (lambda (i)
    (let ((x (if (< i 2) 40 180)) (y (if (or (= i 0) (= i 3)) 50 120)))
      (sy2-box x y 100 40 (list-ref names i) (= i k)))))
(still
  (arrow 90 92 90 118 'ink 1.5)
  (arrow 142 140 178 140 'ink 1.5)
  (arrow 230 118 230 92 'ink 1.5)
  (arrow 178 70 142 70 'ink 1.5))
(if (>= (said) 2) (text 160 205 "a loop" 'centre 'body 'bold))
```

---

## A REPL

An interpreter can serve as a shell too. A REPL, short for
read-eval-print loop, reads an expression, works out its value, prints
it, and waits for the next.

Type (+ 2 3) at a Scheme REPL. It reads the expression, works out 5,
prints 5, and shows its prompt again.

Many home computers of the 1980s started at a BASIC prompt of this
kind. You switched them on, and you could type a line of a program
straight away.

```figure
(define k (modulo (floor (/ (seconds) 1)) 4))
(still
  (frame 40 40 240 70 'ink 1.5)
  (text 52 64 "> (+ 2 3)" 'left 'body)
  (text 52 88 "5" 'left 'body 'bold))
(sy2-flow 22 140 60 30 10 '("read" "eval" "print" "loop") (if (>= (said) 1) k -1))
(if (>= (said) 2) (text 160 205 "1980s: a BASIC prompt at switch-on" 'centre 'small))
```

---

## The shells of Zeitlos

On Zeitlos, the terminal is the term app. A new term window shows a
panel with buttons for three shells.

REPL is Scheme, with system commands. POSIX is a Unix-style shell,
with zcc and an editor. It lives on the card, and needs about 4
megabytes of memory.

CONSOLE shows the boot log and the kernel's own shell. It works even
with no card and no cable. And F12 goes back to the panel.

```figure
(still
  (frame 30 40 260 130 'ink 1.5)
  (text 160 58 "term" 'centre 'small 'bold))
(define names '("REPL" "POSIX" "CONSOLE"))
(define hi (cond ((>= (said) 2) 2) ((>= (said) 1) (modulo (floor (/ (seconds) 2)) 2)) (else -1)))
(for-range 0 3
  (lambda (i) (sy2-box (+ 46 (* 80 i)) 72 70 30 (list-ref names i) (= i hi))))
(if (= hi 0) (text 160 135 "Scheme, system commands" 'centre 'small))
(if (= hi 1) (text 160 135 "Unix-style: on the card, 4 MB" 'centre 'small))
(if (= hi 2) (text 160 135 "boot log, kernel shell" 'centre 'small))
(if (>= (said) 2) (text 160 205 "F12: back to the panel" 'centre 'small 'bold))
```

```sources
(source "Zeitlos docs: terminal.md, Starting out: the panel; Starting the shells")
```

---

## The usual slips

A common slip is to think the terminal runs your commands. It does
not. It shows text and sends on your keys. The shell does the work.

Another is to count the command's name as an argument. In cp a b, cp
is the name, and there are two arguments, a and b.

```figure
(text 160 50 "the terminal runs ls?" 'centre 'small)
(line 80 46 240 46 'bad 2)
(text 160 76 "the shell runs it" 'centre 'body 'bold)
(if (>= (said) 1)
  (begin
    (text 160 130 "cp a b" 'centre 'big 'bold)
    (text 160 160 "name: cp    arguments: a, b" 'centre 'small)
    (text 160 190 "2 arguments, not 3" 'centre 'body)))
```

---

## In short

A shell is a program that reads commands, runs them and shows the
results. A terminal shows its text and carries your keys.

Each command is a program's name, then its arguments, split at the
spaces.

A REPL is an interpreter used as a shell. On Zeitlos, a term window
reaches REPL, POSIX or the kernel's CONSOLE.

Next, the practice: prompts, arguments and the shells of Zeitlos.

```figure
(still
  (frame 40 40 240 80 'ink 1.5)
  (text 52 64 "$ cp notes.txt /usb/n.txt" 'left 'small))
(if (>= (said) 1) (text 160 150 "name, then arguments" 'centre 'body 'bold))
(if (>= (said) 2) (text 160 185 "REPL   POSIX   CONSOLE" 'centre 'small))
```
