# Usher

This wiki describes unifi-evo-usher 0.3.12, as it stands on the main branch of [the repository](https://github.com/foonerd/unifi-evo-usher). What changed and when is in the [changelog](https://github.com/foonerd/unifi-evo-usher/blob/main/CHANGELOG.md).

The usher hands a guest a Wi-Fi voucher where the guest stands. A hotel's reception, an office's front desk or a venue's information point presses one button; the usher gets a voucher from the site's UniFi controller, shows the code, and shows a square the guest's phone reads to join the network. The controller's key stays in the usher. Nobody at the desk logs in to the controller, and nobody has to know how a voucher is made.

<p align="center"><img src="images/hero.png" width="900" alt="The guest asks, the front desk presses one button, the usher gets a voucher from the UniFi controller, and the guest's phone joins the network with the code"></p>

> **Running a version before 0.3.12?** Replace it, and keep the unit off any network you do not trust until you have. Earlier versions answered callers who were never paired. [[Who-may-ask]] says what that meant.

It is one program on a small machine of its own, a Raspberry Pi or any Linux machine, or in a container, used from a browser. It is part of the [evo framework](https://github.com/foonerd/evo-core)'s family: written in Rust, built static, with nothing under it to drift.

<p align="center"><img src="images/counter-voucher.png" width="900" alt="The counter: a button for each voucher type, and the voucher just handed out, with its code and the square a phone reads"></p>

## Start here

| You | Read |
| --- | --- |
| hand vouchers to guests | [[The-counter]]: one press, what the screen then shows, and what to tell the guest. |
| set one up | [[Quick-Start]]: from nothing to the first voucher on the screen. Then [[Installing]] for what a unit is made of. |
| look after one | [[Voucher-types]], [[Vouchers]], [[Pairing-a-browser]] and, when something says no, [[Troubleshooting]]. |
| plan a site | [[How-it-works]] and [[Who-may-ask]]: what talks to what, what is kept where, and who is let in. Then [[In-Docker]], [[Behind-a-proxy]], [[Certificates]], [[On-a-Synology]] and [[The-least-to-set]] for putting it on the site's network. |

## The pages of the usher

The usher has five pages, and each has a page here.

<p align="center"><img src="images/screens.png" width="900" alt="Set up once: Controller, Network, Voucher types. Every day: Counter. When needed: Vouchers"></p>

| Page here | The usher's page | What it is for |
| --- | --- | --- |
| [[The-controller]] | Controller | The UniFi controller vouchers are made on: its address and its key. |
| [[The-network]] | Network | The Wi-Fi network a voucher names to the guest. |
| [[Voucher-types]] | Voucher types | What the front desk can hand out: how long, how many devices, what limits, in which order. |
| [[The-counter]] | Counter | Handing a guest a voucher. |
| [[Vouchers]] | Vouchers | Every voucher the controller has, and the ones this unit holds ready. |

## What it does today

- Makes vouchers on a UniFi Network controller through the controller's own API, with a key made in the controller.
- Keeps the voucher types an administrator defines: days and devices fixed, or chosen for each voucher up to a number; data and speed limits; one type the default; each enabled for the front desk or not; in an order the administrator sets.
- Hands out a voucher at one press, and shows it large, alone on the screen, for the guest.
- Shows the square a phone joins the network from, where the network is joined without a passphrase.
- Holds vouchers assigned ahead on the unit and hands those out first, also while the controller cannot be reached.
- Writes every hand-out down: which voucher, of which type, when.
- Answers only browsers that were paired with the unit. A caller who was never paired gets the pairing dialog and nothing else, on the unit's own network as from outside it.
- Installs as a service from a Debian package or an RPM, for 64-bit Intel and ARM machines.
- Runs in a container with the least privilege, alone or behind nginx, Apache httpd, Caddy or Traefik holding the site's certificate, from files the repository proves on every push.
