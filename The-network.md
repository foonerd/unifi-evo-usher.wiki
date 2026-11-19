# The network

The **Network** page chooses the Wi-Fi network vouchers are for: the one a voucher tells the guest to join, and the one the square on the screen joins.

<p align="center"><img src="images/network.png" width="900" alt="The controller's Wi-Fi networks, each with what the controller says of it, and the guests' network chosen"></p>

## The list

The usher lists every Wi-Fi network of the controller's site, each with what the controller says of it:

| It says | Meaning |
| --- | --- |
| on the network *name*, VLAN *number* | Where the controller puts a guest who joins. |
| open | Joined without a passphrase. |
| joined with a passphrase | The guest needs the passphrase as well as a voucher. |
| joined with an account | Joined with a name and password of the person's own. |
| asks for a voucher | The controller puts its guest page in front of this network. |
| a hotspot | The controller says it is a hotspot, and not whether it asks for a voucher. |
| switched off | The network is disabled on the controller. |

Choose one and the choice is kept. The line under the list says it back: "A voucher tells the guest to join **Guests**."

## Which network to choose

Choose the network your guests join, and make it one that asks for a voucher. On the controller, a Wi-Fi network asks for one once its application is Hotspot, with a captive portal. The page tells you when the network you chose does not:

> The controller asks for no voucher on this network. On the controller, a wireless network asks for one once its application is Hotspot, with a captive portal.

A voucher still works on every network of the site that asks for one. The controller ties a voucher to no single network; the choice here is what the guest is told, nothing more.

## The square a phone reads

Where the chosen network is **open**, every voucher comes with a square (a QR code) a phone's camera reads to join the network. The guest then types the voucher's code where the network asks for it.

Where the network has a passphrase, no square is made: the passphrase is not the usher's to know, and the usher never asks for it. The guest picks the network by its name and is given the passphrase the way your site gives it.

How a network is joined is kept with the choice. If you change the network on the controller, from open to a passphrase or back, choose it again here so that the usher knows.

## While none is chosen

No voucher is handed out, and none is made on the controller: there would be nothing to tell the guest. The counter says "No wireless network is chosen for vouchers. An administrator chooses one under Network."

## What the page can say

| Message | What to do |
| --- | --- |
| The controller has no site. | The controller named no site to the usher. [[The-controller]] shows the sites it names; look there first. |
| This site has no wireless network. | Make the guests' Wi-Fi on the controller, then **Ask again**. |
| No network is chosen. A voucher then tells the guest no network to join. | Choose one. |
| The controller no longer has this network. | The chosen network was removed on the controller. Choose another. |
| This network is switched off. | Switch it on at the controller, or choose another. |

The controller must be set first: see [[The-controller]].
