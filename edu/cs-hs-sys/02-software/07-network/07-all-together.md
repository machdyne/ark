# All together

```lesson
(objective "Trace everything that happens, layer by layer, when you start the web browser on Zeitlos and it fetches a page.")
(standards "3A-CS-02" "3A-NI-04")
(minutes 30)
```

This last lesson uses the whole part at once: you click the browser in
the dock and read a page, and every piece you have learned takes a turn.

`web` is Zeitlos's experimental, text-mode web browser. It is not a
core app, so it lives on the card, in `/apps/web`. Step through what
happens, and watch which part of the system is busy:

```figure
(define s (slider 'step 0 7 0 "Step" 1))
(define who '(1 2 3 0 4 4 5 0))
(sy2-stack 20 10 130 30 '("web" "wm, the dock" "kernel" "fs" "net" "the hardware") (list-ref who s))
(text 235 40 (list-ref '("1 click in the dock" "2 a new process" "3 web loads itself" "4 web runs" "5 the name" "6 the connection" "7 bytes arrive" "8 the page appears") s) 'centre 'small 'bold)
(text 235 70 (list-ref '("z_proc_run: a system call" "a block by first fit" "its file, through fs" "asks wm0 for a window" "DNS by UDP, port 53" "TCP, port 443; TLS in web" "interrupt 8 wakes net" "in messages of 4 KB") s) 'centre 'tiny)
(caption "The heavy box is the part that is busy at this step.")
```

```sources
(source "Zeitlos docs: web_app.md, web -- an experimental web browser")
(source "Zeitlos docs: layout.md, The tree; boot.md, Sequence")
```

```check
(choice
  (ask "You click web in the dock. Which part of the system makes the new process?")
  (right "The kernel, asked by the dock with a system call")
  (wrong "The dock itself"
    "The dock is a part of wm, an ordinary program. Only the kernel can make a process and give it memory.")
  (wrong "fs, since web is a file"
    "fs reads the file, later. Making the process is the kernel's job.")
  (hint "Which system call starts a program?"))
```

---

## Starting

1. The dock calls `z_proc_run("web")`: a system call.
2. The kernel finds `/apps/web`, reads its ZEXE header, and makes a
   process with one block from the pool, found by first fit.
3. The new process loads its own program, in its own time slices,
   reading through `fs` by message; its state in `ps` is `load`.
4. The loader clears the bss and jumps to `0x8000_0000`, which the MTU
   maps to the new block.
5. `web` looks up `wm0` in the name registry and asks it for a window.

```check
(choice
  (ask "web's code uses the address 0x8000_0000. While web runs, where is that, physically?")
  (right "At the start of web's own block in main memory, by the MTU's translation")
  (wrong "At 0x8000_0000 in main memory, shared with every program"
    "Each program sees its own block at 0x8000_0000. The MTU adds the running program's base.")
  (wrong "In the flash, where programs are kept"
    "web was loaded from the card into its block in main memory. It runs from there.")
  (hint "Remember the window."))
```

---

## Fetching

6. You press F4, type an address and press Enter.
7. `web` sends `net` the name; `net` asks the DNS server, by UDP to
   port 53. If the server is on another network, the question goes to
   the gateway, whose MAC address ARP found.
8. `web` asks `net` for a socket to that address and port 443. `net`
   opens a TCP connection; `web` does TLS and HTTP itself over it.
9. Frames arrive; on a board with built-in Ethernet, the network
   interrupt, 8, wakes `net`, which takes
   off the Ethernet, IP and TCP headers and passes the bytes to `web`
   in messages of up to 4 KB.
10. `web` draws the page as it arrives, and stays responsive: Escape
    stops the loading.

```sources
(source "Zeitlos docs: web_app.md, Keys; Progressive display and name lookup")
(source "Zeitlos docs: networking.md, Raw TCP sockets; Receive interrupt; Cost per segment")
```

```check
(choice
  (ask "Put these in the order they happen when web fetches a page.")
  (keep-order)
  (right "DNS finds the address, TCP connects, the page's bytes arrive")
  (wrong "TCP connects, DNS finds the address, the page's bytes arrive"
    "TCP needs an IP address to connect to, so the name must be turned into one first.")
  (wrong "The page's bytes arrive, DNS finds the address, TCP connects"
    "Nothing can arrive before there is a connection, and there is no connection before the address is known.")
  (hint "What does a connection need first?"))
```

---

## Who waits

While the page loads, most of the system is blocked: `wm` until there is
something to draw, `fs` until a request comes, `net` until a frame
arrives or its 100 ms timer runs out. The scheduler gives the CPU to
whichever is ready, a time slice at a time, about 732 times a second.

```sources
(source "Zeitlos docs: kernel.md, The scheduler; networking.md, The timeout, and the one-tick experiment")
```

```check
(choice
  (ask "net is blocked, waiting. A frame arrives. What wakes net?")
  (right "The network hardware's interrupt")
  (wrong "Its next time slice"
    "A blocked process gets no time slices. The interrupt, number 8, makes it ready at once.")
  (wrong "web, by asking again"
    "web waits too. The hardware's interrupt is what tells net a frame is there.")
  (hint "Interrupt 8."))
```

---

## Where a fault would stop

If `web` had a bug and wrote through a bad pointer, the MPU would drop
the write, the kernel would end `web` with a crash report, and `wm`,
`fs` and `net` would go on. If `net` crashed, the kernel would start it
again, and `web` would get an error for its connection, not a frozen
machine.

```sources
(source "Zeitlos docs: mpu.md, Summary; kernel.md, The kernel (introduction)")
```

```check
(choice
  (several)
  (ask "web crashes with a bad pointer. Which keep running?")
  (right "wm")
  (right "fs")
  (right "net")
  (wrong "Nothing: a crash takes down the machine"
    "The MPU contains the fault to web. That is the goal: a bug in one app must not take down the system.")
  (hint "Protection contains a crash to one program."))
```

---

## Practice

```check
(choice
  (ask "web asks fs for its file by message, and matches the reply by its tag. Which idea from this part is that?")
  (right "Messages between programs: request and reply")
  (wrong "Scheduling"
    "Scheduling decides who runs. A request and its reply, matched by a tag, are messages.")
  (wrong "The link layer"
    "Nothing here crosses the network: fs is a program on the same machine.")
  (hint "Client, server, tag."))
```

```check
(number
  (ask "web's page arrives in messages of 4,096 bytes. How many messages carry 40,960 bytes?")
  (answer 10) (from "40960 / 4096")
  (wrong-if 4096 "That is the size of one message. Divide the total by it.")
  (hint "40,960 / 4,096."))
```

So: starting `web` and reading one page uses all of this part: a system
call, a process, memory and its window, messages, files, the scheduler,
protection, and every layer of the network stack.
