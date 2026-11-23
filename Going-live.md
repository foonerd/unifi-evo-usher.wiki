# Going live

The day a site starts to depend on the usher. This page is the list for that day: what is in place before, the check that says the unit is ready, what only a person can try, the copy that is kept, how a newer version is taken and left again, and what is looked at afterwards.

<p align="center"><img src="images/going-live.png" width="900" alt="Four steps in a row: before the day, the check, on the day, afterwards; below them, a newer version as a copy, the version named and the check, and the way back as the version it ran before, named again on the same volume"></p>

What is said on this page is marked with where it comes from, as the repository's guide, [`docs/deploying.md`](https://github.com/foonerd/unifi-evo-usher/blob/main/docs/deploying.md), marks it: **proven** is run on every push against the files as they stand in the repository; **run by hand** was run on a test network while the guide was written.

## Before the day

| Have | Why | Where |
| --- | --- | --- |
| A unit, and no demo | A demo's vouchers open no network, and a demo never becomes a unit. | [[A-demo]], [[Quick-Start]] |
| The version named, not `latest` | A unit that is kept runs the version it is told to, and changes when you change it. | [[In-Docker]] |
| Version 0.3.26 or later | Earlier releases could be made to check more wrong passwords and PINs than five in a row. | [[The-least-to-set]] |
| The site's certificate, at a proxy before the unit | So that no browser warns, on a desk or on a screen. | [[Behind-a-proxy]], [[Certificates]] |
| Only the networks the usher is used from let through to it | Whoever reaches the unit can try names. | [[The-least-to-set]] |
| Two administrators, each with a name of their own | One who forgot a password is helped by the other. | [[People]] |
| The controller set with a key of the usher's own | A key made for the usher alone is taken away without anything else noticing. | [[The-controller]] |
| The guests' network chosen | A voucher tells the guest which network to join. | [[The-network]] |
| The voucher types, and one the default | A satellite, and a desk with one button, give out the default. | [[Voucher-types]] |
| The site's name, logo, time zone and language | A guest reads the name on the voucher. | [[The-site]] |
| The people at the front desk, each with a PIN | They have the counter and nothing else. | [[The-front-desk]] |
| The screens adopted, and protected where staff look after them | A protected screen gives a voucher for its PIN. | [[Satellites]] |

## The check

One script asks the unit what an administrator's browser asks it, and walks one voucher the whole way: made on the controller, found there, revoked again. It is in the repository as [`scripts/go-live.sh`](https://github.com/foonerd/unifi-evo-usher/blob/main/scripts/go-live.sh), and that one file is all it needs of the repository. The machine it is run from needs `curl`, `jq` and `base64`, and reaches the usher as a browser does.

```sh
scripts/go-live.sh https://usher.example.org
```

It asks for an administrator's name and password, and does not show the password. Then it says of each thing whether it is in place. A unit that is ready (as the script prints it, with this page's example names in the place of the addresses):

```
go-live: https://usher.example.org
  ok    the unit answers
  ok    it is set up
  note  it runs at the standard level, and its forms speak 'en'
  note  the site is called 'Market Hall'
  ok    Anna signs in, and is an administrator
  note  it runs unifi-evo-usher 0.3.26, built from 2b17767
  ok    the controller at https://unifi.example.org/proxy/network/integration answers, UniFi Network 11.0.97
  note  it is believed by the one certificate it was set with
  ok    vouchers are for the wireless network 'Guests'
  ok    2 voucher type(s) are defined: Day guest, Week
  ok    the default type is 'Day guest'
  ok    2 administrator(s) and 1 person(s) at the front desk
  ok    1 satellite(s) are adopted
  note  satellite "Front door": not seen since the unit was started
  ok    a voucher of the type 'Day guest' is handed out for 'Guests': made on the controller for the asking
  ok    the controller lists it
  ok    it is revoked again: the code 10... opens nothing
  ok    the record of hand-outs names Anna for it
  ok    signing out ends the session
[OK] go-live: nothing failed
```

| A line begins | It means |
| --- | --- |
| `ok` | It is in place. |
| `note` | Something to know, and nothing that fails: which version runs, one administrator standing alone, a screen that was not seen for a while. |
| `FAIL` | It is not in place, and the line says what to do. The script ends with the count, and with a status other than 0. |

What it changes, and what it does not:

- **One voucher.** A voucher of the default type is handed out in the name of whoever ran the check, and revoked at once: its code opens nothing. The record of hand-outs keeps that it was. With `--no-voucher` none is made, and the check says that the way to the controller was not walked.
- **Nothing else.** It reads. The session it signed in with is ended when it is done, however it ends.
- **The password stays with you.** It is typed on the terminal and not shown, and is put on no command line; nor is the session. Run from a program, with no terminal, the check takes the two from `USHER_NAME` and `USHER_PASSWORD`.

