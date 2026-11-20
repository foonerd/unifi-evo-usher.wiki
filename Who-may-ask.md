# Who may ask

The usher lets guests on to a network, so it is careful about who may ask it for anything. The rule is short: whoever has signed in may, as far as what they are goes; nobody else is answered at all, beyond being shown how to sign in. An administrator is answered everything. A person at the front desk is answered what the counter asks, and nothing else. Each statement on this page is one the repository's tests hold the usher to.

<p align="center"><img src="images/let-in.png" width="900" alt="A caller who has not signed in reaches the usher's pages and the way to sign in, and is refused everything else. A person at the front desk is answered what the counter asks and refused everything else. An administrator is answered everything"></p>

## Signing in is the one way in

A person signs in with a name and a password, and a person at the front desk with a name and a PIN: see [[Signing-in]]. The browser is given a pass for that session, and presents it with every request from then on. Nobody sees or types a pass.

A request that comes without a pass the usher takes is refused at the door, before it reaches any part of the usher, with the answer 401. That is so for a caller who presents nothing, for one who presents nonsense, for one who presents a pass that reads like one and was not made by this usher, for one whose session has ended, and for a pass the program underneath made that is no person's session.

| What is asked without having signed in | The answer |
| --- | --- |
| The usher's pages | Served. They are the files a browser needs to show the form, and hold no voucher and no setting. Nothing can be written to them. |
| Whether the unit is set up, and how strict it is | Told. The form asks it, so as to show the right one. |
| What the site is called, and its logo | Told. The form wears them. [[The-site]]. |
| Setting the unit up | Open while the unit has nobody, and to nobody after that. At the extended level it takes the unit's code as well. |
| Signing in | Open. It takes a name, and a password or a PIN. |
| Which set of pages is in use | Told. The first page asks it, so as to open the right one. |
| The controller: looking at one, setting it, its version and sites | Refused. |
| The controller's vouchers: listing, making, revoking | Refused. |
| The Wi-Fi networks: listing, choosing, reading the choice | Refused. |
| The voucher types: reading, adding, changing, deleting, enabling, the default, the order | Refused. |
| Handing out a voucher, assigning one, reading what was handed out | Refused. |
| The vouchers held, and how many there are | Refused. |
| The people: who there is, adding one, a new password or PIN, removing one | Refused. |
| The site: its time zone, and setting its name, its time zone or its logo | Refused. |
| Every other operation of the program underneath, read or written | Refused. |
| The line over which a page hears what happens | Refused. |

No pass is made for the asking: a browser comes by one only when someone signs in at it. The program underneath has a way of its own to let a browser in with a code; on an usher that way is closed.

How this is held: a test asks every operation the program underneath lists, four ways each, as six kinds of caller, among them one with nonsense for a pass, one with a forged pass and one with a pass of the program's own making that is no session, and with the address spelt in ways meant to slip past; all are refused but the rows of the table that say otherwise. A unit installed from a package and a unit in a container, alone and behind each of four proxies, are asked without a pass and refuse.

## What a person at the front desk may ask

A person at the front desk has signed in, so the table above is not theirs. This one is. What is refused them is refused with the answer 403 and the words "That is an administrator's to do. The front desk hands out vouchers."

| What a person at the front desk asks | The answer |
| --- | --- |
| The usher's pages, who they are, signing out | Answered. |
| What stands on which page, and which set of pages is in use | Told. Their browser draws the counter from it. |
| What the site is called, its logo, its time zone and its language | Told. Every page wears them. |
| The voucher types on offer | Told. |
| Handing out a voucher | Done, and written down with their name. |
| How many vouchers are set aside for each type | Told: the counter says it on each button. |
| The voucher types as an administrator sees them, and changing them | Refused. |
| The controller, the Wi-Fi networks, the site's settings | Refused, read and written. |
| The controller's vouchers, the vouchers set aside, what was handed out | Refused. |
| The people, a new password, a new PIN | Refused, their own PIN among them. |
| Every other operation of the program underneath, read or written | Refused. |
| The line over which a page hears what happens | Refused. Their page asks again every half minute instead. |

It is held twice over, so that one mistake does not open the usher to the front desk:

- **At the door.** Every request passes the usher's gate first. For a person at the front desk the gate has a short list, the rows above that are answered, and lets nothing else through. It reads what a request asks for before the program underneath does, and hands on exactly what it read, so a request cannot say one thing to the gate and another behind it.
- **In the pass itself.** The pass a person at the front desk is given is good, to the program underneath, for asking the usher's parts and for issuing a voucher. Everything that sets a unit up or reads what it keeps asks for more than that, and the program refuses it by itself.

How this is held: a test signs in as a person at the front desk and asks every operation the program underneath lists, four ways each, every request of every part of the usher, and every route of the usher's own; all are refused but the rows that say otherwise. A second check was made by hand: with the gate's list widened for a moment, the program underneath refused the front desk's pass on its own.

