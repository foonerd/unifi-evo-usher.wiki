# Who may ask

The usher lets guests on to a network, so it is careful about who may ask it for anything. The rule is short: a browser that was paired may; nobody else is answered at all, beyond being shown how to pair. Each statement on this page is one the repository's tests hold the usher to.

<p align="center"><img src="images/let-in.png" width="900" alt="A caller with no pass reaches the usher's pages and pairing, and is refused everything else. A paired browser is answered everything"></p>

## Pairing is the one way in

A browser is paired once, with a code that is read on the unit itself: see [[Pairing-a-browser]]. It is given a pass, and presents it with every request from then on.

A request that comes without a pass the usher takes is refused at the door, before it reaches any part of the usher, with the answer 401. That is so for a caller who presents nothing, for one who presents nonsense, and for one who presents a pass that reads like one and was not made by this usher.

| What is asked without a pass | The answer |
| --- | --- |
| The usher's pages | Served. They are the files a browser needs to show the pairing dialog, and hold no voucher and no setting. Nothing can be written to them. |
| Pairing | Open. It still takes the code from the unit, and a code pairs one browser, once. |
| Which set of pages is in use | Told. The first page asks it, so as to open the right one before the browser is paired. |
| The controller: looking at one, setting it, its version and sites | Refused. |
| The controller's vouchers: listing, making, revoking | Refused. |
| The Wi-Fi networks: listing, choosing, reading the choice | Refused. |
| The voucher types: reading, adding, changing, deleting, enabling, the default, the order | Refused. |
| Handing out a voucher, assigning one, reading what was handed out | Refused. |
| The vouchers held, and how many there are | Refused. |
| Every other operation of the program underneath, read or written | Refused. |
| The line over which a page hears what happens | Refused. |

No pass is made for the asking: a browser comes by one only by pairing.

How this is held: a test asks every operation the program underneath lists, four ways each, with no pass, with nonsense for one and with a forged one, and with the address spelt in ways meant to slip past; all are refused but the three in the table. A unit installed from a package is asked to make a pass for nobody and to list the passes it has, and refuses both. A unit in a container, alone and behind each of four proxies, is asked without a pass and refuses.

## Where a caller stands earns nothing

A caller on the unit's own machine, one on the unit's network and one from outside it are refused alike. The framework underneath would let a caller on the local network do more; the usher does not. So where the unit stands on the network does not decide who may hand out vouchers: pairing does.

Pairing itself is open to a caller on the network, since that is how a browser there becomes known. That is the one thing to keep in mind when placing a unit: [[The-least-to-set]].

## Versions before 0.3.12

> **Replace a unit of an earlier version.** Versions before 0.3.12 answered a caller who presented nothing: a good part of the usher could be read, and a pass with every right was made for the asking, from the same machine, the same network and beyond it alike. Every earlier version that serves its pages over a network is open in that way. Install 0.3.12 or later over it, and keep the unit off any network you do not trust until you have.

## Nobody locks a paired browser out

The framework has a level of protection meant for a home player, which whoever stands before the device may raise and only its owner may lower. On an usher it protects nothing: raised to the highest, it takes nothing away from a paired browser, also after the unit is started again. A caller who was never paired cannot set it at all.

## On the wire, and on the unit

- The usher speaks HTTPS only, with a certificate signed by an authority of its own that the unit makes when it first starts. [[Certificates]] says what that means for a browser, and how a site's own certificate is put in front.
- The service runs as an account of its own, without privilege and without a capability, and sees the machine's files read-only apart from what it keeps. A unit in a container runs the same way: [[In-Docker]].
- The controller's key is kept in a file only that account may read, and is in no message and no log line.

Where the tests are, in the repository: [`bins/evo-usher-steward/tests/face.rs`](https://github.com/foonerd/unifi-evo-usher/blob/main/bins/evo-usher-steward/tests/face.rs) for the usher as it runs, [`scripts/prove-unit.sh`](https://github.com/foonerd/unifi-evo-usher/blob/main/scripts/prove-unit.sh) for a unit installed from a package, and [`scripts/prove-proxy.sh`](https://github.com/foonerd/unifi-evo-usher/blob/main/scripts/prove-proxy.sh) for a unit in a container and behind a proxy.
