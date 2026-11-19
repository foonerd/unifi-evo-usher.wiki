# Quick start

From nothing to the first voucher on the screen: get the usher running, pair a browser, tell it where the controller is, choose the network, add a voucher type, hand a guest a voucher. Six steps, a few minutes.

You need a UniFi Network controller (a console, a Cloud Key or your own Network application) with a Wi-Fi network that asks guests for a voucher, and a key for its API, made in the controller under Settings, Control Plane, Integrations.

## 1. Get it running

| Where | How |
| --- | --- |
| A machine with Debian, Ubuntu or Raspberry Pi OS | `sudo apt install ./evo-usher-steward_<version>_<arch>.deb` |
| A machine with Fedora, RHEL, AlmaLinux or Rocky Linux | `sudo dnf install ./evo-usher-steward-<version>-1.<machine>.rpm` |
| In a container | `USHER_VERSION=<version> docker compose up -d`, beside `packaging/docker/compose.yaml` and a pairing code: see [[In-Docker]] |
| For a look, from a checkout of the repository | `scripts/try.sh` |

A package makes the machine a unit: it installs the usher, makes an account for it and starts it as a service. The usher's pages are then at `https://<the unit>:8443/`. [[Installing]] says what lands where, and how the packages are come by.

`scripts/try.sh` builds the usher and runs it on your own machine, at `https://127.0.0.1:8443/`, and prints the pairing code. It is for looking, not for a site.

The usher's certificate is signed by an authority of its own and names the unit `localhost`, so a browser warns. For a first look, go on past the warning. A site that wants none puts a proxy with its own certificate in front: [[Behind-a-proxy]] and [[Certificates]].

## 2. Pair the browser

The usher answers a paired browser only. A browser that is not paired is asked for the pairing code at once, and is shown nothing else until it has it:

<p align="center"><img src="images/pairing.png" width="760" alt="The dialog that asks for the pairing code"></p>

On a unit the code is read with:

```sh
sudo cat /run/evo/pairing-code
```

Type it and press **Pair**. A code pairs one browser, once, and a wrong guess spends it, so look it over before it is sent. [[Pairing-a-browser]] has the rest: the next browser, a spent code, a browser that is no longer let in.

## 3. Set the controller

Open **Controller** in the menu. Type the address of the controller's API (on a console that is `https://`, the console's name or address, then `/proxy/network/integration`) and press **Look at what stands there**. The usher shakes hands with the controller and sends it nothing yet.

<p align="center"><img src="images/controller-key.png" width="900" alt="The controller's certificate fingerprint, a box to tick once it is compared, and the field for the key"></p>

A console's own certificate is signed by nobody, so the usher shows its fingerprint. Compare it with the controller's own, tick the box, type the key and press **Set**. The key goes to the usher and stays there. [[The-controller]] says how to compare, and what each refusal means.

## 4. Choose the network

Open **Network**. The usher lists the controller's Wi-Fi networks; choose the one guests are to join.

<p align="center"><img src="images/network.png" width="900" alt="The controller's Wi-Fi networks, with the guests' network chosen"></p>

This is the network a voucher names to the guest, and the one the square on the screen joins. While none is chosen, no voucher is handed out. More on [[The-network]].

## 5. Add a voucher type

Open **Voucher types**. A new usher has none: the form to add one is open.

<p align="center"><img src="images/voucher-types-form.png" width="900" alt="The form that adds a voucher type: name, how long it lasts, devices, limits"></p>

Give it a name the front desk will know it by ("Day guest"), say how long a voucher lasts and for how many devices, and press **Save**. The first type with nothing to choose becomes the default. [[Voucher-types]] has everything else a type can say.

## 6. Hand a guest a voucher

Open **Counter** and press the type.

<p align="center"><img src="images/counter-voucher.png" width="900" alt="The counter with a voucher just handed out"></p>

The code is the voucher. **Show to the guest** puts it alone on the screen, large, with the square a phone's camera reads to join the network:

<p align="center"><img src="images/guest.png" width="900" alt="The voucher as the guest is shown it: the network's name, the square, the code"></p>

The guest joins the network, and types the code where the network asks for it. The voucher's time runs from that first use.

That is the whole round. [[The-counter]] is the page for whoever stands at the desk.
