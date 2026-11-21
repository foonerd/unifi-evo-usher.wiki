# How it works

For whoever plans a site: the pieces, what talks to what, what the usher keeps, and what it never has.

<p align="center"><img src="images/talks.png" width="900" alt="A browser someone has signed in at speaks HTTPS to the usher on port 8443; the usher speaks HTTPS to the UniFi controller with its key; the guest's phone joins the Wi-Fi and types the code into the network's own page"></p>

## The pieces

| Piece | What it is | What it speaks |
| --- | --- | --- |
| A browser | The front desk's, or the administrator's. Any browser on any machine that reaches the unit. | HTTPS to the usher, on port 8443, once someone has signed in at it. |
| A satellite | A screen guests press for a voucher: any browser that reaches the unit, the unit's own among them, once an administrator has adopted it. Nothing is installed on it. | HTTPS to the usher, as any browser. It asks every half minute, and keeps no line open. |
| The usher | One static program, run as a service on a unit. It serves its own pages, keeps the voucher types and the record, holds vouchers ready, and is the one place that has the controller's key. | HTTPS to the controller's API, with the key. |
| The UniFi controller | A console, a Cloud Key or your own Network application. It makes vouchers and honours them. | Whatever it speaks to its access points; the usher has no part in it. |
| The guest's phone | Joins the guest Wi-Fi and types the code into the network's own page. | Wi-Fi. It never speaks to the usher. |

The usher needs to reach the controller's API over HTTPS and to be reached by the browsers that use it. It needs nothing else: no database server, no web server, no runtime. It does not stand between the guest and the network, and a guest who is on the network stays on it whether the usher runs or not.

## How a voucher travels

<p align="center"><img src="images/voucher-travels.png" width="900" alt="Six steps: a press at the counter, the usher finds a voucher, the voucher is shown, the phone joins, the guest types the code, the controller lets the device on"></p>

The usher's part ends when the voucher is on the screen. From there on it is the controller's voucher like any other: the controller checks the code, lets the device on, and counts the time from that first use.

Two things follow from the controller, not from the usher:

- A voucher belongs to a site, not to one Wi-Fi network. It is let in on every network of the site that asks for a voucher. The network the usher names to the guest is your choice on [[The-network]].
- A voucher's time runs from its first use, in the minutes its type says.

## Inside the usher

The usher is the [evo framework](https://github.com/foonerd/evo-core)'s steward with the usher's own parts on it. Each part does one thing and is asked through the steward, as the browser asks:

| Part | What it does |
| --- | --- |
| The controller's side | Holds the address and the key. Looks at a controller before it is believed, makes vouchers, lists them, revokes them, and lists the site's Wi-Fi networks. Keeps your choice of network. |
| The counter | Keeps the voucher types, their order, which are enabled and which is the default. Hands out a voucher, and writes each hand-out down. |
| The stock | Holds the vouchers assigned ahead, by type, and gives each out once, the oldest first. |
| The site | Keeps what the place is called, its logo and the time zone it keeps. The bar, the forms and the counter all ask it, so that all show the same. |
| The pages | What the browser is served: the menu, and a pane for each of the above. |

The counter knows no controller and no stock: it asks for a voucher that is held, and with none held asks for one to be made. That is why a voucher is still handed out while the controller is away, as long as one is held.

## What the usher keeps

Everything is on the unit, under `/var/lib/evo/`, readable by the usher's own account alone, and survives a restart:

| Kept | Notes |
| --- | --- |
| The controller's address, and the one certificate it is believed on | |
| The controller's key | In a file of its own, apart from the rest. It is in no message and no log line. |
| The network vouchers are for | With how it is joined. |
| The voucher types | With their order, which are enabled, and the default. |
| The vouchers held | Code and identifier of each, by type. |
| The record of hand-outs | Which voucher, of which type, when, held or made then, and who handed it out or at which satellite. The newest ten thousand. |
| The people who sign in, each with what they may do and a hash of their password or PIN, and who is signed in | |
| The satellites | Each with its name, where it stands, its limit, whether it is switched on, whether it is unlocked or protected, the voucher types it was given, and the SHA-256 of its secret, never the secret. Of a protected one, a hash of its PIN, never the PIN. A logo of its own is a file beside them. When each was last seen and what it handed out this hour are not kept: they start anew with the unit. [[Satellites]]. |
| The site's name, its time zone and its logo | The logo as the PNG file it was given. [[The-site]]. |
| Its own certificate authority | What the usher's HTTPS certificate is signed by. |

[[Installing]] says what removing a package does to it.

## What the usher never has

- **The Wi-Fi passphrase.** A network that has one is joined by the guest the way your site gives the passphrase out. The usher makes the joining square only for a network that is joined without one, and asks for no passphrase anywhere.
- **Anything about the guest.** A hand-out is a voucher, a type and a moment. No name, no room, no device.
- **The controller's password.** Only the API key, which is made for this purpose in the controller and can be withdrawn there.

## How the controller is believed

A controller is spoken to over HTTPS and nothing else. It is believed on a certificate the public authorities vouch for, or on the one certificate you compared by its fingerprint and held it to; see [[The-controller]]. A controller that is not believed is sent nothing, the key least of all.

The usher reads a controller's answers for what it needs: of a voucher its identifier and its code, of a Wi-Fi network its identifier and its name, and the rest where the controller tells it. It is written from Ubiquiti's published description of the UniFi Network API, version 11.0.97, and has been run against a Network application of version 11.0.99.

## Who is let in

Signing in, and nothing else; and of who has signed in, an administrator everything and a person at the front desk the counter. A screen comes in by being adopted, and is let ask for the default voucher: [[Who-may-ask]], [[The-front-desk]] and [[Satellites]].
