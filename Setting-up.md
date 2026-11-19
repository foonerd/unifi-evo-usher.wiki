# Setting up

A new usher has nobody. Whoever opens it first sets it up: they choose the name and the password they will sign in with, and are from then on its first administrator. It is done once, in a browser, and takes a minute.

<p align="center"><img src="images/set-up.png" width="760" alt="The form that sets a new usher up: your name, a password, the same password again"></p>

## How it goes

1. Open `https://<the unit>:8443/`. A new usher shows the form **Set up this usher** at once, and nothing else.
2. Type your name. It is the name you sign in with, and the one the usher shows in the bar.
3. Type a password, and the same password again.
4. Press **Set up**. The form closes, the usher's pages are in front of you, and your name stands at the right end of the bar with **Sign out** beside it.

A unit that was given a name where it was started wears it on this form already, so that you see which unit you are setting up: [[The-site]].

There is no code to read and no key to copy. The next time, and in every other browser, the same address asks you to sign in: [[Signing-in]].

<p align="center"><img src="images/coming-in.png" width="900" alt="A new usher is set up once, by whoever opens it first. From then on people sign in with a name and a password, and stay signed in until the session ends"></p>

## A good password

A password is 12 characters or more. That is the one rule: no digits, no signs and no capital letters are asked for, and it never has to be changed after a time.

A few words in a row that you will remember are long enough, and far easier to type than a jumble: `three small owls sing` is 21 characters. Do not use that one; it is printed here.

Keep it in a password manager, or written down somewhere safe. The form is one a browser and a password manager recognise, so either will offer to keep it. The usher itself keeps only a hash of the password, never the password, so nobody can read it back out of the unit.

## Open it before others can

At the ordinary level, whoever reaches a new usher first sets it up. So open it yourself, straight after it is installed, before the unit stands on a network that people it is not meant for can reach.

Where that cannot be arranged, run the unit at the extended level. Setting it up then also takes the unit's code, which only someone with the unit itself can read: [[The-two-levels]].

## What the form can say

| Message | What it means |
| --- | --- |
| Type your name. | The name was left empty. |
| Type a password. | The password was left empty. |
| The two passwords are not the same. Type them again. | The second field does not match the first. Nothing was sent. |
| A password is 12 characters at least; this one has *n*. A few words in a row are easy to remember and long enough. | The password is too short. |
| A password is not the name itself. | Choose a password that is not your name. |
| This usher is set up already. Sign in. | Someone set it up while the form was open. The form to sign in follows. If that was not you or anyone you know, see [[A-forgotten-password]] for how a unit is set up anew. |
| That is not the unit's code. It is read on the unit itself. | Only at the extended level: [[The-two-levels]]. |
| The steward does not answer. | The unit is not reached: it is off, the service is stopped, or the network is in the way. |

The form cannot be put aside: until someone has set the usher up, there is nothing else to show.

## After it is set up

- Add the people who are to use it, each with a name and a password of their own: [[People]].
- Tell it where the controller is, choose the network and add a voucher type: [[Quick-Start]] from step 3.

## Coming from version 0.3.12 or earlier

Earlier versions let a browser in by pairing it with a code. That is gone. A unit that is updated to this version has nobody: whoever opens it first after the update sets it up, as above. Everything else the unit keeps stays as it was: the controller, the network, the voucher types, the vouchers.

So update a unit where only its administrators reach it, and open it yourself straight afterwards.
