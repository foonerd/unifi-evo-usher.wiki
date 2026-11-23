# Who may ask

The usher lets guests on to a network, so it is careful about who may ask it for anything. The rule is short: whoever has signed in may, as far as what they are goes; nobody else is answered at all, beyond being shown how to sign in. An administrator is answered everything. A person at the front desk is answered what the counter asks, and nothing else. A satellite, a screen an administrator adopted for guests to press, is answered the default voucher, and nothing else. Each statement on this page is one the repository's tests hold the usher to.

<p align="center"><img src="images/let-in.png" width="900" alt="A caller who has not signed in reaches the usher's pages and the way to sign in, and is refused everything else. A satellite is answered the default voucher and refused everything else. A person at the front desk is answered what the counter asks and refused everything else. An administrator is answered everything"></p>

## Signing in is the one way in

A person signs in with a name and a password, and a person at the front desk with a name and a PIN: see [[Signing-in]]. The browser is given a pass for that session, and presents it with every request from then on. Nobody sees or types a pass.

A request that comes without a pass the usher takes is refused at the door, before it reaches any part of the usher, with the answer 401. That is so for a caller who presents nothing, for one who presents nonsense, for one who presents a pass that reads like one and was not made by this usher, for one whose session has ended, and for a pass the program underneath made that is no person's session.

| What is asked without having signed in | The answer |
| --- | --- |
| The usher's pages, the page of a satellite among them | Served. They are the files a browser needs to show the form, and hold no voucher and no setting. Nothing can be written to them. |
| Whether the unit is set up, and how strict it is | Told. The form asks it, so as to show the right one. |
| What the site is called, and its logo | Told. The form wears them. [[The-site]]. |
| Setting the unit up | Open while the unit has nobody, and to nobody after that. At the extended level it takes the unit's code as well. |
| Setting the unit up from the file of a unit that was moved | Open while the unit has nobody, as setting it up is, and to nobody after that. It takes the file and its passphrase, and the unit's code at the extended level; five wrong passphrases in a row are held for fifteen minutes. [[Settings-that-travel]]. |
| Signing in | Open. It takes a name, and a password or a PIN. |
| Which set of pages is in use | Told. The first page asks it, so as to open the right one. |
| A code for a screen to be adopted by | Given, with a secret for the screen to keep. Neither is good for anything until an administrator, signed in, types the code: [[Satellites]]. The usher keeps 256 such screens waiting and no more, each for twenty minutes. |
| What a screen's secret is good for | Told: that the screen still waits, or that the secret is nobody's. An adopted screen's secret is exchanged for its session. |
| The controller: looking at one, setting it, its version and sites | Refused. |
| The controller's vouchers: listing, making, revoking | Refused. |
| The Wi-Fi networks: listing, choosing, reading the choice | Refused. |
| The voucher types: reading, adding, changing, deleting, enabling, the default, the order | Refused. |
| Handing out a voucher, assigning one, reading what was handed out | Refused. |
| The vouchers held, and how many there are | Refused. |
| The people: who there is, adding one, a new password or PIN, removing one | Refused. |
| The satellites: which there are, adopting a screen, changing, switching off, removing one | Refused. |
| The site: its time zone, and setting its name, its time zone or its logo | Refused. |
| What travels: the settings as a file, everything as a file, a profile to apply | Refused. |
| Every other operation of the program underneath, read or written | Refused. |
| The line over which a page hears what happens | Refused. |

No pass is made for the asking: a browser comes by one only when someone signs in at it. The program underneath has a way of its own to let a browser in with a code; on an usher that way is closed.

How this is held: a test asks every operation the program underneath lists, four ways each, as six kinds of caller, among them one with nonsense for a pass, one with a forged pass and one with a pass of the program's own making that is no session, and with the address spelt in ways meant to slip past; all are refused but the rows of the table that say otherwise. A unit installed from a package and a unit in a container, alone and behind each of four proxies, are asked without a pass and refuse.

## What a person at the front desk may ask

A person at the front desk has signed in, so the table above is not theirs. This one is. What is refused them is refused with the answer 403 and the words "That is an administrator's to do. The front desk hands out vouchers."

