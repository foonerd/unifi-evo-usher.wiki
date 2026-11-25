# Vouchers

The **Vouchers** page shows every voucher the controller has for the site, and the vouchers this unit keeps ready. It is where a voucher made elsewhere is set aside for a guest, taken back, or revoked. It is an administrator's page.

<p align="center"><img src="images/vouchers-assigned.png" width="900" alt="The controller's vouchers, one of them set aside, and the unit keeping one voucher of that type"></p>

## The controller's list

Each line is one voucher: its code, how it stands, when it was made, how long it lasts, its limits, and its note. The note is the name of the voucher type it was made on.

| Status | Meaning |
| --- | --- |
| not used yet | Made, and no guest has used it. |
| set aside | Set aside on this unit: kept, and handed out next for its type. |
| handed out, with the moment and who handed it out | Handed to a guest here, who has not used it yet. |
| in use | A guest is on the network with it. |
| expired | Its time is over. Expired vouchers are folded away under **Expired**. |

The line above the list counts them: "4 valid, 0 expired, on the controller." Where the controller has more than a hundred, the newest hundred are shown. **Ask again** asks the controller afresh.

What can be done with a voucher stands at the end of its line, and stays in view. Where the list is wider than the screen, the list is moved sideways under the buttons, which stay at its edge; on a narrow screen they stand under one another.

<p align="center"><img src="images/vouchers-narrow.png" width="320" alt="The list of the controller's vouchers on a narrow screen: the code and how the voucher stands, and at the edge the buttons Set aside and Revoke, one under the other"></p>

## Setting a voucher aside

A voucher that is already on the controller, and that no guest has used, can be handed out by the usher: press **Set aside**. It is then kept on this unit for the type its note names, and the counter hands it out before it has a new one made. The page says so: "*code* is set aside, as *type*."

Why set one aside? Vouchers kept on the unit are handed out while the controller cannot be reached, and vouchers made in bulk on the controller are used up before new ones are made.

What happens on **Set aside**:

| The voucher's note | What the usher does |
| --- | --- |
| names a type you have, on the same terms | Keeps the voucher for that type. |
| names no type you have | Brings the type with it: a type of that name is added, on the voucher's own terms. |
| names a type you have, on other terms | Refuses: "A voucher type of the same name is kept on other terms than this voucher's." |
| names a type with days or devices to choose | Refuses: no voucher is set aside for such a type. |

**Take back** undoes it: the voucher is no longer set aside, and stays on the controller as it was.

## Revoking

**Revoke** removes a voucher from the controller, so that it lets nobody on. The page asks once more, "Revoke?", and does it on **Yes**. A voucher that was set aside on the unit is given up with it.

Revoking cannot be undone. A guest who is on the network with that voucher is the controller's to deal with.

## Printing again

A voucher that was handed out here in the last half hour has **Print** among what can be done with it, where the unit's counter has a printer. It prints the voucher's label once more, on the counter's printers: for a label that did not come out, or a guest who lost it. [[Printers]] has the printers.

## Vouchers that went bad elsewhere

A voucher set aside here can be revoked, used or expire on the controller without the usher's doing. The page says so when it sees it:

> One voucher that was set aside can no longer be used: it was revoked or used, or has expired, on the controller.

**Take it back** gives it up, so that it is not handed to a guest.

## Set aside on this unit

The second pane, **Set aside on this unit**, counts what the unit keeps, by type: "Walk-in 1". These are the vouchers the counter hands out first. **Count again** counts afresh.

With none set aside it says so, and the counter has a new voucher made at each press.

## What was handed out

<p align="center"><img src="images/vouchers.png" width="900" alt="The list after two hand-outs: two vouchers marked handed out, with the moment"></p>

Every voucher the usher hands out is written down on the unit: which voucher, of which type, when, whether it was one set aside or made at that moment, and who handed it out, by the name they were signed in with. The moments on this page, when a voucher was made and when it was handed out, are shown in the time zone the site keeps, where it keeps one: [[The-site]]. The list shows it on the voucher's line: "handed out" with the moment and "by *name*" until the guest uses the voucher, and after that under how the voucher stands, as "handed out *moment*, by *name*". A voucher that was handed out is not offered for setting aside again.

<p align="center"><img src="images/vouchers-handed-by.png" width="900" alt="A voucher marked handed out, with the moment and the words by Ben under it"></p>

A voucher handed out before the usher kept names says none; one handed out by a program on the unit itself says "by the unit's keeper". Who is at the front desk, and how each person there signs in as themselves: [[The-front-desk]].

A voucher a guest took at a satellite says where, in the place of a name: "at the screen *name*". [[Satellites]] has the screens.

<p align="center"><img src="images/vouchers-handed-at.png" width="900" alt="Two vouchers marked handed out, each with the moment and the words at the screen Lobby under it"></p>

The record is kept through a restart, and keeps the newest ten thousand hand-outs.