| The unit is reached | Run it as |
| --- | --- |
| Under the site's name, behind a proxy | `scripts/go-live.sh https://usher.example.org` |
| With no proxy, on its own machine | `scripts/go-live.sh --cacert unit-ca.crt https://localhost:8443`, with the unit's authority as [[In-Docker]] takes it from the unit. The unit's own certificate names it `localhost` and nothing else. |
| For a first look, on a network you trust | `scripts/go-live.sh --insecure https://192.0.2.10:8443`. Nobody is asked who the unit is, and the check says so. |

**Proven**: tests run the script against a unit that is ready, on a simulated controller, against one with nothing set, and against a demo, which it fails as a unit to go live on.

## On the day

What no script can try:

1. **A phone joins.** Hand a voucher out at the counter, and join the guests' network with it on a phone: by the square on the screen where there is one, and by typing the code. This is the one proof that the controller's network, its portal and the usher's vouchers belong together.
2. **Every screen, once.** Press each satellite's button; type the PIN at each protected one. The page **Satellites** then shows each as seen, with one voucher against its hour.
3. **Every person signs in once.** Each with their own name and their password or PIN. A person at the front desk sees the counter and nothing else.
4. **A copy is taken**, as below, once everything stands.

## A copy

Two ways. Keep to one, and keep what it gives as a secret: either is the whole unit, the key to the controller and the hashes of the passwords among it.

| | How | Good for |
| --- | --- | --- |
| **The unit's file** | On the page **Site**, **Export everything**, under a passphrase: [[Settings-that-travel]]. The unit goes on running. | Putting the usher on another machine, or on a new one after a loss. It is taken in by a unit that nobody has set up, of the same version or a later one. |
| **The volume** | With the unit stopped, what it keeps is copied as it lies. | Going back to exactly what was, with any version. |

Take one after the day itself, and again when people or satellites change.

The volume, from the Compose project's folder, with the container called `usher` (**run by hand**):

```sh
docker compose stop usher
docker run --rm --volumes-from usher -v "$PWD":/backup busybox tar cf /backup/usher-kept.tar -C /var/lib/evo .
docker compose start usher
```

The copy is put into a new volume before its unit is first started (**run by hand**: the unit came up as the unit of the copy, and its administrator signed in):

```sh
docker compose create usher
docker run --rm --volumes-from usher -v "$PWD":/backup busybox tar xf /backup/usher-kept.tar -C /var/lib/evo
docker compose start usher
```

For a unit installed from a package it is the directory `/var/lib/evo`, copied as root with the service stopped (`sudo systemctl stop evo`), with its owners kept.

## A newer version

1. **Read the release's notes.** They say what changes for a unit that is updated: who signs in again, what a screen does.
2. **Take a copy.**
3. **Name the version**, in `USHER_VERSION`, and `docker compose up -d`; or install the newer package. What the unit keeps stays where it is.
4. **Run the check again.**

**Proven** on every push, from the newest release to the version of the push: the people sign in with what they had, the voucher types and the site stand, a screen protected by a PIN hands out a voucher with the secret and the PIN it has, a browser believes the unit by the authority it believed it by, and the record keeps what was handed out before.

## The way back

Name the version the unit ran before, on the same volume, and start it. The unit is the unit it was, and its record keeps what was handed out while the newer version ran.

**Proven** on every push, from the version of the push back to the newest release. A release from which a unit cannot be put back says so in its notes. The copy of the volume, taken before the update, is the way back that holds whatever a release changes.

## Afterwards

| Look at | How | What it tells |
| --- | --- | --- |
| Whether it is up | `docker compose ps` shows the container as `(healthy)`; a monitor asks `GET /` on the usher's address and expects `200`. [[In-Docker]]. | The unit answers. |
| The log | `docker compose logs usher`, or `journalctl -u evo` | A unit that ends as it is started says why in its last lines. `a name is held after wrong tries in a row` says that somebody typed five wrong passwords or PINs; many such lines say that somebody is guessing, and that the unit is reached from where it should not be. |
| The satellites | The page **Satellites**; the check lists the same | When each screen was last seen. |
| The controller | The counter says when it cannot be asked | Nothing is handed out while it is away, but for the vouchers set aside on the unit, which are. A site that cannot do without sets some aside on the page **Vouchers**. |
| The controller's own updates | Run the check again after one | It is the controller's API the usher speaks. |
| New versions | The repository's [releases](https://github.com/foonerd/unifi-evo-usher/releases) | What changed, and whether a unit is to be updated. |

## When something is not right

[[Troubleshooting]] has every message the usher shows, and what to do. [[A-forgotten-password]] is the way back in.

## The same in the repository

[`docs/deploying.md`](https://github.com/foonerd/unifi-evo-usher/blob/main/docs/deploying.md), under "Going live". The tests that run the check are in [`tests/go_live.rs`](https://github.com/foonerd/unifi-evo-usher/blob/main/bins/evo-usher-steward/tests/go_live.rs); the update and the way back are the case `update` of [`scripts/prove-proxy.sh`](https://github.com/foonerd/unifi-evo-usher/blob/main/scripts/prove-proxy.sh).
