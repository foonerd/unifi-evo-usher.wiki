# Signing in

The usher answers people who have signed in, and nobody else. Signing in takes a name and a password: the ones the usher was set up with, or the ones an administrator gave you. A person at the front desk has a PIN in the place of a password, and types it into the same field: [[The-front-desk]].

<p align="center"><img src="images/sign-in.png" width="760" alt="The form to sign in: name, password, and a box to stay signed in on this device"></p>

## How it goes

1. Open `https://<the unit>:8443/`. Where nobody is signed in at this browser, the form **Sign in** stands in front of everything else.
2. If the form is not in your language, pick yours in the list at its top, before anything else. The form opens anew in it, and that screen starts in it from then on. [[Languages]] has the eleven.
3. Type your name, and your password or PIN. A name is the same name however its letters are cased: `anna` signs Anna in.
4. Press **Sign in**, or the Enter key. The form closes and the usher's pages are in front of you: all of them for an administrator, the counter for a person at the front desk. Your name stands at the right end of the bar.

A usher that nobody has set up yet shows another form instead: [[Setting-up]].

Where the site has a name or a logo of its own, the form wears them in the place of the usher's: [[The-site]].

## How long you stay signed in

| | |
| --- | --- |
| With nothing ticked | For as long as the browser stays open, and twelve hours at most. Close the browser, and the next time it asks again. |
| With **Keep me signed in on this device** ticked | For thirty days, on that browser, also after it was closed. For a browser that is yours alone. |
| **Sign out**, in the bar | Ends it at once. Nothing of the usher stays on the screen, and the form to sign in comes back. |

A front desk's shared computer wants nothing ticked, and **Sign out** when the desk is left.

A unit at the extended level signs people in for eight hours and offers no box to tick: [[The-two-levels]].

## When the form comes back

The form to sign in comes back by itself when a session has ended: its time is up, an administrator set a new password or made a new PIN for you, or you were removed from the people. The page you were on is kept, out of sight, behind the form. Sign in again and go on where you were; what you had typed is still there. Where someone else signs in at that browser instead, they are shown none of it: the pages are drawn anew, as theirs.

## A password manager

The form is one a browser and a password manager recognise. Either can keep the name and the password and fill them in, and that is a good way to keep a long password. The usher never sees or keeps the password itself, only a hash of it.

Changing your own password is on the page [[People]]. A password that is lost is replaced by a new one, by another administrator or, where there is none, by whoever keeps the unit: [[A-forgotten-password]].

## Wrong tries

Five wrong passwords in a row for a name hold that name for fifteen minutes, and so do five wrong PINs. The form then says how long to wait. The right one, typed before the fifth wrong one, clears the count. A new password or PIN lifts the hold at once, so that whoever is given one is not kept waiting. Wrong tries that are sent in the same moment are counted as tries in a row are.

The usher says the same thing for a name it does not know and for a wrong password, so that nobody learns from the form who can sign in.

## What the form can say

| Message | What it means |
| --- | --- |
| Type your name and your password or PIN. | One of the two was left empty. Nothing was sent. |
| The name, or the password or PIN, is wrong. | One of the two is not right. Type them again. |
| Too many wrong tries. Wait *n* minutes and try again. | Five wrong passwords or PINs in a row were typed for this name. Wait, or ask an administrator to set a new password or make a new PIN for you: that lifts the hold. Where there is no other administrator: [[A-forgotten-password]]. |
| The usher cannot let anyone in just now. Try again in a moment. | The usher is still starting, or very many are signing in at once. Try again. |
| The usher does not answer. | The unit is not reached: it is off, the service is stopped, or the network is in the way. |

## The certificate warning

The usher speaks HTTPS with a certificate signed by an authority of its own, made when the unit first starts. On a unit the authority is the file `/var/lib/evo/state/https/ca.crt`. The certificate names the unit `localhost` and `127.0.0.1` and nothing else, so a browser that reaches the unit by any other name warns, also with the authority installed.

A site that wants no warning puts a proxy with the site's own certificate in front of the unit. [[Behind-a-proxy]] has a proven example for each of four proxies, and [[Certificates]] says which certificates the usher can be given.

## Where signing in stands in the whole

Signing in is the one way in, for everything. What a caller who has not signed in gets, from the unit's own network or from outside, is on [[Who-may-ask]]: the usher's pages, the form, and nothing else.
