# Troubleshooting

Every message the usher's pages can show, what it means and what to do. The usher says no in words: the message under a pane is the first place to look, and it names the cause.

The messages are listed here in English. A page that speaks another language says them in that language: [[Languages]]. Where a message ends in brackets, what stands in them is the usher's own detail, or the controller's as the controller said it, and is in English whatever the page speaks. A message that begins with a small letter is such a detail standing by itself.

## The top of the page

The right end of the bar says how the page stands with the usher.

| Message | What it means |
| --- | --- |
| Connected | The page hears the usher. What one browser changes, the others see at once: an administrator's page everything, the page of a person at the front desk the voucher types on offer. |
| Connecting... | The page has just opened and has not been answered yet. |
| Not signed in. | The form to set up or to sign in stands in front of the page. Fill it in. |
| Signed in. | Shown for a moment, until the page hears the usher. |
| Connection lost. Trying again. | The line to the unit dropped. The page takes it up again by itself; nothing needs to be done while the unit is running. |
| The usher does not answer. | The unit was not reached at all: it is off, the service is stopped (`systemctl status evo` on the unit), or the network is in the way. |
| There is nothing to show yet. | The usher runs, and has nothing to show. On a unit installed from a package this is not seen; it means the usher's own parts were not started with it. |

"The steward" is the usher's program, by the name the evo framework gives it.

## Setting up and signing in

