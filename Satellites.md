# Satellites

A **satellite** is a screen with one button on it. A guest presses it and has a Wi-Fi voucher: no desk, no queue, nobody signed in. It is for the places a guest reaches before they reach a person: a tablet by the door, a screen in a lobby, a ward, a gate, a waiting room.

<p align="center"><img src="images/satellite-button.png" width="900" alt="A satellite: the site's mark and name and the list of languages in the bar, and one large button, Get a Wi-Fi voucher"></p>

| | The front desk | A satellite |
| --- | --- | --- |
| Who presses | a person who signed in with a PIN | the guest; or, at a protected screen, whoever knows the screen's PIN |
| Hands out | any voucher type that is enabled | the default type; or, at a protected screen, the types you gave it |
| How many | as many as are asked for | so many in an hour, twenty unless you set another number |
| Written down as handed out | by the person, by name | at the screen, by name |
| Anything else of the usher | refused | refused |

Three things are yours to say of each screen, when you adopt it and at any time after:

| | Either | Or |
| --- | --- | --- |
| How it gives a voucher | **unlocked**: at the press of its button | **protected**: for a PIN typed on the screen, each time |
| What it gives | the default voucher type | the types you tick, at a protected screen |
| What it wears | the site's logo | a logo of its own |

A satellite is any screen with a browser that reaches the usher. Nothing is installed on it. The smallest site has one: the usher's own machine, with a screen and a browser on it, is a satellite as soon as it is adopted. The largest has as many as it has doors, each under a name of its own.

## What it takes

- A **default voucher type**. The one button hands out the type marked **Default** on [[Voucher-types]], which is always a type with nothing to choose.
- A **network** chosen on [[The-network]], as for the counter.
- A screen whose browser opens the usher. If the browser warns about the certificate, see [[Certificates]]: a screen that guests stand at should not show a warning.

## Adopting a screen

**1. Open the satellite's page on the screen.** Its address is the usher's own, with `/satellite/` after it:

```
https://<the usher's address>/satellite/
```

The page **Satellites** says the address in full, as your own browser reaches the usher. A screen that is no satellite yet shows a code:

<p align="center"><img src="images/satellite-code.png" width="900" alt="A screen that has not been adopted: the words This screen has not been adopted yet, a code of six digits in large type, and what to do with it"></p>

The code is six digits, and good for twenty minutes; the screen then shows another by itself. A screen keeps the code it shows for those twenty minutes whatever else asks for one: 256 screens wait at a time, and one more says that the usher does not answer and asks again by itself. The list of languages is at the top, as on every page: [[Languages]].

**2. Adopt it, as an administrator.** On any browser, your own or the same one, sign in, open **Satellites** in the menu, and press **Adopt a screen**.

<p align="center"><img src="images/satellites-adopt.png" width="900" alt="The form Adopt a screen on the page Satellites: the code on the screen, a name, and where it stands"></p>

