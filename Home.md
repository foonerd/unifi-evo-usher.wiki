# Usher

This wiki describes unifi-evo-usher 0.3.23, as it stands on the main branch of [the repository](https://github.com/foonerd/unifi-evo-usher). What changed and when is in the [changelog](https://github.com/foonerd/unifi-evo-usher/blob/main/CHANGELOG.md).

The usher hands a guest a Wi-Fi voucher where the guest stands. A hotel's reception, an office's front desk or a venue's information point presses one button; the usher gets a voucher from the site's UniFi controller, shows the code, and shows a square the guest's phone reads to join the network. The controller's key stays in the usher. Nobody at the desk logs in to the controller, and nobody has to know how a voucher is made.

<p align="center"><img src="images/hero.png" width="900" alt="The guest asks, the front desk presses one button, the usher gets a voucher from the UniFi controller, and the guest's phone joins the network with the code"></p>

> **Running a version before 0.3.12?** Replace it, and keep the unit off any network you do not trust until you have. Earlier versions answered callers who had no business with the unit. [[Who-may-ask]] says what that meant.
>
> **Coming from 0.3.12?** Pairing a browser with a code is gone: people sign in with a name and a password. After the update the unit has nobody, and whoever opens it first sets it up: [[Setting-up]].

It is one program on a small machine of its own, a Raspberry Pi or any Linux machine, or in a container, used from a browser. It is part of the [evo framework](https://github.com/foonerd/evo-core)'s family: written in Rust, built static, with nothing under it to drift.

<p align="center"><img src="images/counter-voucher.png" width="900" alt="The counter: a button for each voucher type, and the voucher just handed out, with its code and the square a phone reads"></p>

**For a first look, with no UniFi controller**, one command runs the usher as a demo:

```sh
docker run --rm -p 8443:8443 -e USHER_DEMO=1 ghcr.io/foonerd/unifi-evo-usher:latest
```

Then open `https://localhost:8443/`, go on past the browser's warning about the usher's own certificate, and give a name and a password of your own. Its controller is simulated, and its vouchers open no network: [[A-demo]].

## Start here

| You | Read |
| --- | --- |
| hand vouchers to guests | [[The-counter]]: one press, what the screen then shows, and what to tell the guest. [[The-front-desk]] for signing in with a PIN, and what a person at the front desk has. |
| want guests to help themselves | [[Satellites]]: a screen with one button, by the door or in the lobby, which hands out the default voucher with nobody at it. |
| want a look first, with no controller | [[A-demo]]: one command, a simulated controller, vouchers that open no network. |
| set one up | [[Quick-Start]]: from nothing to the first voucher on the screen. Then [[Installing]] for what a unit is made of, and [[Setting-up]] for the first time it is opened. |
| put one into service | [[Going-live]]: the list for the day a site starts to depend on it, the check that says the unit is ready, the copy to keep, a newer version and the way back. |
| look after one | [[Voucher-types]], [[Vouchers]], [[The-site]] for its name, logo, time zone and language, [[Languages]] for which language a page speaks, [[Settings-that-travel]] for giving a site's settings to another usher and for moving one to another machine, [[People]] for who can sign in, [[The-front-desk]] for the people who only hand vouchers out, [[Satellites]] for the screens guests press, [[A-forgotten-password]] and, when something says no, [[Troubleshooting]]. |
| plan a site | [[How-it-works]] and [[Who-may-ask]]: what talks to what, what is kept where, and who is let in. [[The-two-levels]] for how strict a unit is. Then [[In-Docker]], [[Behind-a-proxy]], [[Certificates]], [[On-a-Synology]] and [[The-least-to-set]] for putting it on the site's network. |

## The pages of the usher

The usher has nine pages, and each has a page here.

<p align="center"><img src="images/screens.png" width="900" alt="Set up once: Controller, Network, Voucher types, and Site for what the place is called. Every day: Counter. When needed: Vouchers, Satellites, Printers and People"></p>

| Page here | The usher's page | What it is for |
| --- | --- | --- |
| [[The-controller]] | Controller | The UniFi controller vouchers are made on: its address and its key. |
| [[The-network]] | Network | The Wi-Fi network a voucher tells the guest to join. |
| [[Voucher-types]] | Voucher types | What the front desk can hand out: how long, how many devices, what limits, in which order. |
| [[The-counter]] | Counter | Handing a guest a voucher. |
| [[Vouchers]] | Vouchers | Every voucher the controller has, and the ones this unit keeps ready. |
| [[The-site]] | Site | What the place is called, its logo, the time zone it keeps and the language it speaks. |
| [[Satellites]] | Satellites | The screens guests press for a voucher: adopting one by the code it shows, its name and its limit, switching it off, removing it. |
| [[Printers]] | Printers | The printers a voucher is put on paper by: adding one, saying what it is, trying it, and saying which counter and which screen prints on which. |
| [[People]] | People | Who can sign in, and as what: adding an administrator or a person for the front desk, a new password or PIN, removing one. |

## What it does today

- Makes vouchers on a UniFi Network controller through the controller's own API, with a key made in the controller.
- Keeps the voucher types an administrator defines: days and devices fixed, or chosen for each voucher up to a number; data and speed limits; one type the default; each enabled for the front desk or not; in an order the administrator sets.
- Hands out a voucher at one press, and shows it large, alone on the screen, for the guest.
- Shows the square a phone joins the network from, where the network is joined without a passphrase.
- Keeps vouchers that were set aside ahead on the unit and hands those out first, also while the controller cannot be reached.
- Lets guests help themselves at a satellite: any screen with a browser, adopted by an administrator with the code it shows, with one button that hands out the default voucher. Each is held to so many vouchers an hour, is switched off or removed from one page, and can ask the usher for nothing else.
- Protects a satellite with a PIN where it is to be supervised: a keypad on the screen, the PIN typed for each voucher. A protected screen can be given voucher types of its own, a button for each, for the floor that sees contractors as well as visitors.
- Gives each satellite the site's logo or one of its own, for premises that serve more than one company, and shows it large, on a plate where the page would swallow it.
- Takes any picture for a logo, of any size, and crops it on the page: a frame to drag, a button that trims the empty edges, and the page makes it small enough itself.
- Puts a voucher on paper: on label and ticket printers that speak Brother QL raster, ZPL or ESC/POS, on a USB port of the unit or on the network. A site has as many printers as it needs, each with a place; the counter and every satellite print on the printers they are given, and on the next one when the first is away.
- Writes every hand-out down: which voucher, of which type, when, and who handed it out, or at which screen.
- Wears a site's own name and logo, in the bar, on the form people sign in by and above the guest's voucher, and shows every time in the time zone the site keeps. An administrator sets them on one page; a unit in a container can be given the name and the time zone from its first start.
- Speaks eleven languages. Whoever stands at a screen picks one before anything else, on the form to sign in or in the bar; a screen starts in the language last picked on it, and in English, or the site's own, where none was. What it refuses, it says in that language too. [[Translating]] says how a language is added.
- Lets people in by a name and a password they can remember, which a password manager can keep. Whoever opens a new unit first sets it up; an administrator adds the others, each under their own name.
- Tells an administrator, who can do everything, from a person at the front desk, who has the counter and nothing else and signs in with a PIN the usher makes. What the front desk may not do is refused by the usher, not merely hidden.
- Answers only who has signed in. Anyone else gets the form to sign in and nothing else, on the unit's own network as from outside it.
- Runs at one of two levels of security, the administrator's choice: the ordinary one, or an extended one that asks more.
- Installs as a service from a Debian package or an RPM, for 64-bit Intel and ARM machines.
- Runs in a container with the least privilege, alone or behind nginx, Apache httpd, Caddy or Traefik holding the site's certificate, from files the repository proves on every push. A site's values stand in one file, and the usher's own program tells Docker whether the unit is up.
