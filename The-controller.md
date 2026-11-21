# The controller

The controller is where vouchers are made and honoured: a UniFi console, a Cloud Key or your own Network application, on the site or anywhere the unit can reach. To the usher it is two things, an address and a key. The **Controller** page sets them.

<p align="center"><img src="images/controller.png" width="900" alt="The Controller page with a controller set: its address, its version, how it is believed, its sites"></p>

A unit that runs as a demo has a simulated controller in its place, set by the usher itself: the page says so and offers no other. [[A-demo]].

## What you need from the controller

| | Where it comes from |
| --- | --- |
| The address of its API | On a console: `https://`, the console's name or address, then `/proxy/network/integration`. |
| A key | Made in the controller, under Settings, Control Plane, Integrations. |
| Its certificate's fingerprint | The SHA-256 fingerprint of the certificate the controller itself has. A browser with the controller's own page open shows the certificate it was presented, and its fingerprint. Needed only where no certificate authority confirms the certificate, which is so on a console as it comes. |

## Setting it, in two steps

**1. Check.** Type the address and press **Check the address**. The usher connects to whatever stands at that address and shows you the certificate it has. Nothing is sent to it, the key least of all.

**2. Trust, then set.** What happens next depends on the certificate:

<p align="center"><img src="images/controller-key.png" width="900" alt="The fingerprint of the controller's certificate, the box to tick, and the field for the key"></p>

| The page says | What to do |
| --- | --- |
| A public certificate authority confirms it. | Type the key and press **Set**. |
| No certificate authority confirms this certificate. Compare the fingerprint with the one the controller shows before going on. | Compare the fingerprint shown, pair of characters by pair, with the one the controller shows. If they are the same, tick **I have compared it, and it is the controller's.**, type the key and press **Set**. If they differ, stop: something else stands at that address. |

From then on the usher trusts that one certificate and no other. A controller that shows another is not trusted and is sent nothing; check the address again, and compare again.

A controller is set only once it has answered with that key. A wrong address, a wrong key or a certificate that is not trusted is said at once, and what was set before stays as it was.

## What the page shows afterwards

| | |
| --- | --- |
| Address | Where the controller's API stands. |
| Version | The controller's own, as it says it. "It does not answer." while it cannot be reached. |
| Trusted because | "the fingerprint of its certificate was compared", or "a public certificate authority confirms its certificate". |
| Sites | The controller's sites. Vouchers belong to a site. |

**Ask again** asks the controller afresh. **Set another** starts over with a new address; the controller that is set stays until the new one has answered.

## Where the key is

The key is typed once, goes to the usher over HTTPS, and is kept on the unit in a file only the usher's account may read, apart from everything else it keeps. The page keeps none of it and never shows it again; it is in no message and no log line. To change it, set the controller again.

## What a voucher is, to the controller

A voucher belongs to a site of the controller, not to one Wi-Fi network. The controller lets it in on every network of that site that asks for a voucher, and has no way to hold it to one of them. Which network a voucher names to the guest is the usher's own choice, made on [[The-network]].

A voucher's time runs from the moment its first guest is let on. "Until midnight" is not something a controller offers.

## When the controller is away

Vouchers that were set aside are kept on the unit and are handed out as usual while the controller cannot be reached. With none set aside, the counter says that the controller could not be reached, and hands out nothing. See [[Vouchers]] for setting one aside.

Messages of this page and what to do about them are on [[Troubleshooting]].