| What a person at the front desk asks | The answer |
| --- | --- |
| The usher's pages, who they are, signing out | Answered. |
| What stands on their one page | Told, by the usher: the counter, and nothing of the other pages. Their browser draws the counter from it. |
| What the site is called, its logo, its time zone and its language | Told. Every page wears them. |
| The voucher types on offer | Told. |
| Handing out a voucher | Done, and written down with their name. |
| How many vouchers are set aside for each type | Told: the counter says it on each button. |
| The voucher types as an administrator sees them, and changing them | Refused. |
| The controller, the Wi-Fi networks, the site's settings | Refused, read and written. |
| The controller's vouchers, the vouchers set aside, what was handed out | Refused. |
| The people, a new password, a new PIN | Refused, their own PIN among them. |
| What travels: the settings as a file, everything as a file, a profile to apply | Refused. |
| Every other operation of the program underneath, read or written | Refused. |
| The line over which a page hears what happens | Opened. On it they hear the counter say that what it offers has changed, and nothing else of the unit. Their page asks again every half minute as well. |

It is held twice over, so that one mistake does not open the usher to the front desk:

- **At the door.** Every request passes the usher's gate first. For a person at the front desk the gate has a short list, the rows above that are answered, and lets nothing else through. It reads what a request asks for before the program underneath does, and hands on exactly what it read, so a request cannot say one thing to the gate and another behind it.
- **In the pass itself.** The pass a person at the front desk is given is good, to the program underneath, for asking the usher's parts and for issuing a voucher, and for nothing else. Everything that sets a unit up or reads what it keeps asks for more than that, and so does the program's own word on what is installed and what stands on which page: the program refuses each by itself. Every request of every part of the usher names what it asks for; one that named nothing would be answered only to a pass that is good for the usher's parts as such, which no pass but an administrator's is.

The usher's own routes that are an administrator's, those that look after the people and the satellites, check once more for themselves. Asked past the gate by whoever is no administrator, they refuse in the gate's own words.

How this is held: a test signs in as a person at the front desk and asks every operation the program underneath lists, four ways each, every request of every part of the usher, and every route of the usher's own; all are refused but the rows that say otherwise. A second test asks each of the administrator's routes past the gate, as a person at the front desk, as a satellite, as a person of a role the usher does not know and as nobody: each refuses, and nothing is changed. A third test starts the usher's program with no gate before it and asks it with a pass made as a front desk's is: the program underneath answers the four things the counter's page asks of the usher's parts, and refuses by itself everything of an administrator's, every voucher that is a satellite's, its own word on what is installed and stocked, and a request that names nothing it asks for.

## What a satellite may ask

A satellite is a screen with one button, which a guest presses: [[Satellites]]. Nobody signs in at it. It holds a secret the usher gave it, and exchanges that for a pass of its own, which is the least any pass is good for. What is refused it is refused with the answer 403 and the words "That is not a satellite's to ask. A satellite hands out the default voucher."

| What a satellite asks | The answer |
| --- | --- |
| The usher's pages | Served, as to anyone. |
| The default voucher | Handed out, and written down under the satellite's name, until it has handed out as many as it may in an hour. At a protected satellite, for its PIN and not without. What the screen sends with the request is not read, but for the PIN: no type, no number of days, no name. |
| A voucher of a type that is named | Handed out the same way, where the type is one the satellite was given and is on offer. Refused, with the words "This screen does not give that voucher type.", for any other type, and at every satellite that gives the default. |
| Whether it is still a satellite | Told, with its name, its limit, whether it is protected, its own voucher types, a stamp of the logo it wears, and what the site is called and which language it speaks, which the screen wears. Asking is also how the usher knows when it was last seen. |
| The logo it wears, its own or the site's | Given, as a picture, by the stamp it was told. No other satellite's. |
| The types on offer, beyond its own | Refused. |
| How many vouchers are set aside | Refused. |
| The controller, the Wi-Fi networks, the site's settings | Refused, read and written. What a screen wears of the site it is told where it asks whether it is still a satellite. |
| The controller's vouchers, the vouchers set aside, what was handed out | Refused. |
| The people, and who it is itself to them | Refused. |
| What travels: the settings as a file, everything as a file, a profile to apply | Refused. |
| The satellites: the others, its own name, its own limit, its own PIN or types | Refused. |
| What stands on which page, and every other operation of the program underneath, read or written | Refused. |
| The line over which a page hears what happens | Refused. A satellite hears nothing of the unit; it asks again every half minute instead. |

