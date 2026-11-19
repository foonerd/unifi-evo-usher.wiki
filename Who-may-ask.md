# Who may ask

The usher lets guests on to a network, so it is careful about who may ask it for anything. The rule is short: a browser that was paired may; nobody else may. This page says what that means, and each statement on it is one the repository's tests hold the usher to.

## Pairing is the only way in

Everything that sets, reads or spends what lets guests on asks who is asking:

| What | Needs a paired browser |
| --- | --- |
| Looking at a controller, setting it, its version and sites | yes |
| Listing the controller's vouchers, making one, revoking one | yes |
| Listing the Wi-Fi networks, choosing one, reading the choice | yes |
| The voucher types: reading, adding, changing, deleting, enabling, the default, the order | yes |
| Handing out a voucher, assigning one, reading what was handed out | yes |
| The vouchers held: putting one in, taking one out, listing them, giving one up | yes |

A caller who presents nothing is refused each of these before the request reaches the part of the usher it was meant for.

A browser is paired once, with a code that is read on the unit itself: see [[Pairing-a-browser]]. The code is new at every start of the service, pairs one browser, and is spent by its first use, right or wrong.

## The same network earns nothing

A caller on the unit's own network who presents nothing is refused exactly as one from outside it is. The framework underneath would let a caller on the local network do more; the usher withholds that. So where the unit stands on the network does not decide who may hand out vouchers: pairing does.

Pairing itself is open to a caller on the network, since that is how a browser there becomes known. It still takes the code from the unit.

## What anyone is told

| | |
| --- | --- |
| The usher's pages | The files a browser needs to show the pairing dialog and the menu. They hold no voucher and no setting. |
| How many vouchers are held | The count by type, and nothing of the vouchers themselves. |

## Nobody locks a paired browser out

The framework has a level of protection meant for a home player, which whoever stands before the device may raise and only its owner may lower. On an usher it protects nothing: raised to the highest by a caller who was never paired, from outside the network or from within it, it takes nothing away from a paired browser, also after the unit is started again.

## On the wire, and on the unit

- The usher speaks HTTPS only, with a certificate signed by an authority of its own that the unit makes when it first starts.
- The service runs as an account of its own, without privilege and without a capability, and sees the machine's files read-only apart from what it keeps.
- The controller's key is kept in a file only that account may read, and is in no message and no log line.

Where the tests are: `bins/evo-usher-steward/tests/face.rs` in the repository, and `scripts/prove-unit.sh` for the installed unit.
