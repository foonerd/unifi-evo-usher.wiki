# People

The page **People**, the last in the menu, lists everyone who can sign in to the usher. An administrator adds a person there, gives one a new password, and removes one. Everyone changes their own password there.

<p align="center"><img src="images/people.png" width="900" alt="The page People: Anna, marked as you, and Ben, with the buttons Set a new password and Remove; under them Add a person and Change my password"></p>

Each row says since which day the person can sign in; the day is the site's, where the site keeps a time zone: [[The-site]].

Everyone on the page is an administrator: each signs in with a name and a password of their own, and can do everything on the usher's pages. Give each person their own name. Two people who share one cannot be told apart, and cannot be taken off the usher one at a time.

## Add a person

1. Press **Add a person**.
2. Type their name, and a password for them, twice.
3. Press **Add**. The page says "Added *name*. Give them the password; they can sign in now."

Give them the password yourself, by a way nobody else reads. They change it to one of their own once they have signed in, with **Change my password**.

A password is 12 characters or more, and a few words in a row are enough: [[Setting-up]] says what makes a good one. A name can be up to 64 characters, and no two people have the same name, however its letters are cased.

## Set a new password for someone

For a person who forgot theirs. Press **Set a new password** in their row, type the new one twice, and press **Set the password**.

<p align="center"><img src="images/people-password.png" width="900" alt="The form that sets a new password for Ben, under the list of people"></p>

They are signed out everywhere at once, and sign in with the new password from then on. Give it to them yourself. A new password also lifts the hold that five wrong tries put on a name.

## Remove a person

Press **Remove** in their row. The row asks once more: "Remove *name*? They are signed out at once, and cannot sign in again." **Remove** *name* does it; **Keep** leaves them as they are.

There is always at least one administrator: the last one is not removed. To hand an usher over, add the new person first, then have them remove you.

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

On the unit, in one file that only the usher's own account can read: `/var/lib/evo/state/usher/people.json`. It holds each person's name and a hash of their password, never a password. It is part of what the unit keeps, and goes where that goes: into a backup, on to a new machine.

When every password is lost, that file is the way back in: [[A-forgotten-password]].