A satellite is the usher's own to enrol. The framework underneath keeps no list of screens on other machines and lets none in on a screen's own word: the usher keeps the satellites, an administrator adopts each one, and the usher has each one's pass made, good for asking the usher's parts and for the voucher that satellite gives. The framework has a way of its own to let the unit's own screen in, which answers a program on the unit itself and nothing on another machine. That way is as the framework has it, and the usher does not use it: a screen on the unit's own machine is adopted as any other satellite is.

It is held twice over, as the front desk is:

- **At the door.** The gate's list for a satellite is the rows above that are answered. It writes the request for a voucher anew, with the satellite's name on it, the type where one is named, and nothing else, and counts it against the satellite's hour before handing it on. A type is handed on only where it is one the satellite was given.
- **In the pass itself.** A satellite's pass is good, to the program underneath, for asking the usher's parts and for the default voucher, and for nothing else. It is not good for what the front desk's pass issues with, so the program refuses it every other voucher type by itself, and with them everything that sets a unit up or reads what it keeps, the program's own word on what is installed and stocked, and a request that names nothing it asks for. Only a protected satellite that was given types has a pass that is good for a type that is named; when a satellite is changed so that its pass should be good for more or for less, the pass it has is ended, and the screen fetches another by itself.

**A protected satellite's PIN** is judged at the door and goes no further. The gate takes it off the request, holds it against the satellite's own, and hands on a request that carries none: the program underneath and the usher's parts never see a PIN, and none is written to a log or to the record. It is kept as a password is, as an Argon2id hash. Five wrong PINs in a row hold that screen's PIN for fifteen minutes, whoever types; a new PIN lifts the hold. A wrong PIN and a held one are refused with the answer 403 and 429, under words of their own, and count for nothing against the screen's limit. A satellite whose record does not say that it is unlocked is taken for protected: one that cannot be read as either gives nothing away.

**Types of its own are a protected satellite's.** The usher refuses to keep them on an unlocked one, and where a file was changed by hand so that an unlocked one has them all the same, it goes by none: such a screen is given the default, its pass is good for no named type, and it is told of none.

Its secret is 256 bits made at random. The usher keeps the secret's SHA-256, in a file only its own account can read, and never the secret; a number that long is not guessed, so nothing holds a screen after wrong tries. A satellite that is switched off or removed is refused at the very next request, and its secret with it.

How this is held: a test adopts a screen and asks, as that satellite, every operation the program underneath lists, four ways each, every request of every part of the usher, and every route of the usher's own; all are refused but the rows that say otherwise. A second test starts the usher's program with no gate before it and asks it with a pass made as a satellite's is: the program underneath refuses that pass every request of the usher's parts by itself but the voucher the satellite gives. And a third, for the types: with the gate's check of them taken away for a moment, the program underneath refused a named type to a satellite that gives the default, by itself; to one that was given types it handed on any type that was named, so which types a satellite gives is held by the gate, and that it gives named types at all is held twice. Tests hold the rest: a protected satellite and its PIN, the types a satellite is given, one that is unlocked with types in a file changed by hand, and that no PIN reaches anything behind the gate.

## Who handed a voucher out

Every voucher the usher hands out is written down with who handed it out. The usher writes that itself, from who is signed in, or from which satellite's pass asked: whatever a request says of who is asking is thrown away at the gate and replaced. So a person at the front desk cannot hand a voucher out in someone else's name, neither can an administrator, and a satellite cannot pass for a person or for another satellite. [[Vouchers]] shows the name.

## What signing in is held to

