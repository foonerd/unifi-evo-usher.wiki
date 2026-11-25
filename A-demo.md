# A demo

A demo is the usher with no UniFi controller: everything works, and nothing is real. It is for a first look, for showing the usher to someone, and for trying a change of settings where no site depends on it.

<p align="center"><img src="images/demo-counter.png" width="900" alt="The counter of a demo: the band under the bar says that the controller is simulated, three voucher types are on offer, and the voucher just handed out says that it opens no network"></p>

## Run one

One command, on any machine with Docker:

```sh
docker run --rm -p 8443:8443 -e USHER_DEMO=1 ghcr.io/foonerd/unifi-evo-usher:latest
```

`latest` is the newest release, which is what a first look wants. Then open `https://localhost:8443/`.

1. **The browser warns.** The usher's certificate is signed by an authority of its own. For a look, go on past the warning.
2. **Set it up.** The usher asks for your name and a password, twice. No name and no password come with a demo: you choose them, and you are its administrator. A password is 12 characters or more.
3. **Hand out a voucher.** The page **Counter** is open, with three voucher types on it. Press one. The code, the square a phone would read and what the voucher gives are on the screen.

`Ctrl-C` stops it, and with `--rm` nothing of it is left.

| Where | How |
| --- | --- |
| With Docker, as above | `docker run --rm -p 8443:8443 -e USHER_DEMO=1 ghcr.io/foonerd/unifi-evo-usher:latest` |
| With the repository's Compose file | `USHER_DEMO=1` in the `.env`, on a volume of its own: [[In-Docker]] |
| From a checkout of the repository | `USHER_DEMO=1 scripts/try.sh` |

## What there is to try

Everything a unit does, but for the controller's own side:

- **The counter.** Three voucher types come with a demo: **Day guest**, the default; **Week**; and **Stay**, whose days you choose when you hand a voucher out. [[The-counter]].
- **Voucher types.** Change them, add your own, make another the default. [[Voucher-types]].
- **People.** Add someone for the front desk, and sign in as them in another browser window: they have the counter and nothing else. [[People]], [[The-front-desk]].
- **A satellite.** Open `https://localhost:8443/satellite/` in another window, and adopt the screen on the page **Satellites** by the code it shows. Protect it with a PIN, give it a logo. [[Satellites]].
- **The site.** A name, a logo, a time zone, a language. [[The-site]], [[Languages]].
- **Vouchers.** The list of what the simulated controller holds, and who handed each out. [[Vouchers]].
- **Printing.** A demo has a simulated printer, which the counter prints on: hand out a voucher, press **Print**, and look at the label on the page **Printers**. Add more of them, with places, and say who prints where. [[Printers]].

## How you know it is a demo

A demo says that it is one, everywhere, and nothing on the page puts that away:

| Where | What it says |
| --- | --- |
| Under the bar, on every page | Demo: the controller is simulated, and the vouchers shown here open no network. |
| On the forms to set up and to sign in | The same. |
| On a satellite's page | The same. |
| On every voucher shown to a guest, at the counter and on a satellite | Demo voucher: it opens no network. |
| On the page **Controller** | This is the demo's simulated controller. It answers as a UniFi controller does, and the vouchers it makes open no network. A demo is given no other controller. |

## What a demo is not

- **It reaches no controller and no network.** A voucher of a demo is a code the simulated controller made. It lets nobody in anywhere.
- **It is given no controller of yours.** The page **Controller** offers no other, and the usher refuses one: "This unit is a demo: its controller is simulated, and it is given no other."
- **It does not become a unit.** A demo's files stay a demo's. To run the usher for a site, start a unit on files of its own, a new volume or a new directory: [[Quick-Start]].
- **It does not show how a controller answers.** The simulated controller is written from Ubiquiti's description of the API. A real one has its own settings, its own networks and its own limits: [[The-controller]].

## Keeping a demo

With a volume a demo keeps what the usher keeps: its people, its voucher types, its site and its satellites, and its record of which vouchers were handed out.

```sh
docker run --rm -p 8443:8443 -e USHER_DEMO=1 -v usher-demo:/var/lib/evo ghcr.io/foonerd/unifi-evo-usher:latest
```

What the simulated controller holds is not kept: it is in memory, and gone when the demo stops. After a restart the list on **Vouchers** is empty again, and the record of hand-outs still names the vouchers of before.

## If it does not start

The usher says why on the terminal, or in the container's log, and ends:

| It says | What it means | What to do |
| --- | --- | --- |
| The files in ... are a demo's, and a demo does not become a unit ... | The volume or directory was a demo's, and was started without `USHER_DEMO=1`. | Start it with `USHER_DEMO=1` again; or start the unit on a new volume or directory. |
| The files in ... have been a unit's, and a unit does not become a demo ... | The volume or directory has run a unit, set up or not, and was started with `USHER_DEMO=1`. | Start the demo on a new volume or directory; or start the unit without `USHER_DEMO`. |
| USHER_DEMO is '1' for a demo and '0' or unset for a unit, not '...' | The value was mistyped. | `1`, `yes`, `on` or `true` for a demo; `0`, `no`, `off`, `false`, or nothing, for a unit. |
| The steward's configuration cannot be read ... | The demo cannot tell which files it would start on. | Give it the configuration it is started with. |

A unit installed from a package has started by the time it is installed, so a demo is run in a container or from a checkout, beside it and not in its place.

## Where this is said in the repository

[`docs/deploying.md`](https://github.com/foonerd/unifi-evo-usher/blob/main/docs/deploying.md), under "Trying it with no controller". The repository proves a demo on every push, in the case `demo` of [`scripts/prove-proxy.sh`](https://github.com/foonerd/unifi-evo-usher/blob/main/scripts/prove-proxy.sh): it starts one, sets it up, hands a voucher out at the counter's request and by an adopted screen, and starts a demo's volume as a unit and a unit's as a demo, which both refuse.
