# Troubleshooting

Every message the usher's pages can show, what it means and what to do. The usher says no in words: the message under a pane is the first place to look, and it names the cause. Messages that begin with a small letter come from the usher's own parts or from the controller, as they said them.

## The top of the page

The right end of the bar says how the page stands with the usher.

| Message | What it means |
| --- | --- |
| Joined to the steward. | The page hears the usher. What one browser changes, the others see at once. |
| Asking the steward. | The page has just opened and has not been answered yet. |
| Not signed in. | The form to set up or to sign in stands in front of the page. Fill it in. |
| Signed in. | Shown for a moment, until the page hears the usher. |
| The steward does not answer. Trying again. | The line to the unit dropped. The page takes it up again by itself; nothing needs to be done while the unit is running. |
| The steward does not answer. | The unit was not reached at all: it is off, the service is stopped (`systemctl status evo` on the unit), or the network is in the way. |
| The steward has nothing stocked that has a face. | The usher runs, and has nothing to show. On a unit installed from a package this is not seen; it means the usher's own parts were not started with it. |

"The steward" is the usher's program, by the name the evo framework gives it.

## Setting up and signing in

| Message | What to do |
| --- | --- |
| The form **Set up this usher** is shown | Nobody has set this usher up yet. Whoever fills it in is its first administrator: [[Setting-up]]. On a unit you set up before, it means the list of people was taken away on the unit: [[A-forgotten-password]]. |
| Type your name. / Type a password. / Type your name and your password. | A field was left empty. Nothing was sent. |
| The two passwords are not the same. Type them again. | The second password does not match the first. |
| A password is 12 characters at least; this one has *n*. A few words in a row are easy to remember and long enough. | Choose a longer one. At the extended level it says 16. |
| A password is not the name itself. | Choose another. |
| The name or the password is wrong. | One of the two is not right; the usher does not say which. Names are not told apart by capital letters, passwords are. |
| Too many wrong tries. Wait *n* minutes and try again. | Five wrong passwords in a row were typed for this name, by you or by someone else. Wait, or have another administrator set a new password for you, which lifts the hold. |
| This usher is set up already. Sign in. | Someone else set it up while the form was open. |
| That is not the unit's code. It is read on the unit itself. | Only at the extended level. On a unit installed from a package: `sudo cat /run/evo/unit-code`. In a container it is the code in the file given to it. [[The-two-levels]]. |
| This usher has no code to be set up with. It is given one when it is started. | Only at the extended level, in a container that was given no file with a code: [[In-Docker]]. |
| The usher cannot let anyone in just now. Try again in a moment. | The usher is still starting. If it stays, look at the service's log: `journalctl -u evo`. |
| The form to sign in comes back while you work | The session has ended: its time is up, a new password was set for you, or you were removed. Sign in again; the page under the form is as you left it. |
| The form to sign in comes back after every restart of the browser | That is how it is meant: tick **Keep me signed in on this device** on a browser that is yours alone. [[Signing-in]]. |
| The password is lost | [[A-forgotten-password]]. |
| The browser warns about the certificate | The usher's certificate is signed by an authority of its own and names the unit `localhost`. See [[Signing-in]] and [[Certificates]]. |
| The unit does not start after its level was set | `USHER_SECURITY` is `standard` or `extended`; anything else stops the start, and the service's log says so: `journalctl -u evo`. |

## People

| Message | What to do |
| --- | --- |
| There is a person called *name* already. | Names are not told apart by capital letters. Choose another. |
| The password you have now is not that one. | In **Change my password**: type the password you signed in with. |
| *name* is the only administrator, and stays until there is another. | Add another person first. |
| The change could not be written down, and was not made. | The unit could not write to its disk: it is full, or what the usher keeps is not the usher's to write to. |

## The controller

| Message | What to do |
| --- | --- |
| a controller is spoken to over https only | The address must begin with `https://`. |
| not an address (...) | The address does not read as one. On a console it is `https://`, the console's name or address, then `/proxy/network/integration`. |
| *host*:*port* did not shake hands: ... | Nothing at that address speaks HTTPS to the usher: a wrong name, a wrong port, or the controller is not reached from the unit. |
| Nobody vouches for this certificate. Compare the fingerprint with the controller's own before going on. | Not an error: compare, then tick the box. See [[The-controller]]. |
| a key is needed | Type the key. |
| the controller refused the key; ... | The key is wrong, was withdrawn on the controller, or is for another controller. Make one under Settings, Control Plane, Integrations. |
| the controller was not reached: ... | The controller is away, or the network between it and the unit is. What was set stays; vouchers held on the unit are still handed out. |
| the controller answered *status*: ... | The controller refused the request and said why; the words after the colon are its own. |
| the controller's answer is not what its API describes: ... | The controller answered in a shape the usher does not know, usually a version it was not yet tried with. The message says where it differs and names the fields, never what stands in them, so it can be passed on as it is: [report it](https://github.com/foonerd/unifi-evo-usher/issues) with the controller's version. |
| It does not answer. / Not known while it does not answer. | Shown for the version and the sites while the controller cannot be reached. **Ask again** when it is back. |
| no controller is set | A page asked for something of the controller before one was set. Set it on the Controller page. |
| the setting was not kept: ... | The unit could not write it down. The reason follows; a full or read-only disk is the usual one. |

## The network

