# Satellites

A **satellite** is a screen with one button on it. A guest presses it and has a Wi-Fi voucher: no desk, no queue, nobody signed in. It is for the places a guest reaches before they reach a person: a tablet by the door, a screen in a lobby, a ward, a gate, a waiting room.

<p align="center"><img src="images/satellite-button.png" width="900" alt="A satellite: the site's mark and name and the list of languages in the bar, and one large button, Get a Wi-Fi voucher"></p>

| | The front desk | A satellite |
| --- | --- | --- |
| Who presses | a person who signed in with a PIN | the guest |
| Hands out | any voucher type that is enabled | the default type, and no other |
| How many | as many as are asked for | so many in an hour, twenty unless you set another number |
| Written down as handed out | by the person, by name | at the screen, by name |
| Anything else of the usher | refused | refused |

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

The code is six digits, and good for twenty minutes; the screen then shows another by itself. The list of languages is at the top, as on every page: [[Languages]].

**2. Adopt it, as an administrator.** On any browser, your own or the same one, sign in, open **Satellites** in the menu, and press **Adopt a screen**.

<p align="center"><img src="images/satellites-adopt.png" width="900" alt="The form Adopt a screen on the page Satellites: the code on the screen, a name, and where it stands"></p>

| Field | What it is |
| --- | --- |
| The code on the screen | The six digits the screen shows. Blanks between them do no harm. |
| Name | What you call this screen: "Lobby", "Ward 4". The list of vouchers names it on every voucher it hands out. Up to 64 characters; no two satellites have the same name. |
| Where it stands | For you, so that a screen is found again. May be left empty. |

Press **Adopt**. Within a few seconds the screen shows its button.

The code only says which screen you mean. It opens nothing by itself: it is typed by an administrator who has signed in, and a code that nobody adopts is forgotten when its time is up.

## At the screen

The guest picks a language, where the screen is not in theirs, and presses **Get a Wi-Fi voucher**:

<p align="center"><img src="images/satellite-voucher.png" width="900" alt="The voucher on a satellite: the name of the network, the square a phone reads, the code in large type, what the voucher gives, and the button Done"></p>

It is the voucher as the counter shows it to a guest: the network, the square a phone's camera reads to join it, the code, and what the voucher gives. **Done** puts the button back for the next guest. A voucher that nobody clears goes off the screen by itself after a minute, so the next person does not find it there.

The screen wears the site's name and logo, and follows them when they are changed: [[The-site]]. It starts in the language last picked on it, or the site's.

## The page Satellites

<p align="center"><img src="images/satellites.png" width="900" alt="The page Satellites: the address a screen opens, the satellite Lobby with where it stands, when it was last seen and how many vouchers it handed out this hour, and the buttons Change, Switch off and Remove; under it, Adopt a screen"></p>

Each satellite has a row:

| In the row | What it says |
| --- | --- |
| The name, and where it stands | As you gave them. |
| Seen just now / Last seen *moment* | A satellite tells the usher every half minute that it is there. "Seen just now" is within a minute and a half. "Not seen since the usher was started" is a screen that has not asked since the last restart: switched off, or off the network. |
| This hour: *n* of *limit* vouchers | What it handed out within the last hour, and how many it may. |
| switched off | It hands out nothing until it is switched on again. |

And three buttons:

- **Change** opens the name, where it stands, and **Vouchers in an hour**, a whole number from 1 to 1000. The screen is told its new name the next time it asks.
- **Switch off** stops the screen at once. It says "This screen is switched off. Please ask at the front desk." and has no button. **Switch on** brings the button back within a minute. Use it for a screen that is to rest: at night, or while a room is closed.
- **Remove** asks once more, and then the screen is no satellite: within a minute it shows a code again, and its part in the usher is over. Use it for a screen that is given up, lost or stolen. What it handed out stays written down.

## The limit

A screen that anyone may press is held to a number: **twenty vouchers in any hour**, unless you set another for that screen. The usher counts, not the screen. A screen that has reached its number keeps its button, and says under it why no voucher came and when to try again: "This screen has given out as many vouchers as it may in an hour. Try again in 12 minutes."

Only vouchers that were handed out count. The count is kept while the usher runs, and starts anew when the usher is started again.

Set the number to what the place sees in a busy hour, and no higher. Every voucher lets a device on to the network for as long as the default type says.

## What was handed out, and where

The list on [[Vouchers]] says under each voucher a satellite handed out when that was, and at which screen:

<p align="center"><img src="images/vouchers-handed-at.png" width="900" alt="The list of the controller's vouchers: two marked handed out, with the moment and the words at the screen Lobby under each"></p>

The name is the one the satellite had at that moment.

## What a satellite cannot do

It asks the usher for three things: the default voucher, what the site is called, and whether it is still a satellite. Everything else is refused it, however it is asked: every other voucher type, the vouchers, the controller, the network, the people, the other satellites, its own limit. It is not only that its page has no way to ask. [[Who-may-ask]] has the list, and how it is held.

What the screen keeps is a secret the usher gave it when it first showed its code, and the language last picked. Both are kept by its browser, for the usher's address. The secret is good for the three things above and for nothing else, and stops being good the moment the satellite is switched off or removed.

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
| *name* is switched off, and hands out nothing. / *name* is switched on. | Done, and the screen follows. |
| *name* is removed. | The screen shows a code again. |
| There is no such satellite any more. | Someone else removed it while this page was open. |
| No more satellites can be kept: 4096 at most. | One unit keeps that many. |