| Field | What it is |
| --- | --- |
| The code on the screen | The six digits the screen shows. Blanks between them do no harm. |
| Name | What you call this screen: "Lobby", "Ward 4". The list of vouchers names it on every voucher it hands out. Up to 64 characters; no two satellites have the same name. |
| Where it stands | For you, so that a screen is found again. May be left empty. |
| How it gives a voucher | Unlocked, or protected by a PIN: see [Unlocked or protected](#unlocked-or-protected). With nothing said, unlocked. |
| Voucher types it gives | The default type, or, at a protected screen, the types you tick: see [The voucher types a screen gives](#the-voucher-types-a-screen-gives). With nothing said, the default. |
| Logo on the screen | The site's logo, or one of its own: see [A logo of its own](#a-logo-of-its-own). With nothing said, the site's. |

Press **Adopt**. Within a few seconds the screen shows its button.

<p align="center"><img src="images/satellites-adopt-protected.png" width="560" alt="The form Adopt a screen, filled in for a protected screen: the code, the name Ward 4 and where it stands; protected, with its PIN; these types, with Day guest and Week ticked; a logo of its own, with the picture in the cropper and what will be kept of it on a dark page and on a light one"></p>

The code only says which screen you mean. It opens nothing by itself: it is typed by an administrator who has signed in, and a code that nobody adopts is forgotten when its time is up.

## At the screen

The guest picks a language, where the screen is not in theirs, and presses **Get a Wi-Fi voucher**:

<p align="center"><img src="images/satellite-voucher.png" width="900" alt="The voucher on a satellite: the name of the network, the square a phone reads, the code in large type, what the voucher gives, and the button Done"></p>

It is the voucher as the counter shows it to a guest: the network, the square a phone's camera reads to join it, the code, and what the voucher gives. **Done** puts the button back for the next guest. A voucher that nobody clears goes off the screen by itself after a minute, so the next person does not find it there.

The screen wears the site's name and logo, or a logo of its own, and follows them when they are changed. It starts in the language last picked on it, or the site's.

### On a panel that lies down

A kiosk's panel lies down: it is wide and not high, a seven-inch one 1280 by 720. The screen is laid out for it, so that the voucher is whole and nothing is scrolled to: the square stands at the left, and the logo, the network, the code and **Done** at its right.

<p align="center"><img src="images/satellite-panel-voucher.png" width="900" alt="A voucher on a panel of 1280 by 720: the square a phone reads at the left, and at its right the logo, the name of the network, the code on one line, what the voucher gives and the button Done"></p>

The keypad of a protected screen has its keys at the right, and the voucher types stand side by side:

<p align="center"><img src="images/satellite-panel-keypad.png" width="900" alt="The keypad on a panel of 1280 by 720: what is said of the PIN and the button Cancel at the left, the twelve keys at the right"></p>

The same holds on every panel, standing or lying down, down to a small one of 800 by 480. A view that is still higher than its panel, for a long text or many voucher types, is drawn smaller by as much as it takes.

A screen that was given a printer on the page **Printers** shows **Print** on the voucher. The guest presses it and is told where the label came out. A screen prints the voucher it handed out itself, and prints it once; a member of staff prints it again from the page [[Vouchers]]. Which printers a screen prints on, and which takes over when the first is away: [[Printers]].

<p align="center"><img src="images/satellite-print.png" width="640" alt="A satellite's voucher with the button Print beside Done"></p>

## A satellite on an address of its own

A site with no screen of its own for a satellite runs the satellite as a service: the usher's own image, on an address of its own on the site's network, on ports 80 and 443. It shows its code in its log and on its page, at `http://<its address>/`, and is adopted once, as any screen. From then on any browser that opens the address is that satellite: a tablet at the door, the front desk's computer, a screen in a hall. No browser is adopted, and none is given anything that lets anyone in. Two satellites, as one for guests and one for staff, are two of them, each at its address and each with what you give it.

The project for Docker, the network it stands on and the values it takes: [`docs/deploying.md`](https://github.com/foonerd/unifi-evo-usher/blob/main/docs/deploying.md), under "A satellite on an address of its own", and [[In-Docker]].

## A satellite on a machine of its own

A small computer with a touch panel, at a door or on a counter, that is a satellite and nothing else: it starts into the satellite's screen, turned as its panel is mounted, and comes back to it by itself.

One command makes a machine that, from a release:

```sh
curl -fLO https://github.com/foonerd/unifi-evo-usher/releases/latest/download/evo-usher-satellite.sh
sudo bash evo-usher-satellite.sh --unit https://192.0.2.10:8443 --unit-authority unit-ca.crt --turn 90
```

- **It installs** the station's package of the release, checked against the release's signed sums, and beside it the compositor cage and Chromium.
- **The machine runs the satellite**, as a service that believes the unit by the unit's own authority, and its screen opens that. The screen shows its code; an administrator adopts it here, on the page **Satellites**, as any screen.
- **The screen is turned** by what `--turn` says, `normal`, `90`, `180` or `270`, and the touch with it.
- **It comes back by itself**: after a start of the machine, after the usher or the network was away, and after its browser failed. While it waits it says what it waits for, and why.
- **Run again with nothing said**, the same command brings the machine to the latest release and keeps what it was told.

Tried on a Raspberry Pi 5 with the Raspberry Pi Touch Display 2. Every setting, both ways to the unit and what is proven: [`docs/satellite-machine.md`](https://github.com/foonerd/unifi-evo-usher/blob/main/docs/satellite-machine.md).

## Unlocked or protected

**Unlocked** is the screen by the door: whoever presses the button has a voucher. **Protected** is the screen somebody looks after, on a ward, at a porter's desk, in a back office: the button is pressed, a keypad stands on the screen, and the voucher comes once the screen's PIN is typed. The PIN is typed for each voucher; nothing stays unlocked behind it.

<p align="center"><img src="images/satellite-keypad.png" width="900" alt="The keypad on a protected screen: Type the PIN of this screen, four dots for the four digits typed so far, the digits one to nine in three rows, then Delete, zero and OK, and Cancel under them"></p>

| On the keypad | What it does |
| --- | --- |
| The digits | Type the PIN. What is typed shows as dots. |
| **Delete** | Takes the last digit back. |
| **OK** | Asks for the voucher. It can be pressed once six digits are typed. |
| **Cancel** | Puts the button back, with nothing asked. |

A screen with a keyboard takes the digits from it too, with Backspace, Enter and Escape for the three keys. Left alone for a minute, the keypad gives way to the button.

The PIN is the **screen's own**: it belongs to the screen and to whoever looks after it, not to a person. The list of vouchers goes on naming the screen. Choose it where you adopt the screen, under **For a PIN typed on the screen, each time (protected)**, and give it to the people who are to use it.

- It is held to the rules of a PIN you type for the front desk: digits only; six at least, eight on a unit at the extended level, twelve at most; not one digit or one group of digits repeated; not digits that count up or down. [[The-front-desk]] has the table.
- The form shows it as you type it. Once it is saved the usher shows it to nobody, you included: it keeps a hash of it, as of a password.
- **Five wrong PINs in a row** hold the screen's PIN for fifteen minutes. The screen says so on its button, and how long is left. A new PIN, set on **Satellites**, lifts the hold at once.
- To change it, press **Change** in the screen's row and type another. Left empty, the screen keeps the PIN it has.
- To unlock the screen, choose **At the press of its button (unlocked)** in the same form. The PIN is forgotten; protected again, the screen is given a new one.

The screen needs nothing done to it. It learns that it is protected, or unlocked again, the next time it tells the usher that it is there, which is within half a minute.

## The voucher types a screen gives

A satellite gives the **default** voucher type, whichever type that is at the time. A protected one can give other types in its place: the week for a contractor on a floor's own screen, say, beside the day for a visitor. Under **Voucher types it gives**, choose **These types** and tick them.

<p align="center"><img src="images/satellite-types.png" width="900" alt="A screen that gives two voucher types, under a logo of its own on a light plate: Choose a Wi-Fi voucher, and a button each for Day guest, 1 day, one device, and Week, 7 days, 2 devices"></p>

- The types to tick are the ones on offer at the counter that have **nothing to choose**: a type that asks for days or devices needs somebody to say them, and a screen asks nothing. [[Voucher-types]] has what a type is.
- A screen with **one** type shows one button, as with the default. With **several** it shows a button for each, with the type's name and what a voucher of it gives, in the order the types have on **Voucher types**.
- The ticks are offered only for a **protected** screen, and the form says why: an open screen that gave a week's voucher would give it to whoever walked past. To give a screen types, protect it; to unlock it, give it the default.
- A type that is disabled or deleted is shown and given no longer, at once. A screen with none of its types left gives the default until one is back.
- All the types of a screen count against its one **limit** an hour.
- The list of vouchers names the type of each voucher, as it does for a voucher from the counter.

## A logo of its own

A screen wears the site's logo ([[The-site]]) unless you give it one of its own. For premises that serve several companies, each company's screens can stand under that company's logo, on one usher.

Under **Logo on the screen**, choose **A logo of its own** and then **Choose a picture**. Any picture will do, of any size; it is cropped there and then, as on the page Site: [the cropper](The-site#the-logo) is the same. Under the cropper the form shows the logo as the screen will wear it, on a dark page and on a light one.

- The screen shows the logo **large, in the middle, above its button**. A logo may be as tall as it is wide.
- With a logo of its own a screen shows **no name of the site**: the logo says whose screen it is.
- A logo that the page would swallow, dark lines on a dark page, is put on a **light plate**, and a pale one on a light page on a dark plate. The screen sees that from the picture itself; there is nothing to set.
- To change it, press **Change** and choose another picture. To go back to the site's, choose **The site's logo**.
- What is kept is a PNG of 1024 by 512 pixels and 256 KiB at most, as for the site. The page makes any picture that.

A screen does not fetch its logo each time it asks the usher. It is told which picture it wears, by a stamp, with what it asks every half minute, and fetches the picture only when that is another one; so a new logo shows on the screen within half a minute, and a thousand screens cost the usher no more than one.

## The page Satellites

<p align="center"><img src="images/satellites.png" width="900" alt="The page Satellites: the address a screen opens, the satellite Lobby with where it stands, when it was last seen and how many vouchers it handed out this hour, and the buttons Change, Switch off and Remove; under it, Adopt a screen"></p>

Each satellite has a row:

| In the row | What it says |
| --- | --- |
| The name, and where it stands | As you gave them. |
| Seen just now / Last seen *moment* | A satellite tells the usher every half minute that it is there. "Seen just now" is within a minute and a half. "Not seen since the usher was started" is a screen that has not asked since the last restart: switched off, or off the network. |
| This hour: *n* of *limit* vouchers | What it handed out within the last hour, and how many it may. |
| switched off | It hands out nothing until it is switched on again. |
| protected | It gives a voucher for its PIN. |
| Gives: *types* | The voucher types it was given. A screen that gives the default says nothing here. |
| A logo of its own | It wears its own logo, and not the site's. |

And three buttons:

- **Change** opens the name, where it stands, **Vouchers in an hour**, a whole number from 1 to 1000, and the three settings of the screen: unlocked or protected with its PIN, the voucher types, and the logo. The screen is told what was changed the next time it asks.
- **Switch off** stops the screen at once. It says "This screen is switched off. Please ask at the front desk." and has no button. **Switch on** brings the button back within a minute. Use it for a screen that is to rest: at night, or while a room is closed.
- **Remove** asks once more, and then the screen is no satellite: within a minute it shows a code again, and its part in the usher is over. Use it for a screen that is given up, lost or stolen. What it handed out stays written down.

## How many screens

One usher carries as many screens as a place needs, up to **4096**. A screen is a browser and nothing more, so the smallest place and the largest run the same program:

<p align="center"><img src="images/any-size.png" width="900" alt="The same program in four sizes: one machine that is server and screen; a front desk and a screen by the door; a whole building with many desks and a screen on every floor, ward and entrance; and many tenants, each with screens under a logo of their own"></p>

It was measured with a thousand screens and with 4096, each holding a connection and asking as a screen asks:

| | 1000 screens | 4096 screens |
| --- | --- | --- |
| All signing in at once, as after a power cut | 5 s | 26 s |
| A screen is answered within | 1 ms | 2 ms |
| A voucher at a press comes within | 8 ms | 8 ms |
| The processor while they all ask | all but idle | all but idle |
| Memory the usher takes | 62 MiB | 203 MiB |
| Every screen answered again after the usher is started again | 6 s | 7 s |

A connected screen costs the usher about 50 KiB of memory, so the smallest machine it runs on carries its most screens. (Up to version 0.3.23 it was about 0.6 MiB a screen: 610 MiB for a thousand, 2.4 GiB for 4096.) The repository's `docs/deploying.md` says how this was measured, and `scripts/measure-screens.py` measures it anew.

## The limit

A screen that anyone may press is held to a number: **twenty vouchers in any hour**, unless you set another for that screen. The usher counts, not the screen. A screen that has reached its number keeps its button, and says under it why no voucher came and when to try again: "This screen has given out as many vouchers as it may in an hour. Try again in 12 minutes."

Only vouchers that were handed out count. The count is kept while the usher runs, and starts anew when the usher is started again.

Set the number to what the place sees in a busy hour, and no higher. Every voucher lets a device on to the network for as long as its type says.

## What was handed out, and where

The list on [[Vouchers]] says under each voucher a satellite handed out when that was, and at which screen:

<p align="center"><img src="images/vouchers-handed-at.png" width="900" alt="The list of the controller's vouchers: two marked handed out, with the moment and the words at the screen Lobby under each"></p>

The name is the one the satellite had at that moment.

## What a satellite cannot do

It asks the usher for three things: a voucher of the default type or of a type it was given, whether it is still a satellite, which also tells it what the site is called, and the logo it wears. It hears nothing of the unit: no line is opened to it. Everything else is refused it, however it is asked: every voucher type it was not given, the vouchers, the controller, the network, the people, the other satellites, its own limit, its own PIN. It is not only that its page has no way to ask. [[Who-may-ask]] has the list, and how it is held.

What the screen keeps is a secret the usher gave it when it first showed its code, and the language last picked. Both are kept by its browser, for the usher's address. The secret is good for the three things above and for nothing else, and stops being good the moment the satellite is switched off or removed. The screen's PIN is not kept on the screen at all: it is typed, sent with the one request, and judged by the usher.

A satellite is the usher's own to enrol, on whatever machine its screen is. The framework the usher is built on keeps no list of screens on other machines and lets none in on a screen's own word: the usher keeps the satellites, an administrator adopts each, and the usher has each one's session made for it, good for the voucher that satellite gives and for nothing else. The framework's own way to let the unit's own screen in answers a program on the unit itself and nothing on another machine; it is as the framework has it, and the usher does not use it. A screen that stands on the unit's own machine is adopted as any other.

After an update to version 0.3.24 from an earlier one a screen's session is not kept. The screen exchanges its secret for a new one by itself, as it does when a session's time is up, and nobody has to go to it.

After an update to version 0.3.25 from an earlier one, a screen that was waiting to be adopted, with its page open since before the update, is loaded anew once: its page asks for a code in a way the usher no longer takes. A screen that is adopted goes on as it was.

> **A browser that forgets.** A browser set to clear what sites keep when it closes, as a private window does and some kiosk modes do, comes back as a screen nobody adopted: it shows a code, and its row on **Satellites** says when it was last seen and no more. Set the screen's browser to keep site data for the usher's address. Then remove the old row and adopt the screen again.

## What a screen can say

| On the screen | What it means |
| --- | --- |
| This screen has not been adopted yet. | It shows its code. Adopt it on **Satellites**, or leave it: it is no use to anyone as it is. |
| One moment ... | The voucher is being fetched. |
| No voucher can be given just now. Please ask at the front desk. | The press was refused, and the line under it says why, as the counter would: no network is chosen, the controller cannot be reached, no voucher type is the default. See [[Troubleshooting]]. The button stays for the next try. |
| This screen has given out as many vouchers as it may in an hour. Try again in *n* minutes. | Under the line above: its limit. Raise it under **Change**, where the place needs more. |
| A code, on a screen that was a satellite | It was removed, or its browser forgot what it kept: see "A browser that forgets" above. |
| This screen is switched off. Please ask at the front desk. | Switched off on **Satellites**. |
| Type the PIN of this screen | The screen is protected. Whoever looks after it types its PIN. |
| That is not the PIN of this screen. | On the keypad: type it again. Five wrong ones in a row hold the PIN. |
| Too many wrong PINs. Try again in *n* minutes. | Under the line "No voucher can be given just now": the screen's PIN is held. Wait, or set a new PIN on **Satellites**, which lifts the hold. |
| This screen does not give that voucher type. | Its types were changed a moment ago. The buttons follow by themselves. |
| The usher does not answer. Trying again. | The usher was not reached. The screen keeps trying, and shows its button again by itself. |

## What the page Satellites can say

| Message | What it means |
| --- | --- |
| No screen is a satellite yet. | None was adopted. |
| *name* is a satellite now. | The screen shows its button within a few seconds. |
| No screen shows that code. A code is good for twenty minutes: look at the screen again. | Mistyped, or the screen has moved on to another code. |
| Type the code the screen shows. / Type a name for the screen. | A field was left empty. Nothing was sent. |
| There is a satellite called *name* already. | Give this one another name. |
| That name is too long: 64 characters at most. | Shorten it. The same is said of where it stands. |
| A satellite hands out from 1 to 1000 vouchers an hour. | The number under **Vouchers in an hour** is outside that. |
| Type a PIN for the screen. | Protected was chosen, and the screen has no PIN yet. |
| A PIN is digits only. / A PIN is 6 digits at least; this one has *n*. / A PIN is 12 digits at most. / A PIN is not one digit, or one group of digits, repeated. / A PIN is not digits that count up or down. | The PIN you typed for the screen breaks one of the rules a typed PIN is held to. Type another. |
| Tick a voucher type, or let the screen give the default. | **These types** was chosen, and none is ticked. |
| No voucher type with nothing to choose is on offer. | There is none to tick yet: define one, or enable one, on [[Voucher-types]]. |
| A satellite that is unlocked gives the default voucher type alone. Protect it with a PIN to give it types of its own. | Types and unlocked were asked for together. The form does not offer that; it is the usher's answer to whatever asks it all the same. |
| Choose a picture for the logo, or let the screen wear the site's. | **A logo of its own** was chosen, and no picture. |
| This file is no picture this browser can show. / Nothing is drawn in this picture. | The file chosen for the logo: see [[The-site]]. |
| *name* is switched off, and hands out nothing. / *name* is switched on. | Done, and the screen follows. |
| *name* is removed. | The screen shows a code again. |
| There is no such satellite any more. | Someone else removed it while this page was open. |
| No more satellites can be kept: 4096 at most. | One unit keeps that many. |