| Message | What to do |
| --- | --- |
| The form **Set up this usher** is shown | Nobody has set this usher up yet. Whoever fills it in is its first administrator: [[Setting-up]]. On a unit you set up before, it means the list of people was taken away on the unit, which is the last resort for a lost password: [[A-forgotten-password]]. |
| Type your name. / Type a password. / Type your name and your password or PIN. | A field was left empty. Nothing was sent. |
| The two passwords are not the same. Type them again. | The second password does not match the first. |
| A password is 12 characters at least; this one has *n*. A few words in a row are easy to remember and long enough. | Choose a longer one. At the extended level it says 16. |
| A password is not the name itself. | Choose another. |
| The name, or the password or PIN, is wrong. | One of the two is not right; the usher does not say which. Names are not told apart by capital letters, passwords are. A PIN is digits only, typed without spaces. |
| Too many wrong tries. Wait *n* minutes and try again. | Five wrong passwords or PINs in a row were typed for this name, by you or by someone else. Wait, or have an administrator set a new password or make a new PIN for you, which lifts the hold at once. Where you are the only administrator and cannot wait, a new password set on the unit itself lifts it too: [[A-forgotten-password]]. |
| A PIN is digits only. / A PIN is 6 digits at least; this one has *n*. / A PIN is 12 digits at most. / A PIN is not one digit, or one group of digits, repeated. / A PIN is not digits that count up or down. | On **People**, in **Set a PIN**: the PIN you typed for a person at the front desk breaks one of the rules a typed PIN is held to. Type another, or press **Make a new PIN** and let the usher make one: [[The-front-desk]]. |
| That is an administrator's to do. The front desk hands out vouchers. | You are signed in as a person at the front desk, and asked for something that is not the counter's. Ask an administrator: [[The-front-desk]]. |
| After an update, everyone is asked to sign in again | Once, on the update that brought the front desk: a session from before is not good for what the pages now ask. Sign in as before. |
| This usher is set up already. Sign in. | Someone else set it up while the form was open. |
| That is not the unit's code. It is read on the unit itself. | Only at the extended level. On a unit installed from a package: `sudo cat /run/evo/unit-code`. In a container it is the code in the file given to it. [[The-two-levels]]. |
| This usher has no code to be set up with. It is given one when it is started. | Only at the extended level, in a container that was given no file with a code: [[In-Docker]]. |
| The usher cannot let anyone in just now. Try again in a moment. | The usher is still starting, or more are signing in at once than it checks at a time. If it stays, look at the service's log: `journalctl -u evo`. Many lines `a name is held after wrong tries in a row` say that somebody is trying names: [[Going-live]], under "Afterwards". |
| The form to sign in comes back while you work | The session has ended: its time is up, a new password was set for you, or you were removed. Sign in again; the page under the form is as you left it. |
| The form to sign in comes back after every restart of the browser | That is how it is meant: tick **Keep me signed in on this device** on a browser that is yours alone. [[Signing-in]]. |
| This usher cannot read the list of its people, so nobody can sign in or set it up. Whoever keeps the unit can put that right on the unit itself. | The file the usher keeps its people in is there, and is damaged or belongs to another account. Nobody is let in and the unit is not set up over it; satellites go on handing out vouchers. The usher's log, `journalctl -u evo`, says which file and why. Put the file right or put back a copy that reads, and the form to sign in is back by itself: [[A-forgotten-password]]. |
| The password is lost | Another administrator sets a new one on **People**. Where there is none, whoever keeps the unit sets one on the unit itself, with one command, and the usher is not stopped: [[A-forgotten-password]]. |
| After an update a page still looks or behaves as before | A page that was open through the update is the old one still: load it again. Nothing needs clearing: the usher has a browser ask for each of its files every time, so a page opened after an update is made of the new ones. |
| The browser warns about the certificate | The usher's certificate is signed by an authority of its own and names the unit `localhost`. See [[Signing-in]] and [[Certificates]]. |
| The unit does not start after its level was set | `USHER_SECURITY` is `standard` or `extended`; anything else stops the start, and the service's log says so: `journalctl -u evo`. |
| The unit does not start, and says that a demo does not become a unit, or that a unit does not become a demo | The files were started as the other thing than they are. A demo's volume or directory is started with `USHER_DEMO=1` only, and a unit's without it only; either gets a volume or directory of its own. `USHER_DEMO` itself is `1` or `0`, or left out; anything else stops the start. [[A-demo]]. |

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
| A controller is reached over https only. | The address must begin with `https://`. |
| This unit is a demo: its controller is simulated, and it is given no other. For a controller of your own, start a new unit that is not a demo. | The unit runs as a demo, and a demo keeps its simulated controller. For your own controller start a unit on a new volume or directory: [[A-demo]], [[Quick-Start]]. |
| The demo's simulated controller did not start. Start the unit again. | Only in a demo: the simulated controller did not come up with the unit. Stop the unit and start it again; its log says why. |
| That is not an address a controller can be reached at. (...) | The address does not read as one. On a console it is `https://`, the console's name or address, then `/proxy/network/integration`. |
| Nothing at that address answered as a controller does. (...) | Nothing at that address speaks HTTPS to the usher: a wrong name, a wrong port, or the controller is not reached from the unit. |
| No certificate authority confirms this certificate. Compare the fingerprint with the one the controller shows before going on. | Not an error: compare, then tick the box. See [[The-controller]]. |
| Type the key. | The field for the key was left empty. |
| The controller refused the key. (...) | The key is wrong, was withdrawn on the controller, or is for another controller. Make one under Settings, Control Plane, Integrations. |
| The controller could not be reached. (...) | The controller is away, or the network between it and the unit is. What was set stays; vouchers set aside on the unit are still handed out. |
| The controller refused. (the controller answered *status*: ...) | The controller refused the request and said why; the words after the colon are its own. |
| The controller failed on its side. (...) | The controller answered with an error of its own. Try again; if it stays, the controller's own log says more. |
| The controller answered in a way the usher cannot read. (...) | The controller answered in a shape the usher does not know, usually a version it was not yet tried with. What stands in the brackets says where it differs and names the fields, never what stands in them, so it can be passed on as it is: [report it](https://github.com/foonerd/unifi-evo-usher/issues) with the controller's version. |
| It does not answer. / Not known while it does not answer. | Shown for the version and the sites while the controller cannot be reached. **Ask again** when it is back. |
| No controller is set. An administrator sets one under Controller. | A page asked for something of the controller before one was set. Set it on the Controller page. |
| The change could not be written down, and was not made. | The unit could not write it down; a full or read-only disk is the usual reason. The service's log says which: `journalctl -u evo`. |

## The network

| Message | What to do |
| --- | --- |
| The controller has no site. | The controller named no site. Look at the Controller page, which lists the sites. |
| This site has no wireless network. | Make the guests' Wi-Fi on the controller, then **Ask again**. |
| No network is chosen. A voucher then tells the guest no network to join. | Choose one. Until then no voucher is handed out. |
| The controller no longer has this network. | It was removed on the controller. Choose another. |
| This network is switched off. | Switch it on at the controller, or choose another. |
| The controller asks for no voucher on this network. ... | The network lets guests on without one. On the controller, set its application to Hotspot with a captive portal, or choose a network that has it. |
| The site has no such wireless network. | The network was removed between the listing and the choice. **Ask again**. |
| The change could not be written down, and was not made. | The unit could not write the choice down. The service's log says why: `journalctl -u evo`. |

## Voucher types

| Message | What to do |
| --- | --- |
| A voucher type needs a name. | Give it one. |
| How long it lasts: a whole number, 1 or more. | Digits only. |
| Days to choose from: counted in days, 2 or more. | A type whose days are chosen is counted in days and allows at least 2. |
| Devices to choose from: 2 or more. | A type whose devices are chosen allows at least 2. |
| *Field*: megabits per second, as 7.2; empty for no limit. | A speed limit is a number. |
| There is a voucher type *name* already. Edit that one, or use another name. | A type is known by its name. |
| No more voucher types can be kept. Delete one first. | The usher keeps 24 types at most. Delete one that is no longer needed. |
| *name* is the default voucher type and cannot be deleted. Make another type the default first. | Press **Make default** on another type, then delete. The same is said for disabling the default, and for giving it days or devices to choose. |
| *name* has days or devices to choose, and the default is given out as it stands. | Only a type with nothing to choose can be the default. |
| *name* is disabled, and the default is a type that is enabled. | Enable it first. |
| The change could not be written down, and was not made. | The unit could not write the types down. The service's log says why: `journalctl -u evo`. |

## The counter

| Message | What to do |
| --- | --- |
| No voucher type is enabled for the front desk. An administrator defines and enables them under Voucher types. | Add a type, or enable one. |
| No wireless network is chosen for vouchers. An administrator chooses one under Network. | Choose one on the Network page. |
| There is no such voucher type any more. | The type was deleted from another browser while this page showed it. The buttons follow by themselves. |
| *Field*: a whole number from 1 to *most*. | Days or devices outside what the type allows. |
| Say for how many days: from 1 up to what the voucher type allows. | The same, said by the usher itself; and likewise for devices. |
| The controller could not be reached. (the controller was not reached: ...) | With no voucher set aside for the type, one has to be made, and the controller is away. Nothing was handed out. The counter says what the controller's page would say, in the same words. |
| The controller does not take a voucher on these terms. (*limit* must be within ...) | A limit of the type is one the controller would refuse. The usher refuses it before anything is sent; edit the type. |
| The controller could not be asked just now. (...) / This could not be done on the controller. (...) | The controller's part of the usher did not answer the counter, or answered in a way the counter could not read. The words in brackets say which. Try again; if it stays, the unit's log says more. |
| access.controller minted nothing to hand out: ... | The controller answered without a voucher. Try again; if it stays, the controller's own log says more. |

## A satellite

On the screen itself. [[Satellites]] has what the page **Satellites** says.

| On the screen | What to do |
| --- | --- |
| This screen has not been adopted yet., and a code | Adopt it: sign in as an administrator, open **Satellites**, press **Adopt a screen** and type the code. On a screen that was a satellite before: it was removed, or its browser cleared what it kept. Set the browser to keep site data for the usher's address, remove the old row, and adopt it again. |
| No screen shows that code. A code is good for twenty minutes: look at the screen again. | On **Satellites**: the code was mistyped, or the screen has moved on to another. Type the one it shows now. |
| No voucher can be given just now. Please ask at the front desk. | The press was refused. The line under it says why; the rows below are the ones a satellite meets. |
| No voucher type is the default. An administrator sets one under Voucher types. | A satellite hands out the default type. Press **Make default** on a type with nothing to choose: [[Voucher-types]]. |
| No wireless network is chosen for vouchers. An administrator chooses one under Network. | Choose one on the Network page. |
| This screen has given out as many vouchers as it may in an hour. Try again in *n* minutes. | Its limit, twenty an hour unless another was set. Raise it under **Change** on **Satellites** where the place needs more. |
| The controller could not be asked just now. (...) | With no voucher set aside for the default type, one has to be made, and the controller is away. Setting vouchers aside on **Vouchers** keeps a satellite handing out meanwhile. |
| This screen is switched off. Please ask at the front desk. | It was switched off on **Satellites**. **Switch on** brings the button back within a minute. |
| Type the PIN of this screen, and a keypad | The screen is protected: it gives a voucher for its PIN, which whoever looks after it types. An administrator sets or changes the PIN, or unlocks the screen, under **Change** on **Satellites**. |
| That is not the PIN of this screen. | The PIN typed is not the screen's. Type it again; five wrong ones in a row hold it. |
| Too many wrong PINs. Try again in *n* minutes. | Five wrong PINs in a row were typed at this screen. Wait, or have an administrator set a new PIN for the screen on **Satellites**, which lifts the hold at once. |
| This screen does not give that voucher type. | The types the screen gives were changed a moment ago, or the type was taken off offer. The buttons follow by themselves within half a minute. |
| A screen shows one button where it should show several | None of the types it was given is on offer any more, so it gives the default; or it was unlocked, and an unlocked screen gives the default alone. Look at its row on **Satellites** and at [[Voucher-types]]. |
| The logo does not show, or the old one still does | A new logo reaches a screen within half a minute. A screen that shows none wears none: neither one of its own nor the site's. |
| The usher does not answer. Trying again. | The screen does not reach the usher: the unit is off, or the network is in the way. The screen keeps trying and comes back by itself. |
| That is not a satellite's to ask. A satellite hands out the default voucher. | Not shown by a satellite's own page. It is the answer to anything else asked with a satellite's pass: [[Who-may-ask]]. |
| A browser's warning about the certificate, before the page | The screen's browser does not know the usher's authority: [[Certificates]]. |

## Vouchers

| Message | What to do |
| --- | --- |
| A voucher type of the same name is kept on other terms than this voucher's. | The voucher's note names a type you have, and its terms differ. Edit the type to the voucher's terms, or leave the voucher as it is. |
| The voucher type of this voucher has days or devices to choose, and no voucher is set aside for such a type. | Vouchers are set aside only for types with nothing to choose. |
| The voucher has expired. / The voucher is in use already. | Only a voucher no guest has used can be set aside. |
| The voucher was handed out here before. | It is a guest's already. |
| The controller does not say how long the voucher lasts. | The voucher cannot be matched to a type. |
| The controller has no such voucher on that site. | It was revoked elsewhere meanwhile. **Ask again**. |
| One voucher that was set aside can no longer be used: it was revoked or used, or has expired, on the controller. | **Take it back**, so that it is not handed to a guest. |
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

## A pane that is not shown

| Message | What it means |
| --- | --- |
| *name* does not belong on this page. / *name* does not fit on this page. | The usher's own parts do not agree on where that pane stands. On a unit installed from a package this is not seen. |
| Nothing here can show *name*. / *name* could not be shown. | The usher's pages on the unit are incomplete. Install the package again. |

## The language

| What is seen | What to do |
| --- | --- |
| A page in a language you did not expect | Pick yours in the list of languages in the bar. What is picked is kept in that browser. |
| Every screen should start in one language, and some start in another | On the page **Site**, set the language, and see that **Use each browser's own language where the usher speaks it** is not ticked. A screen on which someone picked another keeps that one until another is picked there. |
| The language is not what the Compose file says | It was saved on the page Site since, and what is saved there stands. Change it on the page. |
| Part of a message is in English on a page that is not | What stands in brackets is the usher's own detail, or the controller's own words, and is in English. A text a language has no words for yet is said in English too. |

[[Languages]] says the rest.

## On the unit

```sh
systemctl status evo
journalctl -u evo
```

The first says whether the service runs; the second is everything it wrote. A service that does not start says why there.

A unit is reached through its listener and no other way, so the usher does not start without one. A service that ends at once with "HTTPS is required and EVO_HTTPS_LISTEN_ADDR is not set" was started without the address it listens at; the service file of an installed unit and the image both name it, so look for a line that takes it away. One that ends naming the address was given one that is no address, or one that another program listens at.

After an update to version 0.3.24 from an earlier one everyone is asked to sign in once more. That is meant: a session from before is not kept. Names, passwords and PINs are as they were, and the satellites come back by themselves.

A unit in a container, from the folder its Compose file is in:

```sh
docker compose ps
docker compose logs usher
docker compose exec usher /opt/evo/bin/evo-usher-steward --healthy
```

The first says whether the container runs, and whether Docker calls it healthy; the second is everything the usher wrote. The third asks the usher's own program whether the unit is up: it says nothing where it is, and one line that names what fails where it is not. [[In-Docker]] says what is asked.