| Message | What to do |
| --- | --- |
| The controller has no site. | The controller named no site. Look at the Controller page, which lists the sites. |
| This site has no wireless network. | Make the guests' Wi-Fi on the controller, then **Ask again**. |
| No network is chosen. A voucher then names none to the guest. | Choose one. Until then no voucher is handed out. |
| The controller no longer has this network. | It was removed on the controller. Choose another. |
| This network is switched off. | Switch it on at the controller, or choose another. |
| The controller asks for no voucher on this network. ... | The network lets guests on without one. On the controller, set its application to Hotspot with a captive portal, or choose a network that has it. |
| the site has no such wireless network | The network was removed between the listing and the choice. **Ask again**. |
| the choice was not kept: ... | The unit could not write it down; the reason follows. |

## Voucher types

| Message | What to do |
| --- | --- |
| A voucher type needs a name. | Give it one. |
| How long it lasts: a whole number, 1 or more. | Digits only. |
| Days to choose from: counted in days, 2 or more. | A type whose days are chosen is counted in days and allows at least 2. |
| Devices to choose from: 2 or more. | A type whose devices are chosen allows at least 2. |
| *Field*: megabits per second, as 7.2; empty for no limit. | A speed limit is a number. |
| There is a voucher type *name* already. Edit that one, or use another name. | A type is known by its name. |
| a counter offers 24 voucher types at most | Delete one that is no longer needed. |
| '*name*' is the default voucher type and cannot be deleted; make another type the default first | Press **Make default** on another type, then delete. The same is said for disabling the default, and for giving it days or devices to choose. |
| '*name*' has days or devices to choose, and the default is issued as it stands | Only a type with nothing to choose can be the default. |
| '*name*' is disabled, and the default is one that is enabled | Enable it first. |
| the voucher types were not kept: ... | The unit could not write them down; the reason follows. |

## The counter

| Message | What to do |
| --- | --- |
| No voucher type is enabled for the front desk. An administrator defines and enables them under Voucher types. | Add a type, or enable one. |
| no wireless network is chosen for vouchers | Choose one on the Network page. |
| there is no voucher type '*name*' | The type was deleted from another browser while this page showed it. The buttons follow by themselves. |
| *Field*: a whole number from 1 to *most*. | Days or devices outside what the type allows. |
| '*name*' is issued for 1 to *N* days: say for how many | The same, said by the usher itself. |
| the controller was not reached: ... | With no voucher held for the type, one has to be made, and the controller is away. Nothing was handed out. |
| *limit* must be within ... | A limit of the type is one the controller would refuse. The usher refuses it in words before anything is sent; edit the type. |
| access.controller minted nothing to hand out: ... | The controller answered without a voucher. Try again; if it stays, the controller's own log says more. |

## Vouchers

| Message | What to do |
| --- | --- |
| the voucher type '*name*' is kept on other terms than this voucher's | The voucher's note names a type you have, and its terms differ. Edit the type to the voucher's terms, or leave the voucher unassigned. |
| the voucher type '*name*' has days or devices to choose, and no voucher is held for such a type | Vouchers are held only for types with nothing to choose. |
| the voucher has expired / the voucher is in use already | Only a voucher no guest has used can be assigned. |
| the voucher was handed out here before | It is a guest's already. |
| the controller does not say how long the voucher lasts | The voucher cannot be matched to a type. |
| the controller has no such voucher on that site | It was revoked elsewhere meanwhile. **Ask again**. |
| One voucher assigned for hand-out is no longer good on the controller: revoked, used or expired. | **Take it back**, so that it is not handed to a guest. |
| The newest 100 of *N* are shown. | Not an error: the controller has more than the page lists. |

## The site

| Message | What to do |
| --- | --- |
| This file is not a PNG picture. A logo is a PNG file. | Save the logo as a PNG; a file of another kind is not one for being called `.png`. |
| This file is *n* KiB. A logo is 256 KiB at most. / This picture is *w* by *h* pixels. A logo is 1024 by 512 pixels at most. | Make the picture smaller. |
| This PNG file is cut short or damaged, and cannot be a logo. | Save it anew from the program it was made in. |
| The logo is lost on the dark page, or on the light one | Look at both pictures on the page before saving: a logo with a clear ground stands on both. |
| A time is followed by letters, as `CET` or `GMT+1` | The site keeps another time zone than your browser, and the page says which zone the time is in. |
| The name or the time zone is not what the Compose file says | They were saved on the page since, and what is saved there stands. Change them on the page. |

The rest are on [[The-site]].

## A pane that is not drawn

| Message | What it means |
| --- | --- |
| Not drawn: ... | The usher refused that pane to the page; the reason follows. |
| Nothing here draws *name*. It comes with a widget pack. | The usher's pages on the unit are incomplete. Install the package again. |

## On the unit

```sh
systemctl status evo
journalctl -u evo
```

The first says whether the service runs; the second is everything it wrote. A service that does not start says why there.

A unit in a container, from the folder its Compose file is in:

```sh
docker compose ps
docker compose logs usher
docker compose exec usher /opt/evo/bin/evo-usher-steward --healthy
```

The first says whether the container runs, and whether Docker calls it healthy; the second is everything the usher wrote. The third asks the usher's own program whether the unit is up: it says nothing where it is, and one line that names what fails where it is not. [[In-Docker]] says what is asked.
