# DHCP and DNS

```lesson
(objective "Explain how DHCP gives a computer an address and DNS turns a name into one, as Zeitlos's net does.")
(standards "3A-NI-04")
(minutes 20)
(keywords "DHCP" "DNS server")
```

A computer that joins a network needs an IP address before it can say
anything, and people type names, not numbers; two services fill those
gaps.

**DHCP** hands out addresses automatically. A new machine asks the local
network for an address, and a DHCP server, often in the router, gives it
one and tells it which gateway to use and which server to ask for
names.

On Zeitlos, `net` uses DHCP unless `/data/net/net.cfg` sets the address
by hand. Every card comes with that file, every line commented out, so
a new board simply asks.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Communication: IP: Addresses and Routing")
(source "Zeitlos docs: networking.md, Three MACs and an adapter, chosen at runtime (net.cfg)")
```

```check
(choice
  (ask "You plug a new Zeitlos board into your home network, with net.cfg as it came. How does it get its IP address?")
  (right "It asks the network, and a DHCP server gives it one")
  (wrong "It makes one up at random"
    "Two machines could then pick the same address. DHCP gives out addresses so that does not happen.")
  (wrong "It has no address until you type one into net.cfg"
    "With nothing set in net.cfg, net uses DHCP and is given an address.")
  (hint "What does net do with no settings?"))
```

---

## Names

People remember `example.org` better than an IP address. A
**DNS server** answers questions of the form "what is the IP address of this
name?" The names form a tree read from the right: `org`, then
`example` within it. Servers for each part of the tree know where to ask
next, so no single server has to know every name.

A DNS question is short and can simply be asked again if it is lost,
so it usually travels by UDP, to port 53.

```sources
(source "Timeless Computing (Zeitlos docs: tc.md), Communication: IP: Addresses and Routing; Transport: TCP and UDP")
(source "RFC 1035, Domain Names: Implementation and Specification")
```

```check
(choice
  (ask "Why does a DNS question usually go by UDP and not TCP?")
  (right "It is one short question; if it is lost, it is simply asked again")
  (wrong "Because UDP never loses packets"
    "UDP gives no promise at all. For one short question, asking again is cheaper than setting up a TCP connection.")
  (wrong "Because TCP cannot carry names"
    "TCP can carry any bytes. UDP is chosen because the question is short and easy to repeat.")
  (hint "What does UDP suit?"))
```

---

## Names on Zeitlos

A Zeitlos program does not ask the DNS server itself. It sends `net` a
message with the name, and `net`'s DNS client asks the server and
replies with the address. The web browser asks without stopping: it
sends the question, goes on answering keys and redrawing, and gives up
if no answer has come after 6 seconds.

```sources
(source "Zeitlos docs: web_app.md, Progressive display and name lookup")
(source "Zeitlos source: sw/common/zdns.h")
```

```check
(choice
  (ask "Why does the browser not simply wait, blocked, until the name's answer comes?")
  (right "A slow answer would freeze its window; it keeps answering the person while it waits")
  (wrong "Because blocking is not allowed on Zeitlos"
    "Blocking is how programs should wait. But a window must also keep answering keys and redraws, so the browser handles the answer in its main loop.")
  (wrong "Because the answer always comes at once"
    "It can take seconds, or never come. That is why there is a 6-second limit.")
  (hint "Remember the rule for responsive apps."))
```

---

## Finding printers

`net` can also ask the local network what printers there are, with DNS
questions sent to a group address that such machines listen on, the way
phones and laptops find printers. It only asks: it never answers such questions itself, so
other machines cannot find a Zeitlos computer by name this way.

```sources
(source "Zeitlos docs: networking.md, Finding services")
```

```check
(choice
  (ask "A laptop on the same network looks for zeitlos.local. Does Zeitlos answer?")
  (right "No: net asks such questions but never answers them")
  (wrong "Yes: every computer answers to its name"
    "Zeitlos's net only asks; it does not announce itself, so it is not findable by name this way.")
  (hint "Asking, never announcing."))
```

---

## Practice

```check
(choice
  (several)
  (ask "Which does a DHCP server tell a new machine?")
  (right "An IP address to use")
  (right "Which gateway to use")
  (wrong "The MAC address of every other machine"
    "That is ARP's work, one neighbor at a time, when it is needed.")
  (hint "What does a new machine need before it can talk?"))
```

```check
(text
  (ask "Which service turns a name such as example.org into an IP address? (three letters)")
  (accept "DNS")
  (accept "dns")
  (wrong-if "DHCP" "DHCP gives a machine its own address. Turning names into addresses is the domain name system.")
  (hint "The domain name system."))
```

So: DHCP gives a new machine its address and gateway, DNS turns names
into addresses, and on Zeitlos programs ask net for both by message.
