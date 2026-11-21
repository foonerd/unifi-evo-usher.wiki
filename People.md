# People

The page **People**, the last in the menu, lists everyone who can sign in to the usher. An administrator adds a person there, gives one a new password or a new PIN, and removes one, and changes their own password. Only an administrator has the page.

<p align="center"><img src="images/people.png" width="900" alt="The page People: Anna, marked as you, and Ben, with the buttons Set a new password and Remove; under them Add a person and Change my password"></p>

Each row says since which day the person can sign in; the day is the site's, where the site keeps a time zone: [[The-site]].

A person is one of two things, and each row says which. An **administrator** signs in with a name and a password of their own, and can do everything on the usher's pages. A person at the **front desk** signs in with a name and a PIN the usher makes, has the counter and nothing else, and has a page of their own here: [[The-front-desk]].

Give each person their own name. Two people who share one cannot be told apart, in the record of who handed a voucher out among other things, and cannot be taken off the usher one at a time.

## Add a person

1. Press **Add a person**, and type their name.
2. Under **What they may do**, leave **Everything on these pages (administrator)** chosen, and type a password for them, twice. For a person who is only to hand vouchers out, choose the front desk instead: [[The-front-desk]] has that.
3. Press **Add**. The page says "Added *name*. Give them the password; they can sign in now."

Give them the password yourself, by a way nobody else reads. They change it to one of their own once they have signed in, with **Change my password**.

A password is 12 characters or more, and a few words in a row are enough: [[Setting-up]] says what makes a good one. A name can be up to 64 characters, and no two people have the same name, however its letters are cased.

## Set a new password for someone

For an administrator who forgot theirs. Press **Set a new password** in their row, type the new one twice, and press **Set the password**. The row of a person at the front desk has **Make a new PIN** in its place, and **Set a PIN** for a PIN you choose yourself: [[The-front-desk]].

<p align="center"><img src="images/people-password.png" width="900" alt="The form that sets a new password for Ben, under the list of people"></p>

They are signed out everywhere at once, and sign in with the new password from then on. Give it to them yourself. A new password also lifts the hold that five wrong tries put on a name, at once.

Where the only administrator forgot theirs, there is nobody to press the button. Whoever keeps the unit then sets the new password on the unit itself, with one command: [[A-forgotten-password]].

## Remove a person

Press **Remove** in their row. The row asks once more: "Remove *name*? They are signed out at once, and cannot sign in again." **Remove** *name* does it; **Keep** leaves them as they are.

There is always at least one administrator: the last one is not removed, however many people there are at the front desk. To hand an usher over, add the new administrator first, then have them remove you.

## Change my password

Press **Change my password**, type the password you have now, then the new one twice, and press **Change**.

Every other browser you were signed in at is signed out. The one you made the change from stays signed in.

## What the page can say

| Message | What it means |
| --- | --- |
| Type their name. | The name was left empty. |
| Type a password. | The password was left empty. |
| The two passwords are not the same. Type them again. | The second field does not match the first. Nothing was sent. |
| A password is 12 characters at least; this one has *n*. A few words in a row are easy to remember and long enough. | The password is too short. |
| A password is not the name itself. | Choose a password that is not the person's name. |
| There is a person called *name* already. | Names are told apart without regard to capital letters. Choose another. |
| A name is 64 characters at most. | Shorten it. |
| The password you have now is not that one. | In **Change my password**: the first field is wrong. Nothing was changed. |
| *name* is the only administrator, and stays until there is another. | The last administrator is not removed. |
| The change could not be written down, and was not made. | The unit could not write to its disk. Look at the unit: [[Troubleshooting]]. |

## Where the people are kept

On the unit, in one file that only the usher's own account can read: `/var/lib/evo/state/usher/people.json`. It holds each person's name, what they may do, and a hash of their password or PIN, never a password or a PIN. It is part of what the unit keeps, and goes where that goes: into a backup, on to a new machine.

The file is the usher's own to write. When an administrator's password is lost and there is no other administrator, it is not edited by hand: the usher's program sets a new password in it, on the unit, for whoever keeps the unit. [[A-forgotten-password]] has the command, and what is left to do where even that cannot be run.