- **A password is kept as a hash**, made with Argon2id, in a file only the usher's own account can read. The password itself is never kept and never written to a log. A PIN is kept the same way.
- **A PIN is the usher's making**, unless an administrator sets one. Made, it is six digits at random, eight at the extended level, shown once to the administrator who has it made. Set by an administrator, it is held to rules that keep it from being the first that is guessed, and is shown to nobody once it is saved. Its person cannot change it either way: [[The-front-desk]].
- **A wrong name and a wrong password are answered alike**, word for word, and take as long: nobody learns from the form who can sign in.
- **Five wrong passwords or PINs in a row hold a name for fifteen minutes**, whoever tries and from wherever. That also means anyone who reaches the unit can hold a name for that long; it is one reason to let only the networks the usher is used from reach it. A new password or PIN lifts the hold at once.
- **Tries sent in the same moment are tries in a row.** A try is refused or counted before anything is checked, so five are checked and the rest are refused, however many arrive together. The same holds a satellite's PIN, the unit's code, the password an administrator is asked for again, and the passphrase of a file. Nobody lifts a hold by trying other names.
- **A crowd at the form waits in a short line.** Checking a password is work, so a few are checked at a time and thirty-two wait; one more is told to try again in a moment, and was not counted as a try. What is typed at a protected satellite is checked at a door of its own, so a crowd at the form keeps no guest waiting.
- **A unit is set up once.** A second setting up is refused.
- **A satellite's secret is the usher's making**, 256 bits at random, given to the screen when it first asks for a code and kept there by its browser. The usher keeps its SHA-256. It is shown on no page, to nobody.
- **A protected satellite's PIN is an administrator's choosing**, held to the rules of a PIN typed for the front desk, kept as an Argon2id hash, and shown to nobody once it is saved. It is typed on the screen for each voucher and is kept nowhere on the screen.

## What a browser is told

The usher keeps no cookie. A session is a pass the page holds and sends itself, so a page of another site, open in the same browser, asks nothing in a person's name. What such a page could do is what anyone may do who has not signed in, through the browser of somebody on the usher's network. That is closed twice:

- A request that changes something, and that the browser marks as coming from another site, is refused with the answer 403.
- What the usher's own routes take is sent as JSON and said to be. A page of another site cannot have a browser say that without the usher's leave, which it is not given; anything else is refused with the answer 415.

Every answer also tells the browser to show it in no frame of any page, so that no page lays the usher's pages under its own to have a person press what they do not see; to take a file for the kind of file it says it is; and to tell no other site where a person came from. How long a browser insists on HTTPS is said of a name, and is the site's proxy's to say: [[Behind-a-proxy]].

## What a session is good for, and when it ends

An administrator's session is good for everything on the usher's pages, and for hearing what happens. A session of a person at the front desk is good for the counter, as above, and a satellite's for the default voucher. None is good for the program's own administration: making passes by the framework's own means, listing them, or anything of the system. Whoever has signed in is refused those, with the answer 403.

A session ends at once:

- when **Sign out** is pressed;
- when a new password is set for that person, or a new PIN made, by anyone: on the page **People**, or, for an administrator, on the unit itself by whoever keeps it ([[A-forgotten-password]]);
- when the person is removed from the people;
- when whoever has the unit's files takes the people away, or puts others in their place;
- for a satellite: when it is switched off or removed, and when its secret is exchanged for a new session, which a screen does by itself before the twelve hours of the one it has are up.

"At once" means the very next request on that session is refused. A session is kept through a restart of the unit, and ends by itself when its time is up: [[Signing-in]] has the times.

The usher refuses a session from the moment it ends. It tells the program underneath as well, which then refuses the pass by itself and keeps it on its list as one that was taken back.

A unit that is updated to version 0.3.24 from an earlier one signs everyone out once: a pass from before is not good for what the pages now ask, and is not kept. People sign in as they did, and a satellite comes back by itself.

One thing outlasts a session that ended: a line a person's browser had open to hear what happens stays open until that browser closes it. Such a line hears, and nothing can be asked over it: it is opened on a pass of its own that reads what the person's role may hear, lasts a minute, and is good for nothing else. An administrator hears on it what happens to the usher's parts and its pages, and what the counter says; a person at the front desk hears what the counter says, and nothing else.

## Where a caller stands earns nothing

A caller on the unit's own machine, one on the unit's network and one from outside it are refused alike. The framework underneath would let a caller on the local network do more; the usher does not. So where the unit stands on the network does not decide who may hand out vouchers: signing in does.