## Who handed a voucher out

Every voucher the usher hands out is written down with who handed it out. The usher writes that itself, from who is signed in: whatever a request says of who is asking is thrown away at the gate and replaced. So a person at the front desk cannot hand a voucher out in someone else's name, and neither can an administrator. [[Vouchers]] shows the name.

## What signing in is held to

- **A password is kept as a hash**, made with Argon2id, in a file only the usher's own account can read. The password itself is never kept and never written to a log. A PIN is kept the same way.
- **A PIN is the usher's making**, unless an administrator sets one. Made, it is six digits at random, eight at the extended level, shown once to the administrator who has it made. Set by an administrator, it is held to rules that keep it from being the first that is guessed, and is shown to nobody once it is saved. Its person cannot change it either way: [[The-front-desk]].
- **A wrong name and a wrong password are answered alike**, word for word, and take as long: nobody learns from the form who can sign in.
- **Five wrong passwords or PINs in a row hold a name for fifteen minutes**, whoever tries and from wherever. That also means anyone who reaches the unit can hold a name for that long; it is one reason to let only the networks the usher is used from reach it.
- **A unit is set up once.** A second setting up is refused.

## What a session is good for, and when it ends

An administrator's session is good for everything on the usher's pages, and for hearing what happens. A session of a person at the front desk is good for the counter, as above. Neither is good for the program's own administration: making passes by the framework's own means, listing them, or anything of the system. A person who has signed in is refused those, with the answer 403.

A session ends at once:

- when **Sign out** is pressed;
- when a new password is set for that person, or a new PIN made, by anyone;
- when the person is removed from the people;
- when whoever has the unit's files takes the people away, or puts others in their place.

"At once" means the very next request on that session is refused. A session is kept through a restart of the unit, and ends by itself when its time is up: [[Signing-in]] has the times.

A unit that is updated from a version before the front desk signs everyone out once: a pass from before is not good for what the pages now ask, and is not kept.

One thing outlasts a session that ended: a line an administrator's browser had open to hear what happens stays open until that browser closes it. Such a line hears, and nothing can be asked over it: it is opened on a pass of its own that is good for hearing and for nothing else.

## Where a caller stands earns nothing

A caller on the unit's own machine, one on the unit's network and one from outside it are refused alike. The framework underneath would let a caller on the local network do more; the usher does not. So where the unit stands on the network does not decide who may hand out vouchers: signing in does.

The form itself is open to a caller on the network, since that is how a person there signs in. On a new unit that includes setting it up. That is the one thing to keep in mind when placing a unit: [[The-least-to-set]] and [[The-two-levels]].

## The unit's own pass

The unit keeps one pass of its own, in the file `/var/lib/evo/state/https/bootstrap.token`, which only the usher's own account can read. Whoever can read the unit's files can read it, and is answered everything with it. It is how a program on the unit itself asks the usher, and no page shows it.

## Versions before 0.3.12

> **Replace a unit of an earlier version.** Versions before 0.3.12 answered a caller who presented nothing: a good part of the usher could be read, and a pass with every right was made for the asking, from the same machine, the same network and beyond it alike. Every earlier version that serves its pages over a network is open in that way. Install the current version over it, and keep the unit off any network you do not trust until you have.

## Nobody locks out who has signed in

The framework has a level of protection meant for a home player, which whoever stands before the device may raise and only its owner may lower. On an usher it protects nothing: raised to the highest, it takes nothing away from who has signed in, also after the unit is started again. A caller who has not signed in cannot set it at all.

## On the wire, and on the unit

- The usher speaks HTTPS only, with a certificate signed by an authority of its own that the unit makes when it first starts. [[Certificates]] says what that means for a browser, and how a site's own certificate is put in front.
- The service runs as an account of its own, without privilege and without a capability, and sees the machine's files read-only apart from what it keeps. A unit in a container runs the same way: [[In-Docker]].
- The controller's key is kept in a file only that account may read, and is in no message and no log line. So are the people, each with a hash of their password.
- A browser holds its pass for as long as it stays open, and beyond that only where the person asked to be kept signed in on it. The pass is never in an address.

Where the tests are, in the repository: [`bins/evo-usher-steward/tests/signing_in.rs`](https://github.com/foonerd/unifi-evo-usher/blob/main/bins/evo-usher-steward/tests/signing_in.rs) for signing in and who is refused, [`bins/evo-usher-steward/tests/browser.rs`](https://github.com/foonerd/unifi-evo-usher/blob/main/bins/evo-usher-steward/tests/browser.rs) for the forms as a person meets them, [`scripts/prove-unit.sh`](https://github.com/foonerd/unifi-evo-usher/blob/main/scripts/prove-unit.sh) for a unit installed from a package, and [`scripts/prove-proxy.sh`](https://github.com/foonerd/unifi-evo-usher/blob/main/scripts/prove-proxy.sh) for a unit in a container and behind a proxy.
