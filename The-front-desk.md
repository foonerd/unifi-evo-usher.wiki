# The front desk

Not everyone who hands a guest a voucher should be able to change the usher. A person **at the front desk** has the counter and nothing else: they hand vouchers out, and cannot see the controller, the network, the voucher types, the site or the people, let alone change them.

<p align="center"><img src="images/front-desk.png" width="900" alt="What a person at the front desk has: the bar with their name and Sign out, and the counter with a voucher just handed out. There is no menu, since there is no other page"></p>

There are two kinds of people on an usher:

| | An administrator | A person at the front desk |
| --- | --- | --- |
| Signs in with | a name and a password of their own choosing | a name and a PIN, which the usher makes or an administrator sets |
| Has | every page | the **Counter** |
| Hands vouchers out | yes | yes |
| Sets the usher up, looks at the vouchers, adds people | yes | no |

Every voucher is written down with who handed it out, so two people at one desk each sign in as themselves.

## Adding a person for the front desk

An administrator does it, on the page [[People]].

1. Press **Add a person** and type their name.
2. Under **What they may do**, choose **Hand out vouchers, and nothing else (front desk)**. The fields for a password go: there is none to think of.
3. Press **Add**.

<p align="center"><img src="images/people-front-desk.png" width="900" alt="The form that adds a person: their name, and the choice between everything on these pages and handing out vouchers and nothing else"></p>

The usher makes a PIN for them and shows it, **once**:

<p align="center"><img src="images/people-pin.png" width="900" alt="The page People after Ben was added for the front desk: a PIN for Ben in large digits, with the line that it is shown this once, and the button Done"></p>

Write it down or read it out to them there and then, and press **Done**. After that nobody can look it up: the usher keeps a hash of it, as of a password, and not the PIN. Give it to its person and to nobody else.

## The PIN

- It is made by the usher, at random: six digits, or eight on a unit at the extended level ([[The-two-levels]]).
- Its person does not choose it and cannot change it. Made by the usher, it is never a birthday, which is what keeps a short number safe. An administrator who would sooner choose it can: see below.
- Five wrong tries in a row hold the name for fifteen minutes, as with a password.
- Lost or forgotten, or seen by someone else: an administrator presses **Make a new PIN** in the person's row. The row asks once more, since the PIN they have stops working at once and they are signed out wherever they were signed in. The new one is shown once, as the first was.

## Setting a PIN yourself

The made PIN is the ordinary way, and the safer one. Where you, as an administrator, would sooner choose the PIN, because a person keeps one they already know, or a desk is to have a number that is easy to say, press **Set a PIN** in the person's row, type it, and press **Save**.

<p align="center"><img src="images/people-set-pin.png" width="900" alt="The form Set a PIN for Ben under the list of people: one field, in which the PIN is shown as it is typed, the rules under it, and what is wrong with the PIN that was typed: a PIN is not digits that count up or down"></p>

The field shows the PIN as you type it: you are choosing it, and have to tell it to its person. It is on the screen for no longer than the form is open; once it is saved the usher shows it to nobody, you included.

A PIN you type is held to four rules, so that it is not the first one anybody would try:

| The rule | Refused, for one |
| --- | --- |
| Digits only | `48o273`, `48 0273` |
| Six digits at least, eight at the extended level, twelve at most | `48027` |
| Not one digit, or one group of digits, repeated | `000000`, `121212`, `123123` |
| Not digits that count up or down | `123456`, `987654`, `890123` |

The form says which rule a PIN breaks, and stays open for another. Saved, the PIN replaces the one the person had, and they are signed out wherever they were signed in, as with **Make a new PIN**. Give it to them yourself.

## Signing in at the front desk

The same form as for anyone: the language in the list at its top, where the form is not in yours, then the name, and the PIN where a password goes. [[Signing-in]] has the rest: how long it lasts, and the box to stay signed in.

On a computer the desk shares, each person signs in as themselves and presses **Sign out** when they leave it. The usher then knows who handed each voucher out.

The page of a person at the front desk hears the counter: when an administrator adds a voucher type, deletes one, enables or disables one, makes another the default or puts them in another order, the buttons on the counter follow at once, with nobody touching the page. Of what else happens on the unit their page hears nothing. It asks the usher again every half minute as well, and whenever it is looked at again, so a change that was not heard, or a PIN that was replaced, shows within that time.

## What the front desk cannot do

Nothing but the counter is offered to them, and nothing else is answered them either. It is not only that the pages are hidden: whatever a person at the front desk asks the usher that is not the counter's is refused, by name, however it is asked. [[Who-may-ask]] has the list, and how it is held.

Should a page ever say so, the words are: "That is an administrator's to do. The front desk hands out vouchers."

## Who handed a voucher out

The list on [[Vouchers]], which an administrator has, says under each voucher that was handed out here when that was, and by whom:

<p align="center"><img src="images/vouchers-handed-by.png" width="900" alt="The list of the controller's vouchers: one marked handed out, with the moment and the words by Ben under it"></p>

The name is the one the person was signed in with. A voucher handed out before the usher kept names, or by a program on the unit itself, says no name.

## What the page People can say of it

| Message | What it means |
| --- | --- |
| Added *name*, for the front desk. | They can sign in with the PIN that is shown. |
| *name* has a new PIN, and is signed out everywhere. | The PIN they had is no PIN any more. |
| *name* signs in with a PIN, not a password. An administrator makes a new PIN instead. | A password was asked for a person at the front desk. |
| *name* signs in with a password, not a PIN. Set a new password instead. | A PIN was asked for an administrator. |
| Type a PIN. | In **Set a PIN**: the field was left empty. |
| A PIN is digits only. | In **Set a PIN**: something that is no digit was typed, a space or a letter among them. |
| A PIN is 6 digits at least; this one has *n*. | In **Set a PIN**: too short. At the extended level it says 8. |
| A PIN is 12 digits at most. | In **Set a PIN**: too long. |
| A PIN is not one digit, or one group of digits, repeated. | In **Set a PIN**: `000000`, `121212` and the like are the first that are guessed. |
| A PIN is not digits that count up or down. | In **Set a PIN**: `123456`, `987654` and the like are the first that are guessed. |
| The PIN could not be kept. | The unit could not make or write it. Nothing was changed; try again, and look at the unit if it stays: [[Troubleshooting]]. |