The form itself is open to a caller on the network, since that is how a person there signs in. On a new unit that includes setting it up. That is the one thing to keep in mind when placing a unit: [[The-least-to-set]] and [[The-two-levels]].

## The unit's own pass

The unit keeps one pass of its own, in the file `/var/lib/evo/state/https/bootstrap.token`, which only the usher's own account can read. Whoever can read the unit's files can read it, and is answered everything with it. It is how a program on the unit itself asks the usher, and no page shows it.

That pass is made when a unit first starts, and kept. On a unit that first started with version 0.3.24 or later it is good for what the usher's parts ask for, and a program on the unit asks them with it as it stands. A unit that first started with an earlier version keeps the pass it was given then, which is good for nothing the usher's parts ask for. There the usher makes a pass for the asking each time such a program asks one of its parts, good for ten minutes and for what an administrator's session is, and presents that one. The program is answered the same on both, and nothing needs doing on a unit from before.

A unit from before is given a pass of its own as a new unit has it by having the key its passes are signed with made anew, with the unit stopped:

```sh
sudo systemctl stop evo
sudo /opt/evo/bin/evo-usher-steward auth rotate-token-key --state-dir /var/lib/evo/state
sudo systemctl start evo
```

In a container, from the folder its Compose file is in: `docker compose stop usher`, `docker compose run --rm usher auth rotate-token-key`, `docker compose start usher`. Every pass from before is refused from that start on: everyone signs in once more, a satellite comes back by itself, and a program that kept the unit's own pass reads it again.

## Versions before 0.3.12

> **Replace a unit of an earlier version.** Versions before 0.3.12 answered a caller who presented nothing: a good part of the usher could be read, and a pass with every right was made for the asking, from the same machine, the same network and beyond it alike. Every earlier version that serves its pages over a network is open in that way. Install the current version over it, and keep the unit off any network you do not trust until you have.

## Nobody locks out who has signed in

The framework has a level of protection meant for a home player, which whoever stands before the device may raise and only its owner may lower. On an usher it protects nothing: raised to the highest, it takes nothing away from who has signed in, also after the unit is started again. A caller who has not signed in cannot set it at all.

## A demo keeps its controller

A unit that runs as a demo has a simulated controller, which the usher set itself ([[A-demo]]). It is given no other, whoever asks: the request that sets the controller is refused at the same gate, with the answer 403 and the code `demo_controller`. Anyone is told that a unit is a demo, before signing in: `GET /usher/v1/state` says `"demo": true`.

## On the wire, and on the unit

- The usher speaks HTTPS only, with a certificate signed by an authority of its own that the unit makes when it first starts. [[Certificates]] says what that means for a browser, and how a site's own certificate is put in front.
- The service runs as an account of its own, without privilege and without a capability, and sees the machine's files read-only apart from what it keeps. A unit in a container runs the same way: [[In-Docker]].
- The controller's key is kept in a file only that account may read, and is in no message and no log line. So are the people, each with a hash of their password.
- A browser holds its pass for as long as it stays open, and beyond that only where the person asked to be kept signed in on it. The pass is never in an address.

Where the tests are, in the repository: [`bins/evo-usher-steward/tests/signing_in.rs`](https://github.com/foonerd/unifi-evo-usher/blob/main/bins/evo-usher-steward/tests/signing_in.rs) for signing in and who is refused, [`bins/evo-usher-steward/tests/satellites.rs`](https://github.com/foonerd/unifi-evo-usher/blob/main/bins/evo-usher-steward/tests/satellites.rs) for a satellite, [`bins/evo-usher-steward/tests/browser.rs`](https://github.com/foonerd/unifi-evo-usher/blob/main/bins/evo-usher-steward/tests/browser.rs) for the forms as a person meets them, [`scripts/prove-unit.sh`](https://github.com/foonerd/unifi-evo-usher/blob/main/scripts/prove-unit.sh) for a unit installed from a package, and [`scripts/prove-proxy.sh`](https://github.com/foonerd/unifi-evo-usher/blob/main/scripts/prove-proxy.sh) for a unit in a container and behind a proxy.
